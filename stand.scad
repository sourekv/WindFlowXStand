// WindFlowXStand - desk stand for MECHANIC WindFlow X
//
// The extractor hangs between two arms on its two included knurled thumb
// screws (M4 x 16), which go through the arms into its side faces. The holes
// there are blind and have no thread: open the extractor, drill them through
// (4.5 mm) and glue a low square nut M4 (DIN 562) on the inside of each wall.
// The screws are the tilt pivot and the tilt lock: loosen, tilt, tighten.
//
// Design language follows the extractor: flat faces, straight lines,
// 45-degree chamfered edges and cut corners, an octagonal base and grooves
// echoing the exhaust grille. Print in silver / aluminium-grey matte filament.
//
// Coordinates: X forward (fan direction), Y across, Z up.
// Origin = pivot axis (centre between the screws).
//
// Shared library OpenscadPrintLib, found through OPENSCADPATH (see README)
use <OpenscadPrintLib/holes/counterbore.scad>   // base: socket head counterbores
use <OpenscadPrintLib/holes/countersink.scad>   // base: countersunk variant
use <OpenscadPrintLib/holes/bridged_hole.scad>  // arms: horizontal M3 holes
use <OpenscadPrintLib/holes/nut_pockets.scad>   // arms: square nut pockets with bolt holes
use <OpenscadPrintLib/chamfers/extrude.scad>   // chamfered_extrude: arms, base
use <OpenscadPrintLib/chamfers/rect.scad>      // chamfered_rect: base outline, extractor

/* [View] */
// what to show: the assembly, or a part in its print position
part = "print_all";     // [assembly, print_all, base, arm_right, arm_left, arms]
// show the M3 bolts and nuts in the assembly
show_hardware = true;
// show the extractor in the assembly
show_device = true;
// preview only: + = tilted further down (the fan face itself already looks down)
tilt = 0;              // [-30:5:30]

/* [Extractor] */
// ---------- extractor (ESTIMATES from photos - replace with measured values) ----------
// Seen from the side (screw face): long box, exhaust cap at the back, the fan
// sits on a slanted front face that looks forward and down.
body_t     = 66;       // distance between the two screw faces (outside) - measure to 0.1 mm
body_w     = 74;       // height of the side face (top to bottom at the back)
body_len   = 135;      // length along the top edge, exhaust end to front edge, fan ring excluded
hole_back  = 11;       // screw hole: distance from the exhaust end
hole_off   = 18;       // screw hole: + = above the middle of the side face (fan facing down)
fan_angle  = 35;       // fan axis below horizontal when the body is level
fan_face   = 70;       // length of the slanted fan face (from the top front edge down)
top_ch     = 4;        // chamfer between the top and the fan face
fan_d      = 62;       // fan ring outer diameter
fan_len    = 6;        // how far the fan ring sticks out
cap_len    = 22;       // exhaust cap (separate section at the back)
body_chamfer = 6;      // chamfer of the long edges
fin_pitch  = 5;        // exhaust grille
fin_depth  = 4;
// USB-C port on the RIGHT side face (seen from the front, i.e. +Y) - GUESS, measure
usb_x      = 74;       // port centre: distance from the exhaust end
usb_z      = 12;       // port centre: distance from the bottom edge
usb_plug   = [12.5, 26, 6.5];  // plug overmold: along body, sticking out, height
usb_drop   = 30;       // cable hanging down from the plug (preview)
/* [Screws] */
// ---------- screws ----------
screw_d    = 4.5;      // clearance for the thumb screws M4 x 16 (ISO 273 medium: 4.5)
head_d     = 14;       // knurled head diameter
side_gap   = 0.4;      // gap between contact ring and extractor face, each side

/* [Stand] */
// ---------- style ----------
ch         = 1.5;      // edge chamfer of all parts (the extractor has soft chamfered edges)

