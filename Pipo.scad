// Pipó Rally v1.0 | mm | Select one print part below; assembly is preview only.
// PIPÓ • RALLY 1.0  | mm | -Y front | Z0 top deck | USB = +X; OFF towards -X
part="assembly"; // [assembly,badge,deck,flash_L,flash_R,guard,hatch,hook,lock,plain_rail,plain_side,ramp,rear,roof,slider,stop,USB_rail,USB_side]
usbSide=1; // +1 physical USB. Re-export both sides and rails if changed.
F=27; E=16; plugW=29; plugH=22; // cable boot allowance included
H=81; B=41; S=12; R=30; T=5; // Bluetooth rear Y=-S, cab clears 72+T. Bed clears R.
assert(H>=72+T+3 && B>=R+5);
 // clear roof height
throat=80; // front roof notch
rear=116; pilot=2.6; // tapped M3x0.5 in integrated pillars
// mm. H from USB-side middle screw; J rear from middle row. K width L projection M top.
Hon=53; Hoff=57; J=13; K=6; L=5; M=30;
N=75; P=57; Q=22; // centred holder, front edge Q ahead of rear screws
frontCell=84-Q; endCell=frontCell+P; tail=endCell+12; bay=N+2;
X=60-(Hon+Hoff)/2; play=.35; stroke=Hoff-Hon+2*play; pos=-stroke/2; // OFF towards plain side
stem=12; thick=L-1.6; track=stem+stroke; slotY=thick+.6;
screwY=frontCell-14; lidY=frontCell-20; hookY=endCell-7;
$fn=32;
module poly(p,h){linear_extrude(h)polygon(p);}
module box(x,y,z,w,l,h){translate([x,y,z])cube([w,l,h]);}

railY=[-63,22,90]; postZ=[20]; keyGap=.25;
module pad(w,l,h,c,r){hull()for(x=[-1,1],y=[-1,1])translate([x*(w/2-c),y*(l/2-c),0]){cylinder(r=c,h=.04);for(i=[0:6])translate([0,0,h-r+r*sin(i*15)-.02])cylinder(r=c-r+r*cos(i*15),h=.02);}}
module axis(){multmatrix([[0,0,1,0],[1,0,0,0],[0,1,0,0]])children();}
module bore(h,ang=0){rotate(ang)linear_extrude(h)hull(){circle(d=pilot);polygon([[-.9,.86],[.9,.86],[0,1.87]]);}}
module cross(y,z,through=false,ang=0){translate([43,y,z])axis()if(through)cylinder(d=3.5,h=12);else bore(12,ang);}
module usb(){translate([40,-F,E])axis()hull()for(a=[-1,1],b=[-1,1])translate([a*(plugW/2-.9),b*(plugH/2-.9),0])cylinder(r=2,h=20);}
module rail(port){difference(){union(){
// bed face on acrylic, tread zone straight, then a 45 degree flare
translate([0,rear,0])rotate([90,0,0])poly([[44.8,0],[47,0],[47,8],[52,13],[52,14],[44.8,14]],rear+88);
for(y=[-84,0,84])translate([0,y,0]){translate([55.5,0,0])pad(19,8,4,3.98,.95);
 translate([0,2.4,0])rotate([90,0,0])poly([[46,3],[55,3],[55,4],[47,12],[46,12]],4.8);}
for(t=railY)let(d=(t+65)*.0008)translate([46.95+d/2,t,13.8])pad(4.1-d,21,12.2,1.8,1.2);
box(48.5,18,13.6,3.5,8,3.4);
}for(t=railY)cross(t,20);
for(y=[-84,0,84])translate([60,y,-1])cylinder(d=3.4,h=7,$fn=48);
if(port)usb();}}

