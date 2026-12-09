include <BOSL2/std.scad>
include <BOSL2/joiners.scad>

// one line to give the program's name and a brief idea of what it does.>
//
//    Copyright (C) 2026  James Denney, Robert L. Read
//
//    This program is free software: you can redistribute it and/or modify
//    it under the terms of the GNU Affero General Public License as
//    published by the Free Software Foundation, either version 3 of the
//    License, or (at your option) any later version.
//
//    This program is distributed in the hope that it will be useful,
//    but WITHOUT ANY WARRANTY; without even the implied warranty of
//    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
//    GNU Affero General Public License for more details.
//
//    You should have received a copy of the GNU Affero General Public License
//    along with this program.  If not, see 
//    http://www.gnu.org/licenses/.


RENDER = 1;
PI_LOGO = 0;
PUB_INV_LOGO = 1;
EXAMPLE_EXPLODED = 0; // render exploded sample components
EXAMPLE_ASSEMBLED = 0; // render example assebled components
RENDER_BOTTOM = 0;
RENDER_TOP = 1;
RENDER_FACE = 1;
RENDER_FIT_TEST = 0;
RENDER_FIRST = 1;
RENDER_SECOND = 0;
RENDER_MALE_BUCKLE=0;
RENDER_FEMALE_BUCKLE=0;
USE_RENDER_KNIFE = 0;
V_PRONGS = 1; // Theoretically, makes prongs more flexible
// Use this to scale for small, test prints...
GLOBAL_SCALE_DOWN = 2; // default = 1;

// Components macro dimenstions
height= 100;
wall_mm = 2; // This may not scale linearly if you print small
depth_mm = 50;
width_mm = 140;

generic_component_default_height = 50;


dt_angle = 30;
dt_width = 20;
dt_height = 8;
dt_knife_width= 15;
dovetail_margin_mm = 0.5; // this is the tolerance gap between the tail and cado
knife_margin_mm = 0.01;
bottom_height = 6;

screw_r1=1.9; //top of head radius
screw_r2=1; //bottom of head radius
screw_pilot=0.8;
screw_head_height=1.3;

anchor_height=depth_mm-wall_mm;
anchor_ro=2;
anchor_ri=0.8;

MIN_COMPONENT_HEIGHT = 37;

LED_r = ((3/2)+.01)*GLOBAL_SCALE_DOWN;
LED_number=LED_r/GLOBAL_SCALE_DOWN;


screw_r1_ns=screw_r1*GLOBAL_SCALE_DOWN; //top of head radius
screw_r2_ns=screw_r2*GLOBAL_SCALE_DOWN; //bottom of head radius
screw_pilot_ns=screw_pilot*GLOBAL_SCALE_DOWN;
screw_head_height_ns=screw_head_height*GLOBAL_SCALE_DOWN;

anchor_height_ns=anchor_height*GLOBAL_SCALE_DOWN;
anchor_ro_ns=anchor_ro*GLOBAL_SCALE_DOWN;
anchor_ri_ns=anchor_ri*GLOBAL_SCALE_DOWN;

faceplate_margin_mm=0.2;

logo_height_mm = 1;
logo_dim_x = 10.5;
logo_dim_y = 7;
logo_dim_x_PI = 7;
logo_dim_y_PI = 7;

// These concern chamfering
cap_margin_mm = 4;
corner_radius_mm = 2;
horizontal_radius_mm = 2;
fillet_fn = 64;

// ============================================================
// Casing Dimensions
// ============================================================

case_thickness     = 2;
sf                 = 1;
track_thickness    = 2;
track_height       = 2;
wiggle_room_factor = 1.2;

// ============================================================
// Clip Dimensions
// ============================================================

clip_length       = 24; 
clip_width        = 6.35; // extra material added to side of clip 
clip_clasp_length = 5;
prong_angle=40;

// ============================================================
// Buckle Dimensions
// ============================================================

buckle_width  = depth_mm-2*clip_width; // Buckle dimension based on the inner width of the strap connector

//  Buckle sizing
buckle_height = 9;
buckle_length = 50;

