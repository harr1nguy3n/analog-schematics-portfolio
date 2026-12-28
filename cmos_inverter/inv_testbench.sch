v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -180 -270 -120 -270 {lab=Vout}
C {inv.sym} -280 -270 0 0 {name=x1}
C {vsource.sym} -580 -190 0 0 {name=V1 value=1.8 savecurrent=false}
C {vsource.sym} -530 -190 0 0 {name=V2 value="PULSE (0 1.2 0 1n 1n 1u 2u)" savecurrent=false}
C {gnd.sym} -580 -160 0 0 {name=l1 lab=GND}
C {gnd.sym} -530 -160 0 0 {name=l2 lab=GND}
C {gnd.sym} -380 -250 1 0 {name=l3 lab=GND
}
C {lab_pin.sym} -580 -220 1 0 {name=p1 sig_type=std_logic lab=Vdd}
C {lab_pin.sym} -530 -220 1 0 {name=p2 sig_type=std_logic lab=A}
C {lab_pin.sym} -380 -290 0 0 {name=p3 sig_type=std_logic lab=Vdd}
C {lab_pin.sym} -380 -270 0 0 {name=p4 sig_type=std_logic lab=A}
C {lab_pin.sym} -120 -270 2 0 {name=p5 sig_type=std_logic lab=Vout}
C {/usr/local/share/pdk/sky130A/libs.tech/xschem/sky130_fd_pr/corner.sym} -180 -190 0 0 {name=CORNER only_toplevel=false corner=tt}
C {code.sym} -340 -180 0 0 {name=s1 only_toplevel=false value="

.lib /usr/local/share/pdk/sky130A/libs.tech/ngspice/sky130.lib.spice tt

.control

	tran 1u 10u

	plot v(a) v(vout)

.endc

"}
