v {xschem version=3.1.0 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N -150 -70 -150 -40 {
lab=CLK}
N -200 -90 -200 -40 {
lab=Vref}
N -200 -90 -130 -90 {
lab=Vref}
N 90 -10 90 10 {
lab=Vp}
N 90 70 90 100 {
lab=Vn}
N -200 20 -150 20 {
lab=Vn}
N -200 20 -200 70 {
lab=Vn}
N -200 70 -170 70 {
lab=Vn}
N 170 -50 180 -50 {
lab=Cap_mim}
N 170 -90 200 -90 {
lab=Vp}
N -160 -110 -130 -110 {
lab=Vref}
N -160 -110 -160 -90 {
lab=Vref}
N -260 -120 -260 -60 {
lab=CLK}
N -260 -60 -150 -60 {
lab=CLK}
N -150 -70 -130 -70 {
lab=CLK}
N 180 -30 180 -10 {
lab=Vn}
N 170 -30 180 -30 {
lab=Vn}
N 180 -50 230 -50 {
lab=Cap_mim}
N 250 10 250 40 {
lab=Vn}
N 230 -70 230 -50 {
lab=Cap_mim}
N 230 -70 240 -70 {
lab=Cap_mim}
N 320 -60 320 -40 {
lab=Cap_mim}
N 250 30 320 20 {
lab=Vn}
N -130 -90 -130 -80 {
lab=Vref}
N -130 -70 -130 -60 {
lab=CLK}
N 170 -90 170 -80 {
lab=Vp}
N 170 -60 170 -50 {
lab=Cap_mim}
N 170 -40 170 -30 {
lab=Vn}
N 230 -50 250 -50 {}
C {/foss/designs/tran_gate.sym} 20 -60 0 0 {name=x1}
C {code_shown.sym} -210 -330 0 0 {name=s1 only_toplevel=false value=".lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt
.options method=gear reltol=1e-3 abstol=1e-12 vntol=1e-6
.save all
.tran 10n 50u 
.control
  run
  set color0=white
  set color1=black
  plot v(Cap_mim, Vn) v(Vref, Vn) v(CLK, Vn)
.endc"}
C {vsource.sym} 90 40 0 0 {name=V1 value=1.8}
C {vsource.sym} -150 -10 0 0 {name=V2 value=
"PULSE(0 1.8 10u 5n 5n 5u 10u)"}
C {/foss/designs/sky130_fd_pr__cap_mim_m3_1_4ARVPS.mag} 230 -60 0 0 {}
C {vsource.sym} -200 -10 0 0 {name=V3 value=1.8}
C {iopin.sym} -170 70 0 0 {name=p1 lab=Vn}
C {iopin.sym} 90 100 0 0 {name=p2 lab=Vn}
C {iopin.sym} 90 -10 0 0 {name=p3 lab=Vp}
C {iopin.sym} 180 -10 0 0 {name=p4 lab=Vn}
C {iopin.sym} 200 -90 0 0 {name=p5 lab=Vp}
C {iopin.sym} 240 -70 0 0 {name=p6 lab=Cap_mim
}
C {iopin.sym} -260 -120 0 0 {name=p7 lab=CLK}
C {iopin.sym} -130 -110 0 0 {name=p8 lab=Vref}
C {capa.sym} 250 -20 0 0 {name=C1
m=1
value=1p
footprint=1206
device="ceramic capacitor"}
C {iopin.sym} 250 40 0 0 {name=p10 lab=Vn}
C {res.sym} 320 -10 0 0 {name=R1
value=100k
footprint=1206
device=resistor
m=1}
