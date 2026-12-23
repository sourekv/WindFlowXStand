// WindFlowXStand - desk stand for MECHANIC WindFlow X
//
// A one-piece sleeve slides onto the exhaust end of the extractor. At the back,
// the flexing side walls (optionally tongues, tongue_len) carry pins that snap into the two blind
// holes in the extractor's exhaust cap (no thread there). Further forward each
// side wall has a boss with a low square nut M4 (DIN 562), slid in from the
// exhaust end. The sleeve hangs between two arms on the two included knurled thumb
// screws (M4 x 16), which go through the arms into these nuts. The screws are
// the tilt pivot and the tilt lock: loosen, tilt, tighten.
// The arms sit in sockets in the base and are bolted from below with M3 bolts
// into square nuts M3 (DIN 562) in pockets in their feet.
//
// Design language follows the extractor: flat faces, straight lines,
// 45-degree chamfered edges and cut corners, an octagonal base and grooves
// echoing the exhaust grille. Print in silver / aluminium-grey matte filament.
//
// Coordinates: X forward (fan direction), Y across, Z up.
// Origin = pivot axis (centre between the thumb screws).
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
part = "print_all";     // [assembly, print_all, base, arm_right, arm_left, arms, sleeve]
// show the M3 bolts and nuts in the assembly
show_hardware = true;
// show the extractor in the assembly
show_device = true;
// preview only: + = tilted further down (the fan face itself already looks down)
tilt = 0;              // [-30:5:30]
// preview only: standard, or close to the work (arms turned 180 deg and swapped, extractor hung in turned round)
config = "standard";   // [standard, close]

/* [Extractor] */
// ---------- extractor (caliper values marked MEASURED, the rest are estimates) ----------
// Seen from the side (screw face): long box, exhaust cap at the back, the fan
// sits on a slanted front face that looks forward and down.
body_t     = 51.26;    // MEASURED: distance between the two side faces
body_w     = 57.39;    // MEASURED: full height of the side face (further forward)
// the back end is lower: the top edge runs straight, the bottom steps in toward the exhaust end
back_h     = 49.3;     // MEASURED: side face height at the exhaust end and 15 mm from it
back_flat  = 15;       //   ... constant up to here
back_t     = 51;       // MEASURED: width at the exhaust end along the top edge (50.3 along the bottom, left loose)
h30        = 53.5;     // MEASURED: side face height 30 mm from the exhaust end (then rising linearly)
body_len   = 102.66;   // MEASURED: length of the side face, exhaust end to front edge, fan ring excluded
hole_back  = 5.11;     // MEASURED: blind hole centre from the exhaust end (3.13 to the hole edge + r)
hole_top   = 21.42;    // MEASURED: blind hole centre below the top edge (19.44 to the hole edge + r)
hole_d     = 3.96;     // MEASURED: blind hole diameter (no thread)
fan_angle  = 35;       // fan axis below horizontal when the body is level
fan_face   = 54;       // length of the slanted fan face (from the top front edge down)
top_ch     = 3;        // chamfer between the top and the fan face
fan_d      = 48;       // fan ring outer diameter
fan_len    = 6;        // how far the fan ring sticks out
cap_len    = 14;       // MEASURED: exhaust cap (separate section at the back)
body_chamfer = 1;        // MEASURED: long edges rounded about r 1.5; a 1 mm chamfer stays inside that rounding
fin_pitch  = 4;        // exhaust grille
fin_depth  = 4;
// USB-C port on the RIGHT side face (seen from the front, i.e. +Y)
usb_x      = 38.3;     // MEASURED: port from 34 to 42.6 from the exhaust end, centre
usb_z      = 9;        // port centre: distance from the bottom edge
usb_plug   = [12.5, 26, 6.5];  // plug overmold: along body, sticking out, height
usb_drop   = 30;       // cable hanging down from the plug (preview)
/* [Screws] */
// ---------- screws ----------
screw_d    = 4.5;      // clearance for the thumb screws M4 x 16 (ISO 273 medium: 4.5)
head_d     = 14;       // knurled head diameter
side_gap   = 0.2;      // gap between contact ring and sleeve boss, each side (small: tightening
                       //   pulls the sleeve wall outward by this much)

