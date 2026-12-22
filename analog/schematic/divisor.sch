v {xschem version=3.1.0 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N 1270 -380 1270 -350 {
lab=#net1}
N 1270 -290 1270 -190 {
lab=Vn}
N 1270 -460 1270 -440 {
lab=Vp}
N 1270 -490 1270 -460 {
lab=Vp}
N 1260 -490 1270 -490 {
lab=Vp}
N 1370 -190 1370 -150 {
lab=Vn}
N 1530 -320 1580 -320 {
lab=En}
N 1490 -270 1520 -270 {
lab=Vref_2}
N 1250 -410 1250 -320 {
lab=Vn}
N 1370 -150 1370 -140 {
lab=Vn}
N 1490 -360 1490 -350 {
lab=#net1}
N 1270 -360 1490 -360 {
lab=#net1}
N 1250 -320 1250 -280 {
lab=Vn}
N 1250 -280 1270 -280 {
lab=Vn}
N 1400 -320 1490 -320 {
lab=Vn}
N 1400 -320 1400 -190 {
lab=Vn}
N 1370 -190 1400 -190 {
lab=Vn}
N 1270 -190 1370 -190 {
lab=Vn}
N 1490 -290 1490 -270 {
lab=Vref_2}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/res_xhigh_po_0p69.sym} 1270 -410 0 0 {name=R1
W=0.69
L=17.062
model=res_xhigh_po_0p69
spiceprefix=X
mult=1}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/res_xhigh_po_0p69.sym} 1270 -320 0 0 {name=R2
W=0.69
L=17.062
model=res_xhigh_po_0p69
spiceprefix=X
mult=1}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 1510 -320 0 1 {name=M1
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
C {ipin.sym} 1260 -490 0 0 {name=p1 lab=Vp}
C {ipin.sym} 1580 -320 2 0 {name=p3 lab=En}
C {opin.sym} 1520 -270 0 0 {name=p4 lab=Vref_2}
C {iopin.sym} 1370 -140 0 0 {name=p2 lab=Vn}
