v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T { - Set Width of nfet n-channel to be 20um to make visible gain. => High R_gate
	+ Need to split to multiple fingers to optimize. Chose nf = 10 but simulations not running => Chose nf = 5 and fixed!
		+ Choosing nf = 10 failed running simulation might be caused by (According to Gemini 4 Neon): DC Convergence (limit of Newton-Raphson algorithm), limit of BSIM.
} 14.25194929419598 -622.2366399675359 0 0 0.4 0.4 {}
N 80 -200 220 -200 {lab=Vgate}
N 260 -170 260 -130 {lab=GND}
N 260 -330 260 -230 {lab=Vdrain}
N 260 -290 530 -290 {lab=Vdrain}
N 530 -290 530 -250 {lab=Vdrain}
N 530 -190 530 -130 {lab=Vout}
N 530 -70 530 -30 {lab=GND}
N 80 -200 80 -160 {lab=Vgate}
N 80 -100 80 -70 {lab=GND}
N 400 -490 400 -460 {lab=#net1}
N 260 -490 400 -490 {lab=#net1}
N 260 -490 260 -390 {lab=#net1}
N 530 -160 620 -160 {lab=Vout}
N 200 -250 200 -200 {lab=Vgate}
N 260 -260 340 -260 {lab=Vdrain}
C {/usr/local/share/pdk/sky130A/libs.tech/xschem/sky130_fd_pr/nfet3_01v8.sym} 240 -200 0 0 {name=M1
W=20
L=0.15
body=GND
nf=5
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
C {res.sym} 260 -360 0 0 {name=R1
value=330
footprint=1206
device=resistor
m=1}
C {vsource.sym} 400 -430 0 0 {name=V2 value=1.8 savecurrent=false}
C {capa.sym} 530 -220 0 0 {name=C1
m=1
value=47u
footprint=1206
device="ceramic capacitor"}
C {res.sym} 530 -100 0 0 {name=R2
value=10k
footprint=1206
device=resistor
m=1}
C {gnd.sym} 260 -130 0 0 {name=l1 lab=GND}
C {vsource.sym} 80 -130 0 0 {name=V1 value= " SIN (1 0.02 1k) AC 1" savecurrent=false}
C {gnd.sym} 80 -70 0 0 {name=l2 lab=GND}
C {lab_pin.sym} 620 -160 2 0 {name=p1 sig_type=std_logic lab=Vout}
C {gnd.sym} 530 -30 0 0 {name=l3 lab=GND}
C {code.sym} 730 -170 0 0 {name=s1 only_toplevel=false value="

.lib /usr/local/share/pdk/sky130A/libs.tech/ngspice/sky130.lib.spice tt

.control
  op
  print v(Vgate) v(Vdrain) v(vout)

  ac dec 20 1 100Meg
  plot vdb(vout)

  tran 10u 5m
  plot v(Vgate) v(vout)
.endc

"}
C {lab_pin.sym} 200 -250 1 0 {name=p2 sig_type=std_logic lab=Vgate}
C {lab_pin.sym} 340 -260 2 0 {name=p3 sig_type=std_logic lab=Vdrain}
C {gnd.sym} 400 -400 0 0 {name=l4 lab=GND}
