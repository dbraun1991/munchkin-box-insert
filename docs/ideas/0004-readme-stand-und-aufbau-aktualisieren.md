# 0004: README „Stand“ und „Aufbau“ nach dem Modell aktualisieren

Status: Umgesetzt · Value: 4 · Stand: 2026-12-23
Quelle: Runner, 2026-12-23, bei Idee 0001
Berührt: README.md
Konflikte: –
Hängt ab von: Idee 0001, Idee 0007 (damit „Aufbau“ die neuen src-Dateien kennt)

## Idee

- Nach Idee 0001 gibt es Modell, STL-Dateien und Selbsttest. Im README steht unter „Stand“ aber noch
  „Noch kein Modell. Maße, Kartenmengen und das CAD-Werkzeug sind offen“.
- Der Abschnitt „Aufbau“ kennt `src/`, `stl/` und `tests/` noch nicht.
- Die Kriterien von 0001 verlangten nur den Abschnitt „Drucken“, deshalb hat der Runner beides nicht angefasst.

## Akzeptanzkriterien

- „Stand“: Modell, STLs und Selbsttest sind fertig; noch nicht gedruckt. Die Trennwand greift in einen
  Zahn und ist 3,2 mm dick (ADR 0009). Link auf `docs/images/insert.png`.
- „Aufbau“ nennt `src/`, `stl/`, `tests/`, `docs/sketches/` (Wegwerf-Skizzen, nicht das Modell),
  `docs/images/`, `docs/adrs/`, `docs/ideas/`, jeweils mit einer kurzen Zeile.
- Sonst nichts am README ändern; Selbsttest grün.

## Offene Fragen

## Umsetzung

2026-12-23 (Runner):

- `README.md`, „Stand“: Modell, STLs und Selbsttest fertig, noch nicht gedruckt; Trennwand greift in
  einen Zahn, 3,2 mm dick, Link auf ADR 0009; Link auf `docs/images/insert.png`.
- `README.md`, „Aufbau“: neue Zeilen für `src/`, `stl/`, `tests/`, `docs/sketches/` (Wegwerf-Skizzen,
  nicht das Modell), `docs/images/`; `docs/adrs/` und `docs/ideas/` bleiben (Reihenfolge angepasst).
- Prüfung: `git diff README.md` zeigt nur die Abschnitte „Stand“ und „Aufbau“; Link-Ziele
  `docs/images/insert.png` und `docs/adrs/0009-…` existieren. Selbsttest `tests/check.sh` grün.
- Nicht geprüft: Darstellung auf GitHub (Markdown nur lokal gelesen).
