// Munchkin box insert — one loose divider, lying on its flat +Y face, ready to print.
// Source model of idea 0001, split in idea 0007. License: CC BY 4.0 (ADR 0006).
// ADR 0010: only the divider; dimensions come from params.scad, the rack from common.scad.
// ADR 0009: each divider end engages exactly one tooth; the divider prints lying on its flat
// +Y face without support.

include <params.scad>
include <common.scad>

// ---------- divider ----------

// Divider outline in slot coordinates, standing in the notch at base y = y0 of the left rack.
// ADR 0009: both ends engage one tooth each (fill the notch below the flank).
module divider_2d(y0) {
    c = divider_clearance;
    y_top = y0 - c / cos_a;                 // +Y face, clearance below the tooth flank
    difference() {
        intersection() {
            strip_2d(y_top, divider_thickness);
            translate([c, -slot_d]) square([slot_w - 2 * c, 3 * slot_d]);
        }
        offset(r = c) slot_solids_2d();
    }
}

// Divider lying on its flat +Y face, ready to print. ADR 0007: loose divider in the rack.
module divider() {
    rotate([-90, 0, 0])
        linear_extrude(wall_height)
            rotate(-card_angle)
                translate([0, -(4 * tooth_pitch - divider_clearance / cos_a)])
                    divider_2d(4 * tooth_pitch);
}

divider();
