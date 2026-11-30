#!/bin/bash
# Scenario tests for .githooks/pre-commit (netlist.md) in a throwaway clone.
#   KICAD_DESIGN_DIR=<kicad-design checkout with the digest> .githooks/test-pre-commit.sh
# Clones this repo's HEAD to a temp dir, installs the hooks from this working tree,
# runs each commit scenario and then `kicad_netlist.py check` on the committed tree.
set -u
SRC="$(git rev-parse --show-toplevel)" || exit 2
GEN_DIR="${KICAD_DESIGN_DIR:-$HOME/.claude/skills/kicad-design}"
GEN="$GEN_DIR/scripts/kicad_netlist.py"
python3 "$GEN" digest --help 2>/dev/null | grep -q -e '--index-tree' ||
    { echo "need a generator with 'digest': set KICAD_DESIGN_DIR" >&2; exit 2; }
export KICAD_DESIGN_DIR="$GEN_DIR"

T="$(mktemp -d "${TMPDIR:-/tmp}/fugu2-hooktest.XXXXXX")"
W="$T/clone"
git clone -q --no-checkout "$SRC" "$W" && cd "$W" &&
    git checkout -q -B hooktest "$(git -C "$SRC" rev-parse HEAD)" || exit 2
git config user.name test && git config user.email test@example.invalid
cp "$SRC"/.githooks/pre-commit "$SRC"/.githooks/post-commit .githooks/
git add .githooks && git commit -q --no-verify -m "test: install hooks under test"
git config core.hooksPath .githooks

FAIL=0
ok()   { echo "  ok: $*"; }
bad()  { echo "  FAIL: $*"; FAIL=1; }
sha()  { shasum -a 256 | cut -d' ' -f1; }
input_hash() { git show HEAD:netlist.md | sed -n "s/^input $1: //p"; }
in_commit() { git diff-tree --no-commit-id --name-only -r HEAD | grep -qx "$1"; }

# Run check on the committed tree; $1 = expected exit code(s), e.g. "0" or "1|2".
check_head() {
    local d="$T/head.$RANDOM" rc
    mkdir "$d" && git archive HEAD | tar -x -C "$d"
    if [ ! -f "$d/netlist.md" ]; then bad "HEAD has no netlist.md"; return; fi
    python3 "$GEN" check "$d/netlist.md" >"$d.out" 2>&1; rc=$?
    sed 's/^/    check: /' "$d.out"
    case "|$1|" in *"|$rc|"*) ok "check exit $rc";; *) bad "check exit $rc, expected $1";; esac
    rm -rf "$d" "$d.out"
}
index_clean() {
    local s; s="$(git status --porcelain -- netlist.md)"
    [ -z "$s" ] && ok "netlist.md: index and working tree match HEAD" || bad "netlist.md status '$s'"
}
commit() {  # commit "<msg>" [git commit args...]; captures hook output
    local m="$1"; shift
    git commit -q -m "$m" "$@" >"$T/hook.log" 2>&1; local rc=$?
    sed 's/^/    hook: /' "$T/hook.log"
    [ $rc -eq 0 ] && ok "commit succeeded" || bad "commit exit $rc"
}
sub() { python3 - "$@" <<'EOF'
import sys
p, a, b = sys.argv[1:]
s = open(p, encoding="utf-8").read()
assert s.count(a) == 1, (p, a, s.count(a))
open(p, "w", encoding="utf-8").write(s.replace(a, b))
EOF
}

echo "== 1 partially staged schematic"
sub Sensors.kicad_sch '(property "Value" "226k, 1%"' '(property "Value" "227k, 1%"'; git add Sensors.kicad_sch
sub Sensors.kicad_sch '(property "Value" "200k"' '(property "Value" "201k"'
commit "partial"
in_commit netlist.md && ok "netlist.md in commit" || bad "netlist.md not in commit"
git show HEAD:netlist.md | grep -q '227k, 1%' && ok "digest has staged 227k" || bad "staged edit missing"
git show HEAD:netlist.md | grep -q '\[201k\]' && bad "digest has unstaged 201k" || ok "digest lacks unstaged 201k"
[ "$(input_hash Sensors.kicad_sch)" = "$(git show HEAD:Sensors.kicad_sch | sha)" ] &&
    ok "input hash = staged blob" || bad "input hash != staged blob"
check_head 0; index_clean

