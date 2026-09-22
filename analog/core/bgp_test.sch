v {xschem version=3.4.6 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
N 220 -240 220 -200 {lab=VDD}
N 220 -240 700 -240 {lab=VDD}
N 220 -120 220 -40 {lab=VSS}
N 140 -180 160 -180 {lab=#net1}
N 140 -180 140 -60 {lab=#net1}
N 160 -140 160 -70 {lab=#net2}
N 160 -70 610 -70 {lab=#net2}
N 610 -120 640 -120 {lab=#net2}
N 620 -100 640 -100 {lab=#net1}
N 140 -60 620 -60 {lab=#net1}
N 770 -160 780 -160 {lab=VBGP}
N 200 -240 220 -240 {lab=VDD}
N 200 -40 220 -40 {lab=VSS}
N 700 -240 700 -220 {lab=VDD}
N 610 -120 610 -70 {lab=#net2}
N 620 -100 620 -60 {lab=#net1}
N 440 -160 640 -160 {lab=fbb}
N 280 -160 320 -160 {lab=fba}
N 760 -120 780 -120 {lab=ISRC1UA}
N 760 -100 780 -100 {lab=ISNK1UA}
N 540 -100 540 -40 {lab=VSS}
N 220 -40 540 -40 {lab=VSS}
N 540 -40 540 -20 {lab=VSS}
N 540 -20 980 -20 {lab=VSS}
N 760 -60 780 -60 {lab=IREFOUT}
N 700 -240 980 -240 {lab=VDD}
N 980 -240 980 -220 {lab=VDD}
N 980 -140 980 -20 {lab=VSS}
N 770 -200 770 -160 {lab=VBGP}
N 760 -160 770 -160 {lab=VBGP}
N 770 -200 920 -200 {lab=VBGP}
N 920 -160 920 -130 {lab=VBGP}
N 920 -130 1040 -130 {lab=VBGP}
N 1040 -180 1040 -130 {lab=VBGP}
N 1040 -180 1080 -180 {lab=VBGP}
C {bgpcore_test.sym} 700 -140 0 0 {name=x1}
C {bgpopamp.sym} 220 -160 0 0 {name=x2}
C {iopin.sym} 200 -240 0 1 {name=p11 lab=VDD}
C {iopin.sym} 200 -40 0 1 {name=p3 lab=VSS}
C {iopin.sym} 780 -160 0 0 {name=p1 lab=VBGP}
C {iopin.sym} 320 -160 0 0 {name=p2 lab=fba}
C {iopin.sym} 440 -160 0 1 {name=p4 lab=fbb}
C {iopin.sym} 780 -120 0 0 {name=p5 lab=ISRC1UA}
C {iopin.sym} 780 -100 0 0 {name=p6 lab=ISNK1UA}
C {sg13g2_pr/cap_cmim.sym} 540 -130 0 0 {name=C1
model=cap_cmim
w=50e-6
l=70e-6
m=4
spiceprefix=X}
C {iopin.sym} 780 -60 0 0 {name=p7 lab=IREFOUT}
C {bgpopamp.sym} 980 -180 0 0 {name=x3}
C {iopin.sym} 1080 -180 0 0 {name=p8 lab=VBGPOUT}