// ============================================================
// Prong Dimensions
// ============================================================

prong_length       = buckle_length - clip_length;
prong_center_width = 6; // width of the center prong
prong_center_tap   = prong_center_width/2;

prong_side_width = 3;

prong_offset       = 3; // difference between prong location and overall buckle width

cap_height_mm = dt_height + cap_margin_mm + buckle_height + wall_mm;
cap_fit_margin=0.5;
top_plate_length = width_mm - prong_length - clip_clasp_length;
buckle_case_length = prong_length + clip_clasp_length;
// Slit dimensions
slit_width = 4;
slit_margin = 20; 
 
module BOSL2_socket(dt_width, height, dt_height) {
    cuboid([0, 0, 0]) {
        tag("remove")
            attach(FRONT)
                dovetail(
                    "female",
                    slide = width_mm,
                    width = dt_width+2*wall_mm,
                    height = dt_height+wall_mm/2,
                    angle = dt_angle
                );
    }
}

module component_shell(dt_width, height, dt_height) {
    diff()
  cuboid([0,0,0]){
    attach(BACK) dovetail("male", slide=width_mm-buckle_case_length, width=dt_width+6*wall_mm, height=dt_height+wall_mm*1.5, angle=30);
    tag("remove")attach(BACK) rotate([180,0,0]) dovetail("female", slide=width_mm+1-buckle_case_length, width=dt_width, height=dt_height, angle=30, $slop=dovetail_margin_mm);
  }
}

module cut_component_shell() {
    difference() {
        component_shell(dt_width,height,dt_height);
        cube([slit_width,50,height-slit_margin*2],center = true);
    }
}

module component_dovetail(dt_width,height,dt_height) { 
    translate([0,0,0])
    diff()
      cuboid([0,0,0]){
        attach(BACK) dovetail("male", slide=width_mm - buckle_case_length, width=dt_width, height=dt_height, angle=dt_angle);
        tag("remove")attach(BACK) rotate([180,0,0]) dovetail("female", slide=width_mm-buckle_case_length, width=dt_knife_width/1.8, height=(dt_height-1.5)-1, angle=30);
      }
}
  
module cut_component_dovetail() {
    difference() {
        component_dovetail(dt_width,height,dt_height);
        cube([slit_width,50,height-slit_margin*2],center = true);
    }
}



// Used under Creative-Commons BY-SA from You Magazine by "amcmichael"
// https://youmagine.com/amcmichael
// Modified slightly by jcd


// ============================================================
// Locking Mechanism
// ============================================================

lock_length = 10;
lock_width  = 5;
lock_offset = 1.5; // the latching angle (decrease for smaller locking angle)





// ============================================================
// Rounded Edges
// ============================================================

minkowski_rad    = 2;
minkowski_height = 0.1;

$fn = 120;



// ============================================================
// Male
// ============================================================
module male_buckle(){ 
    union(){
        male_clip();
        male_prongs();
    }    
}

module v_male_buckle(){ 
    union(){
        male_clip();
        v_male_prongs();
    }    
}

// ============================================================
// Male Clip
// ============================================================
module male_clip(){
   

    // Base of clip and start of prongs
    minkowski(){
        translate([
            clip_length + minkowski_rad,
            minkowski_rad,
            0
        ])
            cube([
                clip_clasp_length - 2*minkowski_rad,
                buckle_width + 2*(clip_width-minkowski_rad)-wall_mm,
                buckle_height - minkowski_height
            ]);
        
        cylinder(
            r = minkowski_rad,
            h = minkowski_height
        );
    } 
}


// ============================================================
// Male Prongs
// ============================================================

module male_prongs(){
    
    // Side 1: prong
    translate([
        clip_length + clip_clasp_length,
        prong_offset,
        0
    ])
        cube([
            prong_length,
            prong_side_width,
            buckle_height
        ]);    
    
    
    // Side 1: locking mechanism
    locking_mechanism(); 
    
    
    // Side 2: prong
    translate([
        clip_length + clip_clasp_length,
        buckle_width + 2*clip_width
            - prong_side_width
            - prong_offset,
        0
    ])
        cube([
            prong_length,
            prong_side_width,
            buckle_height
        ]);
    
    
    // Side 2: locking mechanism
    translate([
        0,
        buckle_width + 2*clip_width,
        0
    ])
        mirror([0, 1, 0])
            locking_mechanism();
    
}


