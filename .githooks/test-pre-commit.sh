#!/bin/bash
# Scenario tests for .githooks/pre-commit and post-commit (netlist.md).
#   KICAD_DESIGN_DIR=<kicad-design checkout with the digest> .githooks/test-pre-commit.sh [--fast]
# Part 1 (fake generator and kicad-cli, small scratch repos, once per hook shell: /bin/sh and
# /bin/dash if present): index/backup handling, odd paths, alternate index, time limits.
# Part 2 (skipped by --fast): clones this repo's HEAD, installs the hooks from this working
# tree, runs each commit scenario with the real generator, then `kicad_netlist.py check`.
set -u
SRC="$(git rev-parse --show-toplevel)" || exit 2
FAST=0; [ "${1:-}" = --fast ] && FAST=1
GEN_DIR="${KICAD_DESIGN_DIR:-$HOME/.claude/skills/kicad-design}"
GEN="$GEN_DIR/scripts/kicad_netlist.py"
T="$(mktemp -d "${TMPDIR:-/tmp}/fugu2-hooktest.XXXXXX")"
T0=$(date +%s); NSCEN=0

FAIL=0
ok()   { echo "  ok: $*"; }
bad()  { echo "  FAIL: $*"; FAIL=1; }
scen() { NSCEN=$((NSCEN + 1)); echo "== $*"; }
sha()  { shasum -a 256 | cut -d' ' -f1; }

# ---------------------------------------------------------------- part 1: fake generator
HOOK_SRC="${HOOK_SRC:-$SRC/.githooks}"  # part 1 only; point at old hooks to see them fail
FK="$T/fake"; mkdir -p "$FK/gen/scripts" "$FK/bin"
cat >"$FK/gen/scripts/kicad_netlist.py" <<'EOF'
import os, sys, time, pathlib
a = sys.argv[1:]
if "--help" in a:
    print("usage: digest ... --index-tree TREE"); sys.exit(0)
if os.environ.get("FAKE_GEN_SPAWN"):  # a grandchild: sh -> sleep
    import subprocess; subprocess.Popen(["sh", "-c", "sleep %s; :" % os.environ["FAKE_GEN_SPAWN"]])
time.sleep(float(os.environ.get("FAKE_GEN_SLEEP", "0")))
src = pathlib.Path(a[a.index("--src") + 1])
body = "".join(f"{p.relative_to(src)}: {p.read_text(errors='replace')}"
               for p in sorted(src.rglob("*.kicad_*")))
pathlib.Path(a[a.index("-o") + 1]).write_text(
    f"provenance: index-tree {a[a.index('--index-tree') + 1]}\n{body}")
