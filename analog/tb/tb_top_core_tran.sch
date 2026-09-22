v {xschem version=3.4.6 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
N 500 -460 500 -420 {lab=VDD}
N 100 -460 100 -420 {lab=VSS}
N 950 -1200 950 -1160 {lab=DVDD}
N 950 -1100 950 -1060 {lab=VSS}
N 1020 -1200 1040 -1200 {lab=DVDD}
N 500 -1200 520 -1200 {lab=VDD}
N 940 -1200 950 -1200 {lab=DVDD}
N 180 -460 180 -420 {lab=IOVSS}
N 280 -460 280 -420 {lab=DVSS}
N 380 -460 380 -420 {lab=AVSS}
N 740 -460 740 -420 {lab=IOVDD}
N 1220 -460 1220 -420 {lab=BGPVDD}
N 1020 -1200 1020 -1160 {lab=DVDD}
N 950 -1200 1020 -1200 {lab=DVDD}
N 1020 -1100 1020 -1060 {lab=VSS}
N 620 -1020 700 -1020 {lab=#net1}
N 620 -1200 620 -1020 {lab=#net1}
N 580 -1200 620 -1200 {lab=#net1}
N 1000 -460 1000 -420 {lab=AVDD}
N 230 -1060 250 -1060 {lab=DVSS}
N 680 -1180 700 -1180 {lab=DVSS}
N 230 -1200 250 -1200 {lab=VDD}
N 230 -1180 250 -1180 {lab=VSS}
N 230 -1120 250 -1120 {lab=IOVDD}
N 230 -1100 250 -1100 {lab=IOVSS}
N 230 -880 250 -880 {lab=AVSS}
N 230 -840 250 -840 {lab=VREF}
N 230 -820 250 -820 {lab=IREF}
N 230 -800 250 -800 {lab=BGPVDD}
N 280 -1080 300 -1080 {lab=DVDD}
N 280 -900 300 -900 {lab=AVDD}
N 690 -1120 700 -1120 {lab=VFB}
N 690 -1120 690 -1100 {lab=VFB}
N 690 -1100 700 -1100 {lab=VFB}
N 460 -860 460 -840 {lab=BGPVDD}
N 460 -620 460 -600 {lab=DVSS}
N 390 -780 400 -780 {lab=#net2}
N 390 -780 390 -760 {lab=#net2}
N 390 -760 400 -760 {lab=#net2}
N 520 -780 560 -780 {lab=VBGP}
N 560 -1140 560 -780 {lab=VBGP}
N 560 -1140 700 -1140 {lab=VBGP}
N 520 -720 600 -720 {lab=#net3}
N 600 -1060 700 -1060 {lab=#net4}
N 710 -680 730 -680 {lab=IREF}
N 520 -660 610 -660 {lab=VREF}
N 600 -740 600 -720 {lab=#net3}
N 600 -1060 600 -800 {lab=#net4}
N 620 -1200 700 -1200 {lab=#net1}
N 610 -660 610 -620 {lab=VREF}
N 610 -560 610 -520 {lab=VSS}
N 610 -660 630 -660 {lab=VREF}
N 710 -680 710 -580 {lab=IREF}
N 520 -680 710 -680 {lab=IREF}
N 710 -580 830 -580 {lab=IREF}
N 830 -600 830 -580 {lab=IREF}
N 830 -780 830 -740 {lab=AVDD}
N 830 -680 830 -660 {lab=#net5}
C {capa.sym} 950 -1130 0 0 {name=C1
m=1
value=0.5u
footprint=1206
device="ceramic capacitor"}
C {gnd.sym} 500 -360 0 0 {name=l1 lab=GND}
C {vsource.sym} 100 -390 0 0 {name=V2 value=0 savecurrent=false}
C {gnd.sym} 100 -360 0 0 {name=l2 lab=GND}
C {lab_pin.sym} 500 -440 0 1 {name=p1 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 100 -440 0 1 {name=p5 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 950 -1080 0 1 {name=p6 sig_type=std_logic lab=VSS}
C {code_shown.sym} 1480 -490 0 0 {name=NGSPICE only_toplevel=false value="
.param temp=27
.save all
.tran 0.1u 1m
.control
  set filetype=ascii
  write tb_top_core_tran.raw
.endc
"}
C {launcher.sym} 320 -260 0 0 {name=h1
descr=Backannotate-OP
tclcommand="xschem annotate_op"}
C {code_shown.sym} 1480 -650 0 0 {name=MODEL only_toplevel=true value="
.lib cornerMOSlv.lib mos_tt
.lib cornerMOShv.lib mos_tt
.lib cornerHBT.lib hbt_typ
.lib cornerRES.lib res_typ
.lib cornerDIO.lib dio_tt
.lib cornerCAP.lib cap_typ"}
C {sg13g2_pr/sub.sym} 100 -520 2 1 {name=l6 lab=sub!}
C {vsource.sym} 100 -490 0 0 {name=V6 value=0 savecurrent=false}
C {lab_pin.sym} 1040 -1200 0 1 {name=p26 sig_type=std_logic lab=DVDD}
C {lab_pin.sym} 500 -1200 0 0 {name=p27 sig_type=std_logic lab=VDD}
C {vsource.sym} 180 -390 0 0 {name=V3 value=0 savecurrent=false}
C {gnd.sym} 180 -360 0 0 {name=l4 lab=GND}
C {lab_pin.sym} 180 -440 0 1 {name=p2 sig_type=std_logic lab=IOVSS}
C {vsource.sym} 280 -390 0 0 {name=V4 value=0 savecurrent=false}
C {gnd.sym} 280 -360 0 0 {name=l14 lab=GND}
C {lab_pin.sym} 280 -440 0 1 {name=p3 sig_type=std_logic lab=DVSS}
C {vsource.sym} 380 -390 0 0 {name=V5 value=0 savecurrent=false}
C {gnd.sym} 380 -360 0 0 {name=l15 lab=GND}
C {lab_pin.sym} 380 -440 0 1 {name=p4 sig_type=std_logic lab=AVSS}
C {gnd.sym} 740 -360 0 0 {name=l16 lab=GND}
C {lab_pin.sym} 740 -440 0 1 {name=p7 sig_type=std_logic lab=IOVDD}
C {gnd.sym} 1220 -360 0 0 {name=l17 lab=GND}
C {lab_pin.sym} 1220 -440 0 1 {name=p8 sig_type=std_logic lab=BGPVDD}
C {vsource.sym} 600 -770 0 0 {name=V9 value=0 savecurrent=false}
C {lab_pin.sym} 560 -1110 0 1 {name=p34 sig_type=std_logic lab=VBGP}
C {res.sym} 1020 -1130 0 0 {name=R1
value=1k
footprint=1206
device=resistor
m=1}
C {lab_pin.sym} 1020 -1080 0 1 {name=p35 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 690 -1110 0 0 {name=p36 sig_type=std_logic lab=VFB}
C {vsource.sym} 550 -1200 3 0 {name=V13 value=0 savecurrent=false}
C {gnd.sym} 1000 -360 0 0 {name=l5 lab=GND}
C {lab_pin.sym} 1000 -440 0 1 {name=p37 sig_type=std_logic lab=AVDD}
C {vsource.sym} 1220 -390 0 0 {name=V8 value="pulse(0 1.2 0 100u 100m 100m)" savecurrent=false}
C {dldo/dldo.sym} 820 -1120 0 0 {name=x5}
C {lab_pin.sym} 680 -1180 0 0 {name=p38 sig_type=std_logic lab=DVSS}
C {iopin.sym} 230 -1060 0 1 {name=p39 lab=DVSS}
C {iopin.sym} 230 -1200 0 1 {name=p40 lab=VDD}
C {iopin.sym} 230 -1180 0 1 {name=p41 lab=VSS}
C {iopin.sym} 230 -1120 0 1 {name=p42 lab=IOVDD}
C {iopin.sym} 230 -1100 0 1 {name=p43 lab=IOVSS}
C {iopin.sym} 230 -880 0 1 {name=p44 lab=AVSS}
C {iopin.sym} 230 -840 0 1 {name=p49 lab=VREF}
C {iopin.sym} 230 -820 0 1 {name=p50 lab=IREF}
C {iopin.sym} 230 -800 0 1 {name=p51 lab=BGPVDD}
C {iopin.sym} 300 -1080 0 0 {name=p52 lab=DVDD}
C {iopin.sym} 300 -900 0 0 {name=p53 lab=AVDD}
C {bgp_test.sym} 460 -760 0 0 {name=x6}
C {lab_pin.sym} 460 -610 0 1 {name=p57 sig_type=std_logic lab=DVSS}
C {lab_pin.sym} 460 -850 0 1 {name=p58 sig_type=std_logic lab=BGPVDD}
C {noconn.sym} 520 -740 0 1 {name=l28}
C {lab_pin.sym} 730 -680 0 1 {name=p59 sig_type=std_logic lab=IREF}
C {lab_pin.sym} 630 -660 0 1 {name=p60 sig_type=std_logic lab=VREF}
C {vsource.sym} 1000 -390 0 0 {name=V10 value="pulse(0 1.2 0 100u 100m 100m)" savecurrent=false}
C {vsource.sym} 740 -390 0 0 {name=V7 value="pulse(0 1.8 0 100u 100m 100m)" savecurrent=false}
C {vsource.sym} 500 -390 0 0 {name=V1 value="pulse(0 1.5 0 100u 100m 100m)" savecurrent=false}
C {capa.sym} 610 -590 0 0 {name=C2
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {lab_pin.sym} 610 -540 0 1 {name=p9 sig_type=std_logic lab=VSS}
C {res.sym} 830 -630 0 0 {name=R2
value=60k
footprint=1206
device=resistor
m=1}
C {vsource.sym} 830 -710 0 0 {name=V11 value=0 savecurrent=false}
C {lab_pin.sym} 830 -760 0 1 {name=p10 sig_type=std_logic lab=AVDD}
