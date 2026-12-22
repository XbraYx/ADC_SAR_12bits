v {xschem version=3.1.0 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N -220 -20 -220 40 {
lab=Vn}
N -220 -100 -220 -80 {
lab=#net1}
N -230 -130 -230 40 {
lab=Vn}
N -230 40 -220 40 {
lab=Vn}
N -60 -130 -60 40 {
lab=Vn}
N -150 -190 -60 -190 {
lab=#net2}
N -230 -190 -160 -190 {
lab=#net3}
N -170 -230 -150 -230 {
lab=clk}
N -10 50 -10 90 {
lab=Vn}
N -230 50 -10 50 {
lab=Vn}
N -230 40 -230 50 {
lab=Vn}
N -10 50 160 50 {
lab=Vn}
N 160 40 160 50 {
lab=Vn}
N -60 40 -60 50 {
lab=Vn}
N 160 -20 160 40 {
lab=Vn}
N -160 10 -160 50 {
lab=Vn}
N -160 -60 -160 -50 {
lab=clk}
N -160 -60 -140 -60 {
lab=clk}
N -160 -190 -160 -100 {
lab=#net3}
N -150 -100 -140 -100 {
lab=#net2}
N -150 -190 -150 -100 {
lab=#net2}
N -160 -100 -160 -80 {
lab=#net3}
N -160 -80 -140 -80 {
lab=#net3}
N -170 -60 -160 -60 {
lab=clk}
N -170 -230 -170 -60 {
lab=clk}
N 160 -120 200 -120 {
lab=Vout2}
N 160 -100 200 -100 {
lab=Vout1}
N 160 -40 200 -40 {
lab=S_com}
N 160 -60 200 -60 {
lab=D1}
N 160 -80 200 -80 {
lab=D2}
N -220 -120 -140 -120 {
lab=#net1}
N -220 -120 -220 -100 {
lab=#net1}
C {/foss/designs/comparador.sym} 10 -70 0 0 {name=x1}
C {vsource.sym} -220 -50 0 0 {name=V1 value=1.8}
C {vsource.sym} -160 -20 0 0 {name=V2 value="PULSE(0 1.8 10.415u 0.1n 0.1n 433.95n 867.9n)"}
C {vsource.sym} -60 -160 0 0 {name=Vref value=0.901}
C {code_shown.sym} 30 -420 0 0 {name=s1 only_toplevel=false value=".lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt
.save all
.tran 5n 25u
.control
 run
 
 plot v(clk, Vn)
 plot v(Vout1, Vn)
 plot v(Vout2, Vn)
 plot v(D2, Vn)
 plot v(D1, Vn)
 plot v(S_com, Vn)

.endc"}
C {iopin.sym} 200 -120 0 0 {name=p1 lab=Vout2}
C {iopin.sym} 200 -100 0 0 {name=p2 lab=Vout1}
C {iopin.sym} -10 90 0 0 {name=p3 lab=Vn}
C {vsource.sym} -230 -160 0 0 {name=Vin value=0.899}
C {iopin.sym} -150 -230 0 0 {name=p4 lab=clk}
C {iopin.sym} 200 -80 0 0 {name=p5 lab=D2}
C {iopin.sym} 200 -60 0 0 {name=p6 lab=D1}
C {iopin.sym} 200 -40 0 0 {name=p7 lab=S_com}
