// Customizable/Parametric cylindric screw container v2
// by DrJones   printables.com/@DrJones   makerworld.com/@DrJones
// license: CC-BY


// I suggest splitting into objects ( [O] button at top ),
// setting a slighly different layer height for the lid (like 0.17mm) for smoother operation,
// and print order by object (complete individual objects), maybe even with 'avoid crossing perimeters/walls'
// try octagram spiral or archimedean chords for bottom and top infill

// check to get layout for printing
for_printing=false;
/* [Size] */
//inside diameter
diameter=52;  // [0:150]
//inside full height, min 10
height=99;  // [10:200]
//lid height, min 5
lidheight=20;
//wall thickness, min. 3, also affects max knurling depth
wall=3.7; // [3:0.1:10]
//bottom and top wall thickness
bottomtop=1; // [1:0.2:6]
//chamfer size
chamfer=2; // [0:0.2:5]
//thread length, must be less than lidheight, also determines the number of turns for opening/closing
threadlen=6; //[4:50]
//clearance (tolerance)
tolerance=0.25; //[0:0.01:0.5]

/* [Primary Knurling] */
//body: use primary knurling lines?
knurl_body=false;
//lid: use primary knurling ridges?
knurl_lid=true;
//How much of the body should have knurling (in %)
height_body=93; //[0:1:100]
//How much of the body should have knurling (in %)
height_lid=80; //[0:1:100]
//body knurling direction
dir_body=0; //[0:clockwise, 1:counterclockwise]
//lid knurling direction
dir_lid=0; //[0:clockwise, 1:counterclockwise]
//body knurling angle
angle_body=35; //[0:1:70]
//lid knurling angle
angle_lid=35; //[0:1:70]
//body knurling width in % of diameter
width_body=1.5; //[0.5:0.1:10]
//lid knurling width in % of diameter
width_lid=1.5; //[0.5:0.1:10]
//body knurling depth in % of maximum possible value; try thicker wall for deeper lines
depth_body=80; //[0:5:100]
//lid knurling depth/width in % of maximum possible value; try thicker wall for deeper lines
depth_lid=80; //[0:5:100]
//body knurling line distance in % of knurling line width, 0...500%
dist_body=80;//[0:10:500]
//lid knurling line distance in % of knurling line width, 0...500%
dist_lid=80;//[0:10:500]
//line shape
shape_body=4; //[0:round, 4:sharp, 6:flat]
//line shape
shape_lid=4; //[0:round, 4:sharp, 6:flat]

/* [Secondary knurling] */
//body: use secondary knurling lines?
knurl_body2=false;
//lid: use secondary knurling ridges?
knurl_lid2=true;
//How much of the body should have knurling (in %)
height_body2=93; //[0:1:100]
//How much of the body should have knurling (in %)
height_lid2=80; //[0:1:100]
//body knurling direction
dir_body2=1; //[0:clockwise, 1:counterclockwise]
//lid knurling direction
dir_lid2=1; //[0:clockwise, 1:counterclockwise]
//body knurling angle
angle_body2=35; //[0:1:70]
//lid knurling angle
angle_lid2=35; //[0:1:70]
//body knurling width in % of diameter
width_body2=1.5; //[0.5:0.1:10]
//lid knurling width in % of diameter
width_lid2=1.5; //[0.5:0.1:10]
//body knurling depth in % of maximum possible value; try thicker wall for deeper lines
depth_body2=80; //[0:5:100]
//lid knurling depth/width in % of maximum possible value; try thicker wall for deeper lines
depth_lid2=80; //[0:5:100]
//body knurling line distance in % of knurling line width, 0...500%
dist_body2=80;//[0:10:500]
//lid knurling line distance in % of knurling line width, 0...500%
dist_lid2=80;//[0:10:500]
//line shape
shape_body2=4; //[0:round, 4:sharp, 6:flat]
//line shape
shape_lid2=4; //[0:round, 4:sharp, 6:flat]


/* [Hidden] */
$fn=96;
D=diameter+2*wall;
H=height+2*bottomtop;
head=lidheight;
maxdep=wall-.7-1-tolerance-.7;
Dscrew=max(diameter+1.4,min(D-2*max(depth_lid,depth_lid2)/100*maxdep-1.4-2-2*tolerance, D-wall-1-tolerance));