/* [Sleeve] */
// ---------- sleeve on the exhaust end ----------
sl_len     = 27;       // sleeve length from the exhaust end (USB-C from 34, light button from 34-35: keep below ~32)
sl_fit     = 0.3;      // clearance between extractor and sleeve, each side
sl_wall    = 2.4;      // wall thickness (also the tongue thickness, it has to flex)
// back: flexible tongue with the pin that snaps into the extractor hole
tongue_w   = 12;       // tongue width around the pin
slot_w     = 1.2;      // slots on both sides of the tongue, open at the exhaust end
tongue_len = 0;        // 0 = no tongues (the whole wall flexes), else min 10, max 25 (sl_len - 2); below 14 too stiff for PETG
pin_h      = 1.2;      // pin height into the hole (the tongue flexes this far when sliding on)
pin_d      = hole_d - 0.2;
// front: nut boss = tilt pivot
piv_x      = 9;        // pivot: distance from the exhaust end (boss must stay on the sleeve)
boss_d     = 18;       // nut boss outside (= ring_od), the contact ring of the arm presses here
boss_t     = 6.8;      // boss thickness: the screw tip must stop before the extractor
dev_nut    = "M4";     // square nut DIN 562, slid into the boss from the exhaust end (library nut_dims)

/* [Stand] */
// ---------- style ----------
ch         = 1.5;      // edge chamfer of all parts (the extractor has soft chamfered edges)

// ---------- arms ----------
pivot_h    = 100;      // pivot height above the desk
arm_t      = 6;        // arm thickness (16 - arm_t - ring_h - side_gap = 8.8 mm of screw past the arm)
tip_w      = 26;       // arm width around the screw
tip_cut    = 7;        // cut corners at the arm tip
knee       = 30;       // straight upper part below the pivot, then the arm flares
foot_front = 6;        // arm foot front end (from the pivot) - arms lean back so the
foot_back  = -64;      //   area in front of / below the pivot stays free for the USB plug
ring_od    = 18;       // contact ring on the inner face of the arm: the arm presses
ring_id    = 9;        //   on the extractor only here, at a defined radius
ring_h     = 1;        //   how far the ring stands out (the rest of the arm keeps this gap)

// ---------- arm to base joint: 2x M3 per arm, square nut in a pocket ----------
foot_flange = 6;       // the arm foot thickens inward to hold the nuts
flange_h   = 14;       // full-thickness height of the foot, then a 45-degree taper
bolt_x     = [-44, -14]; // bolt positions along the foot (from the pivot), symmetric about the foot centre
//   so the arms can also be mounted turned 180 degrees in the opposite sockets
m3_d       = 3.4;      // M3 clearance hole
nut_size   = "M3";     // square nut DIN 562 in the arm feet (library nut_dims: pocket 5.8 x 2.2, hole 3.4)
nut_z      = 4.5;      // nut centre above the arm bottom
bolt_depth = 10;       // M3 hole depth into the arm
// bolt head: socket = cylinder head M3x12 (ISO 4762) in a counterbore,
//            countersunk = M3x16 (ISO 10642) in a 90-degree countersink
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
// standard = 169 x 117 mm without ballast, square = 117 x 117 mm with M10 nuts
// closed inside (dropped in during a print pause); arms and bolts are the same
base_shape = "standard"; // [standard, square]
base_t     = 9;
base_back  = 74;       // behind the pivot
base_front = 95;       // in front of the pivot (centre of gravity is ~55 mm ahead)
base_margin= 16;       // base reaches this far beyond the arms on each side
base_cut   = 18;       // cut corners of the octagonal base
grooves    = 4;        // grille-like grooves at the back of the base (0 = none)
groove_w   = 2;
groove_p   = 4.5;      // groove pitch
groove_d   = 1;

