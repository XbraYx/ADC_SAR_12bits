v {xschem version=3.1.0 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N 1190 -270 1190 -250 {
lab=#net1}
N 1190 -270 1230 -270 {
lab=#net1}
N 1530 -250 1530 -180 {
lab=Vn}
N 1190 -180 1530 -180 {
lab=Vn}
N 1190 -190 1190 -180 {
lab=Vn}
N 1220 -250 1220 -160 {
lab=CLK}
N 1220 -250 1230 -250 {
lab=CLK}
N 1220 -100 1280 -100 {
lab=Vn}
N 1280 -180 1280 -100 {
lab=Vn}
N 1220 -310 1230 -310 {
lab=CLK}
N 1220 -310 1220 -250 {
lab=CLK}
N 1530 -270 1560 -270 {
lab=Vout}
N 1530 -180 1550 -180 {
lab=Vn}
C {/foss/designs/divisor.sym} 1380 -260 0 0 {name=x1}
C {vsource.sym} 1190 -220 0 0 {name=V1 value=1.8}
C {vsource.sym} 1220 -130 0 0 {name=V2 value="PULSE(0 1.8 10u 10n 10n 20u 50u)"}
C {iopin.sym} 1560 -270 0 0 {name=p1 lab=Vout}
C {iopin.sym} 1230 -310 0 0 {name=p2 lab=CLK}
C {code_shown.sym} 1080 -450 0 0 {name=s1 only_toplevel=false value=".lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt
.save all
.tran  10n 60u
.control
 run
 plot v(Vout, Vn)
 plot v(CLK, Vn)
.endcblabla"}
C {iopin.sym} 1550 -180 0 0 {name=p3 lab=Vn}
