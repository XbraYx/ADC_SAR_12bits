v {xschem version=3.1.0 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N 70 -100 70 -70 {
lab=Vp}
N 70 -70 70 -60 {
lab=Vp}
N 70 0 70 20 {
lab=IN_not}
N 70 10 80 10 {
lab=IN_not}
N 70 80 70 100 {
lab=Vn}
N 10 -30 30 -30 {
lab=IN}
N 10 -30 10 0 {
lab=IN}
N 10 0 10 50 {
lab=IN}
N 10 50 30 50 {
lab=IN}
N 70 100 70 110 {
lab=Vn}
N 70 -110 70 -100 {
lab=Vp}
C {ipin.sym} 10 10 0 0 {name=p1 lab=IN
}
C {iopin.sym} 80 10 0 0 {name=p2 lab=IN_not}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet3_01v8.sym} 50 50 0 0 {name=M1
L=0.15
W=4
body=Vn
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet3_01v8.sym} 50 -30 0 0 {name=M2
L=0.15
W=4
body=Vp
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
C {iopin.sym} 70 -110 0 0 {name=p3 lab=Vp}
C {iopin.sym} 70 110 0 0 {name=p4 lab=Vn}
