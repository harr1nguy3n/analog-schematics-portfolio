v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 130 -130 220 -130 {lab=I_in}
N 150 -210 150 -130 {lab=I_in}
N 90 -210 150 -210 {lab=I_in}
N 90 -100 90 -70 {lab=GND}
N 90 -70 260 -70 {lab=GND}
N 260 -100 260 -70 {lab=GND}
N 170 -70 170 -50 {lab=GND}
N 260 -370 260 -160 {lab=I_out1}
N 260 -130 340 -130 {lab=GND}
N 340 -130 340 -90 {lab=GND}
N 260 -90 340 -90 {lab=GND}
N 10 -130 90 -130 {lab=GND}
N 10 -130 10 -90 {lab=GND}
N 10 -90 90 -90 {lab=GND}
N 450 -370 450 -160 {lab=I_out2}
N 450 -130 530 -130 {lab=GND}
N 530 -130 530 -90 {lab=GND}
N 450 -90 530 -90 {lab=GND}
N 640 -370 640 -160 {lab=I_out1}
N 640 -130 720 -130 {lab=GND}
N 720 -130 720 -90 {lab=GND}
N 640 -90 720 -90 {lab=GND}
N 450 -100 450 -70 {lab=GND}
N 260 -70 450 -70 {lab=GND}
N 640 -100 640 -70 {lab=GND}
N 450 -70 640 -70 {lab=GND}
N 200 -130 200 -50 {lab=I_in}
N 200 -50 410 -50 {lab=I_in}
N 410 -130 410 -50 {lab=I_in}
N 410 -50 600 -50 {lab=I_in}
N 600 -130 600 -50 {lab=I_in}
N 90 -370 90 -160 {lab=I_in}
C {/usr/local/share/pdk/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 240 -130 0 0 {name=M2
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
C {/usr/local/share/pdk/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 110 -130 0 1 {name=M1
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
C {ipin.sym} 170 -50 3 0 {name=p2 lab=GND}
C {opin.sym} 260 -370 3 0 {name=p3 lab=I_out1}
C {/usr/local/share/pdk/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 430 -130 0 0 {name=M3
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
C {/usr/local/share/pdk/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 620 -130 0 0 {name=M4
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
C {ipin.sym} 90 -370 1 0 {name=p1 lab=I_in}
C {opin.sym} 450 -370 3 0 {name=p4 lab=I_out2}
C {opin.sym} 640 -370 3 0 {name=p5 lab=I_out3}
