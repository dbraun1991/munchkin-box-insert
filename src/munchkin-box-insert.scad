// Munchkin box insert — card holder for the "Munchkin 3+4" storage box
// Source model of idea 0001. License: CC BY 4.0 (ADR 0006).
//
// ADR 0005: parametric OpenSCAD model; every dimension is a top-level parameter with
// Customizer comments, only features of OpenSCAD 2021.01 are used, STLs come from the CLI.
//
// Coordinates: X = box length (184 mm), Y = box width (131 mm), Z = up.
// Two slots side by side along X (left: door cards, right: treasure cards), cards stand
// one behind the other along Y.
//
// Junction divider <-> rack (ADR 0007, ADR 0008): the teeth are asymmetric saw teeth. The
// lower flank (towards -Y) of every tooth runs exactly in the card direction (card_angle), the
// other flank returns steeply to the wall. A divider lies with its +Y face on such a flank at
// both walls (the right rack is shifted in Y by slot width × tan(card_angle), so both walls
// have a matching flank on the same line); its pointed ends fill the notch below that flank.
// teeth_engaged = 2 adds a head on the -Y side of both ends that wraps the next tooth and
// fills the next notch as well. Head on one side only, so the divider prints lying on its
// flat +Y face without support.

/* [Part] */
// Which part to render
part = "insert"; // [insert, divider]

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
// Card angle in plan view, 0 = parallel to the front/back wall (deg)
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
// Mirror the right slot (herringbone) instead of the same direction in both slots
herringbone = false;

/* [Lattice] */
// Hexagon opening, across flats (mm)
hex_opening = 10; // [4:0.5:20]
// Bar width between hexagons (mm)
hex_bar = 2; // [1:0.2:5]
// Solid rim around every lattice field (mm)
hex_rim = 4; // [2:0.5:10]

/* [Divider] */
// Divider thickness (mm)
divider_thickness = 2; // [1:0.1:5]
// Clearance divider <-> rack (mm)
divider_clearance = 0.3; // [0:0.05:1]
// Number of teeth a divider end engages
teeth_engaged = 1; // [1, 2]
// Material around the wrapped tooth for teeth_engaged = 2 (mm)
divider_head_wall = 1; // [0.6:0.1:3]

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
         " card_angle=", card_angle, " wall_height=", wall_height));

// ---------- parameter checks ----------
assert(part == "insert" || part == "divider", "part must be insert or divider");
assert(teeth_engaged == 1 || teeth_engaged == 2, "teeth_engaged must be 1 or 2");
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

// ---------- 2D helpers ----------

// Saw-tooth rack along a wall face at x = 0, teeth point to +X (dir = 1) or -X (dir = -1).
// Tooth bases sit at y = phase + k * tooth_pitch. The lower flank of each tooth runs through
// its base in the card direction (slope tan_a), so its tip is at y = base + dir x depth x tan_a.
// ADR 0008: asymmetric teeth shaped for the card angle.
module rack_2d(dir, phase, depth) {
    n0 = floor((0 - phase) / tooth_pitch) - 2;
    n1 = ceil((slot_d - phase) / tooth_pitch) + 2;
    pts = concat(
        [[-dir * 1, phase + n0 * tooth_pitch]],
        [for (k = [n0 : n1 - 1]) each [
            [0, phase + k * tooth_pitch],
            [dir * depth, phase + k * tooth_pitch + dir * depth * tan_a]]],
        [[0, phase + n1 * tooth_pitch], [-dir * 1, phase + n1 * tooth_pitch]]);
    polygon(pts);
}

// Everything solid around one slot in its own coordinates: wall faces at x = 0 and
// x = slot_w, slot from y = 0 to slot_d. Walls are drawn generously outside.
module slot_solids_2d(depth = tooth_depth) {
    intersection() {
        translate([-5, 0]) square([slot_w + 10, slot_d]);
        union() {
            rack_2d(1, 0, depth);
            translate([slot_w, 0]) rack_2d(-1, rack_shift, depth);
        }
    }
    translate([-5, 0]) square([5, slot_d]);
    translate([slot_w, 0]) square([5, slot_d]);
    translate([-5, -5]) square([slot_w + 10, 5]);
    translate([-5, slot_d]) square([slot_w + 10, 5]);
}

// Strip between two lines in card direction: upper line through (0, y_top),
// thickness th measured perpendicular, lying below (towards -Y).
module strip_2d(y_top, th) {
    big = slot_w * 3;
    translate([0, y_top]) rotate(card_angle)
        translate([-big, -th]) square([2 * big, th]);
}

