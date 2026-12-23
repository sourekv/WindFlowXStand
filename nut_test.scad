// WindFlowXStand - test plate: one closed pocket for a ballast nut M10 DIN 934
// The nut is dropped in during a print pause and stays inside.
// Prints as modelled, no supports. Pause before the first top layer: Z = floor_t + pocket_h.

nut_af   = 16.85;   // MEASURED: largest width across flats
nut_h    = 7.92;    // MEASURED: largest nut height
gap      = 0.3;     // clearance per side, the nut must drop in freely
layer_h  = 0.2;     // slicer layer height (first layer too)
floor_t  = 1;       // below the nut
top_t    = 2;       // above the nut
size     = 30;      // plate width and depth

pocket_af = nut_af + 2 * gap;
pocket_h  = ceil(nut_h / layer_h) * layer_h;   // rounded up, the nut never sticks out
total_h   = floor_t + pocket_h + top_t;
echo(pocket_af = pocket_af, pocket_h = pocket_h, total_h = total_h,
     pause_after_z = floor_t + pocket_h, pause_before_layer = round((floor_t + pocket_h) / layer_h) + 1);

difference() {
    translate([-size / 2, -size / 2, 0]) cube([size, size, total_h]);
    translate([0, 0, floor_t]) cylinder(d = pocket_af / cos(30), h = pocket_h, $fn = 6);
}
