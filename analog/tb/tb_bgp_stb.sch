v {xschem version=3.4.6 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
N 140 -460 140 -420 {lab=VDD}
N 220 -460 220 -420 {lab=VSS}
N 780 -460 780 -420 {lab=VBGP}
N 780 -360 780 -320 {lab=VSS}
N 440 -360 440 -320 {lab=VSS}
N 440 -560 440 -520 {lab=VDD}
N 500 -460 780 -460 {lab=VBGP}
N 580 -340 580 -300 {lab=VSS}
N 500 -400 580 -400 {lab=#net1}
N 680 -340 680 -300 {lab=VSS}
N 500 -420 680 -420 {lab=#net2}
N 680 -420 680 -400 {lab=#net2}
N 520 -640 540 -640 {lab=#net3}
N 300 -640 320 -640 {lab=#net4}
N 540 -640 540 -600 {lab=#net3}
N 360 -600 540 -600 {lab=#net3}
N 360 -600 360 -460 {lab=#net3}
N 360 -460 380 -460 {lab=#net3}
N 340 -440 380 -440 {lab=#net4}
N 340 -600 340 -440 {lab=#net4}
N 300 -600 340 -600 {lab=#net4}
N 300 -640 300 -600 {lab=#net4}
C {capa.sym} 780 -390 0 0 {name=C1
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {vsource.sym} 140 -390 0 0 {name=V1 value=1.2 savecurrent=false}
C {gnd.sym} 140 -360 0 0 {name=l1 lab=GND}
C {vsource.sym} 220 -390 0 0 {name=V2 value=0 savecurrent=false}
C {gnd.sym} 220 -360 0 0 {name=l2 lab=GND}
C {lab_pin.sym} 140 -440 0 1 {name=p1 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 220 -440 0 1 {name=p5 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 780 -340 0 1 {name=p6 sig_type=std_logic lab=VSS}
C {launcher.sym} 320 -260 0 0 {name=h1
descr=Backannotate-OP
tclcommand="xschem annotate_op"}
C {bgp.sym} 440 -440 0 0 {name=x1}
C {code_shown.sym} 610 -650 0 0 {name=MODEL only_toplevel=true value="
.lib cornerMOSlv.lib mos_tt
.lib cornerMOShv.lib mos_tt
.lib cornerHBT.lib hbt_typ
.lib cornerRES.lib res_typ
.lib cornerDIO.lib dio_tt"}
C {sg13g2_pr/sub.sym} 220 -520 2 1 {name=l6 lab=sub!}
C {vsource.sym} 220 -490 0 0 {name=V6 value=0 savecurrent=false}
C {lab_pin.sym} 440 -340 0 1 {name=p7 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 440 -540 0 1 {name=p8 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 780 -460 0 1 {name=p2 sig_type=std_logic lab=VBGP}
C {vsource.sym} 580 -370 0 0 {name=V3 value=0.6 savecurrent=false}
C {lab_pin.sym} 580 -320 0 1 {name=p3 sig_type=std_logic lab=VSS}
C {vsource.sym} 680 -370 0 0 {name=V4 value=0.6 savecurrent=false}
C {lab_pin.sym} 680 -320 0 1 {name=p4 sig_type=std_logic lab=VSS}
C {ngspice_probe.sym} 310 -600 0 0 {name=r5}
C {loopgainprobe.sym} 420 -640 0 0 {name=X999}
C {code_shown.sym} 920 -650 0 0 {name=NGSPICE only_toplevel=false value="
.param temp=27
.options savecurrents
.ac dec 80 1 10g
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
  write tb_bgp_stb_1.raw db(Ttian) 180*cph(Ttian)/pi

  set appendwrite
  op
  set filetype=ascii
  write tb_bgp_stb.raw
.endc
"}
