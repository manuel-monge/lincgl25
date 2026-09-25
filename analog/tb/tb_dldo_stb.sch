v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 460 -700 460 -660 {lab=VDD}
N 540 -700 540 -660 {lab=VSS}
N 620 -700 620 -660 {lab=VREF}
N 1040 -580 1040 -540 {lab=VSS}
N 800 -680 820 -680 {lab=VREF}
N 620 -600 620 -560 {lab=VSS}
N 1040 -680 1120 -680 {lab=VLDO}
N 900 -620 900 -600 {lab=#net1}
N 900 -600 1000 -600 {lab=#net1}
N 1000 -600 1000 -560 {lab=#net1}
N 980 -560 1000 -560 {lab=#net1}
N 760 -560 780 -560 {lab=#net2}
N 760 -600 760 -560 {lab=#net2}
N 760 -600 880 -600 {lab=#net2}
N 880 -620 880 -600 {lab=#net2}
N 800 -710 820 -710 {lab=VDD}
N 800 -650 820 -650 {lab=VSS}
N 1120 -580 1120 -540 {lab=VSS}
N 1120 -680 1120 -640 {lab=VLDO}
N 1120 -680 1140 -680 {lab=VLDO}
N 1040 -680 1040 -640 {lab=VLDO}
N 960 -680 1040 -680 {lab=VLDO}
C {vsource.sym} 460 -630 0 0 {name=V1 value=1.25 savecurrent=false}
C {gnd.sym} 460 -600 0 0 {name=l1 lab=GND}
C {vsource.sym} 540 -630 0 0 {name=V2 value=0 savecurrent=false}
C {gnd.sym} 540 -600 0 0 {name=l2 lab=GND}
C {lab_pin.sym} 460 -680 0 1 {name=p1 sig_type=std_logic lab=VDD}
C {vsource.sym} 620 -630 0 0 {name=V3 value=0.55 savecurrent=false}
C {lab_pin.sym} 540 -680 0 1 {name=p5 sig_type=std_logic lab=VSS}
C {ngspice_probe.sym} 780 -600 0 0 {name=r5}
C {code_shown.sym} 410 -460 0 0 {name=NGSPICE only_toplevel=false value="
.param temp=27
.options savecurrents
.ac dec 80 1 1g
.save all v(X999.x) i(v.X999.Vi)

.control
  run
  alter i.X999.Ii acmag=1
  alter v.X999.Vi acmag=0
  run

  let A=ac2.i(v.X999.Vi)
  let B=ac1.i(v.X999.Vi)
  let C=ac2.v(X999.x)
  let D=ac1.v(X999.x)
  let Ttian=(2*(B*C-A*D)+D+A)/(2*(B*C-A*D)+A+D-1)

  set filetype=ascii
  write tb_dldo_stb_tian.raw db(Ttian) 180*cph(Ttian)/pi
.endc
"}
C {code_shown.sym} 970 -370 0 0 {name=MODEL only_toplevel=false value="
.lib cornerMOSlv.lib mos_tt
.lib cornerMOShv.lib mos_tt
"}
C {launcher.sym} 1040 -250 0 0 {name=h1
descr=Backannotate-OP
tclcommand="xschem annotate_op"}
C {res.sym} 1040 -610 0 0 {name=R3
value=0.55k
footprint=1206
device=resistor
m=1}
C {lab_pin.sym} 1040 -560 0 1 {name=p9 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 800 -680 0 0 {name=p11 sig_type=std_logic lab=VREF}
C {lab_pin.sym} 800 -710 0 0 {name=p8 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1140 -680 0 1 {name=p12 sig_type=std_logic lab=VLDO}
C {lab_pin.sym} 620 -680 0 1 {name=p2 sig_type=std_logic lab=VREF}
C {lab_pin.sym} 620 -580 0 1 {name=p3 sig_type=std_logic lab=VSS}
C {loopgainprobe.sym} 880 -560 0 0 {name=X999}
C {lab_pin.sym} 800 -650 0 0 {name=p4 sig_type=std_logic lab=VSS}
C {dldo_01.sym} 880 -680 0 0 {name=x1}
C {lab_pin.sym} 1120 -560 0 1 {name=p6 sig_type=std_logic lab=VSS}
C {capa.sym} 1120 -610 0 0 {name=C1
m=1
value=10p
footprint=1206
device="ceramic capacitor"}
