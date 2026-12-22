v {xschem version=3.1.0 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N 100 -240 190 -190 {
lab=VoutP}
N 50 -240 100 -240 {
lab=VoutP}
N 50 -240 50 -220 {
lab=VoutP}
N 90 -190 180 -240 {
lab=VoutN}
N 180 -240 230 -240 {
lab=VoutN}
N 230 -240 230 -220 {
lab=VoutN}
N 50 -290 50 -240 {
lab=VoutP}
N 230 -290 230 -240 {
lab=VoutN}
N 120 -280 190 -320 {
lab=VoutP}
N 50 -280 120 -280 {
lab=VoutP}
N 90 -320 160 -280 {
lab=VoutN}
N 160 -280 230 -280 {
lab=VoutN}
N 380 -370 380 -350 {
lab=Vp}
N -100 -370 -100 -350 {
lab=Vp}
N -100 -290 -100 -260 {
lab=VoutP}
N -100 -260 50 -260 {
lab=VoutP}
N 230 -260 380 -260 {
lab=VoutN}
N 380 -290 380 -260 {
lab=VoutN}
N -100 -350 -100 -320 {
lab=Vp}
N 50 -350 50 -320 {
lab=Vp}
N 230 -350 230 -320 {
lab=Vp}
N 380 -350 380 -320 {
lab=Vp}
N -290 -320 -290 -250 {
lab=clk}
N 420 -400 420 -320 {
lab=clk}
N -290 -400 420 -400 {
lab=clk}
N -290 -190 -290 60 {
lab=GND}
N -290 60 150 60 {
lab=GND}
N 150 60 230 60 {
lab=GND}
N 150 -60 150 -50 {
lab=Tail}
N 50 -140 230 -140 {
lab=Tail}
N 230 -160 230 -140 {
lab=Tail}
N 50 -160 50 -140 {
lab=Tail}
N -10 -250 50 -250 {
lab=VoutP}
N 230 -250 290 -250 {
lab=VoutN}
N 230 60 290 60 {
lab=GND}
N -130 -190 50 -190 {
lab=GND}
N -130 -190 -130 60 {
lab=GND}
N 230 -190 260 -190 {
lab=GND}
N 260 -190 260 60 {
lab=GND}
N 610 -130 610 50 {
lab=GND}
N 290 60 610 60 {
lab=GND}
N 610 50 610 60 {
lab=GND}
N 290 -200 330 -200 {
lab=VoutN}
N -30 -220 -10 -220 {
lab=VoutP}
N 150 -110 180 -110 {
lab=Tail}
N -290 -400 -290 -320 {
lab=clk}
N 610 -410 610 -180 {
lab=Vp}
N 150 -420 150 -370 {
lab=Vp}
N 150 -440 150 -420 {
lab=Vp}
N 150 -430 610 -430 {
lab=Vp}
N 610 -430 610 -410 {
lab=Vp}
N -100 -370 230 -370 {
lab=Vp}
N 230 -370 380 -370 {
lab=Vp}
N 230 -370 230 -350 {
lab=Vp}
N 50 -370 50 -350 {
lab=Vp}
N -290 -320 -140 -320 {
lab=clk}
N 340 -200 340 -130 {
lab=VoutN}
N 330 -200 340 -200 {
lab=VoutN}
N -80 -220 -80 -140 {
lab=VoutP}
N -80 -220 -30 -220 {
lab=VoutP}
N -80 -80 -80 60 {
lab=GND}
N 340 -70 340 60 {
lab=GND}
N -290 -440 -290 -400 {
lab=clk}
N -10 -250 -10 -220 {
lab=VoutP}
N 290 -250 290 -200 {
lab=VoutN}
N 150 -20 210 -20 {
lab=Tail}
N 210 40 210 60 {
lab=GND}
N 150 -140 150 -60 {
lab=Tail}
N 150 -50 150 -20 {
lab=Tail}
N 150 60 150 70 {
lab=GND}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} 210 -320 0 0 {name=M2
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 210 -190 0 0 {name=M4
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 70 -190 0 1 {name=M5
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} 70 -320 0 1 {name=M1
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} 400 -320 0 1 {name=M3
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} -120 -320 0 0 {name=M7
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
C {vsource.sym} -290 -220 0 0 {name=V2 value="PULSE(0 1.8 868.06n 1n 1n 868.06n 1736.12n)"}
C {isource.sym} -10 -40 0 0 {name=I0 value="PULSE(0 10u 870.06n 1n 1n 868.06n 1736.12n)"}
C {isource.sym} 290 -40 0 0 {name=I1 value="PULSE(0 5u 870.06n 1n 1n 868.06n 1736.12n)"}
C {isource.sym} 150 20 0 0 {name=I2 value="2u"}
C {gnd.sym} 150 70 0 0 {name=l1 lab=GND}
C {vsource.sym} 610 -160 0 0 {name=V1 value=1.8}
C {iopin.sym} 150 -440 0 0 {name=p1 lab=Vp}
C {iopin.sym} 330 -200 0 0 {name=p2 lab=VoutN}
C {iopin.sym} -30 -220 2 0 {name=p3 lab=VoutP}
C {iopin.sym} 180 -110 0 0 {name=p4 lab=Tail}
C {capa.sym} -80 -110 0 0 {name=C1
m=1
value=10f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} 340 -100 0 0 {name=C2
m=1
value=10f
footprint=1206
device="ceramic capacitor"}
C {code_shown.sym} -320 -710 0 0 {name=s1 only_toplevel=false value=".lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt
.save all
.tran 1n 6u
.control
 run
 

 plot v(clk)
 plot v(VoutP)
 plot v(VoutN)
 plot v(Tail)

.endc"}
C {iopin.sym} -290 -440 0 0 {name=p5 lab=clk}
C {res.sym} 210 10 0 0 {name=R1
value=100k
footprint=1206
device=resistor
m=1}