// ---------- ballast of the square base: nuts M10 DIN 934 ----------
ballast_af  = 16.85;   // MEASURED: largest width across flats
ballast_h   = 7.92;    // MEASURED: largest nut height
ballast_gap = 0.3;     // clearance per side, the nuts must drop in freely
ballast_floor = 1;     // below the nuts
ballast_top = 2;       // above the nuts
ballast_wall = 2;      // between the pockets
ballast_edge = 2.5;    // front row to the front edge
ballast_rows = [4, 3, 2]; // nuts per row, from the front edge

/* [Hidden] */
$fn = 64;
eps = 0.01;

sl_side  = sl_fit + sl_wall + boss_t;          // extractor face to boss face
inner    = body_t + 2*(sl_side + side_gap + ring_h);  // clear width between the arm faces
hole_z   = body_w - hole_top;                    // extractor hole height in body coordinates
// side face height at x (body coordinates), bottom edge z at x
function side_h(x) = x <= back_flat ? back_h : min(body_w, back_h + (h30 - back_h) * (x - back_flat) / (30 - back_flat));
function bottom_z(x) = body_w - side_h(x);
// width at x: back_t on the cap, body_t from full height on
function side_t(x) = x <= back_flat ? back_t : min(body_t, back_t + (body_t - back_t) * (x - back_flat) / (full_x - back_flat));
full_x   = back_flat + (body_w - back_h) * (30 - back_flat) / (h30 - back_h);  // full height reached here
// pivot as high as it goes: nut boss right under the tongue
pivot_z  = hole_z - tongue_w/2 - slot_w - 0.5 - boss_d/2;
echo(str("pivot: ", piv_x, " mm from the exhaust end, ", pivot_z - bottom_z(0), " mm above the bottom edge at the back"));
assert(pivot_z - boss_d/2 > bottom_z(0) - sl_fit - sl_wall, "sleeve: nut boss reaches below the sleeve");
assert(piv_x >= boss_d/2, "sleeve: nut boss sticks out past the exhaust end");
assert(tongue_len == 0 || tongue_len > hole_back + pin_d/2 + 3 && tongue_len <= sl_len - 2,
       "sleeve: tongue_len must reach past the pin and stay at least 2 mm inside the sleeve");
assert(piv_x + boss_d/2 <= sl_len, "sleeve: nut boss reaches past the front end, lower piv_x or lengthen sl_len");
tip_gap  = sl_side - (16 - arm_t - ring_h - side_gap);  // screw tip to extractor face
echo(str("thumb screw tip stops ", tip_gap, " mm before the extractor face"));
assert(tip_gap >= 0.3, "sleeve: the thumb screw would press on the extractor, make boss_t thicker");
outer    = inner + 2*arm_t;
base_w   = outer + 2*base_margin;
// values of the chosen base; the square one is thicker: the pivot rises and the
// bolt head recesses get deeper by the same amount, so arms and bolts stay the same
square   = base_shape == "square";
pocket_af = ballast_af + 2*ballast_gap;
pocket_h = ceil(ballast_h / layer_h - 0.001) * layer_h;   // rounded up, a nut must never stick out
b_t      = square ? ballast_floor + pocket_h + ballast_top : base_t;
b_front  = square ? base_w - base_back : base_front;
p_h      = pivot_h + b_t - base_t;
b_cb_h   = cb_h + b_t - base_t;
b_cs_sink = cs_sink + b_t - base_t;
if (square) echo(str("square base: ", b_t, " mm thick, pause before layer ",
                     round((ballast_floor + pocket_h) / layer_h) + 1, " (after z = ", ballast_floor + pocket_h, " mm)"));
