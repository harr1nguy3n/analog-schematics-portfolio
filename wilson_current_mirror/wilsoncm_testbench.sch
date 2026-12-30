v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T { - Nothing really went wrong. Just that I initally set the offset of AC current source to be quite high (1A), amplitude was quite high as well (0.5mA) so "clipping" happened.
	+ Because the waves looked off so I immediately figured it out it could only be either problem in setting up transient analysis or the current source (time-variant things).
		+ Played around with the current source a bit and was able to fix it. I lowered the offset and amplitude to be both 1uA.} 40 -500 0 0 0.4 0.4 {}
N 40 -280 40 -220 {lab=GND}
N 190 -260 190 -220 {lab=GND}
N 510 -280 680 -280 {lab=#net1}
N 680 -280 680 -260 {lab=#net1}
N 680 -200 680 -170 {lab=#net2}
N 680 -110 680 -80 {lab=GND}
N 190 -260 210 -260 {lab=GND}
N 100 -280 120 -280 {lab=#net3}
N 180 -280 210 -280 {lab=#net4}
C {wilson_current_mirror.sym} 360 -270 0 0 {name=x1}
C {isource.sym} 70 -280 3 0 {name=I0 value="SIN(1u 1u 1k 0) AC 1"}
C {gnd.sym} 40 -220 0 0 {name=l1 lab=GND}
C {gnd.sym} 190 -220 0 0 {name=l2 lab=GND}
C {vsource.sym} 680 -230 2 0 {name=V1 value=0 savecurrent=false}
C {vsource.sym} 680 -140 0 0 {name=V2 value=1.8 savecurrent=false}
C {gnd.sym} 680 -80 0 0 {name=l3 lab=GND}
C {code.sym} 790 -220 0 0 {name=s1 only_toplevel=false value="

.lib /usr/local/share/pdk/sky130A/libs.tech/ngspice/sky130.lib.spice tt

.control
	op
	display all

	dc V2 0 1.8 0.1
	plot i(V1) i(V3)

	tran 10u 5m
	plot i(V1) i(V3)
.endc"}
C {vsource.sym} 150 -280 3 0 {name=V3 value=0 savecurrent=false}