// ---------- arms ----------
pivot_h    = 100;      // pivot height above the desk
arm_t      = 6;        // arm thickness (thread 16 - arm_t - ring_h - side_gap = 8.6 mm in the extractor)
tip_w      = 26;       // arm width around the screw
tip_cut    = 7;        // cut corners at the arm tip
knee       = 30;       // straight upper part below the pivot, then the arm flares
foot_front = 6;        // arm foot front end (from the pivot) - arms lean back so the
foot_back  = -64;      //   area in front of / below the pivot stays free for the USB plug
ring_od    = 20;       // contact ring on the inner face of the arm: the arm presses
ring_id    = 10;       //   on the extractor only here, at a defined radius
ring_h     = 1;        //   how far the ring stands out (the rest of the arm keeps this gap)

// ---------- arm to base joint: 2x M3 per arm, square nut in a pocket ----------
foot_flange = 6;       // the arm foot thickens inward to hold the nuts
flange_h   = 14;       // full-thickness height of the foot, then a 45-degree taper
bolt_x     = [-44, -4];  // bolt positions along the foot (from the pivot)
m3_d       = 3.4;      // M3 clearance hole
nut_s      = 5.8;      // M3 square nut DIN 562 (5.5 x 1.8) + clearance
nut_t      = 2.2;
nut_z      = 4.5;      // nut centre above the arm bottom
bolt_depth = 10;       // M3 hole depth into the arm
// bolt head: socket = cylinder head M3x12 (ISO 4762) in a counterbore,
//            countersunk = M3x14 (ISO 10642) in a 90-degree countersink
head_type  = "socket"; // [socket, countersunk]
cb_d       = 6.4;      // counterbore for the socket head, from below the base
cb_h       = 3.2;      // keep a multiple of layer_h (bridge layers sit above it)
layer_h    = 0.2;      // slicer layer height: counterbore roofs print as two bridge layers
// true: bridge layers modelled (any slicer). false: plain counterbore, turn on
// "Bridge counterbore holes" in OrcaSlicer / Bambu Studio instead.
bridge_in_model = true;
cs_d       = 6.6;      // countersink diameter at the base bottom (head 6.0 + clearance)
cs_sink    = 0.3;      // countersunk head sits this much below the bottom surface
socket_d   = 1;        // arms sit in 1 mm deep sockets in the base
socket_gap = 0.25;     // clearance around the foot in the socket

// ---------- base ----------
base_t     = 9;
base_back  = 74;       // behind the pivot
base_front = 95;       // in front of the pivot (centre of gravity is ~55 mm ahead)
base_margin= 16;       // base reaches this far beyond the arms on each side
base_cut   = 18;       // cut corners of the octagonal base
grooves    = 4;        // grille-like grooves at the back of the base (0 = none)
groove_w   = 2;
groove_p   = 4.5;      // groove pitch
groove_d   = 1;
foot_pad_d = 10.5;     // recesses for stick-on rubber feet: diameter (0 = none)
foot_pad_h = 1.2;      //   depth
foot_pad_edge = 8;     //   minimum distance from the pad edge to the nearest base edge (also the cut corners)

/* [Hidden] */
$fn = 64;
eps = 0.01;

inner    = body_t + 2*(side_gap + ring_h);  // clear width between the arm faces
outer    = inner + 2*arm_t;
base_w   = outer + 2*base_margin;
base_top = -pivot_h + base_t;
arm_bot  = base_top - socket_d;                  // bottom of the arm feet
foot_y0  = inner/2 - foot_flange;                // right arm foot spans y = foot_y0 .. inner/2 + arm_t
bolt_y   = (foot_y0 + inner/2 + arm_t) / 2;      // bolts in the middle of the foot

// ---------- arm (side view in X-Z, extruded along Y) ----------
module arm_2d() {
    polygon([
        [foot_back, arm_bot], [foot_front, arm_bot],
        [tip_w/2, -knee],
        [tip_w/2, tip_w/2 - tip_cut], [tip_w/2 - tip_cut, tip_w/2],
        [-(tip_w/2 - tip_cut), tip_w/2], [-tip_w/2, tip_w/2 - tip_cut],
        [-tip_w/2, -knee]
    ]);
}