echo "== 2 git commit -a"
commit "all" -a
git show HEAD:netlist.md | grep -q '\[201k\]' && ok "digest has 201k" || bad "201k missing"
check_head 0; index_clean

echo "== 3 path-limited commit (git commit <file>) with another file staged"
echo "staged, not committed" >>README.md; git add README.md
sub Sensors.kicad_sch '(property "Value" "201k"' '(property "Value" "202k"'
commit "only" Sensors.kicad_sch
in_commit netlist.md && ok "netlist.md in commit" || bad "netlist.md not in commit"
in_commit README.md && bad "README.md committed" || ok "README.md left out"
git diff --cached --name-only | grep -qx README.md && ok "README.md still staged" || bad "README.md unstaged"
check_head 0; index_clean
git reset -q README.md; git checkout -q README.md

echo "== 4 PCB-only commit"
printf '\n' >>Fugu2.kicad_pcb; git add Fugu2.kicad_pcb
commit "pcb"
in_commit netlist.md && ok "netlist.md in commit" || bad "netlist.md not in commit"
[ "$(input_hash Fugu2.kicad_pcb)" = "$(git show HEAD:Fugu2.kicad_pcb | sha)" ] &&
    ok "pcb input hash = staged blob" || bad "pcb input hash stale"
check_head 0; index_clean

echo "== 5 deleted sheet (root still references it)"
before="$(sha <netlist.md)"
git rm -q ExtPort.kicad_sch
commit "rm sheet"
in_commit netlist.md && bad "netlist.md in commit" || ok "netlist.md not in commit"
[ "$(sha <netlist.md)" = "$before" ] && ok "netlist.md untouched" || bad "netlist.md changed"
check_head "1|2"; index_clean
git checkout -q HEAD~1 -- ExtPort.kicad_sch
commit "restore sheet"
check_head 0; index_clean

echo "== 6 already-staged hand-edited netlist.md (nothing else staged)"
sub netlist.md 'R26,0.0005,' 'R26,0.001,'; git add netlist.md
commit "hand edit"
git show HEAD:netlist.md | grep -q 'R26,0.0005,' && ok "hand edit replaced" || bad "hand edit committed"
ls .git/netlist.md.replaced-* >/dev/null 2>&1 && ok "hand-edited copy saved" || bad "no copy of hand edit"
check_head 0; index_clean

echo "== 7 missing generator"
before="$(sha <netlist.md)"
sub Sensors.kicad_sch '(property "Value" "202k"' '(property "Value" "203k"'
KICAD_DESIGN_DIR="$T/nonexistent" commit "no generator" -a
in_commit netlist.md && bad "netlist.md in commit" || ok "netlist.md not in commit"
[ "$(sha <netlist.md)" = "$before" ] && ok "netlist.md untouched" || bad "netlist.md changed"
grep -q 'generator not found' "$T/hook.log" && ok "message printed" || bad "no message"
check_head 1; index_clean

echo "== 8 generator without the digest subcommand"
OLD="$HOME/.claude/skills/kicad-design"
if python3 "$OLD/scripts/kicad_netlist.py" digest --help 2>/dev/null | grep -q -e '--index-tree'; then
    OLD="$T/old"; mkdir -p "$OLD/scripts"
    printf 'import sys\nprint("usage: kicad_netlist.py <netlist.net>")\nsys.exit(1)\n' \
        >"$OLD/scripts/kicad_netlist.py"
fi
echo "  using $OLD"
before="$(sha <netlist.md)"
sub Sensors.kicad_sch '(property "Value" "203k"' '(property "Value" "204k"'
KICAD_DESIGN_DIR="$OLD" commit "old generator" -a
in_commit netlist.md && bad "netlist.md in commit" || ok "netlist.md not in commit"
[ "$(sha <netlist.md)" = "$before" ] && ok "netlist.md untouched" || bad "netlist.md changed"
grep -q "no 'digest' subcommand" "$T/hook.log" && ok "message printed" || bad "no message"
check_head 1; index_clean

echo "== 9 recovery: next schematic commit with the generator"
sub Sensors.kicad_sch '(property "Value" "204k"' '(property "Value" "200k"'
commit "recover" -a
check_head 0; index_clean

[ $FAIL -eq 0 ] && { echo "ALL PASS"; rm -rf "$T"; exit 0; }
echo "FAILURES (clone kept at $W)"; exit 1
