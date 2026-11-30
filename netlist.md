# Netlist digest: Fugu2

```kicad-netlist-digest
format: kicad-netlist-digest/1
root: Fugu2.kicad_sch
pcb: Fugu2.kicad_pcb
generator_sha256: 4a04814d9938ada4d1a7e7e70dd5872a38fa33c737e9cabfa77858c999386694
kicad_cli: 10.0.5
source: index-tree daf01644f001f1051f6fd5bc4eeb2dda2515e914
provenance: index-tree daf01644f001f1051f6fd5bc4eeb2dda2515e914
export: valid
parity: fail(8: duplicate_footprints=4, footprint_symbol_field_mismatch=1, footprint_symbol_mismatch=2, net_conflict=1) (ignored: footprint_filters_mismatch, footprint_type_mismatch)
copper: fail(shorts=34, unconnected=38)
input ExtPort.kicad_sch: 63bab0a17cb7d5c662266dffe145f7efa98aea418cf3cb0995b4267ea8977850
input Fugu2.kicad_pcb: 40559c2d6c18ffe9a413dfe4c756bdb017a74faf1ca67960bb124d9ed9d72e94
input Fugu2.kicad_pro: 5f603647f0cafbebbf1434b190b59a38e69601a1bf2f050caaad2a3e5d0d0f5e
input Fugu2.kicad_sch: 6a621b56002788ed438529a84c1f9664d4f9f78a292d73741760f4919d8b3553
input GateDrive.kicad_sch: 99a593620e8fac7c041ba49bea09352e5d1e7c08a15a07aafddfd428a0f479df
input PowerStage.kicad_sch: b7656d479e33cfd9d52823ed85ec8f53eff734aebd9217b1c12ef573aadbe5cd
input PowerSupply.kicad_sch: 92b443520408cc629d98c251e0a90edbdf9b2ac6748740ec211f88b44a0641a7
input Sensors.kicad_sch: ced1bb467efb80c3f0b42b13d1d01a68ed78b6ff76d0d7eb75bf8a0cd2a87961
input uC.kicad_sch: cb6f1d5023ad418e0af392a527e4aa7a71126b14a0f081985c6471feca9faacb
netlist_sha256: 79827b8a3ed324751ad07e67d8faa577e39a87839f3293f7d7f6da6f8c2aef1e
body_sha256: 9cbecf1f095dc35165a8fcf7676893bd606d1d2b18aa8a9f0cf9c8e458e3b9f3
digest_sha256: 3c37014c00ee5e7b617fda331e7b7b016ff9dd5cfbb4f72b3904714bc2d216de
```

Conclusions these states permit:

- export valid: the nets below are KiCad's own connectivity for the hashed inputs.
- parity fail: the PCB disagrees with this schematic; see Parity findings. Do not assume the PCB matches.
- copper fail: do not assume the copper connects the pad nets as listed.
- provenance index-tree: generated from the committed (staged) tree.
- Run `kicad_netlist.py check` on this file first: exit 0 means the whole file regenerates unchanged, not that the PCB is verified.

## Parity findings

- mismatch duplicate_footprints: Duplicate footprints [Footprint C12; Footprint C12]
- mismatch duplicate_footprints: Duplicate footprints [Footprint TP1; Footprint TP1]
- mismatch duplicate_footprints: Duplicate footprints [Footprint TP2; Footprint TP2]
- mismatch duplicate_footprints: Duplicate footprints [Footprint TP3; Footprint TP3]
- mismatch footprint_symbol_field_mismatch: Field 'Datasheet' differs (PCB: 'https://github.com/open-pe/buck80-XL7005A', Schematic: 'https://github.com/open-pe/buck100-LM5163') [Footprint J7]
- mismatch footprint_symbol_mismatch: Diode_SMD:D_SOD-323 doesn't match footprint given by symbol (Diode_SMD:D_MicroSMP_AK) [Footprint D17]
- mismatch footprint_symbol_mismatch: Footprint attributes don't match symbol: 'Do not populate' settings differ [Footprint D17]
- mismatch net_conflict: No pad found for pin 15 in schematic [Footprint U2]

<!-- digest body: regenerated and compared by `check` -->

## Components

flags: the schematic's value-less flags (dnp, exclude_from_bom, ...); "-" means none set, not that the part is fitted.