// right arm (+Y); the left arm is its mirror image
module arm_r() {
    difference() {
        union() {
            // plate: rotate([90,0,0]) puts profile y on Z and extrudes toward -Y
            translate([0, inner/2 + arm_t, 0])
                rotate([90, 0, 0]) chamfered_extrude(arm_t, ch) arm_2d();
            // foot flange on the inner side, 45-degree taper on top; cut from a
            // plate as thick as plate + flange with the same chamfers, so its
            // edges run flush with the plate edges (no ledge past the chamfer)
            intersection() {
                translate([0, inner/2 + arm_t, 0]) rotate([90, 0, 0])
                    chamfered_extrude(arm_t + foot_flange, ch) arm_2d();
                // long enough to reach past the slanted front edge of the arm (up to
                // tip_w/2), else the flange ends in a flat cut instead of that edge
                translate([foot_back - 1, 0, 0]) rotate([90, 0, 90]) linear_extrude(height = tip_w/2 - foot_back + 2)
                    polygon([[foot_y0, arm_bot], [inner/2 + arm_t, arm_bot],
                             [inner/2 + arm_t, arm_bot + flange_h + foot_flange + arm_t],
                             [foot_y0, arm_bot + flange_h]]);
                // edge chamfer along the 45-degree taper: a chamfered plate sheared so
                // its top face lies in the taper plane; it meets the plate edge chamfer
                // and the flange top chamfer, so the chamfer runs on without a step
                taper_k = arm_bot + flange_h - foot_y0;   // taper plane: z = y + taper_k
                sh_h = flange_h + foot_flange + arm_t + 10;
                multmatrix([[1, 0, 0, 0], [0, 1, -1, sh_h - taper_k], [0, 1, 0, 0], [0, 0, 0, 1]])
                    chamfered_extrude(sh_h, ch, 0) arm_2d();
            }
            // contact ring on the inner face, chamfered edge
            translate([0, inner/2 + eps, 0]) rotate([90, 0, 0]) difference() {
                cylinder(d1 = ring_od, d2 = ring_od - 2*ring_h*0.8, h = ring_h + 2*eps);
                translate([0, 0, -1]) cylinder(d = ring_id, h = ring_h + 2);
            }
        }
        // thumb screw hole with chamfered ends
        rotate([90, 0, 0]) cylinder(d = screw_d, h = outer + 20, center = true);
        for (y = [inner/2 - ring_h, inner/2 + arm_t]) translate([0, y, 0]) rotate([90, 0, 0])
            cylinder(d1 = screw_d + 2.4, d2 = screw_d - 0.1, h = 2.4, center = true);
        // M3 bolt holes and square nut pockets (open toward the inside):
        // library nut_pocket "standing" (its bolt along X, slot toward +Z)
        // turned so the bolt runs along +Z and the slot opens toward -Y
        // (= up in arm_print); the bolt hole is centred on the nut and long
        // enough to reach 1 mm below the arm bottom and bolt_depth above it
        for (x = bolt_x)
            translate([x, bolt_y, arm_bot + nut_z])
                multmatrix([[0, -1, 0, 0], [0, 0, -1, 0], [1, 0, 0, 0], [0, 0, 0, 1]])
                    nut_pocket("square", s = nut_s, t = nut_t, open_len = bolt_y - foot_y0 + 1,
                               d = m3_d, l = 2 * max(nut_z + 1, bolt_depth - nut_z), layer_h = layer_h,
                               orient = "standing");
    }
}

module arm(s) { if (s > 0) arm_r(); else mirror([0, 1, 0]) arm_r(); }

// ---------- base ----------
module base_2d(inset = 0) {
    offset(delta = -inset) translate([-base_back, -base_w/2]) chamfered_rect([base_back + base_front, base_w], base_cut);
}

// rubber pad centres: inset "a" from both straight edges so that the distance to
// the straight edges and to the 45-degree corner cut is at least r + foot_pad_edge
pad_r = foot_pad_d / 2;
pad_a = max(pad_r + foot_pad_edge, ((pad_r + foot_pad_edge) * sqrt(2) + base_cut) / 2);
pad_pos = [for (x = [-base_back + pad_a, base_front - pad_a], y = [-1, 1]) [x, y * (base_w/2 - pad_a)]];
head_r = (head_type == "countersunk" ? cs_d : cb_d) / 2;
for (pp = pad_pos, bx = bolt_x, s = [-1, 1])
    if (foot_pad_d > 0 && norm(pp - [bx, s*bolt_y]) < pad_r + head_r + 1.5)
        echo(str("WARNING: rubber pad at ", pp, " overlaps the bolt head recess at ", [bx, s*bolt_y]));