// 45 degree backlight, coordinates y+z=75. Front is open between the raked shoulders.
module post(y,h){translate([44,y,h-14])poly([[-5,-4],[-3,-6],[5.3,-6],[5.3,6],[-3,6],[-5,4]],14);}
module rake(){translate([0,13,62])rotate([-45,0,0])children();}
module wall(port){difference(){union(){
axis()hull()for(i=[0:4])let(a=i*11.25,d=1.6*(1-cos(a)),x=50.86862915+1.6*sin(a))translate([0,0,i==0?49:x-.02])linear_extrude(i==0?1.8686:.02)offset(r=4-d)offset(delta=-4)polygon([[-88,14],[rear,14],[rear,H],[-6,H],[-46,H],[-88,36]]);
// trim convex hull to pickup profile below
post(-34,H);for(y=[43,105])post(y,B);rake()post(0,-.08);
}for(y=[-34,43,105])translate([44,y,(y<0?H:B)-15])bore(16,90);
rake()translate([44,0,-15])bore(16,90);
axis()translate([0,0,37])poly([[-6,H],[34,B],[130,B],[130,99],[-6,99]],20);
for(t=railY)cross(t,20,true);for(h=postZ)cross(110,h,true);
box(48,18-keyGap,13,6,8+2*keyGap,4+keyGap);
if(port)usb();}}
module back(){difference(){union(){
linear_extrude(B)polygon(concat([[-52,116],[-52,126]], [for(i=[171:-9:135])[-47+5*cos(i),126+5*sin(i)]],[[-49.09,131],[49.09,131]], [for(i=[45:-9:0])[47+5*cos(i),126+5*sin(i)]],[[52,116],[49,116],[49,126],[47,128],[-47,128],[-49,126],[-49,116]]));
for(s=[-1,1])scale([s,1,1]){box(44.8,rear,14,5,13,12);box(44.8,104,14,4.2,13,12);}}
for(s=[-1,1])scale([s,1,1])for(h=postZ)cross(110,h,false,90);}}
module boltrow(y){for(x=[-44,44])translate([x,y,-1])cylinder(d=3.55,h=8);}
module roof(){difference(){translate([0,-26,0])pad(104,39.6,3.2,4,1.8);boltrow(-34);
 for(i=[-3:3])translate([i*9,-11,2.4])rotate(30)pad(4,5,2,1.6,.6);}}
module badge(){difference(){union(){translate([0,-29,0])pad(96,18,2,4,1.2);translate([0,-28,0])pad(74,27,3,6,1.8);}
boltrow(-34);translate([0,-29,1.2])linear_extrude(3)text("PIPÓ",font="Liberation Sans:style=Bold Italic",size=13,halign="center",valign="center");
for(s=[-1,1],i=[0:1])translate([s*(27+5*i),-28,1.35])rotate(-19)cube([2.4,11,4],center=true);}}
// Ramp in car coordinates. Flat outer surface on bed, guide integral.
module ramp(){difference(){union(){intersection(){translate([-52,0,0])axis()poly([[-6,81],[34,41],[34,45.4],[-6,85.4]],104);
// rounded side arrises with a support-free 45 degree foot on the outer face
rake()rotate([90,0,0])translate([0,0,-40])poly(concat([[-52,-1],[52,-1],[52,1.45]], [for(i=[10:10:40])[50+2*cos(i),1.45+2*sin(i)]],[[51.15,3.14],[-51.15,3.14]], [for(i=[40:-10:0])[-50-2*cos(i),1.45+2*sin(i)]]),80);}
translate([X-14,0,0])axis()poly([[5,51],[22,51],[22,54],[5,71]],28);}
box(X-track/2,J-slotY/2,45,track,slotY,34);
rake(){boltrow(0);for(s=[-1,1])translate([X+s*25,0,2.35])rotate([0,0,180])linear_extrude(2)text(s>0?"ON":"OFF",size=4.8,font="Liberation Sans:style=Bold",halign="center",valign="center");
}}}
module deck(){difference(){translate([0,82.6,0])pad(104,96.8,3.2,4,2);boltrow(43);boltrow(105);
box(-bay/2,frontCell-6,-1,bay,P+9,6);translate([0,screwY,-1])cylinder(d=3.6,h=6);}}module hatch(){difference(){translate([0,(lidY+tail-4)/2,0])pad(80,tail-4-lidY,4,8,2.6);
translate([0,screwY,-1])cylinder(d=3.5,h=7);
for(i=[0:4],k=[-1,1])translate([k*18,72+i*9,2.4])rotate(10*k)pad(26,4,3,1.9,1);
for(k=[-1,1])translate([k*34,86,2.6])pad(2.6,56,3,1.2,.6);

}}
// yz profile, rear foot goes under roof. 0.45 vertical play
module hook(){poly([[0,0],[14,0],[14,2.6],[8,2.6],[8,6.25],[0,6.25]],10);}
module guard(){difference(){translate([0,1.5,0])pad(58,21,12,9,5);translate([0,0,-1])cylinder(d=7,h=10.14);translate([0,0,9.1])cylinder(d1=7.1,d2=4.3,h=1.5);translate([0,0,10.5])cylinder(d=4.3,h=4);}}
module lock(){difference(){box(-8,-6,0,16,12,8);translate([0,0,-1])cylinder(d=pilot,h=10);}}
module stop(){difference(){box(-12,-4,0,24,8,2.6);box(-stem/2-.2,-thick/2-.2,-1,stem+.4,thick+.4,5);}}
module fork(){gap=K/2+play;poly([[-stem/2,M-3],[-gap,M-3],[-gap,M+1.6],[gap,M+1.6],[gap,M-3],[stem/2,M-3],[stem/2,69],[-stem/2,69]],thick);}

