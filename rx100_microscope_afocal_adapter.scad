/*
 RX100 VII afocal microscope adapter - OpenSCAD project
 Author: ChatGPT
 License: CC0 / Public Domain

 Goal:
 - Connect a Sony RX100 VII equipped with a 52 mm filter adapter ring
   to a microscope eyepiece for afocal photography.
 - No C-mount conversion: the RX100 lens stays in place.

 IMPORTANT:
 - Print orientation: microscope tube side down.
 - Use PETG or PLA+ for first prototypes.
 - Add felt/rubber tape inside eyepiece collar to avoid scratches.
 - Dimensions are intentionally conservative; measure your eyepiece and adjust.
*/

// =============================================================
// USER PARAMETERS
// =============================================================

// Common microscope eyepiece outer diameters:
// 23.2 mm for many biological microscope eyepieces
// 30.0 mm or 30.5 mm for stereo / widefield eyepieces
eyepiece_outer_diameter = 23.2;

eyepiece_clearance = 0.6;       // extra internal diameter tolerance
eyepiece_socket_depth = 28;     // depth gripping eyepiece

// RX100 filter adapter side
// Most RX100 VI/VII JJC/Kiwifotos/Lensmate adapters expose 52 mm filter thread.
// This design does NOT print a real thread; it creates a smooth 52 mm sleeve.
// Use friction, tape, or add three tiny radial screws if desired.
camera_ring_outer_diameter = 52.0;
camera_ring_clearance = 0.5;
camera_ring_socket_depth = 8;

// Optical spacing between top of eyepiece and RX100 filter ring plane.
// Start around 12-20 mm, then tune experimentally.
afocal_gap = 16;

// Wall thicknesses
wall = 3.0;
reinforcement = 3.0;

// Set screw holes for eyepiece collar
// M3 screw hole should usually be printed at 2.8-3.1 depending on printer.
use_set_screws = true;
set_screw_diameter = 3.1;
set_screw_count = 3;
set_screw_height = 13;

// Optional camera-side locking screws
use_camera_set_screws = false;
camera_set_screw_diameter = 3.1;
camera_set_screw_count = 3;
camera_set_screw_height = eyepiece_socket_depth + afocal_gap + camera_ring_socket_depth/2;

// Rendering quality
$fn = 128;

// =============================================================
// DERIVED DIMENSIONS
// =============================================================

eyepiece_inner_diameter = eyepiece_outer_diameter + eyepiece_clearance;
eyepiece_outer_shell = eyepiece_inner_diameter + 2*wall;

camera_inner_diameter = camera_ring_outer_diameter + camera_ring_clearance;
camera_outer_shell = camera_inner_diameter + 2*wall;

total_height = eyepiece_socket_depth + afocal_gap + camera_ring_socket_depth;
transition_start = eyepiece_socket_depth;
transition_end = eyepiece_socket_depth + afocal_gap;

// =============================================================
// MAIN MODEL
// =============================================================

module adapter_body() {
    difference() {
        union() {
            // Lower eyepiece collar
            cylinder(h=eyepiece_socket_depth, d=eyepiece_outer_shell);

            // Tapered transition / light baffle section
            translate([0,0,transition_start])
                cylinder(h=afocal_gap, d1=eyepiece_outer_shell, d2=camera_outer_shell);

            // Upper RX100 52 mm ring sleeve
            translate([0,0,transition_end])
                cylinder(h=camera_ring_socket_depth, d=camera_outer_shell);

            // External reinforcement rings
            translate([0,0,0])
                cylinder(h=3, d=eyepiece_outer_shell + reinforcement);
            translate([0,0,total_height-3])
                cylinder(h=3, d=camera_outer_shell + reinforcement);
        }

        // Through optical path / eyepiece bore
        translate([0,0,-0.5])
            cylinder(h=eyepiece_socket_depth + 1, d=eyepiece_inner_diameter);

        // Internal tapered light path
        translate([0,0,transition_start-0.01])
            cylinder(h=afocal_gap + 0.02,
                     d1=eyepiece_inner_diameter,
                     d2=camera_inner_diameter);

        // Camera ring sleeve bore
        translate([0,0,transition_end-0.01])
            cylinder(h=camera_ring_socket_depth + 1,
                     d=camera_inner_diameter);

        // Slight bevels / lead-ins
        translate([0,0,-0.2])
            cylinder(h=1.2, d1=eyepiece_inner_diameter + 2, d2=eyepiece_inner_diameter);
        translate([0,0,total_height-1])
            cylinder(h=1.4, d1=camera_inner_diameter, d2=camera_inner_diameter + 2);

        if (use_set_screws) {
            radial_screw_holes(
                count=set_screw_count,
                z=set_screw_height,
                hole_d=set_screw_diameter,
                length=eyepiece_outer_shell + 8
            );
        }

        if (use_camera_set_screws) {
            radial_screw_holes(
                count=camera_set_screw_count,
                z=camera_set_screw_height,
                hole_d=camera_set_screw_diameter,
                length=camera_outer_shell + 8
            );
        }
    }
}

module radial_screw_holes(count=3, z=10, hole_d=3.1, length=70) {
    for (i=[0:count-1]) {
        rotate([0,0,i*360/count])
            translate([0,-length/2,z])
                rotate([90,0,0])
                    cylinder(h=length, d=hole_d, center=true);
    }
}

// Optional: simple light baffle disc to reduce stray light.
// Print separately if needed.
module light_baffle_disc() {
    difference() {
        cylinder(h=1.2, d=camera_inner_diameter - 1);
        cylinder(h=2, d=eyepiece_inner_diameter * 0.85, center=true);
    }
}

// =============================================================
// SELECT WHAT TO RENDER
// =============================================================

adapter_body();
// Uncomment to render baffle separately:
// translate([70,0,0]) light_baffle_disc();