print("digest: fake")
EOF
cat >"$FK/bin/kicad-cli" <<'EOF'
#!/bin/sh
echo "$*" >>"$FAKE_KC_CALLS"
sleep "${FAKE_KC_SLEEP:-0}"
while [ $# -gt 1 ]; do [ "$1" = -o ] && { echo "fake pdf" >"$2"; exit 0; }; shift; done
exit 1
EOF
chmod +x "$FK/bin/kicad-cli"
fk_env() { KICAD_DESIGN_DIR="$FK/gen" PATH="$FK/bin:$PATH" FAKE_KC_CALLS="$FK/kc.calls" "$@"; }

fresh() {  # new scratch repo $R with hooks run by shell $HSH
    R="$FK/repo"; rm -rf "$R" "$FK/hooks" "$FK/kc.calls"; mkdir -p "$FK/hooks"
    for n in pre-commit post-commit; do
        sed "1s|^#!.*|#!$HSH|" "$HOOK_SRC/$n" >"$FK/hooks/$n"; chmod +x "$FK/hooks/$n"
    done
    printf '#!/bin/sh\n[ -z "${ABORT_COMMIT:-}" ]\n' >"$FK/hooks/commit-msg"; chmod +x "$FK/hooks/commit-msg"
    git init -q "$R" && cd "$R" || exit 2
    git config user.name test; git config user.email test@example.invalid
    echo sch >Fugu2.kicad_sch; echo pcb >Fugu2.kicad_pcb; echo OLD >netlist.md; echo pdf >Schematics.pdf
    git add . && git commit -q -m base && git config core.hooksPath "$FK/hooks"
}
fcommit() {  # fcommit "<msg>" [args]; hook output in $FK/hook.log
    local m="$1"; shift
    fk_env git commit -q -m "$m" "$@" >"$FK/hook.log" 2>&1; FRC=$?
    sed 's/^/    hook: /' "$FK/hook.log"
}
committed() { [ -n "$(git diff-tree --no-commit-id --name-only -r HEAD -- netlist.md)" ]; }
backups() { ls "$R"/.git/netlist.md.replaced-* 2>/dev/null; }
backup_has() { local f; for f in $(backups); do grep -q "$1" "$f" && return 0; done; return 1; }

fake_suite() {
    echo "### hooks run by $HSH"

    scen "F1 H1 staged-only netlist.md edit, path-limited PCB commit"
    fresh; echo "USER STAGED" >netlist.md; git add netlist.md; A="$(git rev-parse :netlist.md)"
    git show HEAD:netlist.md >netlist.md; echo pcb2 >Fugu2.kicad_pcb
    fcommit "path" Fugu2.kicad_pcb
    [ $FRC -eq 0 ] && ok "commit succeeded" || bad "commit exit $FRC"
    git show HEAD:netlist.md | grep -q 'pcb2' && ok "digest regenerated" || bad "digest not regenerated"
    [ "$(git rev-parse :netlist.md)" = "$A" ] || backup_has "USER STAGED" &&
        ok "staged edit kept in the index or backed up" || bad "staged-only edit lost"

    scen "F2 H1 staged-only netlist.md edit, normal commit"
    fresh; echo "USER STAGED" >netlist.md; git add netlist.md
    git show HEAD:netlist.md >netlist.md; echo pcb2 >Fugu2.kicad_pcb; git add Fugu2.kicad_pcb
    fcommit "normal"
    git show HEAD:netlist.md | grep -q 'pcb2' && ok "digest regenerated" || bad "digest not regenerated"
    backup_has "USER STAGED" && ok "staged edit backed up" || bad "staged-only edit lost"

    scen "F3 H2 netlist.md is a directory"
    for mode in path normal; do
        fresh; rm netlist.md; mkdir netlist.md; echo PRIVATE >netlist.md/private-note.txt
        echo pcb2 >Fugu2.kicad_pcb
        if [ $mode = path ]; then fcommit "dir" Fugu2.kicad_pcb; else git add Fugu2.kicad_pcb; fcommit "dir"; fi
        [ $FRC -eq 0 ] && ok "$mode: commit succeeded" || bad "$mode: commit exit $FRC"
        [ "$(git ls-tree -r --name-only HEAD -- netlist.md)" = netlist.md ] &&
            ok "$mode: nothing under netlist.md/ committed" || bad "$mode: committed $(git ls-tree -r --name-only HEAD -- netlist.md | tr '\n' ' ')"
        [ -z "$(git ls-files -- netlist.md/)" ] && ok "$mode: nothing under netlist.md/ staged" || bad "$mode: staged $(git ls-files -- netlist.md/)"
        [ "$(ls netlist.md)" = private-note.txt ] && ok "$mode: directory untouched" || bad "$mode: directory now has $(ls netlist.md)"
        grep -q 'not a regular file' "$FK/hook.log" && ok "$mode: message printed" || bad "$mode: no message"
    done

    scen "F4 H2 netlist.md is a symlink"
    fresh; echo TARGET >target.txt; rm netlist.md; ln -s target.txt netlist.md
    echo pcb2 >Fugu2.kicad_pcb; git add Fugu2.kicad_pcb; fcommit "symlink"
    [ -L netlist.md ] && [ "$(cat target.txt)" = TARGET ] && ok "symlink and target untouched" || bad "symlink replaced"
    committed && bad "netlist.md in commit" || ok "netlist.md not in commit"

    scen "F5 H3 non-ASCII schematic name"
    fresh; echo s >"$(printf 'B\303\244r.kicad_sch')"; git add .; fcommit "unicode"
    committed && ok "netlist.md regenerated" || bad "netlist.md not regenerated"
    [ -s "$FK/kc.calls" ] && ok "PDF export ran" || bad "PDF export skipped"

    scen "F6 H5 commit with an alternate index"
    fresh; cp .git/index "$FK/alt"; D="$(sha <.git/index)"
    echo pcb2 >Fugu2.kicad_pcb; GIT_INDEX_FILE="$FK/alt" git add Fugu2.kicad_pcb
    GIT_INDEX_FILE="$FK/alt" fcommit "alt"
    [ "$(sha <.git/index)" = "$D" ] && ok "default index untouched" || bad "default index rewritten"
    [ "$(GIT_INDEX_FILE="$FK/alt" git rev-parse :netlist.md)" = "$(git rev-parse HEAD:netlist.md)" ] &&
        ok "alternate index has the committed digest" || bad "alternate index stale"
    echo pcb3 >Fugu2.kicad_pcb; GIT_INDEX_FILE="$FK/alt" fcommit "alt path" Fugu2.kicad_pcb
    git show HEAD:netlist.md | grep -q pcb3 && ok "path-limited: digest regenerated" || bad "path-limited: not regenerated"
    [ "$(sha <.git/index)" = "$D" ] && ok "path-limited: default index untouched" || bad "path-limited: default index rewritten"
    [ "$(GIT_INDEX_FILE="$FK/alt" git rev-parse :netlist.md)" = "$(git rev-parse HEAD:netlist.md)" ] &&
        ok "path-limited: alternate index has the committed digest" || bad "path-limited: alternate index stale"

    scen "F7 H6 generator hangs"
    fresh; echo pcb2 >Fugu2.kicad_pcb; git add Fugu2.kicad_pcb; t=$(date +%s)
    FAKE_GEN_SPAWN=41.$$ FAKE_GEN_SLEEP=30 NETLIST_HOOK_TIMEOUT=2 fcommit "slow gen"; t=$(( $(date +%s) - t ))
    [ $FRC -eq 0 ] && ok "commit succeeded" || bad "commit exit $FRC"
    [ $t -lt 15 ] && ok "returned after ${t} s" || bad "commit took ${t} s"
    committed && bad "netlist.md in commit" || ok "netlist.md not in commit"
    [ "$(cat netlist.md)" = OLD ] && ok "netlist.md untouched" || bad "netlist.md changed"
    grep -q 'timed out' "$FK/hook.log" && ok "message printed" || bad "no message"
    sleep 3  # L5: the whole process tree is gone, not only the direct child
    ps -A -o pid= -o command= | grep -v grep | grep -q "sleep 41\.$$" &&
        { bad "generator grandchild still running"; pkill -f "sleep 41\.$$"; } || ok "no generator process left"

    scen "F8 H6 kicad-cli PDF export hangs"
    fresh; echo sch2 >Fugu2.kicad_sch; git add Fugu2.kicad_sch; t=$(date +%s)
    FAKE_KC_SLEEP=30 NETLIST_HOOK_TIMEOUT=2 fcommit "slow pdf"; t=$(( $(date +%s) - t ))
    [ $FRC -eq 0 ] && ok "commit succeeded" || bad "commit exit $FRC"
    [ $t -lt 15 ] && ok "returned after ${t} s" || bad "commit took ${t} s"
    [ "$(cat Schematics.pdf)" = pdf ] && ok "Schematics.pdf untouched" || bad "Schematics.pdf changed"
    grep -q 'timed out' "$FK/hook.log" && ok "message printed" || bad "no message"

    scen "F9 H7 commit aborted after the hook ran"
    for mode in normal path; do
        fresh; echo pcb2 >Fugu2.kicad_pcb; git add Fugu2.kicad_pcb
        ABORT_COMMIT=1 fcommit "aborted"
        [ $FRC -ne 0 ] && ok "$mode: first commit aborted" || bad "$mode: first commit not aborted"
        echo pcb3 >Fugu2.kicad_pcb
        if [ $mode = path ]; then fcommit "next" Fugu2.kicad_pcb; else git add Fugu2.kicad_pcb; fcommit "next"; fi
        git show HEAD:netlist.md | grep -q pcb3 && ok "$mode: digest regenerated" || bad "$mode: not regenerated"
        [ -z "$(backups)" ] && ok "$mode: no spurious backup" || bad "$mode: backup of a generated digest"
        [ -z "$(git status --porcelain -- netlist.md)" ] && ok "$mode: netlist.md clean" || bad "$mode: status '$(git status --porcelain -- netlist.md)'"
    done
    echo HAND >>netlist.md; echo pcb4 >Fugu2.kicad_pcb; git add Fugu2.kicad_pcb; fcommit "hand"
    backup_has HAND && ok "a real hand edit is still backed up" || bad "hand edit lost"

    scen "F10 H8 digested tree survives git gc"
    fresh; echo pcb2 >Fugu2.kicad_pcb; git add Fugu2.kicad_pcb; fcommit "gc"
    tree="$(git show HEAD:netlist.md | sed -n 's/^provenance: index-tree //p')"
    [ -n "$tree" ] && [ "$tree" != "$(git rev-parse HEAD^{tree})" ] &&
        ok "digest names the pre-staging tree" || bad "unexpected tree '$tree'"
    git gc -q --prune=now 2>/dev/null
    git cat-file -e "$tree^{tree}" 2>/dev/null && ok "tree $tree kept after gc --prune=now" || bad "tree pruned"

    scen "F11 M1 backup from a linked worktree survives git worktree remove"
    fresh; git worktree add -q --detach "$FK/wt" HEAD; cd "$FK/wt"
    echo HANDWT >>netlist.md; echo pcb2 >Fugu2.kicad_pcb; git add Fugu2.kicad_pcb; fcommit "wt"
    cd "$R"; git worktree remove --force "$FK/wt"
    backup_has HANDWT && ok "backup kept in the common git dir" || bad "backup lost with the worktree"

    scen "F12 M2 path-limited commit naming a hand-edited netlist.md"
    fresh; echo HAND >>netlist.md; echo pcb2 >Fugu2.kicad_pcb
    fcommit "named" Fugu2.kicad_pcb netlist.md
    git show HEAD:netlist.md | grep -q pcb2 && ok "digest regenerated" || bad "not regenerated"
    backup_has HAND && ok "hand edit backed up" || bad "hand edit lost"
    [ -z "$(git status --porcelain -- netlist.md)" ] && ok "netlist.md clean" || bad "status '$(git status --porcelain -- netlist.md)'"

    scen "F13 L4 non-numeric NETLIST_HOOK_TIMEOUT"
    fresh; echo pcb2 >Fugu2.kicad_pcb; git add Fugu2.kicad_pcb
    NETLIST_HOOK_TIMEOUT=abc fcommit "bad limit"
    grep -q 'NETLIST_HOOK_TIMEOUT.*using 120' "$FK/hook.log" && ok "message printed" || bad "no message"
    git show HEAD:netlist.md | grep -q pcb2 && ok "digest regenerated" || bad "not regenerated"

    scen "F14 L6 aborted commit leaves no tree ref"
    fresh; echo pcb2 >Fugu2.kicad_pcb; git add Fugu2.kicad_pcb; ABORT_COMMIT=1 fcommit "aborted"
    [ -z "$(git for-each-ref refs/netlist-src)" ] && ok "no refs/netlist-src" || bad "ref from an aborted commit"
    fcommit "done"
    tree="$(git show HEAD:netlist.md | sed -n 's/^provenance: index-tree //p')"
    [ "$(git for-each-ref --format='%(refname)' refs/netlist-src)" = "refs/netlist-src/$tree" ] &&
        ok "exactly the committed digest's tree ref" || bad "refs: $(git for-each-ref --format='%(refname)' refs/netlist-src | tr '\n' ' ')"
    cd "$T"
}

for HSH in /bin/sh /bin/dash; do [ -x "$HSH" ] && fake_suite; done
[ $FAST -eq 1 ] && {
    echo "$NSCEN scenarios, $(( $(date +%s) - T0 )) s"
    [ $FAIL -eq 0 ] && { echo "ALL PASS"; rm -rf "$T"; exit 0; }
    echo "FAILURES (kept $T)"; exit 1; }

# ---------------------------------------------------------------- part 2: real generator
python3 "$GEN" digest --help 2>/dev/null | grep -q -e '--index-tree' ||
    { echo "need a generator with 'digest': set KICAD_DESIGN_DIR" >&2; exit 2; }
export KICAD_DESIGN_DIR="$GEN_DIR"
W="$T/clone"
git clone -q --no-checkout "$SRC" "$W" && cd "$W" &&
    git checkout -q -B hooktest "$(git -C "$SRC" rev-parse HEAD)" || exit 2
git config user.name test && git config user.email test@example.invalid
cp "$SRC"/.githooks/pre-commit "$SRC"/.githooks/post-commit .githooks/
git add .githooks && git commit -q --no-verify -m "test: install hooks under test"
git config core.hooksPath .githooks

input_hash() { git show HEAD:netlist.md | sed -n "s/^input $1: //p"; }
in_commit() { git diff-tree --no-commit-id --name-only -r HEAD | grep -qx "$1"; }

# Run check on the committed tree; $1 = expected exit code(s), e.g. "0" or "1|2".
check_head() {  # in a clean worktree of HEAD (check verifies the recorded tree in its repo)
    local d="$T/head.$RANDOM" rc
    git worktree add -q --detach "$d" HEAD || { bad "worktree add failed"; return; }
    if [ ! -f "$d/netlist.md" ]; then bad "HEAD has no netlist.md"; git worktree remove --force "$d"; return; fi
    python3 "$GEN" check "$d/netlist.md" >"$d.out" 2>&1; rc=$?
    sed 's/^/    check: /' "$d.out"
    case "|$1|" in *"|$rc|"*) ok "check exit $rc";; *) bad "check exit $rc, expected $1";; esac
    git worktree remove --force "$d"; rm -f "$d.out"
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