components[143]{ref,value,sheet,footprint,flags}:
C1,"100nF, 25V",/PowerStage/,Capacitor_SMD:C_0805_2012Metric,dnp|exclude_from_bom
C2,"100nF, X7R, 25V",/GateDrive/,Capacitor_SMD:C_0805_2012Metric,-
C3,"1uF, 10V, X7S",/uC/,Capacitor_SMD:C_0805_2012Metric,-
C4,"100nF, X7R, 25V",/uC/,Capacitor_SMD:C_0805_2012Metric,-
C5,"2.2nF, 200V, X7S",/PowerStage/,Capacitor_SMD:C_1206_3216Metric,dnp|exclude_from_bom
C6,"100nF, X7R, 25V",/GateDrive/,Capacitor_SMD:C_0805_2012Metric,-
C7,"100nF, X7R, 25V",/GateDrive/,Capacitor_SMD:C_0805_2012Metric,-
C8,"2.2nF, 200V, X7S",/PowerStage/,Capacitor_SMD:C_0805_2012Metric_Pad1.18x1.45mm_HandSolder,-
C9,"1uF, 100V, X7S",/PowerStage/,Capacitor_SMD:C_0805_2012Metric,-
C10,"1000uF, 100V",/PowerStage/,Capacitor_THT:CP_Radial_D18.0mm_P7.50mm,-
C11,"1000uF, 100V",/PowerStage/,Capacitor_THT:CP_Radial_D18.0mm_P7.50mm,-
C12,"1000uF, 100V",/PowerStage/,Capacitor_THT:CP_Radial_D18.0mm_P7.50mm,-
C13,"4.7uF, 100V",/PowerSupply/,Capacitor_SMD:C_1210_3225Metric_Pad1.33x2.70mm_HandSolder,-
C14,"1uF, 100V, X7S",/PowerStage/,Capacitor_SMD:C_0805_2012Metric,-
C15,"10nF, 100V",/Sensors/,Capacitor_SMD:C_0805_2012Metric,-
C16,"1uF, 100V, X7S",/PowerStage/,Capacitor_SMD:C_0805_2012Metric,-
C17,"220nF, 100V, X7S",/PowerStage/,Capacitor_SMD:C_0603_1608Metric,-
C18,"220nF, 100V, X7S",/PowerStage/,Capacitor_SMD:C_0603_1608Metric,-
C19,"10uF, 16V",/GateDrive/,Capacitor_SMD:C_0805_2012Metric,-
C20,"10nF, 100V",/GateDrive/,Capacitor_SMD:C_0805_2012Metric,-
C21,"10uF, 100V, X7S",/PowerStage/,Capacitor_SMD:C_1210_3225Metric_Pad1.33x2.70mm_HandSolder,-
C22,"10uF, 100V, X7S",/PowerStage/,Capacitor_SMD:C_1210_3225Metric_Pad1.33x2.70mm_HandSolder,-
C26,100nF,/Sensors/,Capacitor_SMD:C_0805_2012Metric,dnp
C27,"1uF, 100V, X7S",/PowerStage/,Capacitor_SMD:C_0805_2012Metric,-
C28,"10uF, 16V",/PowerSupply/,Capacitor_SMD:C_0805_2012Metric,-
C29,"100nF, 25V",/Sensors/,Capacitor_SMD:C_0805_2012Metric,-
C30,"1uF, 10V, X7S",/PowerSupply/,Capacitor_SMD:C_0805_2012Metric,-
C31,"10nF, 100V",/PowerSupply/,Capacitor_SMD:C_0805_2012Metric,-
C32,100pF,/Sensors/,Capacitor_SMD:C_0805_2012Metric,-
C33,"1uF, X7R, 25V",/ExtPort/,Capacitor_SMD:C_0805_2012Metric,-
C34,"1000uF, 100V",/PowerStage/,Capacitor_THT:CP_Radial_D18.0mm_P7.50mm,-
C35,"100nF, X7R, 25V",/ExtPort/,Capacitor_SMD:C_0805_2012Metric,-
C36,"100nF, 25V",/Sensors/,Capacitor_SMD:C_0805_2012Metric,-
C37,"100nF, 25V",/Sensors/,Capacitor_SMD:C_0805_2012Metric,-
D1,MSS1P4-M3/89A,/PowerStage/,Diode_SMD:D_MicroSMP_AK,-
D2,WS2812B,/uC/,LED_SMD:LED_WS2812B_PLCC4_5.0x5.0mm_P3.2mm,-
D3,LESD5D5.0CT1G,/uC/,Diode_SMD:D_SOD-523,-
D4,LESD5D5.0CT1G,/uC/,Diode_SMD:D_SOD-523,-
D6,LESD5D5.0CT1G,/Sensors/,Diode_SMD:D_SOD-523,dnp|exclude_from_bom
D7,SS310,/PowerSupply/,Diode_SMD:D_SOD-123,-
D8,SS310,/GateDrive/,Diode_SMD:D_SOD-123,-
D9,ST40100C,/PowerStage/,open-pe:TO-220-3_Horizontal_BottomHeatsink_NoHole,dnp|exclude_from_bom
D10,SS310,/GateDrive/,Diode_SMD:D_SOD-123,-
D11,SS310,/PowerSupply/,Diode_SMD:D_SOD-123,-
D12,SS310,/PowerSupply/,Diode_SMD:D_SOD-123,-
D13,SMAJ85A,/PowerSupply/,Diode_SMD:D_SMA,-
D16,ST15100S,/PowerStage/,open-pe:TO-277B_ThermalVias,-
D17,MSS1P4-M3/89A,/PowerSupply/,Diode_SMD:D_MicroSMP_AK,-
D18,62V,/PowerSupply/,Package_TO_SOT_SMD:SOT-23-3,-
D20,LESD5D5.0CT1G,/ExtPort/,Diode_SMD:D_SOD-523,-
D21,LESD5D5.0CT1G,/ExtPort/,Diode_SMD:D_SOD-523,-
DZ1,SM2T3V3A,/PowerSupply/,PCM_Diode_SMD_AKL:D_Powermite_KA,-
DZ2,BZT52C13-TP,/GateDrive/,Diode_SMD:D_SOD-123,-
F1,40A,/PowerStage/,open-pe:Fuse_Blade_ATO_directSolderThin,-
F2,"SMD1206B010TF/60 or 500mA fast, 50A",/PowerSupply/,Fuse:Fuse_1206_3216Metric_Pad1.42x1.75mm_HandSolder,-
F3,25A 58V,/PowerStage/,open-pe:Fuse_Blade_Mini_directSolderThin,-
H1,MountingHole,/PowerStage/,MountingHole:MountingHole_3.2mm_M3_DIN965_Pad_TopOnly,dnp|exclude_from_bom
H2,MountingHole,/PowerStage/,MountingHole:MountingHole_3.2mm_M3_DIN965,dnp|exclude_from_bom
H3,MountingHole,/PowerStage/,MountingHole:MountingHole_3.2mm_M3_DIN965,dnp|exclude_from_bom
H4,MountingHole,/PowerStage/,MountingHole:MountingHole_3.2mm_M3_DIN965,dnp|exclude_from_bom
H5,MountingHole,/PowerStage/,MountingHole:MountingHole_3.2mm_M3_DIN965,dnp|exclude_from_bom
J3,Conn_L_SW,/PowerStage/,open-pe:SolderWire-1x01_D3.5mm,exclude_from_bom
J4,MCU head,/uC/,open-pe:PinHeader_2x07_P2.54mm_Vertical_SMD_Pin1Left,exclude_from_bom
J5,VE.Direct port (JST-PH 4),/ExtPort/,Connector_JST:JST_PH_S4B-PH-K_1x04_P2.00mm_Horizontal,-
J6,Conn_L_out,/PowerStage/,open-pe:SolderWire-1x01_D3.5mm,exclude_from_bom
J7,3.3V PSU,/PowerSupply/,Connector_PinHeader_2.54mm:PinHeader_1x03_P2.54mm_Vertical,dnp
J9,691256610002,/PowerStage/,open-pe:TerminalBlock_WR-TBL_2566_1x02_P10.16mm,-
J10,691256610002,/PowerStage/,open-pe:TerminalBlock_WR-TBL_2566_1x02_P10.16mm,-
L2,10uH,/PowerSupply/,Inductor_SMD:L_0805_2012Metric_Pad1.15x1.40mm_HandSolder,-
P2,QTGM027,/uC/,open-pe:USB_C_Receptacle_GCT_USB4105-xx-A_16P_TopMnt_Horizontal,-
PWRGND1,~,/GateDrive/,TestPoint:TestPoint_THTPad_D1.5mm_Drill0.7mm,dnp|exclude_from_bom
Q1,IPA050N10NM5S,/PowerStage/,open-pe:TO-220-3_Horizontal_BottomHeatsink_SmallHole,-
Q2,IPP022N12NM6,/PowerStage/,open-pe:TO-220-3_Horizontal_BottomHeatsink_NoHole,-
Q3,IPA050N10NM5S,/PowerStage/,open-pe:TO-220-3_Horizontal_BottomHeatsink_SmallHole,-
Q4,BSS123,/GateDrive/,Package_TO_SOT_SMD:SOT-23,-
Q5,"TPH1R306PL,L1Q or NTMFS5C612NLT1G",/PowerStage/,open-pe:Infineon_PG-TDSON-8_FL,-
Q6,"TPH1R306PL,L1Q or NTMFS5C612NLT1G",/PowerStage/,open-pe:Infineon_PG-TDSON-8_FL,-
Q7,"TPH1R306PL,L1Q or NTMFS5C612NLT1G",/PowerStage/,open-pe:Infineon_PG-TDSON-8_FL,-
Q8,GT800N10D3,/PowerSupply/,open-pe:VSON-8_3.3x3.3mm_P0.65mm_NexFET,-
Q9,BSS123,/PowerSupply/,Package_TO_SOT_SMD:SOT-23,-
R1,20k,/GateDrive/,Resistor_SMD:R_0805_2012Metric,-
R2,10k,/uC/,Resistor_SMD:R_0805_2012Metric,-
R3,10k,/uC/,Resistor_SMD:R_0805_2012Metric,-
R4,"4.7, 1%",/PowerStage/,Resistor_SMD:R_0805_2012Metric,-
R5,"2.2, 1%",/PowerStage/,Resistor_SMD:R_0805_2012Metric,-
R6,"4.7, 1%",/PowerStage/,Resistor_SMD:R_0805_2012Metric,-
R7,"2.2, 1%",/PowerStage/,Resistor_SMD:R_0805_2012Metric,-
R8,10k,/PowerStage/,Resistor_SMD:R_0805_2012Metric,-
R9,10k,/PowerStage/,Resistor_SMD:R_0805_2012Metric,-
R10,"4.7, 1%",/PowerStage/,Resistor_SMD:R_0805_2012Metric,-
R11,7.5,/PowerStage/,Resistor_SMD:R_1206_3216Metric,-
R12,7.5,/PowerStage/,Resistor_SMD:R_1206_3216Metric,dnp|exclude_from_bom
R13,10k,/uC/,Resistor_SMD:R_0805_2012Metric,-
R14,10k,/uC/,Resistor_SMD:R_0805_2012Metric,-
R15,10k,/uC/,Resistor_SMD:R_0805_2012Metric,-
R16,10k,/Sensors/,Resistor_SMD:R_0805_2012Metric,-
R17,200k,/PowerStage/,Resistor_SMD:R_0805_2012Metric,-
R18,200k,/Sensors/,Resistor_SMD:R_0805_2012Metric,-
R19,22,/GateDrive/,Resistor_SMD:R_0805_2012Metric,-
R20,7.5k,/Sensors/,Resistor_SMD:R_0805_2012Metric,-
R21,200k,/GateDrive/,Resistor_SMD:R_0805_2012Metric,-
R22,"47k, 1%",/GateDrive/,Resistor_SMD:R_0805_2012Metric,-
R23,10k,/GateDrive/,Resistor_SMD:R_0805_2012Metric,-
R24,1M,/GateDrive/,Resistor_SMD:R_0805_2012Metric,-
R26,0.0005,/PowerStage/,open-pe:R_2512_6332Metric_Pad2.72x3.40mm_HandSolder,-
R35,5.1k 1%,/uC/,Resistor_SMD:R_0402_1005Metric,-
R36,5.1k 1%,/uC/,Resistor_SMD:R_0402_1005Metric,-
R37,33k,/PowerSupply/,Resistor_SMD:R_0805_2012Metric,-
R38,5.1k 1%,/PowerSupply/,Resistor_SMD:R_0402_1005Metric,-
R39,1k,/Sensors/,Resistor_SMD:R_0805_2012Metric,-
R40,1k,/Sensors/,Resistor_SMD:R_0805_2012Metric,-
R41,"43k, 1%",/Sensors/,Resistor_SMD:R_0805_2012Metric,-
R42,"226k, 1%",/Sensors/,Resistor_SMD:R_0805_2012Metric,-
R43,200k,/PowerSupply/,Resistor_SMD:R_0805_2012Metric,-
R44,200k,/PowerSupply/,Resistor_SMD:R_0805_2012Metric,-
R45,10k,/PowerSupply/,Resistor_SMD:R_0805_2012Metric,-
R46,10k,/ExtPort/,Resistor_SMD:R_0805_2012Metric,-
R47,100k,/ExtPort/,Resistor_SMD:R_0805_2012Metric,-
R48,220,/ExtPort/,Resistor_SMD:R_0805_2012Metric,-
R49,220,/ExtPort/,Resistor_SMD:R_0805_2012Metric,-
R50,47k,/ExtPort/,Resistor_SMD:R_0805_2012Metric,-
R51,1k,/Sensors/,Resistor_SMD:R_0805_2012Metric,-
R52,"470k, 1%",/Sensors/,Resistor_SMD:R_0805_2012Metric,-
R53,"11k, 1%",/Sensors/,Resistor_SMD:R_0805_2012Metric,-
SW1,SW_Push,/uC/,Button_Switch_SMD:SW_Push_SPST_NO_Alps_SKRK,-
TH1,NCP18XH103F03RB,/Sensors/,Resistor_SMD:R_0603_1608Metric_Pad0.98x0.95mm_HandSolder,-
TP1,RX,/uC/,TestPoint:TestPoint_Pad_D1.5mm,exclude_from_bom
TP2,TX,/uC/,TestPoint:TestPoint_Pad_D1.5mm,exclude_from_bom
TP3,GND,/uC/,TestPoint:TestPoint_Pad_D1.5mm,exclude_from_bom
TPA1,alert,/uC/,TestPoint:TestPoint_Pad_D1.0mm,dnp|exclude_from_bom
TPHO1,~,/GateDrive/,TestPoint:TestPoint_Pad_D1.5mm,dnp|exclude_from_bom
TPINH1,INH,/GateDrive/,TestPoint:TestPoint_Pad_D1.0mm,dnp|exclude_from_bom
TPINL1,INL,/GateDrive/,TestPoint:TestPoint_Pad_D1.0mm,dnp|exclude_from_bom
TPLO1,TP_PWM_LO,/GateDrive/,TestPoint:TestPoint_Pad_D1.5mm,dnp|exclude_from_bom
TPSD1,SD,/GateDrive/,TestPoint:TestPoint_Pad_D1.0mm,dnp|exclude_from_bom
U1,UCC21330BQDRQ1,/GateDrive/,Package_SO:SOIC-16_3.9x9.9mm_P1.27mm,-
U2,ESP32-S3-WROOM-1-N4,/uC/,open-pe:ESP32-S3-WROOM-1-noPIN15,-
U5,AP3012,/PowerSupply/,Package_TO_SOT_SMD:SOT-23-5,-
U6,AS333,/Sensors/,Package_TO_SOT_SMD:SOT-353_SC-70-5,-
U7,SN74LVC1G125DBVR,/ExtPort/,Package_TO_SOT_SMD:SOT-23-5,-
U8,SN74LVC1G17DBVR,/ExtPort/,Package_TO_SOT_SMD:SOT-23-5,-
bfg1,~,/GateDrive/,TestPoint:TestPoint_Pad_D1.5mm,dnp|exclude_from_bom
bfs1,~,/GateDrive/,TestPoint:TestPoint_Pad_D1.5mm,dnp|exclude_from_bom