module base() {
    translate([0, 0, -pivot_h]) difference() {
        chamfered_extrude(base_t, ch * 1.5, 0.6) base_2d();
        // grille-like grooves across the back, between the arm feet
        if (grooves > 0)
            for (i = [0:grooves-1])
                translate([-base_back + 9 + i*groove_p, -(foot_y0 - 3), base_t - groove_d])
                    cube([groove_w, 2*(foot_y0 - 3), groove_d + 1]);
        // rubber feet recesses
        if (foot_pad_d > 0)
            for (pp = pad_pos) translate([pp[0], pp[1], -eps]) cylinder(d = foot_pad_d, h = foot_pad_h);
        for (s = [-1, 1]) mirror([0, s < 0 ? 1 : 0, 0]) {
            // socket for the arm foot
            translate([foot_back - socket_gap, foot_y0 - socket_gap, base_t - socket_d])
                cube([foot_front - foot_back + 2*socket_gap, inner/2 + arm_t - foot_y0 + 2*socket_gap, socket_d + 1]);
            // bolt holes with counterbores from below
            for (x = bolt_x) translate([x, bolt_y, -1]) {
                if (head_type == "countersunk") {
                    // 90-degree countersink on the bed side (45-degree overhang)
                    cylinder(d = cs_d, h = 1);
                    translate([0, 0, 1]) countersink_bed(cs_d, m3_d, base_t + 1, cs_sink);
                } else {
                    // counterbore from the bed side: bridge layers instead of supports
                    cylinder(d = cb_d, h = 1);
                    if (bridge_in_model)
                        translate([0, 0, 1 - eps])
                            bridged_counterbore(m3_d, cb_d, cb_h, base_t + 1, layer_h, rot = 90);
                    else {
                        // plain counterbore: the slicer adds the bridges
                        cylinder(d = cb_d, h = cb_h + 1);
                        cylinder(d = m3_d, h = base_t + 2);
                    }
                }
            }
        }
    }
}

// M3 bolts and square nuts for the preview
module hardware() {
    color("dimgray") for (s = [-1, 1]) mirror([0, s < 0 ? 1 : 0, 0]) for (x = bolt_x) {
        if (head_type == "countersunk") {
            translate([x, bolt_y, -pivot_h + cs_sink]) cylinder(d1 = 6, d2 = 3, h = 1.5);
            translate([x, bolt_y, -pivot_h + cs_sink]) cylinder(d = 3, h = 14);
        } else {
            translate([x, bolt_y, -pivot_h + cb_h - 3]) cylinder(d = 5.5, h = 3);
            translate([x, bolt_y, -pivot_h + cb_h]) cylinder(d = 3, h = 12);
        }
        translate([x - 2.75, bolt_y - 2.75, arm_bot + nut_z - 0.9]) cube([5.5, 5.5, 1.8]);
    }
}
module stand() { union() { base(); arm(1); arm(-1); } }

// ---------- extractor dummy for preview (shape as in the product photos) ----------
// Side outline (body coordinates: x from the exhaust end, z from the bottom):
// long box, top chamfer at the front, slanted fan face looking forward-down
// at fan_angle, 45-degree chamfer under the fan face. Octagonal cross-section
// with chamfered long edges, exhaust cap seam and grille at the back.
fd   = [sin(fan_angle), cos(fan_angle)];            // up along the fan face
p_tf = [body_len, body_w - top_ch];                 // top end of the fan face
p_bf = p_tf - fan_face * fd;                        // bottom end of the fan face
fan_c = p_tf - fan_face/2 * fd;                     // fan centre

module extractor_outline() {
    polygon([[0, 0], [p_bf[0] - max(p_bf[1], 0), 0], p_bf, p_tf,
             [body_len - top_ch, body_w], [0, body_w]]);
}

// USB-C plug with cable, in body coordinates
module usb_plug_geom(cable = true) {
    translate([usb_x, body_t, usb_z]) {
        translate([-usb_plug[0]/2, -eps, -usb_plug[2]/2]) cube([usb_plug[0], usb_plug[1], usb_plug[2]]);
        if (cable) translate([0, usb_plug[1] - 3, 0]) rotate([180, 0, 0]) cylinder(d = 4, h = usb_drop);
    }
}

