// Wegwerf-Skizze: Karten schräg (Draufsicht gedreht), nicht das Projektmodell
angle = 15;          // Kartenwinkel
mirror_right = true; // true = Fischgrät, false = gleiche Richtung
wall=2; tooth=1.5; pitch=4; clr=1; floor_=2; wall_h=40; t=0.3; div_t=2;
card_l=87; card_h=56;
W = card_l*cos(angle) + clr;                        // Schachtbreite zwischen Zahnspitzen
L = 2*wall + 4*tooth + 2*W + wall;                   // Gesamtbreite
D = 129; depth = D-2*wall;
echo(W=W, L=L, wedge=W*tan(angle));

module shear(s) multmatrix([[1,0,0,0],[s,1,0,0],[0,0,1,0]]) children();

module teeth(n, flip=false)   // Sägezahn-Rippen an einer Wandfläche
  for (i=[0:n-1]) translate([0, i*pitch, 0])
    linear_extrude(wall_h) polygon(flip ? [[0,0],[-tooth,pitch*0.7],[0,pitch]] : [[0,0],[tooth,pitch*0.7],[0,pitch]]);

module hexgrid(sx, sy, c=10, b=2) {          // Wabenlöcher
  dx=c+b; dy=(c+b)*sqrt(3)/2;
  for (j=[0:sy/dy]) for (i=[0:sx/dx]) translate([i*dx+(j%2)*dx/2, j*dy, 0]) cylinder(d=c/cos(30), h=20, $fn=6, center=true);
}

module insert() {
  n = floor(depth/pitch);
  difference() {
    cube([L, D, floor_+wall_h]);
    // Schächte
    translate([wall, wall, floor_]) cube([2*tooth+W, depth, 100]);
    translate([wall+2*tooth+W+wall, wall, floor_]) cube([2*tooth+W, depth, 100]);
    // Wabengitter Boden
    intersection() { translate([wall+4,wall+4,-1]) cube([L-2*wall-8, D-2*wall-8, 10]); translate([0,0,1]) hexgrid(L, D); }
    // Wabengitter Stirnwände (vorn/hinten)
    for (y=[-1, D-wall-1]) intersection() {
      translate([4, y, floor_+4]) cube([L-8, wall+2, wall_h-8]);
      translate([0, y+wall/2+1, 0]) rotate([90,0,0]) hexgrid(L, wall_h+floor_);
    }
  }
  // Zahnraster: links, Mittelwand beidseitig, rechts
  m = wall+2*tooth+W;
  translate([wall, wall, floor_]) teeth(n);
  translate([m, wall, floor_]) teeth(n, true);
  translate([m+wall, wall, floor_]) teeth(n);
  translate([L-wall, wall, floor_]) teeth(n, true);
}

// Fächer eines Schachts: Kartenstapel (Anzahl) mit Trennwänden dazwischen
module slot(x0, s, counts, cols) {
  dy_card = t/cos(angle); dy_div = div_t/cos(angle);
  y0 = wall + (s<0 ? W*tan(angle) : 0) + 0.5;
  for (k=[0:len(counts)-1]) {
    y = y0 + sum_to(counts, k)*dy_card + k*(dy_div+0.6);
    translate([x0, y, floor_]) shear(s) {
      color(cols[k]) cube([W-0.5, counts[k]*dy_card, card_h]);
      if (k < len(counts)-1) color("Crimson") translate([-tooth+0.3, counts[k]*dy_card+0.3, 0]) cube([W+2*tooth-1.1, dy_div, wall_h]);
    }
  }
}
function sum_to(v, k) = k==0 ? 0 : v[k-1] + sum_to(v, k-1);

s = tan(angle);
color("SteelBlue") render(convexity=6) insert();
cols = ["Goldenrod","Khaki","DarkKhaki","Wheat"];
slot(wall+tooth+0.25, s, [95,56,56,56], cols);                                  // Tür
slot(wall+3*tooth+W+wall+0.25, mirror_right ? -s : s, [73,56,56,56], ["Peru","SandyBrown","Tan","BurlyWood"]); // Schatz
// Box innen
color([0.3,0.3,0.3,0.2]) translate([-(184-L)/2, -1, 0]) difference(){ translate([-2,-2,-2]) cube([188,135,66]); cube([184,131,100]); translate([-10,-10,25]) cube([300,40,100]); }