scen "1 partially staged schematic"
sub Sensors.kicad_sch '(property "Value" "226k, 1%"' '(property "Value" "227k, 1%"'; git add Sensors.kicad_sch
sub Sensors.kicad_sch '(property "Value" "200k"' '(property "Value" "201k"'
commit "partial"
in_commit netlist.md && ok "netlist.md in commit" || bad "netlist.md not in commit"
git show HEAD:netlist.md | grep -q '227k, 1%' && ok "digest has staged 227k" || bad "staged edit missing"
git show HEAD:netlist.md | grep -q '\[201k\]' && bad "digest has unstaged 201k" || ok "digest lacks unstaged 201k"
[ "$(input_hash Sensors.kicad_sch)" = "$(git show HEAD:Sensors.kicad_sch | sha)" ] &&
    ok "input hash = staged blob" || bad "input hash != staged blob"
check_head 0; index_clean

scen "2 git commit -a"
commit "all" -a
git show HEAD:netlist.md | grep -q '\[201k\]' && ok "digest has 201k" || bad "201k missing"
check_head 0; index_clean

scen "3 path-limited commit (git commit <file>) with another file staged"
echo "staged, not committed" >>README.md; git add README.md
sub Sensors.kicad_sch '(property "Value" "201k"' '(property "Value" "202k"'
commit "only" Sensors.kicad_sch
in_commit netlist.md && ok "netlist.md in commit" || bad "netlist.md not in commit"
in_commit README.md && bad "README.md committed" || ok "README.md left out"
git diff --cached --name-only | grep -qx README.md && ok "README.md still staged" || bad "README.md unstaged"
check_head 0; index_clean
git reset -q README.md; git checkout -q README.md