module slider(){translate([0,thick/2,0])rotate([90,0,0])fork();intersection(){hull()for(j=[-1,1])translate([8.5*j,0,61]){cylinder(r=6,h=12);for(i=[10:10:40])translate([0,0,11.98+2*sin(i)])cylinder(r=4+2*cos(i),h=.02);translate([0,0,13.98])cylinder(r=4.9,h=.02);}translate([-20,0,0])axis()poly([[-8,74.4],[8,58.4],[8,76],[-8,76]],40);}}
module vent(L,W){hull()for(x=[-1,1])translate([x*(L-W)/2,0,-1])cylinder(d=W,h=6);}
// broad one-piece side flash, fixed on the three rail screws; stock holes stay concentric
module flash(left=false){difference(){union(){for(i=[0:5])let(d=.8*(1-cos(i*16)))linear_extrude(1.2+.8*sin(i*16))offset(r=2-d)offset(delta=-2)polygon([[-76,16],[-59,16],[-47,31],[-16,31],[5,16],[100,16],[94,31],[26,31],[4,53],[-12,62],[-48,62],[-76,32]]);
translate([-27,51,1.8])pad(42,14,1.6,5,1.2);translate([53,26,1.8])pad(45,5,1.3,2,1.1);}
for(t=railY)translate([t,20,-1])cylinder(d=3.55,h=6);
for(i=[0:3])translate([-64+4*i,28+i*4,0])rotate(52)vent(11,2.5);
for(i=[0:3])translate([-1+5*i,41-i*4,0])rotate(47)vent(10,2.6);
translate([-27,51,1.65])scale([left?-1:1,1,1])linear_extrude(3)text("4WD",size=8,halign="center",valign="center",font="Liberation Sans:style=Bold Italic");
translate([-27,37,0])vent(30,3.8);translate([53,20,0])vent(42,2.4);}}
module kit(){color("#445463"){for(s=[-1,1])scale([s,1,1]){rail(s==usbSide);wall(s==usbSide);}back();translate([0,0,H])roof();ramp();translate([0,0,B])deck();translate([0,screwY,B+7.2])guard();translate([0,screwY,B-8])lock();translate([X+pos,J,48])stop();for(x=[-25,15])translate([x,hookY,B-3.05])axis()hook();}
color("#ffbc10"){translate([0,0,B+3.2])hatch();translate([X+pos,J,0])slider();translate([0,0,H+3.2])badge();for(k=[-1,1])scale([k,1,1])axis()translate([0,0,52])flash(k<0);}}
if(part=="flash_L")mirror([1,0,0])flash(true);else if(part=="flash_R")flash();else if(part=="deck")deck();else if(part=="badge")badge();else if(part=="ramp")translate([0,0,4.4/sqrt(2)])rotate([180,0,0])rotate([45,0,0])translate([0,-13,-62])ramp();else
if(part=="guard")guard();else if(part=="slider")translate([0,0,75])rotate([180,0,0])slider();else if(part=="hatch")hatch();else if(part=="hook")hook();else if(part=="lock")lock();else if(part=="stop")stop();else
if(part=="assembly")kit();
else if(part=="USB_rail")scale([usbSide,1,1])rail(true);else if(part=="plain_rail")scale([-usbSide,1,1])rail(false);
else if(part=="USB_side"||part=="plain_side")scale([part=="USB_side"?-usbSide:usbSide,1,1])translate([0,0,52])mirror([0,0,1])multmatrix([[0,1,0,0],[0,0,1,0],[1,0,0,0],[0,0,0,1]])wall(part=="USB_side");
else if(part=="rear")translate([0,0,tail])rotate([-90,0,0])back();
else if(part=="roof")roof();