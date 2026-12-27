v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -230 -190 -190 -190 {lab=A}
N -230 -190 -230 -70 {lab=A}
N -230 -70 -190 -70 {lab=A}
N -150 -160 -150 -100 {lab=Vout}
N -150 -40 -150 -20 {lab=GND}
N -150 -130 -80 -130 {lab=Vout}
N -290 -130 -230 -130 {lab=A}
N -150 -260 -150 -220 {lab=Vdd}
N -150 -70 -100 -70 {lab=GND}
N -100 -70 -100 -20 {lab=GND}
N -150 -20 -100 -20 {lab=GND}
C {/usr/local/share/pdk/sky130A/libs.tech/xschem/sky130_fd_pr/pfet3_01v8.sym} -170 -190 0 0 {name=M1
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
C {/usr/local/share/pdk/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} -170 -70 0 0 {name=M2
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
C {ipin.sym} -290 -130 0 0 {name=p1 lab=A}
C {ipin.sym} -150 -260 1 0 {name=p2 lab=Vdd
}
C {ipin.sym} -150 -20 3 0 {name=p3 lab=GND}
C {opin.sym} -80 -130 0 0 {name=p4 lab=Vout}