// Hexagon holes covering [0, sx] x [0, sy], clipped to that rectangle.
module hex_holes_2d(sx, sy) {
    dx = hex_opening + hex_bar;
    dy = dx * sqrt(3) / 2;
    intersection() {
        square([sx, sy]);
        for (j = [-1 : ceil(sy / dy) + 1], i = [-1 : ceil(sx / dx) + 1])
            translate([i * dx + (j % 2) * dx / 2, j * dy])
                rotate(30) circle(d = hex_opening / cos(30), $fn = 6);
    }
}

// ---------- insert ----------

// x position of slot s (0 = left, 1 = right) and whether it is mirrored
module place_slot(s) {
    if (s == 1 && herringbone)
        translate([slot_x[1] + slot_w, end_wall]) mirror([1, 0]) children();
    else
        translate([slot_x[s], end_wall]) children();
}

// ADR 0007: floor as hexagon lattice with a solid rim, rack walls solid.
module floor_2d() {
    difference() {
        square([insert_l, insert_w]);
        for (s = [0, 1])
            translate([slot_x[s] + hex_rim, end_wall + hex_rim])
                hex_holes_2d(slot_w - 2 * hex_rim, slot_d - 2 * hex_rim);
    }
}

// ADR 0007: front and back wall as hexagon lattice with a solid rim (in X/Z, wall plane).
module end_wall_2d() {
    difference() {
        square([insert_l, insert_h]);
        for (s = [0, 1])
            translate([slot_x[s] + hex_rim, floor_thickness + hex_rim])
                hex_holes_2d(slot_w - 2 * hex_rim, wall_height - 2 * hex_rim);
    }
}

module insert() {
    // ADR 0007: no grip cut-outs, only cards go into the box
    render(convexity = 4) union() {
        linear_extrude(floor_thickness) floor_2d();
        for (y = [0, insert_w - end_wall])
            translate([0, y + end_wall, 0]) rotate([90, 0, 0])
                linear_extrude(end_wall) end_wall_2d();
        // ADR 0007: three solid rack walls (left, middle, right) with tooth racks on all
        // four slot faces; teeth are vertical ribs over the full slot depth
        linear_extrude(insert_h) difference() {
            translate([0, end_wall]) square([insert_l, slot_d]);
            for (s = [0, 1])
                place_slot(s) difference() {
                    square([slot_w, slot_d]);
                    slot_solids_2d();
                }
        }
    }
}

// ---------- divider ----------

// Divider outline in slot coordinates, standing in the notch at base y = y0 of the left rack.
module divider_2d(y0) {
    c = divider_clearance;
    y_top = y0 - c / cos_a;                 // +Y face, clearance below the tooth flank
    reach = tooth_depth + c + divider_head_wall;
    head_th = tooth_pitch * cos_a + divider_thickness;
    difference() {
        intersection() {
            union() {
                strip_2d(y_top, divider_thickness);
                if (teeth_engaged == 2) intersection() {
                    // head: covers the next notch below, at both ends
                    strip_2d(y_top, head_th);
                    union() {
                        translate([-5, -slot_d]) square([5 + reach, 3 * slot_d]);
                        translate([slot_w - reach, -slot_d]) square([5 + reach, 3 * slot_d]);
                    }
                }
            }
            translate([c, -slot_d]) square([slot_w - 2 * c, 3 * slot_d]);
        }
        offset(r = c) slot_solids_2d();
        if (teeth_engaged == 2) {
            // Roof over the wrapped tooth: the tooth's lower flank would be a flat ceiling
            // when the divider prints lying on its +Y face; a 45° gable avoids support.
            gable_2d([0, y0 - tooth_pitch], 1, c);
            gable_2d([slot_w, y0 + rack_shift - tooth_pitch], -1, c);
        }
    }
}

// 45° gable over the lower flank of the tooth with base b (dir = side of the teeth)
module gable_2d(b, dir, c) {
    up = [sin(card_angle), -cos_a];          // print "up" = towards -Y face
    along = [dir * cos_a, dir * sin(card_angle)];
    p0 = b - c * along + c * up;
    p1 = b + (tooth_depth / cos_a + c) * along + c * up;
    half = norm(p1 - p0) / 2;
    polygon([p0 - 0.01 * up, p1 - 0.01 * up, (p0 + p1) / 2 + half * up]);
}

// Divider lying on its flat +Y face, ready to print. ADR 0007: loose divider in the rack.
module divider() {
    rotate([-90, 0, 0])
        linear_extrude(wall_height)
            rotate(-card_angle)
                translate([0, -(4 * tooth_pitch - divider_clearance / cos_a)])
                    divider_2d(4 * tooth_pitch);
}

if (part == "insert") insert();
else divider();
