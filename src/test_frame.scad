// Munchkin box insert — test piece 3 of 3: fit frame, the lowest layer of the insert in full
// length and width, ready to print. Idea 0009: checks the seat in the box.
// License: CC BY 4.0 (ADR 0006).
// ADR 0010: cut out of the real insert(); only the cut-out has its own dimension, all part
// dimensions come from params.scad.

include <params.scad>
use <insert.scad>

// Height of the frame (mm)
frame_height = 1;

module test_frame() {
    intersection() {
        insert();
        cube([insert_l, insert_w, frame_height]);
    }
}

test_frame();
