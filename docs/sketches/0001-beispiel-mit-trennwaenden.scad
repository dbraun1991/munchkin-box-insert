// Beispielszene fuer das README-Bild: echter Einsatz mit 6 eingesetzten Trennwaenden (15 Grad schraeg).
// Nur Ansicht, keine Druckdatei. Geometrie und Masse kommen aus src/ (ADR 0010).
// openscad -o docs/images/insert-mit-trennwaenden.png --imgsize=1600,1200 --viewall --autocenter \
//          --camera=0,0,0,50,0,20,0 --colorscheme=Tomorrow docs/sketches/0001-beispiel-mit-trennwaenden.scad

include <../../src/params.scad>
use <../../src/insert.scad>
use <../../src/divider.scad>

notches = [7, 13, 19]; // Zacken im linken Raster, je Schacht

color("SteelBlue") insert();
for (s = [0, 1], k = notches)
    color("Orange") place_slot(s) translate([0, 0, floor_thickness])
        linear_extrude(wall_height) divider_2d(k * tooth_pitch);