module v_male_prongs(){
    
    // Side 1: prong
    translate([clip_length + clip_clasp_length/2, prong_offset + sin(prong_angle) * prong_length - lock_width*sin(prong_angle)+.1, 0])
    
        rotate([0,0,-prong_angle])
            cube([prong_length, prong_side_width, buckle_height]);    
    
    
    // Side 1: locking mechanism
    locking_mechanism(); 
    
    
    // Side 2: prong
    translate([clip_length + clip_clasp_length, buckle_width + 2*clip_width - prong_side_width -prong_offset - sin(prong_angle) * prong_length + lock_width*cos(prong_angle),0])
            
        rotate([0,0,prong_angle])
            cube([prong_length, prong_side_width, buckle_height]);
    
    
    // Side 2: locking mechanism
    translate([
        0,
        buckle_width + 2*clip_width,
        0
    ])
        mirror([0,1,0])
            locking_mechanism();
}
// ============================================================
// Locking Mechanism
// ============================================================

module locking_mechanism(){
    
    vert_pos = prong_offset - 3;
    
    hull(){
        
        // Main locking section
        translate([
            buckle_length + clip_clasp_length - 11,
            vert_pos,
            0
        ])
            linear_extrude(buckle_height)
                polygon(points = [
                    [0, 0],
                    [lock_length, 0],
                    [lock_length+lock_offset, lock_width],
                    [lock_offset, lock_width]
                ]); 
        
        
        // Rounded end
        translate([
            buckle_length + clip_clasp_length,
            6 + vert_pos,
            0
        ])
            cylinder(
                r = 2,
                h = buckle_height
            ); 
        
        
        // Rounded transition
        translate([
            buckle_length + clip_clasp_length,
            2.8,
            0
        ])
            rotate([0, 0, 60])
                scale([1, 0.5])                 
                    linear_extrude(
                        height = buckle_height
                    )
                        circle(d = 6);
    }
}
// END INCLUDED CODE

// ---------------------------------------------------------
// Chamfered exterior corners - jcd
//
// Chamfers the 4 vertical outside corners only.
// Top and bottom faces remain square for mating.
// ---------------------------------------------------------

// Ask AI if this can be rewritten using BOSL
module vertical_corner_chamfer(
size_x,
    size_y,
    size_z,
    corner_radius_mm,
    fn = 64) 
{

    linear_extrude(height = size_z)
        offset(r = corner_radius_mm, $fn = fn)
            offset(delta = -corner_radius_mm)
                square(
                    [
                        size_x,
                        size_y
                    ],
                    center = true
                );
}

