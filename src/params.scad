// Munchkin box insert — shared parameters (ADR 0010). License: CC BY 4.0 (ADR 0006).
//
// ADR 0010: this is the only file that sets a dimension. insert.scad and divider.scad include it,
// so insert and divider cannot drift apart. Change dimensions here (or with -D on the command line);
// the OpenSCAD Customizer may not list the parameters of an included file.
//
// ADR 0005: parametric OpenSCAD model; every dimension is a top-level parameter with
// Customizer comments, only features of OpenSCAD 2021.01 are used, STLs come from the CLI.
//
// Coordinates: X = box length (184 mm), Y = box width (131 mm), Z = up.
// Two slots side by side along X (left: door cards, right: treasure cards), cards stand
// one behind the other along Y.
//
// ADR 0011: one form only — cards angled (card_angle), both slots in the same direction.

/* [Box] */
// Box inside length (mm)
box_length = 184; // [100:0.5:300]
// Box inside width (mm)
box_width = 131; // [80:0.5:250]
// Box inside height (mm)
box_height = 64; // [30:0.5:120]
// Minimum gap insert <-> box on every side (mm)
box_clearance = 0.5; // [0:0.1:3]

/* [Cards] */
// Card length; the card stands on this edge (mm)
card_length = 87; // [50:0.5:120]
// Card height when standing (mm)
card_height = 56; // [30:0.5:100]
// Card angle in plan view, measured against the front/back wall (deg)
card_angle = 15; // [0:0.5:30]
// Clearance card <-> tooth tips, in total, measured across after rotation (mm)
card_clearance = 1; // [0:0.1:5]

/* [Insert] */
// Floor thickness (mm)
floor_thickness = 2; // [1:0.2:5]
// Wall height above the floor (mm)
wall_height = 40; // [20:0.5:60]
// Solid rack walls: left, middle, right (mm)
rack_wall = 2; // [0.8:0.1:5]
// Tooth depth, from wall face to tip (mm)
tooth_depth = 1.5; // [0.5:0.1:4]
// Tooth pitch along the wall (mm)
tooth_pitch = 4; // [2:0.5:10]
// Front and back wall thickness (mm)
end_wall = 2; // [0.8:0.1:5]

/* [Lattice] */
// Hexagon opening, across flats (mm)
hex_opening = 10; // [4:0.5:20]
// Bar width between hexagons (mm)
hex_bar = 2; // [1:0.2:5]
// Solid rim around every lattice field (mm)
hex_rim = 4; // [2:0.5:10]

/* [Divider] */
// Divider thickness, at least 0.8 x tooth pitch (mm)
divider_thickness = 3.2; // [1:0.1:5]
// Clearance divider <-> rack (mm)
divider_clearance = 0.3; // [0:0.05:1]

/* [Hidden] */
$fn = 24;
eps = 0.01;
tan_a = tan(card_angle);
cos_a = cos(card_angle);
// across the slot between opposite tooth tips
tip_gap = card_length * cos_a + card_clearance;
// across the slot between the two wall faces
slot_w = tip_gap + 2 * tooth_depth;
insert_l = 3 * rack_wall + 2 * slot_w;
insert_w = box_width - 2 * box_clearance;
insert_h = floor_thickness + wall_height;
slot_d = insert_w - 2 * end_wall;
// Y shift of the right rack against the left rack of the same slot (see header)
rack_shift = slot_w * tan_a;
slot_x = [rack_wall, 2 * rack_wall + slot_w];

echo(str("DIM insert=", insert_l, " x ", insert_w, " x ", insert_h,
         " slot_w=", slot_w, " tip_gap=", tip_gap, " slot_d=", slot_d,
         " card_angle=", card_angle, " wall_height=", wall_height,
         " box_length=", box_length, " box_width=", box_width, " box_height=", box_height,
         " box_clearance=", box_clearance));

// ---------- parameter checks ----------
assert(insert_l <= box_length - 2 * box_clearance,
       str("insert length ", insert_l, " > box length - 2 x clearance"));
assert(insert_w <= box_width - 2 * box_clearance,
       str("insert width ", insert_w, " > box width - 2 x clearance"));
assert(insert_h <= box_height, str("insert height ", insert_h, " > box height"));
// ADR 0004: cards stand on the long edge; the lid must still close
assert(floor_thickness + card_height <= box_height,
       str("floor + card height ", floor_thickness + card_height, " > box height"));
// ADR 0004: walls cover at least 2/3 of the card height
assert(wall_height >= 2 / 3 * card_height,
       str("wall height ", wall_height, " < 2/3 of card height"));
// ADR 0008: a card turned by card_angle needs card_length x cos(card_angle) across
assert(tip_gap >= card_length * cos_a + card_clearance - 1e-6,
       "gap between opposite tooth tips too small for the card");
assert(hex_opening + hex_bar > 0 && hex_rim > 0, "lattice values must be positive");
// ADR 0009: a thick divider is easier to grip next to a card stack, so at least 0.8 x pitch
assert(divider_thickness >= 0.8 * tooth_pitch - 1e-6,
       str("divider thickness ", divider_thickness, " < 0.8 x tooth pitch (",
           0.8 * tooth_pitch, ")"));
// ADR 0009: the divider must fit into one notch, measured across in card direction
assert(divider_thickness + divider_clearance <= tooth_pitch * cos_a + 1e-6,
       str("divider thickness + clearance ", divider_thickness + divider_clearance,
           " > tooth pitch x cos(card_angle) (", tooth_pitch * cos_a,
           "): divider does not fit into a notch"));
