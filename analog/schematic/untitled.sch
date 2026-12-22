v {xschem version=3.1.0 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N 300 -160 300 -20 {
lab=Capmim}
N 240 -160 240 -20 {
lab=Vref}
N 270 -210 270 -200 {
lab=CLK}
N 250 -210 270 -210 {
lab=CLK}
N -0 -100 -0 -70 {
lab=xxx}
N -40 -130 -40 -40 {
lab=CLK}
N -60 -80 -40 -80 {
lab=CLK}
N -0 -10 -0 30 {
lab=Vn}
N -0 -200 0 -160 {
lab=Vp}
N 220 -90 240 -90 {
lab=Vref}
N 110 30 270 30 {
lab=xxx}
N 110 -80 110 30 {
lab=xxx}
N 0 -80 110 -80 {
lab=xxx}
N 270 20 270 30 {
lab=xxx}
N -0 -160 0 -130 {
lab=Vp}
N -0 -40 0 -10 {
lab=Vn}
N 300 -90 330 -90 {
lab=Capmim}
N 270 -160 300 -160 {}
N 240 -20 270 -20 {}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 270 -180 1 0 {name=M1
L=0.15
W=4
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} 270 0 3 0 {name=M2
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
C {ipin.sym} -60 -80 0 0 {name=p1 lab=CLK}
C {ipin.sym} 250 -210 0 0 {name=p2 lab=CLK}
C {ipin.sym} 220 -90 0 0 {name=p3 lab=Vref}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} -20 -40 0 0 {name=M3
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} -20 -130 0 0 {name=M4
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
C {iopin.sym} 0 -200 0 0 {name=p4 lab=Vp}
C {iopin.sym} 0 30 0 0 {name=p5 lab=Vn}
C {iopin.sym} 330 -90 0 0 {name=p6 lab=Capmim}
C {iopin.sym} 110 -80 0 0 {name=p7 lab=CLK_neg}