// TODO: look for a more convenient "chamfer" function from BOSL
module horizontal_top_chamfer(
    size_x,
    size_y,
    size_z,
    radius,
    fn = 64
) {

    intersection() {

        rotate([90,0,0])
        linear_extrude(
            height = size_y,
            center = true
        )
        polygon(
            concat(

                // Bottom-left
                [[-size_x/2, 0]],
                // Bottom-right
                [[size_x/2, 0]],
                // Right vertical wall
                [[size_x/2, size_z-radius]],
                // Right top quarter-circle
                [for (i = [0:fn/4])
                    [size_x/2-radius + radius*cos(                i*90/(fn/4)), size_z-radius +                radius*sin(i*90/(fn/4))]
                ],
                // Top
                [[-size_x/2+radius, size_z]],

                // Left top quarter-circle
                [for (i = [0:fn/4])
                        [-size_x/2+radius - radius                    *sin(i*90/(fn/4)), size_z-                    radius + radius*cos(i*90/(                    fn/4))]
                ]
                )
            );

        rotate([90,0,90])
        linear_extrude(
            height = size_x,
            center = true
        )
        polygon(
            concat(
                // Bottom-left
                [[-size_y/2, 0]],
                // Bottom-right
                [[size_y/2, 0]],
                // Right vertical wall
                [[size_y/2, size_z-radius]],
                // Right top quarter-circle
                [for (i = [0:fn/4])
                        [size_y/2-radius + radius*                    cos(i*90/(fn/4)), size_z-                    radius + radius*sin(i*90/(                       fn/4))]
                ],
                // Top
                [[-size_y/2+radius, size_z]],

                // Left top quarter-circle
                [for (i = [0:fn/4])
                        [-size_y/2+radius - radius                    *sin(i*90/(fn/4)), size_z-                    radius + radius*cos(i*90/(                    fn/4))]
                ]
            )
        );
    }
}
module horizontal_bottom_chamfer(
    size_x,
    size_y,
    size_z,
    radius,
    fn = 64
) {

    intersection() {

        rotate([90,0,0])
        linear_extrude(
            height = size_y,
            center = true)
        
        polygon(
            concat(

                // Top-left
                [[-size_x/2, size_z]],
                // Top-right
                [[size_x/2, size_z]],
                // Right vertical wall
                [[size_x/2, radius]],
                // Right bottom quarter-circle
                [for (i = [0:fn/4])
                        [size_x/2-radius + radius*cos(i*90/(fn/4)), radius - radius*sin(i*90/(fn/4))]
                ],
                // Bottom
                [[-size_x/2+radius, 0]],
                // Left bottom quarter-circle
                [for (i = [0:fn/4])
                        [-size_x/2+radius - radius*sin                    (i*90/(fn/4)), radius - radius                    *cos(i*90/(fn/4))]
                ]
            )
        );

        rotate([90,0,90])
        linear_extrude(
            height = size_x,
            center = true
        )
        polygon(
            concat(
                // Top-left
                [[-size_y/2, size_z]],
                // Top-right
                [[size_y/2, size_z]],
                // Right vertical wall
                [[size_y/2, radius]],
                // Right bottom quarter-circle
                [for (i = [0:fn/4])
                        [size_y/2-radius + radius*cos(                    i*90/(fn/4)), radius - radius*                    sin(i*90/(fn/4))]
                ],

                // Bottom
                [[-size_y/2+radius, 0]],
                // Left bottom quarter-circle
                [for (i = [0:fn/4])
                        [-size_y/2+radius - radius*sin                    (i*90/(fn/4)), radius - radius                    *cos(i*90/(fn/4))]
                ]
            )
        );
    }
}


// TODO: Rewrite with fewer magic numbers
module finger_indentation_knife() {
// scaled to make an oval/ellipse instead of pure circle
    scale([7.5, 4, 11.5])
        linear_extrude(height = .66)
            circle(r = 1, $fn = 100);
}

module finger_indentation() { 
    difference() {
        scale([7.5, 4, 11.5])
        linear_extrude(height = .6)
            circle(r = 1, $fn = 100);
        
        translate([0,wall_mm,0])
        scale([7.5, 4, 11.5])
        linear_extrude(height = .6)
            circle(r = 1, $fn = 100);
        
    }
}

module generic_female_buckle(height_mm) {


    difference() {

        intersection() {

            vertical_corner_chamfer(
                buckle_case_length,
                depth_mm,
                height_mm,
                corner_radius_mm,
                fillet_fn
            );

            horizontal_top_chamfer(
                buckle_case_length,
                depth_mm,
                height_mm,
                horizontal_radius_mm,
                fillet_fn
            );
        }
        
   // Interior cavity + open negative-X wall
        translate([
        -buckle_case_length/2-.1,
        -depth_mm/2 + wall_mm,
      0
        ])
        cube([
        buckle_case_length - wall_mm+.1,
        depth_mm - 2*wall_mm,
        height_mm - wall_mm
        ]);
        
        // TODO: Remove these "magic numbers"
        Z_TRANSLATE = 4; // this is to give more space for the fingers
        translate([3.75,depth_mm/2,Z_TRANSLATE])
        scale([7.5, 4,11.5]) 
        linear_extrude(height =2)
        circle(r = 1, $fn = 100);
        translate([3.75,-depth_mm/2,Z_TRANSLATE])
        scale([7.5, 4,11.5]) 
        linear_extrude(height =2)
        circle(r = 1, $fn = 100); 
    //
//        translate([3.75,depth_mm/2,5])
//        finger_indentation_knife();
//        
//        translate([3.75,-depth_mm/2,5])
//        finger_indentation_knife();
    }
    
