v {xschem version=3.1.0 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N 90 -100 90 -80 {
lab=#net1}
N -0 -80 0 -40 {
lab=#net1}
N -60 -80 -40 -80 {
lab=CLK}
N 0 -200 0 -170 {
lab=Vp}
N 0 -110 -0 -80 {
lab=#net1}
N 220 -90 240 -90 {
lab=Vref}
N 240 -90 240 -50 {
lab=Vref}
N 240 -130 240 -90 {
lab=Vref}
N 300 -130 300 -50 {
lab=Cap_mim}
N 300 -90 330 -90 {
lab=Cap_mim}
N 0 -10 -0 20 {
lab=Vn}
N -0 20 -0 30 {
lab=Vn}
N -0 -170 0 -140 {
lab=Vp}
N -40 -140 -40 -10 {
lab=CLK}
N 0 30 0 50 {
lab=Vn}
N 0 -80 90 -80 {
lab=#net1}
N 0 40 270 -50 {
lab=Vn}
N 0 -190 270 -130 {
lab=Vp}
N 90 -190 90 -100 {
lab=#net1}
N 90 -190 270 -190 {
lab=#net1}
N 270 -190 270 -170 {
lab=#net1}
N 270 -10 270 80 {
lab=CLK}
N -40 80 270 80 {
lab=CLK}
N -40 -10 -40 80 {
lab=CLK}
C {ipin.sym} -60 -80 0 0 {name=p1 lab=CLK}
C {ipin.sym} 220 -90 0 0 {name=p3 lab=Vref}
C {iopin.sym} 0 -200 0 0 {name=p4 lab=Vp}
C {iopin.sym} 0 50 0 0 {name=p5 lab=Vn}
C {iopin.sym} 330 -90 0 0 {name=p6 lab=Cap_mim}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} -20 -10 0 0 {name=M1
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} -20 -140 0 0 {name=M2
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
model=pfet_01v8
spiceprefix=X
}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 270 -30 3 0 {name=M3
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} 270 -150 1 0 {name=M4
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
model=pfet_01v8
spiceprefix=X
}
