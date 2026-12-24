# 0005: Selbsttest: Passprobe Trennwand im Raster

Status: Umgesetzt · Value: 6 · Stand: 2026-12-23
Quelle: Runner, 2026-12-23, bei Idee 0001
Berührt: tests/check.sh (evtl. eine Hilfsdatei unter tests/)
Konflikte: –
Hängt ab von: Idee 0001, Idee 0006 (Trennwand 3,2 mm, ein Zahn), Idee 0007 (Modell aufgeteilt)

## Idee

- Bei 0001 hat der Runner einmalig mit einer Hilfsdatei geprüft, dass die Trennwand (1 und 2 Zacken)
  an Rasterpositionen ohne Überschneidung im Einsatz steht und daneben kollidiert, auch mit Fischgrät
  und mit `card_angle` = 0. Der Selbsttest `tests/check.sh` prüft das bisher nicht, nur Bounding Boxes.
- Vorschlag: diese Passprobe (Schnittmenge Einsatz ∩ eingesetzte Trennwand muss leer sein) und eine
  Karten-Probe in den Selbsttest aufnehmen, damit Parameteränderungen die Passung nicht unbemerkt brechen.

## Akzeptanzkriterien

- `tests/check.sh` enthält eine **Passprobe**: Trennwand (nach Idee 0006: 3,2 mm, ein Zahn) im Einsatz
  an mindestens drei Rasterpositionen je Schacht (vorn, Mitte, hinten), mit Standardwerten
  (nur eine Variante, ADR 0011). Schnittmenge Einsatz ∩ Trennwand ist jeweils **leer**.
- **Gegenprobe:** dieselbe Trennwand um 1 mm entlang der Wand versetzt → Schnittmenge **nicht leer**
  (sie sitzt also im Raster fest).
- **Karten-Probe:** eine Karte 87 × 0,3 × 56 mm im Winkel `card_angle` zwischen den Zahnspitzen
  überschneidet den Einsatz nicht.
- Hilfsdatei(en) unter `tests/`, die `src/params.scad`, `src/common.scad`, `src/insert.scad`/`src/divider.scad` per `use`/`include` nutzen (Idee 0007), keine
  Kopie des Modells. Nur OpenSCAD 2021.01 und Python-Standardbibliothek.
- Der ganze Selbsttest läuft in höchstens 2 Minuten und ist grün; ein absichtlich falscher Wert
  (z. B. `divider_clearance` = 0 mit Kollision) macht ihn rot (einmal von Hand geprüft, in
  „Umsetzung“ notiert).

## Offene Fragen

## Umsetzung

Runner, 2026-12-23.

- **Neu `tests/fit_probe.scad`:** bindet `src/params.scad` per `include` und `src/insert.scad` /
  `src/divider.scad` per `use` ein (keine Kopie des Modells). Die gedruckte Trennwand (`divider()`)
  wird mit der genauen Umkehrung ihrer Drucklage in den Schacht zurückgestellt und auf den Boden
  gesetzt. `probe="fit"`: Trennwand in Raster vorn / Mitte / hinten (aus den Parametern berechnet,
  derzeit Zahn 1, 13, 25) in beiden Schächten plus je eine Karte 87 × 0,3 × 56 mm im Winkel
  `card_angle` mittig zwischen den Zahnspitzen; gerendert wird Einsatz ∩ Proben.
  `probe="shift"`: Trennwand im mittleren Raster, um `shift` mm entlang der Wand versetzt.
- **`tests/check.sh`:** neuer Abschnitt 3 mit Funktion `probe`. „Leer“ heißt: CGAL meldet nur
  das Außenvolumen (`Volumes: 1`). Flächen, die sich nur berühren (Trennwand und Karte stehen auf
  dem Boden), haben kein Volumen und zählen nicht (nachgerechnet: Volumen des Fit-Ergebnisses
  ≈ 0 mm³, versetzt ≈ 44 mm³). Erwartet: `fit` leer; `shift` ±1 mm in Schacht 0 und 1 nicht leer
  (4 Renders). Die Warnung „2-manifold“ des Schnittkörpers ist erlaubt, jede andere
  WARNING/ERROR/Assertion macht den Test rot.
- **Test:** `tests/check.sh` grün, 39 s (vorher 6 s; Grenze 2 min).
- **Kriterien geprüft:** Passprobe 3 Positionen je Schacht leer ✓ · Gegenprobe ±1 mm nicht leer ✓ ·
  Karten-Probe leer ✓ · Hilfsdatei nutzt das Modell per `use`/`include`, nur OpenSCAD 2021.01 +
  Bash ✓ · Rot-Probe von Hand: `divider_clearance = 0` in `src/params.scad` → „FAIL probe fit:
  insert ∩ probe is solid, expected empty“, „Selbsttest ROT“; danach zurückgesetzt ✓.
- **Karten-Probe gegengeprüft (Hilfskopie, gelöscht):** Karte 5 mm länger → überschneidet (5 Volumen).
  Karte nur 2 mm länger überschneidet in der Schachtmitte **nicht**: ihre Enden liegen parallel zu den
  Zahnflanken und rutschen in die Zahnlücken. Die Probe prüft also „Karte passt zwischen die
  Zahnspitzen“, nicht die Kartenluft auf den Zehntelmillimeter.
- **Hinweis:** Eine Änderung per `-D` auf der Kommandozeile wirkt nur in `fit_probe.scad` selbst,
  nicht in den per `use` geladenen Teilen; für die Rot-Probe also `src/params.scad` ändern.
- **Nicht geprüft:** echte Passung im Druck (kein Probedruck).
- AGENTS.md (Selbsttest „about 15 s“, Struktur ohne `fit_probe.scad`) nicht angepasst, da nicht in
  `Berührt` → Rohidee 0008.
