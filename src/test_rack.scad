// Munchkin box insert — test piece 1 of 3: a short piece of the insert, floor down, ready to print.
// Idea 0009: check the fit of divider and card before the long print. License: CC BY 4.0 (ADR 0006).
// ADR 0010: cut out of the real insert(); only the cut-out has its own dimensions, all part
// dimensions come from params.scad.

include <params.scad>
use <insert.scad>

// Cut-out: length along the wall and height above the print bed (mm)
test_length = 30;
test_height = 15; // same value in test_divider.scad

// ADR 0008: a divider runs at card_angle, so it covers rack_shift plus its own width along the
// wall, nearly the whole cut-out. The cut-out is therefore centred on the divider standing in
// the notch at tooth test_k (tooth bases at k * tooth_pitch, see rack_2d in common.scad),
test_k = round((slot_d - rack_shift) / 2 / tooth_pitch);
// rounded to whole mm.
test_y = round(end_wall + test_k * tooth_pitch
    + (rack_shift - (divider_thickness + 2 * divider_clearance) / cos_a) / 2 - test_length / 2);

// Left slot with both rack walls (outer and middle wall), moved to the origin.
module test_rack() {
    translate([0, -test_y, 0])
        intersection() {
            insert();
            translate([0, test_y, 0])
                // ends just inside the wall face of the right slot: cuts off its teeth without
                // leaving sliver facets in the STL
                cube([slot_x[1] - eps, test_length, test_height]);
        }
}

test_rack();
