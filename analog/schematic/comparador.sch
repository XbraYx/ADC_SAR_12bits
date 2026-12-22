v {xschem version=3.1.0 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N 1320 -530 1320 -490 {
lab=Vout1}
N 1480 -530 1480 -490 {
lab=Vout2}
N 1320 -430 1320 -360 {
lab=D1}
N 1480 -430 1480 -360 {
lab=D2}
N 1320 -300 1480 -300 {
lab=S_com}
N 1080 -530 1080 -390 {
lab=D1}
N 1080 -390 1320 -390 {
lab=D1}
N 1480 -390 1750 -390 {
lab=D2}
N 1750 -530 1750 -390 {
lab=D2}
N 1360 -510 1440 -560 {
lab=Vout1}
N 1320 -510 1360 -510 {
lab=Vout1}
N 1360 -560 1440 -510 {
lab=Vout2}
N 1440 -510 1480 -510 {
lab=Vout2}
N 1360 -460 1420 -490 {
lab=Vout2}
N 1380 -490 1440 -460 {
lab=Vout1}
N 1080 -610 1080 -590 {
lab=Vp}
N 1080 -610 1750 -610 {
lab=Vp}
N 1750 -610 1750 -590 {
lab=Vp}
N 1650 -610 1650 -590 {
lab=Vp}
N 1480 -610 1480 -590 {
lab=Vp}
N 1320 -610 1320 -590 {
lab=Vp}
N 1180 -610 1180 -590 {
lab=Vp}
N 1180 -530 1180 -510 {
lab=Vout1}
N 1180 -510 1320 -510 {
lab=Vout1}
N 1650 -530 1650 -510 {
lab=Vout2}
N 1480 -510 1650 -510 {
lab=Vout2}
N 1420 -630 1420 -610 {
lab=Vp}
N 1390 -180 1390 -140 {
lab=Vn}
N 1250 -330 1280 -330 {
lab=Vin1}
N 1520 -330 1540 -330 {
lab=Vin2}
N 1330 -210 1350 -210 {
lab=CLK}
N 1390 -300 1390 -240 {
lab=S_com}
N 1040 -560 1040 -550 {
lab=CLK}
N 1040 -550 1040 -230 {
lab=CLK}
N 1040 -230 1340 -230 {
lab=CLK}
N 1340 -230 1340 -210 {
lab=CLK}
N 1790 -560 1790 -270 {
lab=CLK}
N 1340 -270 1790 -270 {
lab=CLK}
N 1340 -270 1340 -230 {
lab=CLK}
N 1320 -500 1380 -500 {
lab=Vout1}
N 1380 -500 1380 -490 {
lab=Vout1}
N 1420 -500 1420 -490 {
lab=Vout2}
N 1420 -500 1480 -500 {
lab=Vout2}
N 1480 -560 1500 -560 {
lab=Vp}
N 1500 -610 1500 -560 {
lab=Vp}
N 1290 -560 1320 -560 {
lab=Vp}
N 1290 -610 1290 -560 {
lab=Vp}
N 1180 -590 1180 -560 {
lab=Vp}
N 1080 -590 1080 -560 {
lab=Vp}
N 1750 -590 1750 -560 {
lab=Vp}
N 1650 -590 1650 -560 {
lab=Vp}
N 1390 -210 1390 -180 {
lab=Vn}
N 1180 -460 1320 -460 {
lab=Vn}
N 1180 -150 1390 -150 {
lab=Vn}
N 1180 -460 1180 -150 {
lab=Vn}
N 1360 -420 1480 -460 {
lab=Vn}
N 1180 -420 1360 -420 {
lab=Vn}
N 1140 -560 1140 -230 {
lab=CLK}
N 1690 -560 1690 -270 {
lab=CLK}
N 1480 -520 1540 -520 {
lab=Vout2}
N 1290 -520 1320 -520 {
lab=Vout1}
N 1320 -330 1480 -330 {
lab=Vn}
N 1280 -300 1320 -330 {
lab=Vn}
N 1180 -300 1280 -300 {
lab=Vn}
N 1390 -260 1410 -260 {
lab=S_com}
N 1480 -410 1500 -410 {
lab=D2}
N 1300 -400 1320 -400 {
lab=D1}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 1500 -330 0 1 {name=M1
L=0.5
W=3.2
nf=1 
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 1300 -330 0 0 {name=M2
L=0.5
W=3.2
nf=1 
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 1370 -210 0 0 {name=M3
L=0.5
W=8.5
nf=1 
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 1460 -460 0 0 {name=M4
L=0.15
W=1
nf=1 
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 1340 -460 0 1 {name=M5
L=0.15
W=1
nf=1 
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} 1460 -560 0 0 {name=M6
L=0.15
W=2
nf=1
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} 1340 -560 0 1 {name=M7
L=0.15
W=2
nf=1
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} 1770 -560 0 1 {name=M8
L=0.15
W=1
nf=1
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} 1670 -560 0 1 {name=M9
L=0.15
W=2
nf=1
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} 1160 -560 0 0 {name=M10
L=0.15
W=2
nf=1
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} 1060 -560 0 0 {name=M11
L=0.15
W=1
nf=1
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {iopin.sym} 1390 -140 0 0 {name=p1 lab=Vn}
C {ipin.sym} 1250 -330 0 0 {name=p2 lab=Vin1}
C {ipin.sym} 1540 -330 2 0 {name=p3 lab=Vin2}
C {ipin.sym} 1420 -630 2 0 {name=p4 lab=Vp}
C {ipin.sym} 1330 -210 0 0 {name=p7 lab=CLK}
C {iopin.sym} 1290 -520 2 0 {name=p5 lab=Vout1}
C {iopin.sym} 1540 -520 0 0 {name=p6 lab=Vout2}
C {opin.sym} 1410 -260 0 0 {name=p8 lab=S_com}
C {opin.sym} 1500 -410 0 0 {name=p9 lab=D2}
C {opin.sym} 1300 -400 2 0 {name=p10 lab=D1}
