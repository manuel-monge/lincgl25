v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 440 -170 440 -40 {lab=VSS}
N 120 -480 120 -200 {lab=#net1}
N 440 -210 440 -200 {lab=#net2}
N 120 -600 440 -600 {lab=VDD}
N 440 -600 440 -530 {lab=VDD}
N 120 -600 120 -530 {lab=VDD}
N 120 -60 120 -40 {lab=VSS}
N 60 -170 120 -170 {lab=VSS}
N 60 -170 60 -40 {lab=VSS}
N 60 -40 120 -40 {lab=VSS}
N 120 -140 120 -120 {lab=#net3}
N 380 -170 400 -170 {lab=#net2}
N 380 -220 380 -170 {lab=#net2}
N 380 -220 440 -220 {lab=#net2}
N 440 -500 440 -220 {lab=#net2}
N 120 -480 180 -480 {lab=#net1}
N 120 -500 120 -480 {lab=#net1}
N 180 -530 180 -480 {lab=#net1}
N 160 -530 180 -530 {lab=#net1}
N 600 -40 820 -40 {lab=VSS}
N 280 -530 400 -530 {lab=#net1}
N 280 -170 380 -170 {lab=#net2}
N 120 -40 440 -40 {lab=VSS}
N 550 -600 720 -600 {lab=VDD}
N 960 -340 980 -340 {lab=VIM}
N 720 -310 720 -280 {lab=#net7}
N 920 -310 920 -280 {lab=#net7}
N 820 -280 920 -280 {lab=#net7}
N 920 -600 920 -550 {lab=VDD}
N 720 -600 720 -550 {lab=VDD}
N 720 -600 920 -600 {lab=VDD}
N 780 -550 880 -550 {lab=#net8}
N 720 -500 780 -500 {lab=#net8}
N 720 -520 720 -500 {lab=#net8}
N 780 -550 780 -500 {lab=#net8}
N 760 -550 780 -550 {lab=#net8}
N 920 -440 920 -370 {lab=VO}
N 820 -280 820 -200 {lab=#net7}
N 720 -280 820 -280 {lab=#net7}
N 820 -170 820 -40 {lab=VSS}
N 760 -170 780 -170 {lab=#net2}
N 920 -520 920 -440 {lab=VO}
N 920 -440 980 -440 {lab=VO}
N 60 -600 120 -600 {lab=VDD}
N 440 -210 760 -210 {lab=#net2}
N 440 -220 440 -210 {lab=#net2}
N 760 -210 760 -170 {lab=#net2}
N 600 -80 600 -40 {lab=VSS}
N 440 -40 600 -40 {lab=VSS}
N 660 -120 660 -80 {lab=VSS}
N 630 -80 660 -80 {lab=VSS}
N 630 -120 630 -80 {lab=VSS}
N 600 -80 630 -80 {lab=VSS}
N 550 -480 580 -480 {lab=VDD}
N 550 -560 550 -480 {lab=VDD}
N 440 -600 550 -600 {lab=VDD}
N 580 -560 580 -520 {lab=VDD}
N 550 -560 580 -560 {lab=VDD}
N 550 -600 550 -560 {lab=VDD}
N 610 -560 610 -520 {lab=VDD}
N 580 -560 610 -560 {lab=VDD}
N 600 -160 630 -160 {lab=VSS}
N 600 -160 600 -80 {lab=VSS}
N 920 -280 920 -120 {lab=#net7}
N 950 -80 980 -80 {lab=VSS}
N 950 -120 980 -120 {lab=VSS}
N 980 -120 980 -80 {lab=VSS}
N 980 -80 980 -40 {lab=VSS}
N 820 -40 980 -40 {lab=VSS}
N 720 -500 720 -370 {lab=#net8}
N 720 -340 920 -340 {lab=VSS}
N 660 -340 680 -340 {lab=VIP}
N 240 -410 240 -360 {lab=#net8}
N 240 -360 280 -360 {lab=#net8}
N 280 -380 280 -360 {lab=#net8}
N 240 -310 240 -260 {lab=#net2}
N 240 -260 280 -260 {lab=#net2}
N 280 -280 280 -260 {lab=#net2}
N 280 -360 280 -310 {lab=#net8}
N 280 -530 280 -410 {lab=#net3}
N 280 -260 280 -170 {lab=#net2}
N 180 -530 280 -530 {lab=#net1}
N 160 -170 280 -170 {lab=#net2}
C {sg13g2_pr/sg13_lv_nmos.sym} 420 -170 0 0 {name=M4
l=10u
w=0.8u
ng=1
m=1
model=sg13_lv_nmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_nmos.sym} 140 -170 0 1 {name=M5
l=10u
w=0.8u
ng=1
m=2
model=sg13_lv_nmos
spiceprefix=X
}
C {sg13g2_pr/rhigh.sym} 120 -90 0 0 {name=R14
w=0.5e-6
l=600e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
value="expr_eng(  ( 1.6e-4 / @w + 1360.0 * ( (@b + 1)* @l + ( 1.081*( @w - 0.04e-6 ) + 0.18e-6 )*@b ) / ( @w - 0.04e-6 ) ) / @m  )"
lvs_format="R@name @pinlist 1000 \\$SUB=@body \\$[@model\\\\] w=@w l=@l b=@b m=@m"
}
C {sg13g2_pr/sg13_lv_pmos.sym} 420 -530 0 0 {name=M7
l=4u
w=4u
ng=1
m=1
model=sg13_lv_pmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_pmos.sym} 140 -530 0 1 {name=M8
l=4u
w=4u
ng=1
m=1
model=sg13_lv_pmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_nmos.sym} 700 -340 0 0 {name=M1
l=0.5u
w=10u
ng=2
m=1
model=sg13_lv_nmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_nmos.sym} 940 -340 0 1 {name=M2
l=0.5u
w=10u
ng=2
m=1
model=sg13_lv_nmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_pmos.sym} 740 -550 0 1 {name=M3
l=4u
w=4u
ng=1
m=2
model=sg13_lv_pmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_pmos.sym} 900 -550 0 0 {name=M12
l=4u
w=4u
ng=1
m=2
model=sg13_lv_pmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_nmos.sym} 800 -170 0 0 {name=M13
l=10u
w=0.8u
ng=1
m=4
model=sg13_lv_nmos
spiceprefix=X
}
C {iopin.sym} 980 -340 0 0 {name=p8 lab=VIM}
C {iopin.sym} 660 -340 0 1 {name=p9 lab=VIP}
C {iopin.sym} 60 -40 0 1 {name=p3 lab=VSS}
C {iopin.sym} 60 -600 0 1 {name=p11 lab=VDD}
C {iopin.sym} 980 -440 0 0 {name=p12 lab=VO}
C {lab_pin.sym} 820 -340 3 1 {name=p14 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_lv_nmos.sym} 630 -140 1 0 {name=M14
l=2u
w=4u
ng=1
m=2
model=sg13_lv_nmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_pmos.sym} 580 -500 3 0 {name=M15
l=2u
w=4u
ng=1
m=2
model=sg13_lv_pmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_nmos.sym} 950 -100 3 0 {name=M16
l=0.5u
w=10u
ng=2
m=1
model=sg13_lv_nmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_pmos.sym} 260 -410 0 0 {name=M6
l=4u
w=4u
ng=1
m=1
model=sg13_lv_pmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_pmos.sym} 260 -310 0 0 {name=M9
l=4u
w=4u
ng=1
m=1
model=sg13_lv_pmos
spiceprefix=X
}
