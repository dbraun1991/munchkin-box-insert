// Fit probe for the self-test (idea 0005): the printed divider and a card placed in the insert.
// Uses the model, no copy (ADR 0010): dimensions from params.scad, insert() and divider() from
// insert.scad / divider.scad (`use` imports their modules without rendering their parts).
// Renders insert ∩ probe; tests/check.sh checks whether the result is empty.
//
//   probe = "fit"   — divider in the front, middle and back notch of both slots plus one card
//                     per slot: the intersection must be EMPTY
//   probe = "shift" — divider in the middle notch of slot `slot`, moved by `shift` mm along the
//                     wall: the intersection must NOT be empty (the divider is held by the rack)
//
// Usage: openscad -o out.stl -D 'probe="shift"' -D slot=0 -D shift=1 tests/fit_probe.scad

include <../src/params.scad>
use <../src/insert.scad>
use <../src/divider.scad>

probe = "fit";
slot = 0;
shift = 1;

// Card 87 x 0.3 x 56 mm (idea 0005)
card_t = 0.3;

// Notch k of the left rack has its tooth base at y = k * tooth_pitch (slot coordinates, see
// rack_2d in common.scad). divider.scad prints the divider cut for notch ref_k.
ref_k = 4;
c_y = divider_clearance / cos_a;
// front: lowest notch whose divider stays above the front wall (y = 0 at x = 0)
k_front = ceil((divider_thickness / cos_a + c_y) / tooth_pitch);
// back: highest notch whose divider stays below the back wall (y = slot_d at x = slot_w)
k_back = floor((slot_d - rack_shift + c_y) / tooth_pitch);
k_mid = round((k_front + k_back) / 2);

echo(str("PROBE ", probe, " notches=", k_front, ",", k_mid, ",", k_back));

// The printed divider (divider() from divider.scad) moved back into slot s, notch k, standing
// on the floor; dy = extra shift along the wall. Exact inverse of the transforms in divider():
// rotate([-90,0,0]) and rotate(-card_angle) translate([0, -(ref_k * tooth_pitch - c_y)]).
module placed_divider(s, k, dy = 0) {
    translate([slot_x[s], end_wall + (k - ref_k) * tooth_pitch + dy, floor_thickness])
        translate([0, ref_k * tooth_pitch - c_y, 0]) rotate([0, 0, card_angle])
            rotate([90, 0, 0]) divider();
}

// A card standing on the floor in slot s, turned by card_angle (ADR 0008), centred between the
// tooth tips, its middle at slot depth y.
module placed_card(s, y) {
    translate([slot_x[s] + slot_w / 2, end_wall + y, floor_thickness])
        rotate([0, 0, card_angle])
            translate([-card_length / 2, -card_t / 2, 0]) cube([card_length, card_t, card_height]);
}

intersection() {
    insert();
    if (probe == "fit") {
        for (s = [0, 1]) {
            for (k = [k_front, k_mid, k_back]) placed_divider(s, k);
            placed_card(s, slot_d / 2);
        }
    } else if (probe == "shift") {
        placed_divider(slot, k_mid, shift);
    }
}
