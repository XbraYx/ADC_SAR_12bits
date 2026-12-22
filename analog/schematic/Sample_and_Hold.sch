v {xschem version=3.1.0 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N 220 -30 270 -30 {
lab=Vseñal}
N 270 -30 270 -10 {
lab=Vseñal}
N 220 50 270 50 {
lab=Vn}
N 220 -10 220 50 {
lab=Vn}
N 240 50 240 90 {
lab=Vn}
N 220 -110 220 -50 {
lab=Vp}
N 200 -110 220 -110 {
lab=Vp}
N -110 -30 -80 -30 {
lab=Fs}
N -110 -50 -80 -50 {
lab=Señal}
N 270 -30 290 -30 {
lab=Vseñal}
C {/foss/designs/tran_gate.sym} 70 -30 0 0 {name=x1}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/cap_mim_m3_1.sym} 270 20 0 0 {name=C1 model=cap_mim_m3_1 W=50 L=50 MF=1 spiceprefix=X}
C {iopin.sym} 240 90 0 0 {name=p1 lab=Vn}
C {ipin.sym} 200 -110 0 0 {name=p2 lab=Vp}
C {ipin.sym} -110 -50 0 0 {name=p3 lab=Señal}
C {ipin.sym} -110 -30 0 0 {name=p4 lab=Fs}
C {opin.sym} 290 -30 0 0 {name=p5 lab=Vseñal}
