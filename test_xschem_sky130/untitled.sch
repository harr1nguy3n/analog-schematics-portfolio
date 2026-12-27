v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 30 -120 100 -120 {lab=#net1}
N 30 -120 30 -110 {lab=#net1}
N 30 -50 30 -30 {lab=gnd}
N 30 -30 140 -30 {lab=gnd}
N 260 -50 260 -30 {lab=gnd}
N 140 -30 260 -30 {lab=gnd}
N 140 -90 140 -30 {lab=gnd}
N 140 -160 140 -150 {lab=#net2}
N 140 -160 260 -160 {lab=#net2}
N 260 -160 260 -110 {lab=#net2}
N 140 -120 200 -120 {lab=gnd}
N 200 -120 200 -30 {lab=gnd}
C {/usr/local/share/pdk/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 120 -120 0 0 {name=M1
W=20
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
C {vsource.sym} 30 -80 0 0 {name=V3 value=0 savecurrent=false}
C {vsource.sym} 260 -80 0 0 {name=V4 value=0.9 savecurrent=false}
C {gnd.sym} 140 -30 0 0 {name=l1 lab=gnd
}
C {code.sym} 380 -140 0 0 {name=spice only_toplevel=false value="

.lib /usr/local/share/pdk/sky130A/libs.tech/ngspice/sky130.lib.spice tt

.control
	dc V3 0 3 0.01
	plot -i(V4)
.endc

.save all

"}
