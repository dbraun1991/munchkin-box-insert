// Munchkin box insert — geometry shared by insert and divider (ADR 0010).
// License: CC BY 4.0 (ADR 0006). Needs the values of params.scad; include it after params.scad:
//   include <params.scad>
//   include <common.scad>
// Renders nothing on its own.
//
// Junction divider <-> rack (ADR 0007, ADR 0008): the teeth are asymmetric saw teeth. The
// lower flank (towards -Y) of every tooth runs exactly in the card direction (card_angle), the
// other flank returns steeply to the wall. A divider lies with its +Y face on such a flank at
// both walls (the right rack is shifted in Y by slot width × tan(card_angle), so both walls
// have a matching flank on the same line); its pointed ends fill the notch below that flank.
// ADR 0010: the divider is cut from the same rack as the insert, so both use these modules.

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