base_top = -p_h + b_t;
arm_bot  = base_top - socket_d;                  // bottom of the arm feet
foot_y0  = inner/2 - foot_flange;                // right arm foot spans y = foot_y0 .. inner/2 + arm_t
bolt_y   = (foot_y0 + inner/2 + arm_t) / 2;      // bolts in the middle of the foot
assert(abs(bolt_x[0] + bolt_x[1] - (foot_back + foot_front)) < 0.01, "arm bolts must be symmetric about the foot centre");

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
            // foot bottom without the edge chamfer: the straight foot faces have to
            // touch the socket walls (socket_d < ch would leave the arm free to lean);
            // in plan the corners keep the chamfer of the vertical edges
            translate([foot_back, foot_y0, arm_bot]) linear_extrude(height = max(ch, socket_d))
                chamfered_rect([foot_front - foot_back, inner/2 + arm_t - foot_y0], ch);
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
                    nut_pocket("square", nut_size, open_len = bolt_y - foot_y0 + 1,
                               l = 2 * max(nut_z + 1, bolt_depth - nut_z), layer_h = layer_h,
                               orient = "standing");
    }
}

module arm(s) { if (s > 0) arm_r(); else mirror([0, 1, 0]) arm_r(); }

// ---------- base ----------
module base_2d(inset = 0) {
    offset(delta = -inset) translate([-base_back, -base_w/2]) chamfered_rect([base_back + b_front, base_w], base_cut);
}

// closed hex pockets for the ballast nuts, corners toward the sides, rows from the front edge
module ballast_pockets() {
    for (r = [0 : len(ballast_rows) - 1], i = [0 : ballast_rows[r] - 1])
        translate([b_front - ballast_edge - pocket_af/2 - r*(pocket_af + ballast_wall),
                   (i - (ballast_rows[r] - 1)/2) * (pocket_af/cos(30) + ballast_wall), ballast_floor])
            cylinder(d = pocket_af/cos(30), h = pocket_h, $fn = 6);
}

