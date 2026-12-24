// Wegwerf-Skizze zur Einschätzung, nicht das Projektmodell
box=[184,131,64]; card=[87,56]; t=0.3;          // Karte: 87 lang, 56 hoch
wall=2; floor_=2; clr=1; wall_h=40;               // 40 >= 2/3*56 = 37.3
slot_w=card[0]+clr; inner_d=131-2-2*wall;
outer=[3*wall+2*slot_w, 129, floor_+wall_h];
notch_w=29;                                       // <= 1/3 * 87

module insert() difference() {
  cube(outer);
  for (i=[0,1]) translate([wall+i*(slot_w+wall), wall, floor_]) cube([slot_w, inner_d, 100]);
  for (i=[0,1]) for (y=[-1, outer[1]-wall-1])
    translate([wall+i*(slot_w+wall)+slot_w/2-notch_w/2, y, floor_+12]) cube([notch_w, wall+2, 100]);
}
translate([1,1,0]) {
  color("SteelBlue") insert();
  // Kartenstapel: Tür ~ 280 Karten, Schatz ~ 224 Karten à 0.3 mm (Schätzung)
  color("Goldenrod") translate([wall+0.5, wall+2, floor_]) cube([card[0], 280*t, card[1]]);
  color("Peru") translate([2*wall+slot_w+0.5, wall+2, floor_]) cube([card[0], 224*t, card[1]]);
}
// Box innen als Drahtrahmen
color([0.3,0.3,0.3,0.25]) difference(){ translate([-2,-2,-2]) cube([box[0]+4,box[1]+4,box[2]+2]); cube([box[0],box[1],100]); translate([-10,-10,30]) cube([300,60,100]); }
echo(outer=outer, capacity_mm=inner_d*2, cards_at_0_3=floor(inner_d*2/t));
