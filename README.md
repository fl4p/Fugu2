# Bi-directional DC-DC buck or boost converter for Solar MPPT

Links: [git](https://github.com/fl4p/Fugu2)
| [kicanvas](https://kicanvas.org/?github=https%3A%2F%2Fgithub.com%2Ffl4p%2FFugu2)
| [cadlab](https://cadlab.io/project/28816)
| [docs](doc/)
| [pdf schematics](Schematics.pdf)
| IBOM (TODO)
| [firmware](https://github.com/fl4p/fugu-mppt-firmware)
| [additional docs & resources](https://github.com/fl4p/fugu-mppt-doc)

```
TODO 3d web rendering
gate drv considerations:
- separate gate discharge diode?
- eval gate drv voltage?
- pull down for each fet? 10k pull down?
usb-c: select 12V instead of 5V


final points:
- what about the LS diodes? SMD and TO220, do power measurements.
    - ST15100S and ...
    - 2nd LS switch parallel ?
- sw push footprint
- test without TVS diodes at solar voltage divider. when does the mcu die? 
- tune dead-time


bom opts:
- Cin: C11, C22 replace with MSASH32MSB5475MPCA01 / HMK325BJ475MM-PE ?
    cheaper and specifically for SMPS
```

| <img src="img/fugu2-3d-top.webp" width="400"/> <img src="img/fugu2-3d-bottom.webp" width="400"/> |
|:------------------------------------------------------------------------------------------------:|
|  Current Hardware v2.3 rendering with USB type-C port and large terminal blocks (top & bottom)   |

## Gallery

|                              <img src="doc/img/fugu-metal.webp" width=300/>                              |               <img src="doc/img/fugu2.webp" width=400 />                |
|:--------------------------------------------------------------------------------------------------------:|:-----------------------------------------------------------------------:|
| Small aluminium enclosure with two T130 sendust coil cores [fmetal](HW%20Stories/Fugu%20Metal/README.md) | mounted on heatsink, T184 sendust core   [fheat](HW%20Stories/fheat.md) |

|                 <img src="doc/img/fheat2.webp" width=400 />                  |              <img src="img/fisi.webp" width=400 />              |
|:----------------------------------------------------------------------------:|:---------------------------------------------------------------:|
| improved coil with two T184 sendust cores   [fheat2](HW%20Stories/fheat2.md) | inside an enclosure from a RF amp  [fisi](HW%20Stories/fisi.md) |

## Specs

* Solar input voltage: 12 ~ 80V (higher voltage configurations possible, please create an issue if you need help with
  component selection)
* Battery output voltage: 12 ~ 60V (LiFePo4 4s ~ 16s)
* Max output current: 32 A
* Boost operation with input and output terminals swapped
* Efficiency Measurements
    * Vin=72 Vout=27 Iout=32A: 98.17% (measured with INA228 & Riedon
      SSA-100, [smart-shunt](https://github.com/open-pe/smart-shunt-fw))
    * Vin=71.5 Vout=27.1 Iout=29.1A: 98.12% (measured with INA228, Riedon RSN20-50, DCCT
      DS200ID, [details](doc/Efficiency%20Measurements.md))

This is inspired by [Fugu MPPT](https://www.instructables.com/DIY-1kW-MPPT-Solar-Charge-Controller/).
The design has been optimized with real life experience, considering signal noise and EMI issues,
replaced hall sensor with shunt resistor and faster switching. See the list below for more changes.

## How to build

You can place the ESP32-S3 directly on the board and use the USB pin header or the ESP-PROG header for flashing.
Alternatively, you can place SMD pin headers where the ESP32-S3 footprint is and use the MCU header board.
This makes it easier to replace the MCU in case it breaks. You can of course create your own header board using another
MCU series such as the STM32.

* order PCB (or make @home)
    * 1x `Fugu2.kicad_pcb`
    * 1x `psu/buck100.kicad_pcb` (for 3.3V supply)
    * 1x `mcu-head/Fugu2-esp32s3-wroom-head.kicad_pcb` (optional. this allows easy replacement of the ESP32S3 during
      development. alternatively place the ESP32(-S3) directly on the Fugu2 board)
    * you can use [kikit-packer](https://github.com/fl4p/kikit-packer/)
      or [Kikakuka](https://github.com/buganini/Kikakuka/) to create a single PCB for the manufacturing job.
        * kikit-packer instructions: follow the install instructions in
          the [readme](https://github.com/fl4p/kikit-packer/tree/main?tab=readme-ov-file). make sure you have `Fugu2/`
          and `kikit-packer/` in the same directory. then run `panelize.sh` (linux, mac) or `panelize.bat` (windows). It
          will generate `combined.kicad_pcb` which you can send to your PCB manufacturer.
* assemble PCBs (ibom TODO)
    * you can order assembly through pcbway or jlcpcb
    * if you assemble @home
        * place solder-paste on all SMD pads
        * put SMD items first (resistors, caps, diodes, inductors and then IC)
        * heat with a hotplate (a cooking pan filled with sand works) or hot air gun
        * solder the THT components (electrolytic caps, power inductor, mosfets, pin headers, power terminal blocks)
* mount the PCB on a heatsink (expect 20W of heat)
    * drill mounting holes
    * if mosfets are not isolated use thermal pads for isolation
    * M3 plastic screws are a cheap and easy alternative
* enclosure
    * todo: there is no enclosure yet
* build inductor
    * order core and copper wire.
      cores are available at [semic](https://www.semic.info/) or digikey.
      I buy wire from eBay.
    * wind the coil
* flash [firmware](https://github.com/fl4p/fugu-mppt-firmware)

## Design Principles

* Simplicity with minimum number of components, while keeping EMI and efficiency in mind
* Only 2-layer PCB and using mostly 0805 SMD components, so this can be made at home
* Using TO220 switches for the buck for easy maintenance
* Dense PCB design to reduces parasitic L and R

## Compared to the original design:

- Multiple input caps to increase life-time, efficiency and reduced EMI
- 2 high-side switches in parallel to reduce heat and increase efficiency
- Using ESP32 ADC to sense input voltage, INA226 for bat voltage
- Using current sense resistor with INA226 (immunity against magnetic fields, less drift)
- Current sense on the battery side (less noise, can detect bat reverse current)
- Low-side current sensing because it supports up to 60V battery voltage (for 16s lifepo4 48V batteries)
- Backflow switch on battery side (bat eFuse if sth goes wrong, can safely handle a short of the high-side switches)
- Backflow switch powered by bootstrapping charge pump from the HS gate driver (no extra DC-DC)
- Much higher 4 A gate drive current (previously 130mA and 1.4 A) to reduce switching losses (TI UCC21330)
- Introducing RC snubber circuit to reduce EMI and MOSFET voltage stress
- TVS protection circuit to protect internal power supply
- off-board 3.3V and 12V power-supply
- USB break-out and off-board programmer (ESP PROG Header)
- Improved voltage and current sense PCB Design (voltage divider & filter caps close to ADC)
- Using LM5163 for power supply. (XL7005A explodes at surge voltages ~80V. Seems vulnerable at temps >~70°C)

## Power loss reduction

* 4A gate driver UCC21330BQDRQ1 with programmable dead-time
    * fast switching (high-side)
    * optimized dead-time, reduce free-wheeling losses (low-side)
* dense half-bridge PCB design for minimum parasitic inductance
* short and min-area gate-drive tracks for minimum gate drive inductance
* low-side rectifier Schottky barrier diode to reduce free-wheeling loss and reverse-recovery loss
* cascade of input capacitors: 220nF, 1uF, 10uF, 470uF input caps to minimize capacitor ESR-loss
    * low impedance electrolytics
* optimized coil designs
    * optimized core flux density and core power loss
    * multi-[strand](https://www.e-magnetica.pl/doku.php/strand) coil for reduced R_dc and R_ac (considering skin &
      proximity effect)

# Inductor Quick Start Guide

The inductor should have an inductivity value that is high enough to keep the ripple current in range, a common design
rule is that ripple is in the range of 0.3 ~ 0.5 of the dc current. Notice that inductivity decreases with dc bias
current. The dc bias current is the average current through the coil. This means that the higher the output current of
the converter,
the lower the inductivity. This causes the AC indcutor ripple current to rise faster than linear with higher currents.
High ripple currents cause more loss in the inductor core (hysteresis loss) and capacitors (parasitic ESR).
Going beyond the safe limits can cause extremely high peak currents leading to destruction of the FETs.

The [micrometals design tool](https://www.micrometals.com/design-and-applications/design-tools/inductor-designer/) is a
good starting point to find suitable inductor designs with mostly toroid cores. It gives the user recommendations on
core shape, core material and wire (diameter and strands).

Off-the-shelf inductors exists, however they are usually expensive (>$20), such as the 	
CODACA CPEX4141L-500MC (optimized for dc bias / saturation current) and CPEA4141L-500MC (optimized for low loss).
On LCSC you'll
find [Ruishen RSEQ32-470M](https://www.lcsc.com/product-detail/Power-Inductors_Ruishen-RSEQ32-470M_C37634010.html),
[RSEQ3635-460M](https://www.lcsc.com/product-detail/C37634012.html)  and
[RSEQ3635-700M](https://www.lcsc.com/product-detail/Power-Inductors_Ruishen-RSEQ3635-700M_C37634013.html).
I have only tested toe CODACA cores and no experience with the LCSC parts.

Diving into inductor design can be overwhelming at first. In practice there is no perfect inductor for a specific
application.
Given current, voltage and temperature contraints, the designer usually optimizes for one or more goals, which always
comes with trade-offs. In short:

* chose inductivity L0 high enough (L0 is the unbiased inductivity, e.g. I=0)
* good dc bias saturation performance (L drops with increased dc current)
* low DC resistance of winding
* low core losses

Winding an inductor is nothing to worry about and is actually fun. Below you'll find two design proposals, one
for 12 and 24V, upto 40A and the other for 48V batteries. Before, let's have a short intro to better understand the
design decisions.

A well designed inductor has a core/copper loss ratio between 50/50 and
20/80 ([micrometals](https://www.micrometals.com/design-and-applications/core-design-considerations/#inductor-design-basics)).
Copper is easier to cool
than the core.
With higher DC output current the core material magnetization increases and inductivity value drops. A good design has a
maximum drop of ~50% of its initial inductivity.
Lower inductivity will cause higher ripple current, which will cause more loss in the core and capacitors (increased AC
amplitude of magnetic field and current).

For higher DC currents chose a larger core (or materials optimized for DC saturation, which can have low availability
and a higher price tag).
For higher output voltage chose a higher inductivity value.

Sendust (KoolMµ)  is a magnetic core material commonly used for power applications. It is affordable with high
availability,
has good saturation characteristics and low loss.
Manufacturers offer optimized materials, tuning for price, dc bias and/or core loss.
([KDM](https://semic.cz/!old/files/pdf_www/Ljf_KDM.pdf): KPH, KAM, KAH, KH)

For the coil winding choose isolated Copper wire made for electrical applictions commonly referred as W210 with typical
conductivity of 58.5 MS/m. Choose diameter and number of strands so that inner diameter of the toroid core has a good
usage.
Prefer multiple strands for easier winding (>2mm diameter becomes unhandy to wind) and reduced ac loss (skin & proximity
effects). Many strands (>10) increase complexity of winding. A diameter between 1 and 2mm appears to be good choice.
More copper reduces dc resistance and leakage fringing (TODO ref). Evenly wind the wire on the core to reduce leakage
fringing.

## 12V or 24V battery up to 40A

* Optimized for low loss 12V and 24V batteries, up to 40A battery current @39kHz
* Core: 2 stacked [KS184-125A](https://www.semic.info/ljf-t184-s-125a-bk/) (or 0077438A7
  from [digikey](https://www.digikey.com/en/products/detail/magnetics-a-division-of-spang-co/0077438A7/18626927))
* Wire: Ø=1.18mm Cu (1.25mm total), W210 (Grade 2) Copper
* Winding: 10 strands, 12 turns, need 20 meter wire in total (10x 2m)
* Systematic name: 2s-KS184-125A-118cu-10s-12t
* [Micrometals analyzer](https://www.micrometals.com/design-and-applications/design-tools/inductor-analyzer/?name=&inductor_type=D&l=50&iavg=30.37&vin_rms_min=45&vin_rms_max=27&f_switching=39000.0&ambient_temp=40&max_temp_rise=50&temp_rise=1&min_l=40&part_type=A&winding=F&num_cores=2&wire_strands=10&full_ratio=0.9&min_awg=30&pct_win_fill_max_e=100&energy_cost=0.2&continuous_use=0.5&conductor_material=Cu&n=12&strandsxawg=10xAWG%252316.8&partnumber=MS-184125-2&awg=16.8)

<img src="doc/coil-journal/img/img_9.webp" width=300 /> <img src="doc/coil-journal/img/img_10.webp" width=300 />

## 48V batteries up to 20A

* Core: 1x [KS184-125A](https://www.semic.info/ljf-t184-s-125a-bk/)
* Wire: Ø=1.63mm Cu (AWG14), W210 (Grade 2) Copper
* Winding: 4 strands, 20 turns
* Systematic name: 1s-KS184-125A-163cu-4s-20t
* [Micrometals Analyzer](https://www.micrometals.com/design-and-applications/design-tools/inductor-analyzer/?name=&inductor_type=D&l=60&iavg=15&vin_rms_min=20&vin_rms_max=55&f_switching=39000&ambient_temp=40&max_temp_rise=40&temp_rise=1&min_l=40&part_type=A&winding=F&num_cores=1&wire_strands=4&full_ratio=0.45&min_awg=14&pct_win_fill_max_e=55&energy_cost=0.2&continuous_use=0.5&conductor_material=Cu&n=19&strandsxawg=4xAWG%2314&partnumber=MS-184147-2&awg=14)

# Mosfet Selection

In a nutshell, the LS switch should have low Rds_on, low Qrr, low Qgd (low self turn-on). The HS switch should have low
Qsw.
See [Toshibas Product Guide on pg. 16](https://www.mouser.com/datasheet/2/408/toshiba%20america%20electronic%20components,%20inc._bce008-1209380.pdf#page=16).

Use [fetlib](https://github.com/fl4p/fetlib) for an extensive parametric search and ranking by power loss estimation.

## High Side Mosfet (HS, cntrl)

- exposed to switching stress
- short switching times to lower switching losses (small Qsw) but increase potential ringing (EMI)
- low Rds_on
- body diode never conducts
- picks:
    - IPP055N08NF2S (80V 5.5mΩ Qsw=13nC)
    - IPP040N08NF2S (80V,)
    - CSD19501KCS (80V 5.5mΩ Qsw=11nC)
    - IPA050N10NM5S (100V 5mΩ Qsw=16nC Qoss=67nC)
    - IPP089N15NM6 (150V Qsw=11nC)
    - IPP057N15NM6 (150V Qsw=16nC)
    - IPP050N10NF2S (100 V)

## Low Side Switch (LS, sync)

- Choose a mosfet with low Q_rr ([how to compute qrr loss](https://www.ti.com/lit/ta/ssztc00/ssztc00.pdf))
    - Qrr rises with increasing temperature, current and current transient
    - Qrr ringing and loss can be reduced with external Schottky diode
      or [cascode configuration](https://www.researchgate.net/publication/378199983_Improving_the_Reverse-Recovery_Performance_of_Si_SJ-MOSFETs_with_a_Low-Voltage_GaN_HEMT_in_a_Cascode_Configuration).
- low Rds_on
- low Qgd, Qgd/Qgs (prevent self turn-on)
- low r_g (prevent self turn-on)
- Picks
    - IPP040N08NF2S
    - IPP022N12NM6
    - IPP019N08NF2S
    - IPP018N10N5 (100 V) 

Current through the LS Switch always flows from source to drain (4th quadrant of V-I plane),
which makes the gate drive signal rather irrelevant. It is much easier to switch than the HS, ringing is generally
not an issue. [TI Gate Drive Fudamentals](https://www.ti.com/lit/ml/slua618a/slua618a.pdf#page=22)
Switching happens near zero voltage, as the body diode is usually already/still conducting when switching on/off.

Choose a MOSFET that is designed for synchronous rectification. Consider switch node ringing and choose a higher voltage
fet to avoid channel break-down if needed.

# Higher input voltages

* input caps
* remove PV supply diode at board power supply
* bigger inductivity to keep ripple current at a reasonable level
* change mosfets HS & LS V_GS(breakdown) to 120V, 150V or 200V
* voltage sense resistors

# Water Robustness Considerations

* Add a clear varnish coat to the PCB and components (especially the current sensor circuit, Supply DCDC converters)
* Choose low R_filt for the anti-aliasing filter at the current sensor (INA226) inputs to avoid destruction of the
  chip's amplifiers.
* If using a (almost) sealed enclosure (aluminium box), add a bag silica to compensate internal humidity. When the
  converter is cooling down at night it'll suck water into the enclosure. The ESP32 WROOM metallic case is not sealed.
  Consider placing a membrane? Sticker on its breathing hole.

# Development

A tracked pre-commit hook in `.githooks/` does two things. Activate it once after a fresh clone:

```
git config core.hooksPath .githooks
```

**`netlist.md`** (connectivity digest). When a `.kicad_sch`, `.kicad_pcb` or `.kicad_pro` change
(including a deletion) or `netlist.md` itself is staged, the hook exports the staged content (the
index, not the working tree) to a temp dir, runs `kicad_netlist.py digest` on it (KiCad's own
netlist export plus a schematic-parity DRC against `Fugu2.kicad_pcb`), writes `netlist.md` and
stages it. A hand-edited `netlist.md` (working file or staged blob) is replaced; a copy is kept in
the common git dir as `.git/netlist.md.replaced-<worktree>-<time>-*` (`<worktree>` is `main` or the
linked worktree's name, so `git worktree remove` does not delete it). If anything fails (generator or `kicad-cli` missing, a sheet missing,
an unreadable input, `netlist.md` being a directory or symlink, the generator running longer than
`NETLIST_HOOK_TIMEOUT` seconds, default 120, after which it kills the generator's whole process
tree) the hook prints why, leaves `netlist.md` untouched and
unstaged, and lets the commit through; the committed digest is then stale and `check` says so.
A path-limited commit (`git commit <paths>`) runs the hook on a temporary index; the post-commit
hook then points the real index at the committed digest when it holds the parent's, a generated
or a backed-up `netlist.md`; a separately staged edit is left alone. The digest records the staged
tree it was generated from (before `netlist.md` itself was staged), which no commit references;
after each commit that includes a regenerated digest, post-commit keeps that tree from `git gc`
with a ref `refs/netlist-src/<tree>`. A tree ref is cheap (one ref file; the tree shares its blobs
with the commit). Delete one with `git update-ref -d refs/netlist-src/<tree>`; after the next
`git gc` a digest naming that tree checks as unverified (exit 2). These refs are local: a clone gets
them only with `git fetch origin 'refs/netlist-src/*:refs/netlist-src/*'` after they were pushed.

Only `git commit` runs the hook. Commits made without it carry whatever `netlist.md` they had,
possibly stale: `git commit --no-verify`, `git merge` (including `-X`) when it commits without a
conflict, `git cherry-pick` and `git revert` when they apply cleanly, `git rebase` (including `-X`
and `--continue`) and `git am`. After a conflict, `git commit`, `git merge --continue` and
`git cherry-pick --continue` / `git revert --continue` do run it. Run `check` on the result; when it says stale, regenerate with a `git commit` that stages
a `.kicad_*` change or an edited `netlist.md` (the hook replaces the edit).

The generator is `kicad_netlist.py` from the `kicad-design` skill:
`$KICAD_DESIGN_DIR/scripts/kicad_netlist.py`, else
`~/.claude/skills/kicad-design/scripts/kicad_netlist.py`. A generator without the `digest`
subcommand counts as missing. Check that a committed digest still matches the files next to it:

```
python3 "$KICAD_DESIGN_DIR/scripts/kicad_netlist.py" check netlist.md
```

Exit 0 = fresh, 1 = stale (an input, the generator or the `kicad-cli` version changed), 2 =
unverified. `check` regenerates the whole digest, including a fresh parity run (~4 s), and compares
it byte for byte; it prints the stored `export`, `parity` and `provenance` states. Any change to the generator makes every committed digest stale until the
next regeneration. Hook tests: `KICAD_DESIGN_DIR=... .githooks/test-pre-commit.sh` (fake-generator
scenarios under `/bin/sh` and `/bin/dash`, then the real generator in a throwaway clone; `--fast`
runs only the fake-generator part).

**`Schematics.pdf`** is regenerated from the working tree whenever a `.kicad_sch` file is added or
modified in the commit, and left **unstaged**: stage and commit it yourself
(`git add Schematics.pdf`) when you want it in history. It needs `kicad-cli` on the `PATH` (or the
default macOS KiCad app bundle); without it the step is skipped.

# Further Reads

* [Power Conversion Eff. Opt.](doc/Power%20Conversion%20Efficiency%20Optimization.md)


https://www.minewing.com/