module base() {
    translate([0, 0, -p_h]) difference() {
        chamfered_extrude(b_t, ch * 1.5, 0.6) base_2d();
        if (square) ballast_pockets();
        // grille-like grooves across the back, between the arm feet
        if (grooves > 0)
            for (i = [0:grooves-1])
                translate([-base_back + 9 + i*groove_p, -(foot_y0 - 3), b_t - groove_d])
                    cube([groove_w, 2*(foot_y0 - 3), groove_d + 1]);
        for (s = [-1, 1]) mirror([0, s < 0 ? 1 : 0, 0]) {
            // socket for the arm foot
            translate([foot_back - socket_gap, foot_y0 - socket_gap, b_t - socket_d])
                cube([foot_front - foot_back + 2*socket_gap, inner/2 + arm_t - foot_y0 + 2*socket_gap, socket_d + 1]);
            // bolt holes with counterbores from below
            for (x = bolt_x) translate([x, bolt_y, -1]) {
                if (head_type == "countersunk") {
                    // 90-degree countersink on the bed side (45-degree overhang)
                    cylinder(d = cs_d, h = 1);
                    translate([0, 0, 1]) countersink_bed(cs_d, m3_d, b_t + 1, b_cs_sink);
                } else {
                    // counterbore from the bed side: bridge layers instead of supports
                    cylinder(d = cb_d, h = 1);
                    if (bridge_in_model)
                        translate([0, 0, 1 - eps])
                            bridged_counterbore(m3_d, cb_d, b_cb_h, b_t + 1, layer_h, rot = 90);
                    else {
                        // plain counterbore: the slicer adds the bridges
                        cylinder(d = cb_d, h = b_cb_h + 1);
                        cylinder(d = m3_d, h = b_t + 2);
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
            translate([x, bolt_y, -p_h + b_cs_sink]) cylinder(d1 = 6, d2 = 3, h = 1.5);
            translate([x, bolt_y, -p_h + b_cs_sink]) cylinder(d = 3, h = 16);
        } else {
            translate([x, bolt_y, -p_h + b_cb_h - 3]) cylinder(d = 5.5, h = 3);
            translate([x, bolt_y, -p_h + b_cb_h]) cylinder(d = 3, h = 12);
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
    polygon([[0, bottom_z(0)], [back_flat, bottom_z(0)], [full_x, 0], [p_bf[0] - max(p_bf[1], 0), 0], p_bf, p_tf,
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
    rotate([0, t, 0]) translate([-piv_x, -body_t/2, -pivot_z]) children();
}

module extractor() {
    c = body_chamfer;
    rotate([0, tilt, 0]) translate([-piv_x, -body_t/2, -pivot_z]) {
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
            translate([hole_back, -1, hole_z]) rotate([-90, 0, 0])
                cylinder(d = hole_d, h = body_t + 2);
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

// ---------- sleeve (body coordinates: x from the exhaust end, y 0..body_t, z 0..body_w) ----------
// Tube with the extractor cross-section, open at both ends. Back: each side
// wall carries a pin (inside, 45-degree cone, so the extractor slides over it
// and the pin snaps into the hole); the walls flex, optional slots cut a
// tongue around the pin (tongue_len > 0). Front: a boss outside with the
// square nut M4 in a pocket just outside the wall, slid in from the exhaust
// end (the screw holds it, the tightened screw pulls it against the boss).
// Printed standing on the exhaust end, the only flat face of the extractor
// end: walls vertical, the boss reaches down to the bed, the nut slot opens
// onto the bed with a short bridge on top, the bolt hole has a one-layer
// bridge on top, the pin cone is 45 degrees.
module sleeve_side_2d() {          // boss outline in X-Z (2D x = X, 2D y = Z)
    hull() {
        translate([piv_x, pivot_z]) circle(d = boss_d);
        translate([0, pivot_z - boss_d/2]) square([eps, boss_d]);
    }
}
// extractor cross-section grown by d, from x0 to x1 (hull of slices: the profile is convex)
module sleeve_slice(x, d) {
    translate([x, 0, 0]) rotate([90, 0, 90]) linear_extrude(height = eps)
        offset(delta = d) translate([(body_t - side_t(max(x, 0)))/2, bottom_z(max(x, 0))])
            chamfered_rect([side_t(max(x, 0)), side_h(max(x, 0))], body_chamfer);
}
module sleeve_profile(x0, x1, d) {
    hull() for (x = [x0, min(max(back_flat, x0), x1), x1]) sleeve_slice(x, d);
}
module sleeve_body() {
    w = sl_fit + sl_wall;
    dy = (body_t - back_t)/2;                         // side faces at the back are this much further in
    nd = nut_dims("square", dev_nut);                 // [side, thickness, bolt d] with clearance
    difference() {
        union() {
            // tube following the side profile: constant at the back, then the bottom drops
            difference() {
                sleeve_profile(0, sl_len, w);
                sleeve_profile(-1, sl_len + 1, sl_fit);
            }
            // nut bosses (-Y side, mirrored to +Y)
            for (m = [0, 1]) translate([0, body_t/2, 0]) mirror([0, m, 0]) translate([0, -body_t/2 + dy, 0])
                translate([0, -w + eps, 0]) rotate([90, 0, 0]) chamfered_extrude(boss_t + eps, ch, 0) sleeve_side_2d();
        }
        for (m = [0, 1]) translate([0, body_t/2, 0]) mirror([0, m, 0]) translate([0, -body_t/2 + dy, 0]) {
            // tongue slots, through the wall only
            if (tongue_len > 0) for (dz = [tongue_w/2, -tongue_w/2 - slot_w])
                translate([-1, -w - 1, hole_z + dz]) cube([tongue_len + 1, w + 1, slot_w]);
            // square nut pocket in the boss, just outside the wall, slid in from the exhaust end
            // (in print the slot opens onto the bed; its ceiling is a short bridge across nd[1])
            translate([-1, -w - nd[1], pivot_z - nd[0]/2]) cube([piv_x + nd[0]/2 + 1, nd[1] + eps, nd[0]]);
            // bolt hole along Y, bridge toward +X (up in print)
            translate([piv_x, -sl_side - 1, pivot_z])
                multmatrix([[0, 0, 1, 0], [1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 0, 1]])
                    bridged_hole(nd[2], sl_side + 1, layer_h, center = false);
        }
    }
    // pins into the extractor holes: short collar, then a 45-degree cone
    for (m = [0, 1]) translate([0, body_t/2, 0]) mirror([0, m, 0]) translate([0, -body_t/2 + dy, 0])
        translate([hole_back, -sl_fit - eps, hole_z]) rotate([-90, 0, 0]) {
            cylinder(d = pin_d, h = sl_fit + 0.2 + eps);
            translate([0, 0, sl_fit + 0.2]) cylinder(d1 = pin_d, d2 = pin_d - 2*(pin_h - 0.2), h = pin_h - 0.2);
        }
}
// sleeve in stand coordinates at a given tilt
module sleeve(t = tilt) { device_frame(t) sleeve_body(); }
// sleeve standing on its exhaust end
module sleeve_print() {
    translate([0, 0, 0]) rotate([0, -90, 0]) translate([0, -body_t/2, -body_w/2]) sleeve_body();
}

if (part == "usbcheck") {
    // collision check: whatever renders here is where the rigid plug hits the stand
    // (the cable is left out: it bends)
    intersection() {
        stand();
        for (t = [-30:5:30]) device_frame(t) usb_plug_geom(cable = false);
    }
    // the sleeve must end before the plug
    intersection() {
        sleeve_body();
        usb_plug_geom(cable = false);
    }
} else if (part == "print_all") {
    // all printed parts in print orientation: base, both arms side by side next to it
    arm_l = tip_w/2 - arm_bot;                       // laid arm length (foot to tip)
    y0 = base_w/2 + 6;
    translate([0, 0, p_h]) base();
    translate([0, y0, 0]) arm_print();               // right arm, foot toward the base
    translate([(tip_w/2 - foot_back) + 6, y0 + arm_l, 0])
        mirror([0, 1, 0]) arm_print();               // left arm, foot away from the base
    // sleeve standing next to the base, in front of it
    sl_x = body_w + 2*(sl_fit + sl_wall);            // sleeve size along X when printed
    translate([b_front + 6 + sl_x/2, 0, 0]) sleeve_print();
    echo(str("print_all footprint: ", base_back + b_front + 6 + sl_x, " x ",
             round(base_w + 6 + arm_l), " mm"));
} else if (part == "base_flipped") {
    // base seen from below (preview of the counterbores)
    rotate([180, 0, 0]) translate([0, 0, p_h]) base();
} else if (part == "base_open") {
    // preview only: base at the print pause, pockets open upwards
    intersection() {
        translate([0, 0, p_h]) base();
        translate([-500, -500, -1]) cube([1000, 1000, 1 + ballast_floor + pocket_h - eps]);
    }
} else if (part == "base") {
    // base on the bed; counterbores from below bridge over cleanly
    translate([0, 0, p_h]) base();
} else if (part == "arm_right") {
    arm_print();
} else if (part == "arm_left") {
    mirror([0, 1, 0]) arm_print();
} else if (part == "sleeve") {
    sleeve_print();
} else if (part == "arms") {
    arm_print();
    translate([0, -8, 0]) mirror([0, 1, 0]) arm_print();
} else {
    color("gainsboro") base();
    config_frame() {
        color("gainsboro") { arm(1); arm(-1); }
        if (show_hardware) hardware();
        color("darkgray") sleeve();
        if (show_device) extractor();
    }
}

// close-to-the-work configuration: everything above the base turned 180 deg
// about the foot centre (the arm bolts are symmetric about it)
module config_frame() {
    xc = (foot_back + foot_front) / 2;
    if (config == "close") translate([2 * xc, 0, 0]) rotate([0, 0, 180]) children();
    else children();
}

// right arm lying on its flat outer face: layers run along the arm (stiffest),
// nut pockets open upward, no supports
module arm_print() {
    translate([0, -arm_bot, inner/2 + arm_t]) rotate([-90, 0, 0]) arm_r();
}