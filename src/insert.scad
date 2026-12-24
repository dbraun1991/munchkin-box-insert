// Munchkin box insert — the insert (card holder), floor down, ready to print.
// Source model of idea 0001, split in idea 0007. License: CC BY 4.0 (ADR 0006).
// ADR 0010: only the insert; dimensions come from params.scad, shared geometry from common.scad.

include <params.scad>
include <common.scad>

// ---------- insert ----------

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

// x position of slot s (0 = left, 1 = right).
// ADR 0011: both slots in the same direction, no mirrored (herringbone) slot.
module place_slot(s) {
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

insert();
