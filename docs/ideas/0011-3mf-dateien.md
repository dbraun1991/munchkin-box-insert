# 0011: Druckdateien zusätzlich als 3MF

Status: Rohidee · Value: 4 · Stand: 2026-12-24
Quelle: Diktat 2026-12-24, Analyse der Projekte four-/five-bolt-chain-guard
Berührt: neu: stl/insert.3mf, stl/divider.3mf; README.md, tests/check.sh
Konflikte: ADR 0005 (STL per CLI) — kein Widerspruch, zusätzliches Format
Hängt ab von: –

## Idee

**[Vorschlag]** Die Kettenschutz-Projekte liefern STL und 3MF. 3MF speichert die Einheit mm mit und ist kleiner.

## Akzeptanzkriterien

- `insert.3mf` und `divider.3mf` per CLI aus denselben Quellen erzeugt, Befehle im README.
- Bounding Box von 3MF und STL gleich (max. 0,01 mm Abweichung), geprüft in `tests/check.sh`.
- README-Tabelle nennt beide Formate; Selbsttest grün.

## Offene Fragen

1. 3MF gewünscht oder reicht STL?

## Umsetzung

(trägt der Runner ein)
