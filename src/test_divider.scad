// Munchkin box insert — test piece 2 of 3: the real divider, shortened to fit test_rack, lying
// on its flat +Y face, ready to print. Idea 0009. License: CC BY 4.0 (ADR 0006).
// ADR 0010: cut out of the real divider(); only the cut-out has its own dimension, all part
// dimensions come from params.scad.

include <params.scad>
use <divider.scad>

// Height of the rack test piece (mm); same value in test_rack.scad
test_height = 15;

// The divider stands on the floor, so it ends flush with the top of the test rack.
// Lying, its height runs along Y (ADR 0009: prints on its flat face).
module test_divider() {
    intersection() {
        divider();
        translate([-insert_l, 0, -insert_l])
            cube([3 * insert_l, test_height - floor_thickness, 2 * insert_l]);
    }
}

test_divider();
