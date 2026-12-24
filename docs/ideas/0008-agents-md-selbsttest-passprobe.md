# 0008: AGENTS.md: Selbsttest und Teststücke nachtragen

Status: Agent Ready · Value: 3 · Stand: 2026-12-24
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

(trägt der Runner ein)