    // These two adds back material to seal up the finger 
    // indentation when the component is buckled.
    translate([3.75,depth_mm/2-wall_mm,4])
    finger_indentation();
    
    translate([3.75,-depth_mm/2+wall_mm,4])
    rotate([0,0,180])
    finger_indentation();
}
    
module PubInv_logo(){
    rotate([90,0,-90])
    color("#003e00")
    linear_extrude(height = logo_height_mm)
    resize([logo_dim_x,logo_dim_y], auto=true)
    import("RSVG_LOGO_PUBINV.svg", center=true);
    
    }

module PI_logo(){
    rotate([90,0,-90])
    color("#003e00")
    linear_extrude(height = logo_height_mm)
    resize([logo_dim_x_PI,logo_dim_y_PI], auto=true)
    import("RSVG_LOGO_PI.svg", center=true);
    
    }
module top_end_plate(
) {
    difference() {
        translate([(-prong_length-clip_clasp_length)/2,0,0])
        intersection() {
      
        vertical_corner_chamfer(top_plate_length,       depth_mm, cap_height_mm - cap_fit_margin, corner_radius_mm      , fillet_fn);

        horizontal_top_chamfer( top_plate_length,       depth_mm, cap_height_mm - cap_fit_margin,                      horizontal_radius_mm,                       fillet_fn);
         }

        // Interior cavity
        translate([-top_plate_length/2 + wall_mm,
        -depth_mm/2 + wall_mm, wall_mm])
        
        cube([top_plate_length - 2*wall_mm,
            depth_mm - 2*wall_mm, cap_height_mm - cap_fit_margin - 2*           wall_mm]);
     
  

         translate([-wall_mm/2,0,0])
         rotate([90,0,90])
            BOSL2_socket(dt_width, height,                      dt_height);
    }
        translate([-buckle_case_length/2,0,0])
        rotate([90,0,90])
            cut_component_shell();

    // Male buckle
    translate([prong_length/2 - clip_clasp_length,
        -(buckle_width/2) - clip_width,
        dt_height + cap_margin_mm-1])
    
    
if (V_PRONGS) {
    v_male_buckle();
    }    else {
    male_buckle();
              }
              
if (PI_LOGO) {         
    translate([-width_mm/2+.15, depth_mm/2-logo_dim_x_PI/1.1, cap_height_mm-logo_dim_y_PI/1.1])          
    PI_logo();
    }   else{
            }  
if (PUB_INV_LOGO) {         
    translate([-width_mm/2+.15, depth_mm/2-logo_dim_x/1.5, cap_height_mm-logo_dim_y/1.1])          
    PubInv_logo();
    }   else{
            } 
          
}


module bottom_end_plate() {

    union() {

        // Rounded bottom cap body
        translate([0,0,-bottom_height])
        intersection() {

            vertical_corner_chamfer(
                width_mm,
                depth_mm,
                bottom_height,
                corner_radius_mm,
                fillet_fn
            );

            horizontal_bottom_chamfer(
                width_mm,
                depth_mm,
                bottom_height,
                corner_radius_mm,
                fillet_fn
            );
        }

        translate([-buckle_case_length/2,0,0])
        rotate([90,0,90])
        cut_component_dovetail();
        
        translate([(width_mm/2)-(prong_length + clip_clasp_length)/2,0,-cap_fit_margin])
        generic_female_buckle(cap_height_mm);
    }
}

///////////// USE OR REWRITE THESE (BELOW HERE) /////

module m2_screw_tap() {
    translate([0,-screw_head_height_ns,0])
    rotate([-90,0,0])
    cylinder(screw_head_height_ns+.1,screw_r2_ns,screw_r1_ns);
    translate([0,-screw_head_height_ns*2,0])
    rotate([-90,0,0])
    cylinder(wall_mm,screw_pilot_ns,screw_pilot_ns);
    }

    

