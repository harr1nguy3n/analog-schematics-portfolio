v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T { - Noticed a "gate headroom" situation in the transient simulation (peak of I_out's do not reach 1mA as expected). According to Gemini 4 Neon, referenced current is too large => forcing V_gs large => V_gs >> V_ds => Deep triode => current mirror loses its accurate current control characteristics.
	+ One guessing proposal to fix: Decreasing input current's amplitude or offset. However, a guess is still a guess, matter needs to be studied further.
 - Noticed a problem of current plot in the DC simulation. The graph of output currents are expected to be flat no matter of what voltage is swept once getting into saturation zone.
	+ Guessing proposal to fix: Widening W of transistors might help. Matter needs to be studied further.} 70 -430 0 0 0.4 0.4 {}
N 180 -260 200 -260 {lab=GND}
N 180 -260 180 -230 {lab=GND}
N 80 -280 80 -260 {lab=I0}
N 80 -280 200 -280 {lab=I0}
N 80 -200 80 -150 {lab=GND}
N 500 -240 540 -240 {lab=#net1}
N 540 -240 540 -210 {lab=#net1}
N 500 -260 610 -260 {lab=#net2}
N 610 -260 610 -210 {lab=#net2}
N 500 -280 680 -280 {lab=#net3}
N 680 -280 680 -210 {lab=#net3}
N 540 -150 540 -120 {lab=#net4}
N 540 -120 610 -120 {lab=#net4}
N 610 -120 610 -100 {lab=#net4}
N 610 -150 610 -120 {lab=#net4}
N 680 -150 680 -120 {lab=#net4}
N 610 -120 680 -120 {lab=#net4}
N 610 -40 610 -30 {lab=GND}
C {current_mirror.sym} 350 -260 0 0 {name=x1}
C {gnd.sym} 180 -230 0 0 {name=l1 lab=GND}
C {isource.sym} 80 -230 2 0 {name=I0 value="SIN(0.5m 0.5m 1000)"}
C {gnd.sym} 80 -150 0 0 {name=l2 lab=GND}
C {vsource.sym} 680 -180 2 0 {name=V1 value=0 savecurrent=false}
C {vsource.sym} 610 -180 2 0 {name=V2 value=0 savecurrent=false}
C {vsource.sym} 540 -180 2 0 {name=V3 value=0 savecurrent=false}
C {vsource.sym} 610 -70 0 0 {name=V4 value=1.8 savecurrent=false}
C {gnd.sym} 610 -30 0 0 {name=l3 lab=GND}
C {code.sym} 760 -140 0 0 {name=s1 only_toplevel=false value="
.lib /usr/local/share/pdk/sky130A/libs.tech/ngspice/sky130.lib.spice tt
.control
	op
	print all

	dc V4 0 1.8 0.02
	plot -i(V1) -i(V2) -i(V3)

	tran 10u 1m
	plot i(V1) i(V2) i(V3)

.endc}
C {lab_pin.sym} 90 -280 1 0 {name=p1 sig_type=std_logic lab=I0}
