v {xschem version=3.4.6 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
N 500 -460 500 -420 {lab=VDD}
N 100 -460 100 -420 {lab=VSS}
N 200 -940 220 -940 {lab=DVSS}
N 200 -1080 220 -1080 {lab=VDD}
N 200 -1060 220 -1060 {lab=VSS}
N 200 -1000 220 -1000 {lab=IOVDD}
N 200 -980 220 -980 {lab=IOVSS}
N 200 -760 220 -760 {lab=AVSS}
N 200 -900 220 -900 {lab=SCLK}
N 200 -880 220 -880 {lab=SEN}
N 200 -860 220 -860 {lab=SDI}
N 200 -840 220 -840 {lab=SDO}
N 200 -720 220 -720 {lab=VREF}
N 200 -700 220 -700 {lab=IREF}
N 200 -680 220 -680 {lab=BGPVDD}
N 460 -960 480 -960 {lab=DVDD}
N 460 -780 480 -780 {lab=AVDD}
N 460 -620 480 -620 {lab=DVSS}
N 180 -460 180 -420 {lab=IOVSS}
N 280 -460 280 -420 {lab=DVSS}
N 380 -460 380 -420 {lab=AVSS}
N 740 -460 740 -420 {lab=IOVDD}
N 1220 -460 1220 -420 {lab=BGPVDD}
N 460 -840 480 -840 {lab=DVSS}
N -50 -960 -50 -920 {lab=SCLK}
N -50 -820 -50 -780 {lab=SEN}
N -50 -680 -50 -640 {lab=SDI}
N 980 -460 980 -420 {lab=AVDD}
N 1240 -1200 1240 -1160 {lab=DVDD}
N 1240 -1100 1240 -1060 {lab=VSS}
N 1310 -1200 1330 -1200 {lab=DVDD}
N 790 -1200 810 -1200 {lab=VDD}
N 1230 -1200 1240 -1200 {lab=DVDD}
N 1310 -1200 1310 -1160 {lab=DVDD}
N 1240 -1200 1310 -1200 {lab=DVDD}
N 1310 -1100 1310 -1060 {lab=VSS}
N 910 -1020 990 -1020 {lab=#net1}
N 910 -1200 910 -1020 {lab=#net1}
N 870 -1200 910 -1200 {lab=#net1}
N 970 -1180 990 -1180 {lab=DVSS}
N 980 -1120 990 -1120 {lab=VFB}
N 980 -1120 980 -1100 {lab=VFB}
N 980 -1100 990 -1100 {lab=VFB}
N 750 -860 750 -840 {lab=BGPVDD}
N 750 -620 750 -600 {lab=DVSS}
N 680 -780 690 -780 {lab=#net2}
N 680 -780 680 -760 {lab=#net2}
N 680 -760 690 -760 {lab=#net2}
N 810 -780 850 -780 {lab=VBGP}
N 850 -1140 850 -780 {lab=VBGP}
N 850 -1140 990 -1140 {lab=VBGP}
N 810 -720 890 -720 {lab=#net3}
N 890 -1060 990 -1060 {lab=#net4}
N 1000 -680 1020 -680 {lab=IREF}
N 840 -660 900 -660 {lab=VREF}
N 890 -740 890 -720 {lab=#net3}
N 890 -1060 890 -800 {lab=#net4}
N 910 -1200 990 -1200 {lab=#net1}
N 900 -660 900 -620 {lab=VREF}
N 900 -560 900 -520 {lab=VSS}
N 900 -660 920 -660 {lab=VREF}
N 1000 -680 1000 -580 {lab=IREF}
N 1000 -580 1120 -580 {lab=IREF}
N 1120 -600 1120 -580 {lab=IREF}
N 1120 -780 1120 -740 {lab=AVDD}
N 1120 -680 1120 -660 {lab=#net5}
N 840 -560 840 -520 {lab=VSS}
N 840 -660 840 -620 {lab=VREF}
N 1120 -520 1120 -480 {lab=VSS}
C {vsource.sym} 500 -390 0 0 {name=V1 value="pulse(0 1.5 0 100u 100m 100m)" savecurrent=false}
C {gnd.sym} 500 -360 0 0 {name=l1 lab=GND}
C {vsource.sym} 100 -390 0 0 {name=V2 value=0 savecurrent=false}
C {gnd.sym} 100 -360 0 0 {name=l2 lab=GND}
C {lab_pin.sym} 500 -440 0 1 {name=p1 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 100 -440 0 1 {name=p5 sig_type=std_logic lab=VSS}
C {code_shown.sym} 1670 -560 0 0 {name=NGSPICE only_toplevel=false value="
.param temp=27
.save all
.tran 0.1u 2m
.control
  set filetype=ascii
  write tb_top_tran.raw
.endc
"}
C {launcher.sym} 320 -260 0 0 {name=h1
descr=Backannotate-OP
tclcommand="xschem annotate_op"}
C {code_shown.sym} 1670 -720 0 0 {name=MODEL only_toplevel=true value="
.lib cornerMOSlv.lib mos_tt
.lib cornerMOShv.lib mos_tt
.lib cornerHBT.lib hbt_typ
.lib cornerRES.lib res_typ
.lib cornerDIO.lib dio_tt
.lib cornerCAP.lib cap_typ"}
C {sg13g2_pr/sub.sym} 100 -520 2 1 {name=l6 lab=sub!}
C {vsource.sym} 100 -490 0 0 {name=V6 value=0 savecurrent=false}
C {padframe.sym} 340 -860 0 0 {name=x2}
C {iopin.sym} 200 -940 0 1 {name=p10 lab=DVSS}
C {iopin.sym} 200 -1080 0 1 {name=p11 lab=VDD}
C {iopin.sym} 200 -1060 0 1 {name=p12 lab=VSS}
C {iopin.sym} 200 -1000 0 1 {name=p13 lab=IOVDD}
C {iopin.sym} 200 -980 0 1 {name=p14 lab=IOVSS}
C {iopin.sym} 200 -760 0 1 {name=p15 lab=AVSS}
C {iopin.sym} 200 -900 0 1 {name=p16 lab=SCLK}
C {iopin.sym} 200 -880 0 1 {name=p17 lab=SEN}
C {iopin.sym} 200 -860 0 1 {name=p18 lab=SDI}
C {iopin.sym} 200 -840 0 1 {name=p19 lab=SDO}
C {iopin.sym} 200 -720 0 1 {name=p20 lab=VREF}
C {iopin.sym} 200 -700 0 1 {name=p21 lab=IREF}
C {iopin.sym} 200 -680 0 1 {name=p22 lab=BGPVDD}
C {iopin.sym} 480 -960 0 0 {name=p23 lab=DVDD}
C {iopin.sym} 480 -780 0 0 {name=p24 lab=AVDD}
C {lab_pin.sym} 480 -620 0 1 {name=p25 sig_type=std_logic lab=DVSS}
C {noconn.sym} 460 -900 0 1 {name=l7}
C {noconn.sym} 460 -880 0 1 {name=l8}
C {noconn.sym} 460 -860 0 1 {name=l9}
C {noconn.sym} 460 -720 0 1 {name=l11}
C {noconn.sym} 460 -700 0 1 {name=l12}
C {noconn.sym} 460 -680 0 1 {name=l13}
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
C {lab_pin.sym} 480 -840 0 1 {name=p30 sig_type=std_logic lab=DVSS}
C {vsource.sym} -50 -890 0 0 {name=V10 value=0 savecurrent=false}
C {gnd.sym} -50 -860 0 0 {name=l10 lab=GND}
C {lab_pin.sym} -50 -940 0 1 {name=p31 sig_type=std_logic lab=SCLK}
C {vsource.sym} -50 -750 0 0 {name=V11 value=0 savecurrent=false}
C {gnd.sym} -50 -720 0 0 {name=l18 lab=GND}
C {lab_pin.sym} -50 -800 0 1 {name=p32 sig_type=std_logic lab=SEN}
C {vsource.sym} -50 -610 0 0 {name=V12 value=0 savecurrent=false}
C {gnd.sym} -50 -580 0 0 {name=l19 lab=GND}
C {lab_pin.sym} -50 -660 0 1 {name=p33 sig_type=std_logic lab=SDI}
C {gnd.sym} 980 -360 0 0 {name=l5 lab=GND}
C {lab_pin.sym} 980 -440 0 1 {name=p37 sig_type=std_logic lab=AVDD}
C {vsource.sym} 1220 -390 0 0 {name=V8 value="pulse(0 1.2 0 100u 100m 100m)" savecurrent=false}
C {capa.sym} 1240 -1130 0 0 {name=C1
m=1
value=0.5u
footprint=1206
device="ceramic capacitor"}
C {lab_pin.sym} 1240 -1080 0 1 {name=p6 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1330 -1200 0 1 {name=p26 sig_type=std_logic lab=DVDD}
C {lab_pin.sym} 790 -1200 0 0 {name=p27 sig_type=std_logic lab=VDD}
C {vsource.sym} 890 -770 0 0 {name=V9 value=0 savecurrent=false}
C {lab_pin.sym} 850 -1110 0 1 {name=p34 sig_type=std_logic lab=VBGP}
C {res.sym} 1310 -1130 0 0 {name=R1
value=1k
footprint=1206
device=resistor
m=1}
C {lab_pin.sym} 1310 -1080 0 1 {name=p35 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 980 -1110 0 0 {name=p36 sig_type=std_logic lab=VFB}
C {vsource.sym} 840 -1200 3 0 {name=V13 value=0 savecurrent=false}
C {dldo/dldo.sym} 1110 -1120 0 0 {name=x5}
C {lab_pin.sym} 970 -1180 0 0 {name=p38 sig_type=std_logic lab=DVSS}
C {bgp_test.sym} 750 -760 0 0 {name=x6}
C {lab_pin.sym} 750 -610 0 1 {name=p57 sig_type=std_logic lab=DVSS}
C {lab_pin.sym} 750 -850 0 1 {name=p58 sig_type=std_logic lab=BGPVDD}
C {noconn.sym} 810 -740 0 1 {name=l28}
C {lab_pin.sym} 1020 -680 0 1 {name=p59 sig_type=std_logic lab=IREF}
C {lab_pin.sym} 920 -660 0 1 {name=p60 sig_type=std_logic lab=VREF}
C {capa.sym} 900 -590 0 0 {name=C2
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {lab_pin.sym} 900 -540 0 1 {name=p9 sig_type=std_logic lab=VSS}
C {res.sym} 1120 -630 0 0 {name=R2
value=60k
footprint=1206
device=resistor
m=1}
C {lab_pin.sym} 1120 -760 0 1 {name=p28 sig_type=std_logic lab=AVDD}
C {vsource.sym} 740 -390 0 0 {name=V7 value="pulse(0 1.8 1m 100u 100m 100m)" savecurrent=false}
C {vsource.sym} 980 -390 0 0 {name=V14 value=1.2 savecurrent=false}
C {res.sym} 840 -590 0 0 {name=R3
value=1000000
footprint=1206
device=resistor
m=1}
C {lab_pin.sym} 840 -540 0 1 {name=p29 sig_type=std_logic lab=VSS}
C {res.sym} 1120 -550 0 0 {name=R4
value=1000000
footprint=1206
device=resistor
m=1}
C {lab_pin.sym} 1120 -500 0 1 {name=p39 sig_type=std_logic lab=VSS}