if(for_printing) {body(); translate([D,-D,head])rotate([180,0,0])lid();}
else {body();up(H-head+0.1)lid();}

module body(){difference(){
  union(){ cylinder(h=chamfer,d1=D-2*chamfer,d2=D);  up(chamfer)cylinder(h=H-chamfer-head,d=D);
    up(H-head)cscrew(Dscrew,threadlen,min(threadlen+1.5,head-bottomtop));  }
  up(bottomtop)cylinder(h=height+1,d=diameter);
  if(knurl_body)let(hh=(H-head-chamfer)*height_body/100-2*maxdep){
  intersection(){ if(height_body<100)up((H-head+chamfer)/2)rotate_extrude()translate([D/2-maxdep,0,0])
      polygon([[0,-hh/2],[0,hh/2],[10,hh/2+10],[10,-hh/2-10]]);
    knurl(D/2,H,angle=(dir_body>0?-1:1)*angle_body,r=depth_body/100*maxdep,w=width_body/100*D,dist=dist_body/100,sh=shape_body); }}
  if(knurl_body2)let(hh=(H-head-chamfer)*height_body2/100-2*maxdep){
  intersection(){ if(height_body2<100)up((H-head+chamfer)/2)rotate_extrude()translate([D/2-maxdep,0,0])
      polygon([[0,-hh/2],[0,hh/2],[10,hh/2+10],[10,-hh/2-10]]);
    knurl(D/2,H,angle=(dir_body2>0?-1:1)*angle_body2,r=depth_body2/100*maxdep,w=width_body2/100*D,dist=dist_body2/100,sh=shape_body2); }}
}}

module lid(){difference(){
  union(){  cylinder(h=head-chamfer,d=D);  up(head-chamfer)cylinder(h=chamfer,d1=D,d2=D-2*chamfer);  }
  up(-.01)cscrew(Dscrew+2*tolerance,threadlen+.2,head-bottomtop);
  if(knurl_lid)let(hh=(head-chamfer)*height_lid/100-2*maxdep){
  intersection(){ if(height_lid<100)up((head-chamfer)/2)rotate_extrude()translate([D/2-maxdep,0,0])
      polygon([[0,-hh/2],[0,hh/2],[10,hh/2+10],[10,-hh/2-10]]);
    knurl(D/2,H,angle=(dir_lid>0?-1:1)*angle_lid,r=depth_lid/100*maxdep,w=width_lid/100*D,dist=dist_lid/100,sh=shape_lid); }}
  if(knurl_lid2)let(hh=(head-chamfer)*height_lid2/100-2*maxdep){
  intersection(){ if(height_lid2<100)up((head-chamfer)/2)rotate_extrude()translate([D/2-maxdep,0,0])
      polygon([[0,-hh/2],[0,hh/2],[10,hh/2+10],[10,-hh/2-10]]);
    knurl(D/2,H,angle=(dir_lid2>0?-1:1)*angle_lid2,r=depth_lid2/100*maxdep,w=width_lid2/100*D,dist=dist_lid2/100,sh=shape_lid2); }}
//  up(head-0.8) include <Thomas-E2-Shadok.scad>;
}}

module knurl(R,h,r=.5,w=1,dist=2,angle=30,sh=0){ n=round(2*PI*R/((dist+1)*2*w)*cos(angle));
 let($fn=sh>0?sh:24+4*w)linear_extrude(height=h,twist=-h*tan(angle)/2/PI/R*360,convexity=5,slices=h/(sh>0?1:3)/cos(angle))
  for(i=[0:1:n-1])rotate([0,0,i*360/n]) translate([R+.02,0,0])scale([r*(sh>3&&sh%4>0?1/cos(180/sh):1),w/cos(angle)])
    rotate([0,0,sh==3?60:sh%4==2?90:0])circle();
}

module up(z=0) {translate([0,0,z]) children();}

module cscrew(d,h,H){ hh=min(h,H);
  cylinder(d=d,h=H-.25); up(H-.25)cylinder(h=.25,d1=d,d2=d-.5); cylinder(h=1,d1=d+2,d2=d);
  intersection(){cylinder(h=hh,d1=d+2*hh,d2=d);
    linear_extrude(hh,twist=-144*hh,convexity=5)translate([0.5,0,0])circle(d=d+1);}
}


