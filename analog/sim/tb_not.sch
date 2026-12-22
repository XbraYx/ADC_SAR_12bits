v {xschem version=3.1.0 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N 30 90 30 110 {
lab=Vn}
N -120 50 -120 70 {
lab=Vn}
N 190 -40 220 -40 {
lab=IN_not}
N 220 -90 220 -40 {
lab=IN_not}
N 220 -110 220 -90 {
lab=IN_not}
N -120 70 -120 80 {
lab=Vn}
N 30 110 30 120 {
lab=Vn}
N 190 -20 250 -20 {
lab=Vn}
N 190 -60 250 -60 {
lab=Vp}
N -120 -60 -120 -10 {
lab=IN}
N -120 -60 -110 -60 {
lab=IN}
N -180 -40 -120 -40 {
lab=IN}
N 30 10 30 30 {
lab=Vp}
C {/foss/designs/not.sym} 40 -40 0 0 {name=x1}
C {vsource.sym} 30 60 0 0 {name=V1 value=2
}
C {vsource.sym} -120 20 0 0 {name=V2 value="PULSE(0 2 1n 100p 100p 5n 10n)" 1.8 ="" 1n 100p 100p 5n 10n)}
C {code_shown.sym} -210 -210 0 0 {name=s1 only_toplevel=false value=".lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt
.include /headless/.xschem/simulations/not.spice
.save v(IN) v(IN_not)
.tran 10p 40n
.control
run
plot v(IN) v(IN_not)
.endc"}
C {lab_pin.sym} -180 -40 0 0 {name=p1 sig_type=std_logic lab=IN}
C {lab_pin.sym} 220 -110 0 0 {name=p2 sig_type=std_logic lab=IN_not}
C {iopin.sym} 250 -60 0 0 {name=p3 lab=Vp}
C {iopin.sym} 250 -20 0 0 {name=p4 lab=Vn}
C {iopin.sym} 30 120 0 0 {name=p5 lab=Vn}
C {iopin.sym} 30 10 0 0 {name=p6 lab=Vp}
C {iopin.sym} -120 80 0 0 {name=p7 lab=Vn
}
