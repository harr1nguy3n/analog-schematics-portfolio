v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 250 -240 250 -180 {lab=Vdrain}
N 250 -400 250 -300 {lab=Vsource}
N 250 -150 330 -150 {lab=gnd}
N 330 -150 330 -100 {lab=gnd}
N 250 -100 330 -100 {lab=gnd}
N 170 -270 210 -270 {lab=Vgate}
N 170 -270 170 -150 {lab=Vgate}
N 170 -150 210 -150 {lab=Vgate}
N 250 -210 410 -210 {lab=Vdrain}
N 110 -240 110 -190 {lab=Vgate}
N 110 -130 110 -90 {lab=gnd}
N 110 -380 110 -300 {lab=Vsource}
N 250 -120 250 -50 {lab=gnd}
N 110 -380 250 -380 {lab=Vsource}
N 250 -400 380 -400 {lab=Vsource}
N 470 -210 520 -210 {lab=Vout}
N 520 -210 520 -180 {lab=Vout}
N 520 -120 520 -60 {lab=gnd}
N 40 -210 40 -200 {lab=#net1}
N 40 -140 40 -100 {lab=gnd}
N 100 -210 110 -210 {lab=Vgate}
N 110 -210 170 -210 {lab=Vgate}
C {/usr/local/share/pdk/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 230 -150 0 0 {name=M1
W=1
L=0.15
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {/usr/local/share/pdk/sky130A/libs.tech/xschem/sky130_fd_pr/pfet3_01v8.sym} 230 -270 0 0 {name=M2
W=1
L=0.15
body=VDD
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {res.sym} 110 -270 0 0 {name=R1
value=5k
footprint=1206
device=resistor
m=1}
C {res.sym} 110 -160 0 0 {name=R2
value=5k
footprint=1206
device=resistor
m=1}
C {capa.sym} 70 -210 3 0 {name=C1
m=1
value=1u
footprint=1206
device="ceramic capacitor"}
C {vsource.sym} 380 -370 0 0 {name=V1 value=1.8 savecurrent=false}
C {gnd.sym} 380 -340 0 0 {name=l2 lab=gnd}
C {capa.sym} 440 -210 3 0 {name=C2
m=1
value=47u
footprint=1206
device="ceramic capacitor"}
C {res.sym} 520 -150 0 0 {name=R3
value=100k
footprint=1206
device=resistor
m=1}
C {gnd.sym} 520 -60 0 0 {name=l3 lab=gnd}
C {gnd.sym} 250 -50 0 0 {name=l1 lab=gnd}
C {lab_pin.sym} 520 -210 2 0 {name=p1 sig_type=std_logic lab=Vout}
C {gnd.sym} 110 -90 0 0 {name=l4 lab=gnd}
C {vsource.sym} 40 -170 0 0 {name=V2 value="SIN(0 0.02 1000 0 0 0) AC 1" savecurrent=false}
C {gnd.sym} 40 -100 0 0 {name=l5 lab=gnd}
C {code.sym} 650 -220 0 0 {name=s1 only_toplevel=false value="

.lib /usr/local/share/pdk/sky130A/libs.tech/ngspice/sky130.lib.spice tt

.control

	op
	display v(Vgate) v(Vsource) v(Vdrain)

	ac dec 20 1 100MHz
	plot dB(Vout)

	tran 10u 5m
	plot v(Vout) v(Vgate)

.endc}
C {lab_pin.sym} 250 -340 2 0 {name=p2 sig_type=std_logic lab=Vsource}
C {lab_pin.sym} 250 -190 2 0 {name=p3 sig_type=std_logic lab=Vdrain}
C {lab_pin.sym} 150 -210 1 0 {name=p4 sig_type=std_logic lab=Vgate}
