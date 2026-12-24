# 0006: Trennwand 3,2 mm, nur noch ein Zahn

Status: Agent Ready · Value: 8 · Stand: 2026-12-23
Quelle: Diktat 2026-12-23, ADR 0009
Berührt: src/munchkin-box-insert.scad, stl/divider-1-tooth.stl, stl/divider-2-teeth.stl (löschen), stl/divider.stl (neu), tests/check.sh, tests/stl_bbox.py, README.md (nur Abschnitt „Drucken“)
Konflikte: ADR 0007 (1 oder 2 Zacken offen) — gelöst: ADR 0009 ersetzt diesen Punkt
Hängt ab von: –

## Idee

Die Dicke der Trennwand hilft beim Greifen eines Kartenstapels: mindestens 80 % des Rasterabstands,
also 3,2 mm. Die Variante mit zwei Zacken wird verworfen ([ADR 0009](../adrs/0009-divider-one-tooth-min-thickness.md)).

## Akzeptanzkriterien

- `divider_thickness` Standard **3,2 mm**; `assert(divider_thickness >= 0.8 * tooth_pitch)` mit
  verständlicher Meldung. Kommentar `ADR 0009: …`.
- Ein zweites `assert` prüft, dass die Trennwand in eine Kerbe passt (Dicke + Spiel ≤ Rasterabstand ×
  cos(`card_angle`)), sonst Abbruch mit Meldung.
- `teeth_engaged`, `divider_head_wall`, der Kopf und der Giebel der 2-Zacken-Variante sind aus dem
  Modell entfernt; die Trennwand greift immer in einen Zahn.
- STL: `stl/divider.stl` (neu, Standardwerte); `stl/divider-1-tooth.stl` und `stl/divider-2-teeth.stl`
  gelöscht. `stl/insert.stl` neu erzeugt, falls sich etwas am Einsatz ändert.
- `tests/check.sh` und `tests/stl_bbox.py`: rendern und prüfen die eine Trennwand (auch parallel
  schlank, `card_angle` = 0), keine 2-Zacken-Fälle mehr. Selbsttest grün.
- README, nur Abschnitt „Drucken“: eine Trennwand-Datei, 6 + 2 Ersatz, Befehle angepasst; kein Hinweis
  mehr auf die Wahl nach Probedruck.

## Offene Fragen

## Umsetzung

(trägt der Runner ein)