scen "4 PCB-only commit"
printf '\n' >>Fugu2.kicad_pcb; git add Fugu2.kicad_pcb
commit "pcb"
in_commit netlist.md && ok "netlist.md in commit" || bad "netlist.md not in commit"
[ "$(input_hash Fugu2.kicad_pcb)" = "$(git show HEAD:Fugu2.kicad_pcb | sha)" ] &&
    ok "pcb input hash = staged blob" || bad "pcb input hash stale"
check_head 0; index_clean

scen "5 deleted sheet (root still references it)"
before="$(sha <netlist.md)"
git rm -q ExtPort.kicad_sch
commit "rm sheet"
in_commit netlist.md && bad "netlist.md in commit" || ok "netlist.md not in commit"
[ "$(sha <netlist.md)" = "$before" ] && ok "netlist.md untouched" || bad "netlist.md changed"
check_head "1|2"; index_clean
git checkout -q HEAD~1 -- ExtPort.kicad_sch
commit "restore sheet"
check_head 0; index_clean

scen "6 already-staged hand-edited netlist.md (nothing else staged)"
sub netlist.md 'R26,0.0005,' 'R26,0.001,'; git add netlist.md
commit "hand edit"
git show HEAD:netlist.md | grep -q 'R26,0.0005,' && ok "hand edit replaced" || bad "hand edit committed"
ls .git/netlist.md.replaced-* >/dev/null 2>&1 && ok "hand-edited copy saved" || bad "no copy of hand edit"
check_head 0; index_clean

scen "7 missing generator"
before="$(sha <netlist.md)"
sub Sensors.kicad_sch '(property "Value" "202k"' '(property "Value" "203k"'
KICAD_DESIGN_DIR="$T/nonexistent" commit "no generator" -a
in_commit netlist.md && bad "netlist.md in commit" || ok "netlist.md not in commit"
[ "$(sha <netlist.md)" = "$before" ] && ok "netlist.md untouched" || bad "netlist.md changed"
grep -q 'generator not found' "$T/hook.log" && ok "message printed" || bad "no message"
check_head 1; index_clean

scen "8 generator without the digest subcommand"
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

scen "9 recovery: next schematic commit with the generator, then git gc"
sub Sensors.kicad_sch '(property "Value" "204k"' '(property "Value" "200k"'
commit "recover" -a
git gc -q --prune=now 2>/dev/null
check_head 0; index_clean

echo "$NSCEN scenarios, $(( $(date +%s) - T0 )) s"
[ $FAIL -eq 0 ] && { echo "ALL PASS"; rm -rf "$T"; exit 0; }
echo "FAILURES (clone kept at $W)"; exit 1
