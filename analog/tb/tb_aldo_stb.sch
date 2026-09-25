v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 560 -280 560 -240 {lab=VDD}
N 640 -280 640 -240 {lab=VSS}
N 560 -480 560 -440 {lab=VREF}
N 980 -360 980 -320 {lab=VSS}
N 980 -460 980 -420 {lab=VLDO}
N 740 -460 760 -460 {lab=VREF}
N 560 -380 560 -340 {lab=VSS}
N 900 -460 980 -460 {lab=VLDO}
N 840 -400 840 -380 {lab=#net1}
N 840 -380 940 -380 {lab=#net1}
N 940 -380 940 -340 {lab=#net1}
N 920 -340 940 -340 {lab=#net1}
N 700 -340 720 -340 {lab=#net2}
N 700 -380 700 -340 {lab=#net2}
N 700 -380 820 -380 {lab=#net2}
N 820 -400 820 -380 {lab=#net2}
N 740 -490 760 -490 {lab=VDD}
N 740 -430 760 -430 {lab=VSS}
N 1060 -360 1060 -320 {lab=VSS}
N 980 -460 1060 -460 {lab=VLDO}
N 1060 -460 1060 -420 {lab=VLDO}
N 1060 -460 1080 -460 {lab=VLDO}
C {vsource.sym} 560 -210 0 0 {name=V1 value=1.25 savecurrent=false}
C {gnd.sym} 560 -180 0 0 {name=l1 lab=GND}
C {vsource.sym} 640 -210 0 0 {name=V2 value=0 savecurrent=false}
C {gnd.sym} 640 -180 0 0 {name=l2 lab=GND}
C {lab_pin.sym} 560 -260 0 1 {name=p1 sig_type=std_logic lab=VDD}
C {vsource.sym} 560 -410 0 0 {name=V3 value=0.55 savecurrent=false}
C {lab_pin.sym} 640 -260 0 1 {name=p5 sig_type=std_logic lab=VSS}
C {ngspice_probe.sym} 720 -380 0 0 {name=r5}
C {code_shown.sym} 1120 -550 0 0 {name=NGSPICE only_toplevel=false value="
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
  write tb_aldo_stb_tian.raw db(Ttian) 180*cph(Ttian)/pi
.endc
"}
C {code_shown.sym} 1130 -660 0 0 {name=MODEL only_toplevel=false value="
.lib cornerMOSlv.lib mos_tt
"}
C {launcher.sym} 850 -630 0 0 {name=h1
descr=Backannotate-OP
tclcommand="xschem annotate_op"}
C {res.sym} 980 -390 0 0 {name=R3
value=11k
footprint=1206
device=resistor
m=1}
C {lab_pin.sym} 980 -340 0 1 {name=p9 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 740 -460 0 0 {name=p11 sig_type=std_logic lab=VREF}
C {lab_pin.sym} 740 -490 0 0 {name=p8 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1080 -460 0 1 {name=p12 sig_type=std_logic lab=VLDO}
C {lab_pin.sym} 560 -460 0 1 {name=p2 sig_type=std_logic lab=VREF}
C {lab_pin.sym} 560 -360 0 1 {name=p3 sig_type=std_logic lab=VSS}
C {loopgainprobe.sym} 820 -340 0 0 {name=X999}
C {lab_pin.sym} 740 -430 0 0 {name=p4 sig_type=std_logic lab=VSS}
C {core/aldo_01.sym} 820 -460 0 0 {name=x1}
C {lab_pin.sym} 1060 -340 0 1 {name=p6 sig_type=std_logic lab=VSS}
C {capa.sym} 1060 -390 0 0 {name=C1
m=1
value=10p
footprint=1206
device="ceramic capacitor"}
