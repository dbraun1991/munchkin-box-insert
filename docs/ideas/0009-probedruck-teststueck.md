# 0009: Kleines Teststück vor dem großen Druck

Status: Umgesetzt · Value: 8 · Stand: 2026-12-24
Quelle: Diktat 2026-12-24, Analyse der Projekte four-/five-bolt-chain-guard
Berührt: neu: src/test_rack.scad, src/test_divider.scad, src/test_frame.scad, stl/test-rack.stl, stl/test-divider.stl, stl/test-frame.stl; tests/check.sh, README.md
Konflikte: ADR 0010 (eine Datei je Teil, Maße nur in params.scad) — gelöst: drei eigene Dateien, keine eigenen Teilemaße
Hängt ab von: –

## Idee

Der Selbsttest prüft die Passung am Modell, aber nicht das Spiel eines echten Druckers (0,3 mm an der Trennwand,
1 mm an der Karte).

- Ausschnitt aus dem echten Einsatz: ein Schacht in voller Breite, 30 mm tief, 15 mm hoch, dazu eine
  passend gekürzte Trennwand (13 mm). Gemessen/gerechnet zusammen ca. 10 g; der volle Satz wiegt massiv ca. 215 g
  (Einsatz 101 g + 8 Trennwände à 14 g, PLA).
- Damit prüfbar: Trennwand gleitet hinein und hält, Karte (87 mm) passt zwischen die Zähne.
- Sitz in der Box: der unterste Millimeter des Einsatzes als **Passrahmen** (ca. 13 g).

## Akzeptanzkriterien

- `src/test_rack.scad`: Ausschnitt aus dem echten Einsatz, ein Schacht mit beiden Rasterwänden, 30 mm entlang der Wand, 15 mm hoch.
- `src/test_divider.scad`: die echte Trennwand, auf 13 mm Höhe gekürzt (15 mm minus 2 mm Boden), liegend.
- `src/test_frame.scad`: der unterste 1 mm des Einsatzes in voller Länge und Breite (Passrahmen).
- Alle drei schneiden die vorhandenen Module aus `insert.scad` / `divider.scad` zu (z. B. über `use`); eigene Maße nur für den Zuschnitt (ADR 0010). `insert.stl` und `divider.stl` bleiben geometrisch unverändert.
- Jedes Teil liegt druckfertig auf z = 0, ohne Stützmaterial. STL per CLI nach `stl/`; Raster + Trennwand zusammen höchstens 12 cm³, Passrahmen höchstens 12 cm³.
- `tests/check.sh` rendert alle drei mit und prüft: Passrahmen ≤ 183 × 130 mm; unabhängige Renderläufe dürfen parallel laufen (höchstens 4). Selbsttest grün.
- README „Drucken“: zuerst Teststücke drucken; was man prüft (Trennwand gleitet und hält, Karte passt zwischen die Zähne, Rahmen passt in die Box); welcher Parameter bei „zu stramm“ / „zu locker“ geändert wird (`divider_clearance`, `card_clearance`, `box_clearance`). „Aufbau“ und Befehle zum Neu-Erzeugen ergänzt.

## Offene Fragen

Keine. Freigegeben (Nutzer, 2026-12-24: „Alle drei munchkin ideen freigeben, passrahmen auch“).

## Umsetzung

Runner, 2026-12-24.

- **Neu `src/test_rack.scad`, `test_divider.scad`, `test_frame.scad`:** schneiden `insert()` bzw. `divider()` per `use` zu;
  eigene Maße nur für den Zuschnitt (30 × 15 mm, 1 mm). Der Ausschnitt liegt im linken Schacht, mittig um eine
  Rasterposition: Die schräge Trennwand braucht ca. 26 der 30 mm und sitzt deshalb nur an einer Stelle an beiden Enden ganz im
  Raster. Die Zähne des Nachbarschachts sind abgeschnitten; die Mittelwand ist dabei 0,01 mm dünner, sonst enthielte das STL
  winzige Splitterflächen.
- **Neu `stl/test-rack.stl`, `test-divider.stl`, `test-frame.stl`.**
- **`tests/check.sh`:** rendert die drei Teile mit, prüft den Passrahmen gegen 183 × 130 mm, höchstens 4 Renderläufe parallel.
- **README:** „Drucken“ (Teststücke zuerst, Prüftabelle mit Parametern), Befehle, „Aufbau“.
- **Test:** `tests/check.sh` grün, 23 s (vorher 38 s).
- **Kriterien geprüft:** Maße Raster 92,0 × 30 × 15 mm, Trennwand 13 mm hoch und 3,2 mm dick, Rahmen 182,1 × 130 × 1 mm ✓ · alle
  beginnen bei z = 0, je ein zusammenhängender, geschlossener Körper, Renderbilder angesehen ✓ · Raster 4,4 + Trennwand 3,7 =
  8,1 cm³, Rahmen 10,5 cm³ ✓ · `insert.stl` und `divider.stl` neu gerendert und byte-gleich ✓ · Selbsttest wird rot bei
  `divider_clearance` = 0 und bei zu breitem Passrahmen (`box_clearance` = 0,4), an einer Kopie probiert ✓.
- **Zusätzlich einmalig:** gekürzte Trennwand und Karte stehen ohne Überschneidung im Teststück, um ±1 mm versetzt kollidiert die
  Trennwand. Die Höchstwerte im README (`card_clearance` 1,4, `box_clearance` 0,9) laufen im
  Selbsttest grün, `divider_clearance` nur bis 0,35 (ab 0,4 hat die Trennwand gut 1 mm Spiel) → Rohidee 0014.
- **Hinweis:** `box_clearance` ändert nur die Breite; die Länge folgt aus den Karten (steht im README).
- **Nicht geprüft:** echter Druck, das macht der Nutzer.
- AGENTS.md nicht angepasst (nicht in `Berührt`): „Structure“ nennt die Teststücke nicht. Idee 0008 verlangt dort „about 40 s“, jetzt
  sind es etwa 25 s → Rohidee 0012. Kleineres `box_clearance` macht den Selbsttest rot → Rohidee 0013.