module m2_screw_anchor (){
    difference(){
        rotate ([90,0,0])
        cylinder(anchor_height, anchor_ro_ns, anchor_ro_ns);
        translate([0,.5,0])
        rotate([90,0,0])
        cylinder(anchor_height+1, anchor_ri_ns, anchor_ri_ns);
                }
    translate([-anchor_ro/2,-anchor_height+wall_mm,anchor_ro-anchor_ri/2])
        cube([wall_mm,anchor_height-wall_mm,anchor_ro_ns*2]);
    }


module blank_face_plate(height_mm) {
    
    assert(height_mm >= MIN_COMPONENT_HEIGHT, str("ERROR: height_mm must be at least: ",MIN_COMPONENT_HEIGHT));
    
    color([1.0,1.0,0,0.5])
    difference () {
        cube([width_mm-buckle_case_length-wall_mm*2-1-faceplate_margin_mm,wall_mm, height_mm - wall_mm*2-dt_height-faceplate_margin_mm],true);
        translate([(width_mm-buckle_case_length-wall_mm*2-1)/2-3*screw_r1_ns, -wall_mm/2,
            (height_mm-wall_mm*2-dt_height)/2-2*screw_r1_ns])
        rotate([180,0,0])
                 m2_screw_tap();
        
        mirror([1,0,0])
        translate([
            (width_mm-buckle_case_length-wall_mm*2-1)/2-3*screw_r1_ns, -wall_mm/2,
            (height_mm-wall_mm*2-dt_height)/2-2*screw_r1_ns
        ])
        rotate([180,0,0])
                 m2_screw_tap();

        mirror([0,0,1])
        translate([
            (width_mm-buckle_case_length-wall_mm*2-1)/2-3*screw_r1_ns, -wall_mm/2,
            (height_mm-wall_mm*2-dt_height)/2-2*screw_r1_ns
        ])
        rotate([180,0,0])
                 m2_screw_tap();

        mirror([1,0,0])
        mirror([0,0,1])
        translate([
            (width_mm-buckle_case_length-wall_mm*2-1)/2-3*screw_r1_ns, -wall_mm/2,
            (height_mm-wall_mm*2-dt_height)/2-2*screw_r1_ns
        ])
        rotate([180,0,0])
                 m2_screw_tap();
        
        
    

                   }
}

module LED_cutout(){
    translate([0,wall_mm/2+.1,0])
    rotate([90,0,0])
    cylinder(wall_mm+.2,LED_r,LED_r);
    }

module LED_faceplate(height_mm) {
    LED_positions = [
    [-12, -8],
    [-6, 0],
    [0, 8],
    [6, 0],
    [12, -8]
];
    union() {
    difference() {
    blank_face_plate(height_mm);
        for (pos = LED_positions) {
            translate([pos[0], 0, pos[1]])
                LED_cutout();
        
            }
    
        }
        
        for (i = [0 : len(LED_positions)-1]) {

        translate([
            LED_positions[i][0] - LED_number*2,
            -wall_mm/2+.15,
            LED_positions[i][1]
        ])

        rotate([90,0,0])
        color("blue")
        linear_extrude(height = 0.5)
            text( str(i+1), size = LED_number*2, halign = "right", valign = "center"
            );
        }
    }
}


module generic_component (height_mm) {
    
    assert(height_mm >= MIN_COMPONENT_HEIGHT, str("ERROR: height_mm must be at least: ",MIN_COMPONENT_HEIGHT));    
  
