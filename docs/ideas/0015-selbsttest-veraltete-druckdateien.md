# 0015: Selbsttest: veraltete Druckdateien in stl/ erkennen

Status: Umgesetzt · Value: 5 · Stand: 2026-12-26
Quelle: Runner, 2026-12-24, bei Idee 0011
Berührt: tests/check.sh, README.md; ggf. neu: tests/stl_compare.py
Konflikte: –
Hängt ab von: Idee 0009, Idee 0011

## Idee

Der Selbsttest rendert die Teile frisch und prüft diese. Die ausgelieferten Dateien in `stl/` vergleicht
er nur untereinander (STL gegen 3MF, Idee 0011). Wird das Modell geändert und das Neuerzeugen vergessen,
bleibt der Test grün.

- **[Vorschlag]** Die frisch gerenderten STL-Dateien mit denen in `stl/` vergleichen. Kostet keine
  zusätzliche Renderzeit.

## Akzeptanzkriterien

- `tests/check.sh` vergleicht alle fünf STL in `stl/` (Einsatz, Trennwand, drei Teststücke) mit den frisch gerenderten: gleiche Eckpunkte mit 0,01 mm Toleranz, Reihenfolge in der Datei egal.
- Abweichung oder fehlende Datei → **rot**, mit Dateiname und Hinweis auf die Befehle zum Neu-Erzeugen im README.
- Kein zusätzlicher Renderlauf; nur Python-Standardbibliothek.
- Einmal auf einer Kopie außerhalb des Repos geprüft und in „Umsetzung“ notiert: ein geänderter Parameter ohne neue STL wird rot.
- README „Drucken“: ein Satz, dass nach Änderungen an `params.scad` die Dateien in `stl/` neu erzeugt werden müssen, sonst ist der Selbsttest rot. Selbsttest mit Standardwerten grün.

## Offene Fragen

Keine. Freigegeben (Nutzer, 2026-12-24: „Hört sich gut an. so machen und für den runner vorbereiten“).

## Umsetzung

2026-12-26 (Runner)

- `tests/stl_compare.py` (neu): vergleicht die Eckpunkte zweier STL-Dateien in beide Richtungen, Toleranz 0,01 mm,
  Reihenfolge egal, nur Standardbibliothek. Liest die Dateien mit `read_vertices` aus `tests/stl_bbox.py`.
- `tests/check.sh`: vergleicht die fünf STL in `stl/` mit den ohnehin gerenderten Teilen. Abweichung oder fehlende
  Datei → rot, mit Dateiname und Hinweis auf die Befehle im README, Abschnitt „Drucken“.
- `README.md` „Drucken“: Satz zum Neu-Erzeugen nach Änderungen an `params.scad`.

Geprüft:

- Standardwerte: alle fünf Dateien gleich, Selbsttest grün in 25 s (vorher 23 s), kein zusätzlicher Renderlauf.
- Kopie außerhalb des Repos, `box_clearance` = 0,4 ohne neue STL: `insert.stl` und `test-frame.stl` als abweichend
  gemeldet, Selbsttest rot. Trennwand und `test-rack.stl` hängen davon nicht ab und bleiben gleich.
- Gleiche Kopie, `test-divider.stl` gelöscht: als fehlend gemeldet.
- Einsatz mit gemischter Dreiecks-Reihenfolge und 0,005 mm verschoben: gleich; 0,02 mm verschoben: abweichend.

Grenze: Verglichen werden nur Eckpunkte, nicht die Dreiecke. Die 3MF-Dateien werden weiter nur über die Außenmaße
geprüft, siehe Rohidee [0016](0016-selbsttest-3mf-gegen-modell.md).