## Nets

nets[81]: name: ref.pin(pinfunction,pintype)[value]{DNP}
+3.3V: C2.2(-,passive)[100nF, X7R, 25V], C4.2(-,passive)[100nF, X7R, 25V], C29.1(-,passive)[100nF, 25V], C30.1(-,passive)[1uF, 10V, X7S], C33.1(-,passive)[1uF, X7R, 25V], C35.1(-,passive)[100nF, X7R, 25V], D2.1(VDD_1,power_in)[WS2812B], DZ1.1(K_1,passive)[SM2T3V3A], J4.5(Pin_5_5,passive)[MCU head], J5.4(Pin_4_4,passive)[VE.Direct port (JST-PH 4)], J7.3(Pin_3_3,passive)[3.3V PSU]{DNP}, L2.1(1_1,passive)[10uH], R2.1(-,passive)[10k], R3.1(-,passive)[10k], R13.2(-,passive)[10k], R14.2(-,passive)[10k], R15.2(-,passive)[10k], R23.2(-,passive)[10k], R42.2(-,passive)[226k, 1%], R46.1(-,passive)[10k], R47.1(-,passive)[100k], R50.1(-,passive)[47k], TH1.1(-,passive)[NCP18XH103F03RB], U1.3(VCCI_3,power_in)[UCC21330BQDRQ1], U1.8(VCCI_8,passive)[UCC21330BQDRQ1], U2.2(3V3_2,power_in)[ESP32-S3-WROOM-1-N4], U2.7(GPIO7/TOUCH7/ADC1_CH6_7,bidirectional)[ESP32-S3-WROOM-1-N4], U5.4(~{SHDN}_4,input)[AP3012], U5.5(IN_5,power_in)[AP3012], U6.5(V+_5,power_in)[AS333], U7.5(VCC_5,power_in)[SN74LVC1G125DBVR], U8.5(VCC_5,power_in)[SN74LVC1G17DBVR]
+12V: C7.2(-,passive)[100nF, X7R, 25V], C28.1(-,passive)[10uF, 16V], D17.1(K_1,passive)[MSS1P4-M3/89A], R19.2(-,passive)[22], R37.1(-,passive)[33k], U1.16(VDDA_16,power_in)[UCC21330BQDRQ1]
/PowerStage/LS_GATE: Q2.1(G_1,input)[IPP022N12NM6], R8.2(-,passive)[10k], R10.2(-,passive)[4.7, 1%]
/PowerSupply/SW: D17.2(A_2,passive)[MSS1P4-M3/89A], L2.2(2_2,passive)[10uH], U5.1(SW_1,passive)[AP3012]
ADC_I: C36.1(-,passive)[100nF, 25V], J4.11(Pin_11_11,passive)[MCU head], R51.2(-,passive)[1k], U2.5(GPIO5/TOUCH5/ADC1_CH4_5,bidirectional)[ESP32-S3-WROOM-1-N4]
ADC_Vbat: C37.1(-,passive)[100nF, 25V], R52.2(-,passive)[470k, 1%], R53.1(-,passive)[11k, 1%], U2.6(GPIO6/TOUCH6/ADC1_CH5_6,bidirectional)[ESP32-S3-WROOM-1-N4]
ADC_Vin: C15.1(-,passive)[10nF, 100V], D6.1(K_1,passive)[LESD5D5.0CT1G]{DNP}, J4.9(Pin_9_9,passive)[MCU head], R18.1(-,passive)[200k], R20.2(-,passive)[7.5k], U2.4(GPIO4/TOUCH4/ADC1_CH3_4,bidirectional)[ESP32-S3-WROOM-1-N4]
ALERT: J4.6(Pin_6_6,passive)[MCU head], R15.1(-,passive)[10k], TPA1.1(1_1,passive)[alert]{DNP}, U2.34(MTDI/GPIO41/CLK_OUT1_34,bidirectional)[ESP32-S3-WROOM-1-N4]
BT+: F1.2(-,passive)[40A], J9.1(Pin_1_1,passive)[691256610002], R52.1(-,passive)[470k, 1%]
Bat+: D12.2(A_2,passive)[SS310], F1.1(-,passive)[40A], Q5.3(D_3,passive)[TPH1R306PL,L1Q or NTMFS5C612NLT1G], Q6.3(D_3,passive)[TPH1R306PL,L1Q or NTMFS5C612NLT1G], Q7.3(D_3,passive)[TPH1R306PL,L1Q or NTMFS5C612NLT1G]
BflowG: C20.1(-,passive)[10nF, 100V], DZ2.1(K_1,passive)[BZT52C13-TP], Q5.2(G_2,input)[TPH1R306PL,L1Q or NTMFS5C612NLT1G], Q6.2(G_2,input)[TPH1R306PL,L1Q or NTMFS5C612NLT1G], Q7.2(G_2,input)[TPH1R306PL,L1Q or NTMFS5C612NLT1G], R21.1(-,passive)[200k], R22.2(-,passive)[47k, 1%], R24.2(-,passive)[1M], bfg1.1(1_1,passive)[~]{DNP}
BflowS: C10.1(-,passive)[1000uF, 100V], C20.2(-,passive)[10nF, 100V], DZ2.2(A_2,passive)[BZT52C13-TP], J6.1(Pin_1_1,passive)[Conn_L_out], Q5.1(S_1,passive)[TPH1R306PL,L1Q or NTMFS5C612NLT1G], Q6.1(S_1,passive)[TPH1R306PL,L1Q or NTMFS5C612NLT1G], Q7.1(S_1,passive)[TPH1R306PL,L1Q or NTMFS5C612NLT1G], R24.1(-,passive)[1M], bfs1.1(1_1,passive)[~]{DNP}
BflowSD: J4.8(Pin_8_8,passive)[MCU head], Q4.1(G_1,input)[BSS123], R23.1(-,passive)[10k], U2.33(MTDO/GPIO40/CLK_OUT2_33,bidirectional)[ESP32-S3-WROOM-1-N4]
BuckGND: C1.1(-,passive)[100nF, 25V]{DNP}, C7.1(-,passive)[100nF, X7R, 25V], C8.2(-,passive)[2.2nF, 200V, X7S], C9.2(-,passive)[1uF, 100V, X7S], C10.2(-,passive)[1000uF, 100V], C11.2(-,passive)[1000uF, 100V], C12.2(-,passive)[1000uF, 100V], C14.1(-,passive)[1uF, 100V, X7S], C16.2(-,passive)[1uF, 100V, X7S], C17.2(-,passive)[220nF, 100V, X7S], C18.2(-,passive)[220nF, 100V, X7S], C21.2(-,passive)[10uF, 100V, X7S], C22.2(-,passive)[10uF, 100V, X7S], C27.2(-,passive)[1uF, 100V, X7S], C34.2(-,passive)[1000uF, 100V], D9.1(K_1,passive)[ST40100C]{DNP}, D9.3(K_3,passive)[ST40100C]{DNP}, D16.A(A_A,passive)[ST15100S], J10.1(Pin_1_1,passive)[691256610002], PWRGND1.1(1_1,passive)[~]{DNP}, Q2.3(S_3,passive)[IPP022N12NM6], R8.1(-,passive)[10k], R17.1(-,passive)[200k], R26.1(-,passive)[0.0005], R40.1(-,passive)[1k], U1.14(VSSA_14,power_in)[UCC21330BQDRQ1]
EN: C3.2(-,passive)[1uF, 10V, X7S], R2.2(-,passive)[10k], U2.3(EN_3,input)[ESP32-S3-WROOM-1-N4]
EXT_RX: U2.30(SPIDQS/GPIO37/FSPIQ/SUBSPIQ_30,bidirectional)[ESP32-S3-WROOM-1-N4], U8.4(-,output)[SN74LVC1G17DBVR]
EXT_TX: R47.2(-,passive)[100k], U2.29(SPIIO7/GPIO36/FSPICLK/SUBSPICLK_29,bidirectional)[ESP32-S3-WROOM-1-N4], U7.2(-,input)[SN74LVC1G125DBVR]
EXT_TX_OE_N: R46.2(-,passive)[10k], U2.25(GPIO48/SPICLK_N/SUBSPICLK_N_DIFF_25,bidirectional)[ESP32-S3-WROOM-1-N4], U7.1(-,input)[SN74LVC1G125DBVR]
GND: C1.2(-,passive)[100nF, 25V]{DNP}, C2.1(-,passive)[100nF, X7R, 25V], C3.1(-,passive)[1uF, 10V, X7S], C4.1(-,passive)[100nF, X7R, 25V], C13.2(-,passive)[4.7uF, 100V], C15.2(-,passive)[10nF, 100V], C28.2(-,passive)[10uF, 16V], C29.2(-,passive)[100nF, 25V], C30.2(-,passive)[1uF, 10V, X7S], C31.2(-,passive)[10nF, 100V], C33.2(-,passive)[1uF, X7R, 25V], C35.2(-,passive)[100nF, X7R, 25V], C36.2(-,passive)[100nF, 25V], C37.2(-,passive)[100nF, 25V], D2.3(VSS_3,power_in)[WS2812B], D3.2(A_2,passive)[LESD5D5.0CT1G], D4.2(A_2,passive)[LESD5D5.0CT1G], D6.2(A_2,passive)[LESD5D5.0CT1G]{DNP}, D13.2(A_2,passive)[SMAJ85A], D18.2(A_2,passive)[62V], D20.1(A1_1,passive)[LESD5D5.0CT1G], D21.1(A1_1,passive)[LESD5D5.0CT1G], DZ1.2(A_2,passive)[SM2T3V3A], J4.2(Pin_2_2,passive)[MCU head], J4.7(Pin_7_7,passive)[MCU head], J5.1(Pin_1_1,passive)[VE.Direct port (JST-PH 4)], J7.2(Pin_2_2,passive)[3.3V PSU]{DNP}, J9.2(Pin_2_2,passive)[691256610002], P2.A1(GND_A1,passive)[QTGM027], P2.A12(GND_A12,passive)[QTGM027], P2.B1(GND_B1,passive)[QTGM027], P2.B12(GND_B12,passive)[QTGM027], P2.S1(SHIELD_S1,passive)[QTGM027], Q4.2(S_2,passive)[BSS123], Q9.2(S_2,passive)[BSS123], R1.2(-,passive)[20k], R16.1(-,passive)[10k], R20.1(-,passive)[7.5k], R26.2(-,passive)[0.0005], R35.2(-,passive)[5.1k 1%], R36.2(-,passive)[5.1k 1%], R38.2(-,passive)[5.1k 1%], R39.1(-,passive)[1k], R45.1(-,passive)[10k], R53.2(-,passive)[11k, 1%], SW1.2(2_2,passive)[SW_Push], TP3.1(1_1,passive)[GND], U1.4(GND_4,power_in)[UCC21330BQDRQ1], U2.1(GND_1,power_in)[ESP32-S3-WROOM-1-N4], U2.16(GPIO46_16,bidirectional)[ESP32-S3-WROOM-1-N4], U2.40(GND_40,passive)[ESP32-S3-WROOM-1-N4], U2.41(GND_41,passive)[ESP32-S3-WROOM-1-N4], U5.2(GND_2,power_in)[AP3012], U6.2(V-_2,power_in)[AS333], U7.3(GND_3,power_in)[SN74LVC1G125DBVR], U8.3(GND_3,power_in)[SN74LVC1G17DBVR]
HO: D1.1(K_1,passive)[MSS1P4-M3/89A], R4.1(-,passive)[4.7, 1%], R6.1(-,passive)[4.7, 1%], TPHO1.1(1_1,passive)[~]{DNP}, U1.10(OUTB_10,output)[UCC21330BQDRQ1]
INH: J4.10(Pin_10_10,passive)[MCU head], TPINH1.1(1_1,passive)[INH]{DNP}, U1.2(INB_2,input)[UCC21330BQDRQ1], U2.23(GPIO21_23,bidirectional)[ESP32-S3-WROOM-1-N4]
INL: J4.14(Pin_14_14,passive)[MCU head], TPINL1.1(1_1,passive)[INL]{DNP}, U1.1(INA_1,input)[UCC21330BQDRQ1], U2.22(GPIO14/TOUCH14/ADC2_CH3/FSPIWP/FSPIDQS/SUBSPIWP_22,bidirectional)[ESP32-S3-WROOM-1-N4]
IO0: R3.2(-,passive)[10k], SW1.1(1_1,passive)[SW_Push], U2.27(GPIO0/BOOT_27,bidirectional)[ESP32-S3-WROOM-1-N4]
LED: D2.4(DIN_4,input)[WS2812B], J4.1(Pin_1_1,passive)[MCU head], U2.39(GPIO1/TOUCH1/ADC1_CH0_39,bidirectional)[ESP32-S3-WROOM-1-N4]
LO: R10.1(-,passive)[4.7, 1%], TPLO1.1(1_1,passive)[TP_PWM_LO]{DNP}, U1.15(OUTA_15,output)[UCC21330BQDRQ1]
LV_PGOOD: Q9.1(G_1,input)[BSS123], R45.2(-,passive)[10k], U2.28(SPIIO6/GPIO35/FSPID/SUBSPID_28,bidirectional)[ESP32-S3-WROOM-1-N4]
NTC: J4.13(Pin_13_13,passive)[MCU head], R16.2(-,passive)[10k], TH1.2(-,passive)[NCP18XH103F03RB], U2.12(GPIO8/TOUCH8/ADC1_CH7/SUBSPICS1_12,bidirectional)[ESP32-S3-WROOM-1-N4]
Net-(C5-Pad2): C5.2(-,passive)[2.2nF, 200V, X7S]{DNP}, R12.1(-,passive)[7.5]{DNP}
Net-(C8-Pad1): C8.1(-,passive)[2.2nF, 200V, X7S], R11.2(-,passive)[7.5]
Net-(C14-Pad2): C14.2(-,passive)[1uF, 100V, X7S], H1.1(1_1,input)[MountingHole]{DNP}, R17.2(-,passive)[200k]
Net-(C32-Pad1): C32.1(-,passive)[100pF], R41.1(-,passive)[43k, 1%], R51.1(-,passive)[1k], U6.4(-,output)[AS333]
Net-(D1-A): D1.2(A_2,passive)[MSS1P4-M3/89A], R5.2(-,passive)[2.2, 1%], R7.2(-,passive)[2.2, 1%]
Net-(D8-K): D8.1(K_1,passive)[SS310], R21.2(-,passive)[200k]
Net-(D10-A): D10.2(A_2,passive)[SS310], R19.1(-,passive)[22]
Net-(D10-K): C6.2(-,passive)[100nF, X7R, 25V], C19.1(-,passive)[10uF, 16V], D8.2(A_2,passive)[SS310], D10.1(K_1,passive)[SS310], U1.11(VDDB_11,power_in)[UCC21330BQDRQ1]
Net-(D11-A): D11.2(A_2,passive)[SS310], Q8.1(S_1,passive)[GT800N10D3], R44.2(-,passive)[200k]
Net-(D11-K): D11.1(K_1,passive)[SS310], D12.1(K_1,passive)[SS310], F2.1(-,passive)[SMD1206B010TF/60 or 500mA fast, 50A]
Net-(D13-K): C13.1(-,passive)[4.7uF, 100V], D7.1(K_1,passive)[SS310], D13.1(K_1,passive)[SMAJ85A], F2.2(-,passive)[SMD1206B010TF/60 or 500mA fast, 50A], J7.1(Pin_1_1,passive)[3.3V PSU]{DNP}
Net-(D18-K): C31.1(-,passive)[10nF, 100V], D18.1(K_1,passive)[62V], Q8.2(G_2,input)[GT800N10D3], Q9.3(D_3,passive)[BSS123], R43.2(-,passive)[200k], R44.1(-,passive)[200k]
Net-(D20-A2): D20.2(A2_2,passive)[LESD5D5.0CT1G], J5.3(Pin_3_3,passive)[VE.Direct port (JST-PH 4)], R48.2(-,passive)[220]
Net-(D21-A2): D21.2(A2_2,passive)[LESD5D5.0CT1G], J5.2(Pin_2_2,passive)[VE.Direct port (JST-PH 4)], R49.2(-,passive)[220]
Net-(P2-CC): P2.A5(CC_A5,bidirectional)[QTGM027], R36.1(-,passive)[5.1k 1%]
Net-(P2-VCONN): P2.B5(VCONN_B5,bidirectional)[QTGM027], R35.1(-,passive)[5.1k 1%]
Net-(Q1-G): Q1.1(G_1,input)[IPA050N10NM5S], R4.2(-,passive)[4.7, 1%], R7.1(-,passive)[2.2, 1%], R9.2(-,passive)[10k]
Net-(Q3-G): Q3.1(G_1,input)[IPA050N10NM5S], R5.1(-,passive)[2.2, 1%], R6.2(-,passive)[4.7, 1%]
Net-(Q4-D): Q4.3(D_3,passive)[BSS123], R22.1(-,passive)[47k, 1%]
Net-(R48-Pad1): R48.1(-,passive)[220], U7.4(-,tri_state)[SN74LVC1G125DBVR]
Net-(R49-Pad1): R49.1(-,passive)[220], R50.2(-,passive)[47k], U8.2(-,input)[SN74LVC1G17DBVR]
Net-(U1-DT): R1.1(-,passive)[20k], U1.6(DT_6,passive)[UCC21330BQDRQ1]
Net-(U5-FB): R37.2(-,passive)[33k], R38.1(-,passive)[5.1k 1%], U5.3(FB_3,input)[AP3012]
Net-(U6-+): C26.1(-,passive)[100nF]{DNP}, R39.2(-,passive)[1k], R42.1(-,passive)[226k, 1%], U6.1(+_1,input)[AS333]
Net-(U6--): C26.2(-,passive)[100nF]{DNP}, C32.2(-,passive)[100pF], R40.2(-,passive)[1k], R41.2(-,passive)[43k, 1%], U6.3(-_3,input)[AS333]
RX: TP1.1(1_1,passive)[RX], U2.36(U0RXD/GPIO44/CLK_OUT2_36,bidirectional)[ESP32-S3-WROOM-1-N4]
SCL: J4.3(Pin_3_3,passive)[MCU head], R14.1(-,passive)[10k], U2.38(GPIO2/TOUCH2/ADC1_CH1_38,bidirectional)[ESP32-S3-WROOM-1-N4]
SD: J4.12(Pin_12_12,passive)[MCU head], TPSD1.1(1_1,passive)[SD]{DNP}, U1.5(DIS_5,input)[UCC21330BQDRQ1], U2.24(GPIO47/SPICLK_P/SUBSPICLK_P_DIFF_24,bidirectional)[ESP32-S3-WROOM-1-N4]
SDA: J4.4(Pin_4_4,passive)[MCU head], R13.1(-,passive)[10k], U2.35(MTMS/GPIO42_35,bidirectional)[ESP32-S3-WROOM-1-N4]
SPICLK: U2.20(GPIO12/TOUCH12/ADC2_CH1/FSPICLK/FSPIIO6/SUBSPICLK_20,bidirectional)[ESP32-S3-WROOM-1-N4]
SPICS: U2.18(GPIO10/TOUCH10/ADC1_CH9/FSPICS0/FSPIIO4/SUBSPICS0_18,bidirectional)[ESP32-S3-WROOM-1-N4]
SPID: U2.19(GPIO11/TOUCH11/ADC2_CH0/FSPID/FSPIIO5/SUBSPID_19,bidirectional)[ESP32-S3-WROOM-1-N4]
SPIQ: U2.21(GPIO13/TOUCH13/ADC2_CH2/FSPIQ/FSPIIO7/SUBSPIQ_21,bidirectional)[ESP32-S3-WROOM-1-N4]
SW: C6.1(-,passive)[100nF, X7R, 25V], C19.2(-,passive)[10uF, 16V], D9.2(A_2,passive)[ST40100C]{DNP}, D16.K(K_K,passive)[ST15100S], J3.1(Pin_1_1,passive)[Conn_L_SW], Q1.3(S_3,passive)[IPA050N10NM5S], Q2.2(D_2,passive)[IPP022N12NM6], Q3.3(S_3,passive)[IPA050N10NM5S], R9.1(-,passive)[10k], R11.1(-,passive)[7.5], R12.2(-,passive)[7.5]{DNP}, U1.9(VSSB_9,power_in)[UCC21330BQDRQ1]
Solar+: C5.1(-,passive)[2.2nF, 200V, X7S]{DNP}, C9.1(-,passive)[1uF, 100V, X7S], C11.1(-,passive)[1000uF, 100V], C12.1(-,passive)[1000uF, 100V], C16.1(-,passive)[1uF, 100V, X7S], C17.1(-,passive)[220nF, 100V, X7S], C18.1(-,passive)[220nF, 100V, X7S], C21.1(-,passive)[10uF, 100V, X7S], C22.1(-,passive)[10uF, 100V, X7S], C27.1(-,passive)[1uF, 100V, X7S], C34.1(-,passive)[1000uF, 100V], F3.2(-,passive)[25A 58V], Q1.2(D_2,passive)[IPA050N10NM5S], Q3.2(D_2,passive)[IPA050N10NM5S], Q8.3(D_3,passive)[GT800N10D3], R18.2(-,passive)[200k], R43.1(-,passive)[200k]
TX: TP2.1(1_1,passive)[TX], U2.37(U0TXD/GPIO43/CLK_OUT1_37,bidirectional)[ESP32-S3-WROOM-1-N4]
T_HV+: F3.1(-,passive)[25A 58V], J10.2(Pin_2_2,passive)[691256610002]
USB_D+: D4.1(K_1,passive)[LESD5D5.0CT1G], P2.A6(D+_A6,bidirectional)[QTGM027], U2.14(GPIO20/U1CTS/ADC2_CH9/CLK_OUT1/USB_D+_14,bidirectional)[ESP32-S3-WROOM-1-N4]
USB_D-: D3.1(K_1,passive)[LESD5D5.0CT1G], P2.A7(D-_A7,bidirectional)[QTGM027], U2.13(GPIO19/U1RTS/ADC2_CH8/CLK_OUT2/USB_D-_13,bidirectional)[ESP32-S3-WROOM-1-N4]
Vusb: D7.2(A_2,passive)[SS310], P2.A4(VBUS_A4,passive)[QTGM027], P2.A9(VBUS_A9,passive)[QTGM027], P2.B4(VBUS_B4,passive)[QTGM027], P2.B9(VBUS_B9,passive)[QTGM027]
unconnected-(D2-DOUT-Pad2): D2.2(DOUT_2,output+no_connect)[WS2812B]
unconnected-(U1-NC-Pad7): U1.7(NC_7,no_connect)[UCC21330BQDRQ1]
unconnected-(U1-NC-Pad12): U1.12(NC_12,no_connect)[UCC21330BQDRQ1]
unconnected-(U1-NC-Pad13): U1.13(NC_13,no_connect)[UCC21330BQDRQ1]
unconnected-(U2-GPIO3{slash}TOUCH3{slash}ADC1_CH2-Pad15): U2.15(GPIO3/TOUCH3/ADC1_CH2_15,bidirectional+no_connect)[ESP32-S3-WROOM-1-N4]
unconnected-(U2-GPIO9{slash}TOUCH9{slash}ADC1_CH8{slash}FSPIHD{slash}SUBSPIHD-Pad17): U2.17(GPIO9/TOUCH9/ADC1_CH8/FSPIHD/SUBSPIHD_17,bidirectional+no_connect)[ESP32-S3-WROOM-1-N4]
unconnected-(U2-GPIO15{slash}U0RTS{slash}ADC2_CH4{slash}XTAL_32K_P-Pad8): U2.8(GPIO15/U0RTS/ADC2_CH4/XTAL_32K_P_8,bidirectional+no_connect)[ESP32-S3-WROOM-1-N4]
unconnected-(U2-GPIO16{slash}U0CTS{slash}ADC2_CH5{slash}XTAL_32K_N-Pad9): U2.9(GPIO16/U0CTS/ADC2_CH5/XTAL_32K_N_9,bidirectional+no_connect)[ESP32-S3-WROOM-1-N4]
unconnected-(U2-GPIO17{slash}U1TXD{slash}ADC2_CH6-Pad10): U2.10(GPIO17/U1TXD/ADC2_CH6_10,bidirectional+no_connect)[ESP32-S3-WROOM-1-N4]
unconnected-(U2-GPIO18{slash}U1RXD{slash}ADC2_CH7{slash}CLK_OUT3-Pad11): U2.11(GPIO18/U1RXD/ADC2_CH7/CLK_OUT3_11,bidirectional+no_connect)[ESP32-S3-WROOM-1-N4]
unconnected-(U2-GPIO38{slash}FSPIWP{slash}SUBSPIWP-Pad31): U2.31(GPIO38/FSPIWP/SUBSPIWP_31,bidirectional+no_connect)[ESP32-S3-WROOM-1-N4]
unconnected-(U2-GPIO45-Pad26): U2.26(GPIO45_26,bidirectional+no_connect)[ESP32-S3-WROOM-1-N4]
unconnected-(U2-MTCK{slash}GPIO39{slash}CLK_OUT3{slash}SUBSPICS1-Pad32): U2.32(MTCK/GPIO39/CLK_OUT3/SUBSPICS1_32,bidirectional+no_connect)[ESP32-S3-WROOM-1-N4]
unconnected-(U8-NC-Pad1): U8.1(NC_1,no_connect)[SN74LVC1G17DBVR]

## Connector ports

J3 [Conn_L_SW]: 1=SW
J4 [MCU head]: 1=LED, 2=GND, 3=SCL, 4=SDA, 5=+3.3V, 6=ALERT, 7=GND, 8=BflowSD, 9=ADC_Vin, 10=INH, 11=ADC_I, 12=SD, 13=NTC, 14=INL
J5 [VE.Direct port (JST-PH 4)]: 1=GND, 2=Net-(D21-A2), 3=Net-(D20-A2), 4=+3.3V
J6 [Conn_L_out]: 1=BflowS
J7 [3.3V PSU]{DNP}: 1=Net-(D13-K), 2=GND, 3=+3.3V
J9 [691256610002]: 1=BT+, 2=GND
J10 [691256610002]: 1=BuckGND, 2=T_HV+
P2 [QTGM027]: A1=GND, A4=Vusb, A5=Net-(P2-CC), A6=USB_D+, A7=USB_D-, A9=Vusb, A12=GND, B1=GND, B4=Vusb, B5=Net-(P2-VCONN), B9=Vusb, B12=GND, S1=GND