    difference() {

        // Main body with chamfered vertical outside corners
        vertical_corner_chamfer(
            width_mm,
            depth_mm,
            height_mm,
            2
        );
        

        translate([-50/2+10,0,height/2])
        rotate([90,0,90])
        cube([slit_width,50,height-slit_margin*2],center = true);

        // Interior cavity
        translate([-width_mm/2 + wall_mm, -         depth_mm/2 + wall_mm,wall_mm])
        cube([width_mm - 2*wall_mm, depth_mm - 2*       wall_mm, height_mm - 2*wall_mm]);

        // recess for male buckle
         translate([width_mm/2-buckle_case_length,-depth_mm/2-1,-1])
        
         cube([buckle_case_length+.1,depth_mm+2,cap_height_mm+1]);
         
         //faceplate cutout
         translate([-buckle_case_length/2,depth_mm/2-wall_mm/2, height_mm/2+(dt_height)/2]) 
         cube([width_mm-buckle_case_length-wall_mm*2-1,wall_mm+1, height_mm - wall_mm*2-dt_height], true);
        
        //BOSL2 Socket
    rotate([90,0,90])
        BOSL2_socket(dt_width, height_mm, dt_height);
        
        // Finger Indentation
    translate([(width_mm/2)-(prong_length)/2 + 1,depth_mm/2,cap_height_mm-cap_fit_margin])
        finger_indentation_knife();
        
    translate([(width_mm/2)-(prong_length)/2 + 1,-depth_mm/2,cap_height_mm-cap_fit_margin])
        finger_indentation_knife();
    }
    
    translate([(width_mm/2)-(prong_length)/2 +1,depth_mm/2-wall_mm,cap_height_mm])
        finger_indentation();
    
    translate([(width_mm/2)-(prong_length)/2 +1,-depth_mm/2+wall_mm,cap_height_mm])
    rotate([0,0,180])
        finger_indentation();
    
    
    //Female BOSL2 Dovetail shell
    translate([-buckle_case_length/2,0,0])
    rotate([90,0,90])
    cut_component_shell();
    
    //male BOSL dovetail
    translate([-buckle_case_length/2,0,height_mm])
    rotate([90,0,90])
    difference() {
        cut_component_dovetail();
        cube([slit_width,depth_mm,height-slit_margin*2],center = true);
    }
    difference() {
    //Female Buckle
    translate([(width_mm/2)-(prong_length + clip_clasp_length)/2,0,height_mm-cap_fit_margin])
        generic_female_buckle(cap_height_mm);
        
    }
    // Male buckle
    translate([prong_length/2 - clip_clasp_length,
        -(buckle_width/2) - clip_width,
        dt_height + cap_margin_mm-1])
    
    if (V_PRONGS) {
        v_male_buckle();
    } else {
        male_buckle();
    }
        
    // screw anchor
    
    // TODO: Explain these variable
    x = (width_mm-buckle_case_length-wall_mm*2-1)/2;
    xb = buckle_case_length/2;
    xd = 3*screw_r1_ns;
    zb = height_mm/2+(dt_height)/2;
    zd = 2*screw_r1_ns;
    z = (height_mm - wall_mm*2-dt_height)/2;
    y = depth_mm/2-wall_mm;
    
    translate([-xb-x+xd, y, zb+z-zd])
    m2_screw_anchor();
        
    translate([-xb+x-xd, y, zb+z-zd])
    m2_screw_anchor();
        
    translate([-xb+x-xd, y, zb-z+zd])
    rotate([0,90,0])
    m2_screw_anchor();
    
    translate([-xb-x+xd, y, zb-z+zd])
    rotate([0,-90,0])
    m2_screw_anchor();
    
if (PI_LOGO) {         
    translate([-width_mm/2+.15, depth_mm/2-logo_dim_x_PI/1.1, height_mm-logo_dim_y_PI/1.1])          
    PI_logo();
    }   else{
            }  
if (PUB_INV_LOGO) {         
    translate([-width_mm/2+.15, depth_mm/2-logo_dim_x/1.5, height_mm-logo_dim_y/1.1])PubInv_logo();
    }   else{
            } 
        
}

module generic_component_faceplate(height_mm){
   
    union(){
        generic_component(height_mm);
        translate([-buckle_case_length/2, depth_mm/2-wall_mm/2, height_mm/2+(dt_height)/2])
                rotate([180,0,0])
        color("yellow",0.5)
        blank_face_plate(height_mm);
        
        }
    }

