v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 220 -240 220 -200 {lab=VDD}
N 220 -240 700 -240 {lab=VDD}
N 540 -40 700 -40 {lab=VSS}
N 220 -120 220 -40 {lab=VSS}
N 140 -180 160 -180 {lab=#net1}
N 140 -180 140 -60 {lab=#net1}
N 160 -140 160 -70 {lab=#net2}
N 160 -70 610 -70 {lab=#net2}
N 610 -120 640 -120 {lab=#net2}
N 620 -100 640 -100 {lab=#net1}
N 140 -60 620 -60 {lab=#net1}
N 760 -160 780 -160 {lab=VBGP}
N 200 -240 220 -240 {lab=VDD}
N 200 -40 220 -40 {lab=VSS}
N 700 -240 700 -220 {lab=VDD}
N 700 -60 700 -40 {lab=VSS}
N 610 -120 610 -70 {lab=#net2}
N 620 -100 620 -60 {lab=#net1}
N 440 -160 640 -160 {lab=fbb}
N 280 -160 320 -160 {lab=fba}
N 760 -120 780 -120 {lab=IREFSRC}
N 760 -100 780 -100 {lab=ISNK1UA}
N 540 -100 540 -40 {lab=VSS}
N 220 -40 540 -40 {lab=VSS}
C {bgpcore_02.sym} 700 -140 0 0 {name=x1}
C {bgpopamp_02.sym} 220 -160 0 0 {name=x2}
C {iopin.sym} 200 -240 0 1 {name=p11 lab=VDD}
C {iopin.sym} 200 -40 0 1 {name=p3 lab=VSS}
C {iopin.sym} 780 -160 0 0 {name=p1 lab=VBGP}
C {iopin.sym} 320 -160 0 0 {name=p2 lab=fba}
C {iopin.sym} 440 -160 0 1 {name=p4 lab=fbb}
C {iopin.sym} 780 -120 0 0 {name=p5 lab=IREFSRC}
C {iopin.sym} 780 -100 0 0 {name=p6 lab=IREFSNK}
C {sg13g2_pr/cap_cmim.sym} 540 -130 0 0 {name=C1
model=cap_cmim
w=50e-6
l=70e-6
m=4
spiceprefix=X}
