v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 560 -280 560 -240 {lab=VDD}
N 640 -280 640 -240 {lab=VSS}
N 560 -480 560 -440 {lab=VIN}
N 760 -480 780 -480 {lab=VIN}
N 560 -380 560 -340 {lab=VSS}
N 980 -460 1000 -460 {lab=VOUT}
N 960 -300 980 -300 {lab=VOUT}
N 740 -300 760 -300 {lab=#net1}
N 840 -420 840 -380 {lab=VSS}
N 840 -540 840 -500 {lab=VDD}
N 980 -460 980 -300 {lab=VOUT}
N 900 -460 980 -460 {lab=VOUT}
N 740 -440 780 -440 {lab=#net1}
N 740 -440 740 -300 {lab=#net1}
C {vsource.sym} 560 -210 0 0 {name=V1 value=1.25 savecurrent=false}
C {gnd.sym} 560 -180 0 0 {name=l1 lab=GND}
C {vsource.sym} 640 -210 0 0 {name=V2 value=0 savecurrent=false}
C {gnd.sym} 640 -180 0 0 {name=l2 lab=GND}
C {lab_pin.sym} 560 -260 0 1 {name=p1 sig_type=std_logic lab=VDD}
C {vsource.sym} 560 -410 0 0 {name=V3 value=0.55 savecurrent=false}
C {lab_pin.sym} 640 -260 0 1 {name=p5 sig_type=std_logic lab=VSS}
C {ngspice_probe.sym} 740 -340 0 0 {name=r5}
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
  write tb_opamp_2stage_01_stb_tian.raw db(Ttian) 180*cph(Ttian)/pi
.endc
"}
C {code_shown.sym} 1130 -660 0 0 {name=MODEL only_toplevel=false value="
.lib cornerMOSlv.lib mos_tt
"}
C {launcher.sym} 850 -630 0 0 {name=h1
descr=Backannotate-OP
tclcommand="xschem annotate_op"}
C {lab_pin.sym} 760 -480 0 0 {name=p11 sig_type=std_logic lab=VIN}
C {lab_pin.sym} 1000 -460 0 1 {name=p12 sig_type=std_logic lab=VOUT}
C {lab_pin.sym} 560 -460 0 1 {name=p2 sig_type=std_logic lab=VIN}
C {lab_pin.sym} 560 -360 0 1 {name=p3 sig_type=std_logic lab=VSS}
C {loopgainprobe.sym} 860 -300 0 0 {name=X999}
C {core/opamp_2stage_01.sym} 840 -460 0 0 {name=x1}
C {lab_pin.sym} 840 -400 0 1 {name=p6 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 840 -520 0 1 {name=p7 sig_type=std_logic lab=VDD}
