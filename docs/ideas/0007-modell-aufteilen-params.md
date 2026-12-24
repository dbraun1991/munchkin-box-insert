# 0007: Modell aufteilen — Einsatz und Trennwand einzeln, gemeinsame params.scad

Status: Umgesetzt · Value: 7 · Stand: 2026-12-23
Quelle: Diktat 2026-12-23, ADR 0010
Berührt: src/munchkin-box-insert.scad (löschen), src/params.scad, src/common.scad, src/insert.scad, src/divider.scad (neu), stl/*.stl, tests/check.sh, tests/stl_bbox.py, README.md (nur Abschnitt „Drucken“), AGENTS.md (nur Zeile `src/` unter „Structure“)
Konflikte: –
Hängt ab von: Idee 0006

## Idee

„Die Dateien sollen bitte einzeln liegen (Box und Trennwand)“ — aufteilen mit gemeinsamer
`params.scad` ([ADR 0010](../adrs/0010-split-model-shared-params.md)).

## Akzeptanzkriterien

- `src/params.scad`: alle Parameter mit Customizer-Kommentaren und Standardwerten wie bisher, die
  abgeleiteten Werte und alle Parameter-`assert`s. Kein anderes File setzt ein Maß.
- `src/common.scad` **[Vorschlag]**: gemeinsame Geometrie (Zahnraster, Schachtumriss, Streifen im
  Kartenwinkel), die Einsatz und Trennwand beide brauchen.
- `src/insert.scad` erzeugt nur den Einsatz, `src/divider.scad` nur die Trennwand (in
  Druckorientierung); beide per `include <params.scad>` und `include`/`use <common.scad>`.
  Jede Datei lässt sich in OpenSCAD direkt öffnen und rendern.
- `part` und `src/munchkin-box-insert.scad` sind entfernt. ADR-Kommentare wandern mit.
- Geometrie unverändert: `stl/insert.stl` und `stl/divider.stl` neu erzeugt aus den neuen Dateien,
  Bounding Boxes gleich wie vorher (±0,01 mm, in „Umsetzung“ notiert).
- `tests/check.sh` rendert `insert.scad` und `divider.scad` mit Standardwerten; Selbsttest grün.
- README, Abschnitt „Drucken“: Befehle auf die neuen Dateien; Hinweis, dass Maße in `src/params.scad`
  geändert werden. AGENTS.md: Zeile `src/` unter „Structure“ nennt die vier Dateien.

## Offene Fragen

## Umsetzung

2026-12-23, Runner (vom globalen Runner gestartet).

Geändert:
- `src/munchkin-box-insert.scad` gelöscht (mit `git rm`), samt `part`-Schalter und dessen `assert`.
- `src/params.scad` (neu): alle Parameter mit Customizer-Abschnitten/-Kommentaren und unveränderten
  Standardwerten, `/* [Hidden] */` mit den abgeleiteten Werten, `DIM`-Echo und alle Parameter-`assert`s
  (ADR 0004/0008/0009-Kommentare mitgenommen).
- `src/common.scad` (neu): `rack_2d`, `slot_solids_2d`, `strip_2d` mit dem Kopfkommentar zur
  Verbindung Trennwand ↔ Raster (ADR 0007/0008). Wird nach `params.scad` per `include` geladen
  (nicht `use`, weil die Module die Werte aus `params.scad` brauchen und `-D` sonst nicht ankäme);
  rendert allein nichts.
- `src/insert.scad` (neu): `include <params.scad>`, `include <common.scad>`, Sechseckgitter, Boden,
  Stirnwände, `insert();`.
- `src/divider.scad` (neu): `include <params.scad>`, `include <common.scad>`, `divider_2d`,
  `divider();` liegend in Druckorientierung.
- `tests/check.sh`: rendert `src/insert.scad` und `src/divider.scad` ohne `-D`. `tests/stl_bbox.py`
  brauchte keine Änderung.
- `README.md` „Drucken“: Link und Befehle auf die neuen Dateien (auch der PNG-Befehl), Hinweis auf
  `src/params.scad`. `AGENTS.md` „Structure“: Zeile `src/` nennt die vier Dateien.
- `stl/insert.stl`, `stl/divider.stl` aus den neuen Dateien neu erzeugt: **byte-gleich** mit den
  bisherigen (git sieht keine Änderung), daher nicht im Commit.

Selbsttest: `tests/check.sh` vorher und nachher grün.

Kriterien:
- params.scad mit allen Parametern/asserts: Diff-Vergleich mit der alten Datei; außer
  `params.scad` setzt keine Datei ein Maß (insert/divider/common enthalten nur Geometrie;
  die Lage `4 * tooth_pitch` der liegenden Trennwand ist eine Position, kein Maß, wie bisher).
- Einzeln öffnen und rendern: `openscad -o … src/insert.scad` und `src/divider.scad` direkt, ohne
  Warnungen; `-D 'wall_height=45'` auf `divider.scad` wirkt (Höhe 45 mm).
- `part`/alte Datei entfernt: `grep` findet außer in Ideen/ADRs keine Verweise mehr.
- Bounding Boxes vorher = nachher: Einsatz 182,071 × 130,000 × 42,000 mm, Trennwand
  90,236 × 40,000 × 3,200 mm (Abweichung 0, Dateien byte-gleich).
- check.sh/README/AGENTS: siehe oben.

Nicht geprüft: OpenSCAD-GUI (Customizer-Anzeige bei `include`, laut ADR 0010 evtl. ohne Parameter),
`docs/images/insert.png` nicht neu erzeugt (Geometrie unverändert).