module render() {
    scale([1/GLOBAL_SCALE_DOWN,1/GLOBAL_SCALE_DOWN,1/GLOBAL_SCALE_DOWN])
    union() {
        if (RENDER) { 
            if (RENDER_MALE_BUCKLE)
                translate([200,0,0])
                male_buckle();
            
            if (RENDER_FEMALE_BUCKLE)
                rotate([0,0,180])
                translate([-275,-38,0]) // space out for looks
                female_buckle();
           

            if (RENDER_BOTTOM) {
                    // Bottom cap
                translate([30,0,0])
                bottom_end_plate();
            }

            if (RENDER_FIRST) {
                // First component
                translate([0,0,0])
                color("#138FAE")
                generic_component(generic_component_default_height);
            }

            if (RENDER_SECOND) {
             // Second component

              translate([0,0,50])
              generic_component(MIN_COMPONENT_HEIGHT);
                translate([-buckle_case_length/2, depth_mm/2-wall_mm/2, generic_component_default_height+MIN_COMPONENT_HEIGHT/2+(dt_height)/2])
                rotate([180,180,0])
                color("yellow", .5)
                LED_faceplate(MIN_COMPONENT_HEIGHT);
            }
            
          
            
            if (RENDER_TOP) {
                // Top cap
                translate([-50,0,generic_component_default_height+MIN_COMPONENT_HEIGHT])
                top_end_plate();
            }
            
            if (RENDER_FACE){
                translate([-buckle_case_length/2, depth_mm/2-wall_mm/2, generic_component_default_height/2+(dt_height)/2])
                rotate([180,180,0])
                LED_faceplate(generic_component_default_height);
            }
            // Exploded Preview
            if (EXAMPLE_EXPLODED){
                translate([-width_mm*2+buckle_case_length,0,generic_component_default_height+MIN_COMPONENT_HEIGHT])
                color("#E4A706")
                top_end_plate();
                
                translate([-width_mm,0,50])
              color("#5D6F1C")
              generic_component(MIN_COMPONENT_HEIGHT);
                
                translate([-buckle_case_length/2-width_mm, depth_mm/2-wall_mm/2+40, generic_component_default_height+MIN_COMPONENT_HEIGHT/2+(dt_height)/2])
                rotate([180,180,0])
                color("#33A7E4", .75)
                LED_faceplate(MIN_COMPONENT_HEIGHT);
                
                translate([0,0,0])
                color("#2E4828")
                generic_component(generic_component_default_height);
               
                
                translate([-buckle_case_length/2, depth_mm/2-wall_mm/2+30, generic_component_default_height/2+(dt_height)/2])
                rotate([180,0,0])
                blank_face_plate(generic_component_default_height);
                
                translate([40,0,0])
                color("#E4A706")
                bottom_end_plate();
                
                }
                
                // Assembled Preview
                if (EXAMPLE_ASSEMBLED){
                translate([200,0,generic_component_default_height+MIN_COMPONENT_HEIGHT])
                color("#97CDD8")
                top_end_plate();
                
                translate([200,0,50])
              color("#F9E6D1")
              generic_component(MIN_COMPONENT_HEIGHT);
                    
                translate([-buckle_case_length/2+200, depth_mm/2-wall_mm/2, generic_component_default_height+MIN_COMPONENT_HEIGHT/2+(dt_height)/2])
                rotate([180,180,0])
                color("#75C7D3", .5)
                LED_faceplate(MIN_COMPONENT_HEIGHT);
                
                translate([200,0,0])
                color("#138FAE")
                generic_component(generic_component_default_height);
               
                
                translate([-buckle_case_length/2+200, depth_mm/2-wall_mm/2, generic_component_default_height/2+(dt_height)/2])
                rotate([180,0,0])
                blank_face_plate(generic_component_default_height);
                
                translate([200,0,0])
                color("#97CDD8")
                bottom_end_plate();
                
                }
        }
    }
}


if (USE_RENDER_KNIFE) {
    difference() {
        render();
        translate([0,300/2,0])
        cube([300,300,300],center=true);
    }
} else {
    render();
}

PublicInvention_logo();