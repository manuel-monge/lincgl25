v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -60 -10 -60 30 {lab=VSS}
N -60 -130 -60 -90 {lab=VDD}
N 220 40 220 60 {lab=VLDO}
N 220 0 360 0 {lab=VLDO}
N 220 -20 220 0 {lab=VLDO}
N 220 220 220 260 {lab=VSS}
N -140 -30 -120 -30 {lab=VREF}
N -220 -70 -120 -70 {lab=VB}
N 220 -130 220 -50 {lab=VDD}
N -60 -130 220 -130 {lab=VDD}
N 220 140 220 160 {lab=VA}
N 60 140 220 140 {lab=VA}
N 220 120 220 140 {lab=VA}
N -220 140 -60 140 {lab=VB}
N 20 -50 180 -50 {lab=VG}
N -220 -70 -220 140 {lab=VB}
N 180 40 220 40 {lab=VLDO}
N 220 0 220 40 {lab=VLDO}
N 20 -50 20 40 {lab=VG}
N 0 -50 20 -50 {lab=VG}
N 20 40 40 40 {lab=VG}
N 100 40 120 40 {lab=#net1}
C {iopin.sym} -140 -30 0 1 {name=p2 lab=VREF}
C {iopin.sym} 360 0 0 0 {name=p4 lab=VLDO}
C {iopin.sym} 220 -130 0 0 {name=p1 lab=VDD}
C {iopin.sym} -60 140 0 0 {name=p3 lab=VB}
C {iopin.sym} 220 260 0 0 {name=p5 lab=VSS}
C {iopin.sym} 60 140 0 1 {name=p8 lab=VA}
C {lab_pin.sym} 40 -50 3 1 {name=p9 sig_type=std_logic lab=VG}
C {lab_pin.sym} -60 10 0 1 {name=p7 sig_type=std_logic lab=VSS}
C {res.sym} 220 90 0 0 {name=R1
value=500.0k
footprint=1206
device=resistor
m=1}
C {res.sym} 220 190 0 0 {name=R2
value=500.0k
footprint=1206
device=resistor
m=1}
C {sg13g2_pr/sg13_lv_pmos.sym} 200 -50 0 0 {name=M1
l=0.25u
w=100.94u
ng=11
m=1
model=sg13_lv_pmos
spiceprefix=X
}
C {core/opamp_2stage_01.sym} -60 -50 0 0 {name=x1}
C {capa.sym} 70 40 3 0 {name=C1
m=1
value=20p
footprint=1206
device="ceramic capacitor"}
C {res.sym} 150 40 3 0 {name=R3
value=100k
footprint=1206
device=resistor
m=1}
