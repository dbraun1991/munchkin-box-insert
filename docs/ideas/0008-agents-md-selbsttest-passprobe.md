# 0008: AGENTS.md: Selbsttest und Teststücke nachtragen

Status: Umgesetzt · Value: 3 · Stand: 2026-12-26
Quelle: Runner, 2026-12-23, bei Idee 0005
Berührt: AGENTS.md
Konflikte: Idee 0009 (Dauer) — gelöst: gemessene Dauer eintragen
Hängt ab von: Idee 0005, Idee 0009, Idee 0013, Idee 0015

## Idee

- Seit Idee 0005 dauert `tests/check.sh` etwa 40 s statt etwa 15 s und prüft auch die Passung
  (Passprobe, Gegenprobe, Karten-Probe). AGENTS.md → „Runner settings“ nennt noch „about 15 s“ und
  „checks asserts and STL bounding boxes“.
- In AGENTS.md → „Structure“ fehlt `tests/fit_probe.scad` (Hilfsdatei der Passprobe).

## Akzeptanzkriterien

- „Runner settings“ → Self-test nennt die beim Umsetzen gemessene Dauer (zuletzt etwa 24 s) und was geprüft wird: Rendern und asserts, Bounding Boxes, 3MF gegen STL, Passprobe (Trennwand, Gegenprobe ±1 mm, Karte), Druckdateien aktuell (Idee 0015).
- „Structure“: `src/` nennt `test_rack.scad`, `test_divider.scad`, `test_frame.scad`; `stl/` nennt STL und 3MF sowie die Teststücke; `tests/` nennt alle vorhandenen Dateien, auch `fit_probe.scad`.
- Sonst keine Änderung an AGENTS.md.

## Offene Fragen

Keine. Freigegeben (Nutzer, 2026-12-24: „Hört sich gut an. so machen und für den runner vorbereiten“).
Ersetzt „about 40 s“; enthält Idee 0012.

## Umsetzung

2026-12-26, Runner (globaler Lauf).

- `AGENTS.md` → „Structure“: `src/` nennt die drei Teststück-Modelle, `stl/` nennt STL, 3MF und die
  Teststücke, `tests/` nennt alle vier Dateien (`check.sh`, `stl_bbox.py`, `stl_compare.py`, `fit_probe.scad`).
- `AGENTS.md` → „Runner settings“ → Self-test: geprüfte Punkte und Dauer („about 24 s“).

Geprüft:

- Selbsttest grün vor und nach der Änderung; gemessen 23,9 s und 23,6 s.
- Aufgezählte Prüfungen mit `tests/check.sh` und seiner Ausgabe verglichen, Dateinamen mit dem Inhalt
  von `src/`, `stl/` und `tests/`.
- Sonst keine Änderung an AGENTS.md: im `git diff` nur diese vier Stellen. Der Ordner `thingiverse/`
  bleibt Idee 0017.
