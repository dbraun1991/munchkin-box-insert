# 0008: AGENTS.md: Selbsttest-Dauer und `fit_probe.scad` nachtragen

Status: Klärung nötig · Value: 3 · Stand: 2026-12-24
Quelle: Runner, 2026-12-23, bei Idee 0005
Berührt: AGENTS.md
Konflikte: Idee 0009 (Selbsttest dauert seitdem etwa 23 s, Kriterium verlangt „about 40 s“)
Hängt ab von: Idee 0005

## Idee

- Seit Idee 0005 dauert `tests/check.sh` etwa 40 s statt etwa 15 s und prüft auch die Passung
  (Passprobe, Gegenprobe, Karten-Probe). AGENTS.md → „Runner settings“ nennt noch „about 15 s“ und
  „checks asserts and STL bounding boxes“.
- In AGENTS.md → „Structure“ fehlt `tests/fit_probe.scad` (Hilfsdatei der Passprobe).

## Akzeptanzkriterien

- „Runner settings“ → Self-test nennt „about 40 s“ und zusätzlich die Passprobe (Trennwand, Gegenprobe ±1 mm, Karte).
- „Structure“ → `tests/` nennt `fit_probe.scad`.
- Sonst keine Änderung an AGENTS.md.

## Offene Fragen

- **Runner, 2026-12-24:** „about 23 s“ statt „about 40 s“ in AGENTS.md eintragen? (ja / nein)
  Grund: Seit Idee 0009 läuft der Selbsttest parallel, am 2026-12-24 gemessen: 23 s; „about 40 s“ wäre falsch.
  Die übrigen Kriterien sind klar. An AGENTS.md wurde nichts geändert. Die Teststücke aus Idee 0012 sind
  hier nicht enthalten.

## Umsetzung

(trägt der Runner ein)
