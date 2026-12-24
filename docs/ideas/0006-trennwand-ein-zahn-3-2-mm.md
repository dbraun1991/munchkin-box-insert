# 0006: Trennwand 3,2 mm, nur noch ein Zahn; Varianten entfernen

Status: Umgesetzt · Value: 8 · Stand: 2026-12-23
Quelle: Diktat 2026-12-23, ADR 0009, ADR 0011
Berührt: src/munchkin-box-insert.scad, stl/divider-1-tooth.stl, stl/divider-2-teeth.stl (löschen), stl/divider.stl (neu), tests/check.sh, tests/stl_bbox.py, README.md (nur Abschnitt „Drucken“)
Konflikte: ADR 0007 (1 oder 2 Zacken offen) — gelöst: ADR 0009 ersetzt diesen Punkt · ADR 0008 (parallel, Fischgrät als Parameter) — gelöst: ADR 0011 ersetzt diese Punkte
Hängt ab von: –

## Idee

Die Dicke der Trennwand hilft beim Greifen eines Kartenstapels: mindestens 80 % des Rasterabstands,
also 3,2 mm. Die Variante mit zwei Zacken wird verworfen ([ADR 0009](../adrs/0009-divider-one-tooth-min-thickness.md)).
Es gibt nur noch eine Form: schräg, gleiche Richtung; parallele Variante und Fischgrät fliegen raus
([ADR 0011](../adrs/0011-single-angled-variant.md)).

## Akzeptanzkriterien

- `divider_thickness` Standard **3,2 mm**; `assert(divider_thickness >= 0.8 * tooth_pitch)` mit
  verständlicher Meldung. Kommentar `ADR 0009: …`.
- Ein zweites `assert` prüft, dass die Trennwand in eine Kerbe passt (Dicke + Spiel ≤ Rasterabstand ×
  cos(`card_angle`)), sonst Abbruch mit Meldung.
- `teeth_engaged`, `divider_head_wall`, der Kopf und der Giebel der 2-Zacken-Variante sind aus dem
  Modell entfernt; die Trennwand greift immer in einen Zahn.
- STL: `stl/divider.stl` (neu, Standardwerte); `stl/divider-1-tooth.stl` und `stl/divider-2-teeth.stl`
  gelöscht. `stl/insert.stl` neu erzeugt, falls sich etwas am Einsatz ändert.
- `herringbone` und der gespiegelte Schacht sind aus dem Modell entfernt; beide Schächte gleich
  ausgerichtet. Kommentare, die `card_angle` = 0 als parallele Variante beschreiben, sind entfernt;
  Kommentar `ADR 0011: …` an der Stelle.
- `tests/check.sh` und `tests/stl_bbox.py`: rendern und prüfen nur noch Einsatz und die eine Trennwand
  mit Standardwerten; keine 2-Zacken-, Parallel- oder Fischgrät-Fälle mehr. Selbsttest grün.
- README, nur Abschnitt „Drucken“: eine Trennwand-Datei, 6 + 2 Ersatz, Befehle angepasst; kein Hinweis
  mehr auf die Wahl nach Probedruck.

## Offene Fragen

## Umsetzung

2026-12-23, Runner (global gestartet).

- `src/munchkin-box-insert.scad`: `divider_thickness` = 3,2; zwei neue `assert`s (Dicke ≥ 0,8 × `tooth_pitch`;
  Dicke + `divider_clearance` ≤ `tooth_pitch` × cos(`card_angle`)) mit Meldung und `ADR 0009`-Kommentar.
  `teeth_engaged`, `divider_head_wall`, Kopf und Giebel (`gable_2d`) entfernt; `divider_2d` nur noch ein Zahn.
  `herringbone` und der gespiegelte Schacht in `place_slot` entfernt (`ADR 0011`-Kommentar dort und im
  Dateikopf); Customizer-Kommentar „0 = parallel“ bei `card_angle` ersetzt.
- `stl/divider.stl` neu (Standardwerte, 90,24 × 40 × 3,20 mm); `stl/divider-1-tooth.stl`,
  `stl/divider-2-teeth.stl` gelöscht. `stl/insert.stl` neu erzeugt: byte-identisch zur alten Datei
  (der Einsatz ändert sich nicht, da `herringbone` vorher schon `false` war), daher kein Diff.
- `tests/check.sh`: rendert nur noch `insert` und `divider` mit Standardwerten und prüft beide Bounding
  Boxes; 2-Zacken- und Parallel-Fälle entfernt. `tests/stl_bbox.py` unverändert — enthält nichts
  Variantenspezifisches, prüft generisch eine Einsatz- bzw. Trennwand-STL.
- `README.md`, nur „Drucken“: eine Zeile `stl/divider.stl` (6 + 2 Ersatz), Hinweis auf Probedruck beider
  Varianten entfernt, Befehle auf zwei `openscad`-Aufrufe reduziert.

Selbsttest `tests/check.sh`: grün (vorher und nachher).

Kriterien geprüft:
- 3,2 mm / erstes `assert`: Code; `-D divider_thickness=3.0` bricht ab mit „divider thickness 3 < 0.8 x tooth pitch (3.2)“.
- zweites `assert`: `-D divider_thickness=3.7` (3,7 + 0,3 = 4 > 3,86) und `3.4` mit Spiel 0,5 brechen mit
  „… divider does not fit into a notch“ ab; 3,5 rendert ohne Fehler.
- Entfernte Parameter/Module: `grep` nach `teeth_engaged|herringbone|head|gable|parallel` im Modell findet
  nur noch den `ADR 0011`-Kommentar.
- STL-Dateien: `git status` / Bounding Box der neuen Trennwand im Selbsttest (passt in den Schacht).
- Tests und README: Diff gelesen, Selbsttest grün.

Nicht geprüft: echter Druck — ob 3,2 mm mit 0,3 mm Spiel im gedruckten Raster gut sitzt (Idee 0002 / Probedruck).