// body coordinates -> stand coordinates at a given tilt
module device_frame(t) {
    rotate([0, t, 0]) translate([-hole_back, -body_t/2, -body_w/2 - hole_off]) children();
}

module extractor() {
    c = body_chamfer;
    rotate([0, tilt, 0]) translate([-hole_back, -body_t/2, -body_w/2 - hole_off]) {
        color("silver", 0.85) difference() {
            intersection() {
                rotate([90, 0, 0]) translate([0, 0, -body_t]) linear_extrude(height = body_t)
                    extractor_outline();
                rotate([90, 0, 90]) linear_extrude(height = body_len)
                    chamfered_rect([body_t, body_w], c);
            }
            // exhaust grille in the back face
            n = floor((body_w - 2*c - 6) / fin_pitch);
            for (i = [0:n-1])
                translate([-1, c + 2, c + 3 + i*fin_pitch + (body_w - 2*c - 6 - n*fin_pitch)/2])
                    cube([fin_depth + 1, body_t - 2*c - 4, fin_pitch*0.5]);
            // exhaust cap seam
            translate([cap_len, 0, 0]) difference() {
                translate([0, -1, -1]) cube([0.8, body_t + 2, body_w + 2]);
                translate([-1, 0.8, 0.8]) cube([3, body_t - 1.6, body_w - 1.6]);
            }
            // screw holes
            translate([hole_back, -1, body_w/2 + hole_off]) rotate([-90, 0, 0])
                cylinder(d = 4, h = body_t + 2);
        }
        // fan ring with hub and blades on the slanted face
        color("lightsteelblue") translate([fan_c[0] - eps, body_t/2, fan_c[1]])
            rotate([0, 90 + fan_angle, 0]) {
                difference() {
                    cylinder(d = fan_d, h = fan_len);
                    translate([0, 0, 2]) cylinder(d = fan_d - 7, h = fan_len);
                }
                cylinder(d = fan_d*0.2, h = fan_len - 1);
                for (a = [0:18:359]) rotate([0, 0, a])
                    translate([fan_d*0.1, -0.6, 0]) rotate([0, 0, 28]) cube([fan_d*0.33, 1.2, fan_len - 2]);
            }
        color("white") usb_plug_geom();
    }
}
if (part == "usbcheck") {
    // collision check: whatever renders here is where the rigid plug hits the stand
    // (the cable is left out: it bends)
    intersection() {
        stand();
        for (t = [-30:5:30]) device_frame(t) usb_plug_geom(cable = false);
    }
} else if (part == "print_all") {
    // all printed parts in print orientation: base, both arms side by side next to it
    arm_l = tip_w/2 - arm_bot;                       // laid arm length (foot to tip)
    y0 = base_w/2 + 6;
    translate([0, 0, pivot_h]) base();
    translate([0, y0, 0]) arm_print();               // right arm, foot toward the base
    translate([(tip_w/2 - foot_back) + 6, y0 + arm_l, 0])
        mirror([0, 1, 0]) arm_print();               // left arm, foot away from the base
    echo(str("print_all footprint: ", base_back + base_front, " x ",
             round(base_w + 6 + arm_l), " mm"));
} else if (part == "base_flipped") {
    // base seen from below (preview of the counterbores and pad recesses)
    rotate([180, 0, 0]) translate([0, 0, pivot_h]) base();
} else if (part == "base") {
    // base on the bed; counterbores from below bridge over cleanly
    translate([0, 0, pivot_h]) base();
} else if (part == "arm_right") {
    arm_print();
} else if (part == "arm_left") {
    mirror([0, 1, 0]) arm_print();
} else if (part == "arms") {
    arm_print();
    translate([0, -8, 0]) mirror([0, 1, 0]) arm_print();
} else {
    color("gainsboro") stand();
    if (show_hardware) hardware();
    if (show_device) extractor();
}

// right arm lying on its flat outer face: layers run along the arm (stiffest),
// nut pockets open upward, no supports
module arm_print() {
    translate([0, -arm_bot, inner/2 + arm_t]) rotate([-90, 0, 0]) arm_r();
}