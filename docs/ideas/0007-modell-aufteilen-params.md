# 0007: Modell aufteilen — Einsatz und Trennwand einzeln, gemeinsame params.scad

Status: Agent Ready · Value: 7 · Stand: 2026-12-23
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
- `tests/check.sh` rendert `insert.scad` und `divider.scad` (Standard und parallel schlank mit `-D`);
  Selbsttest grün.
- README, Abschnitt „Drucken“: Befehle auf die neuen Dateien; Hinweis, dass Maße in `src/params.scad`
  geändert werden. AGENTS.md: Zeile `src/` unter „Structure“ nennt die vier Dateien.

## Offene Fragen

## Umsetzung

(trägt der Runner ein)
