# 0011: Druckdateien zusätzlich als 3MF

Status: Umgesetzt · Value: 4 · Stand: 2026-12-24
Quelle: Diktat 2026-12-24, Analyse der Projekte four-/five-bolt-chain-guard
Berührt: neu: stl/insert.3mf, stl/divider.3mf; README.md, tests/check.sh
Konflikte: ADR 0005 (STL per CLI) — kein Widerspruch, zusätzliches Format
Hängt ab von: –

## Idee

Die Kettenschutz-Projekte liefern STL und 3MF. 3MF speichert die Einheit mm mit und ist kleiner.

## Akzeptanzkriterien

- `insert.3mf` und `divider.3mf` per CLI aus denselben Quellen erzeugt, Befehle im README.
- Bounding Box von 3MF und STL gleich (max. 0,01 mm Abweichung), geprüft in `tests/check.sh`.
- README-Tabelle nennt beide Formate; Selbsttest grün.

## Offene Fragen

Keine. Freigegeben (Nutzer, 2026-12-24: „Alle drei munchkin ideen freigeben, passrahmen auch“).

## Umsetzung

Runner, 2026-12-24.

- `stl/insert.3mf` (93 KB statt 1,3 MB als STL) und `stl/divider.3mf` neu, mit OpenSCAD 2021.01 per CLI aus
  `src/insert.scad` und `src/divider.scad` erzeugt.
- `tests/stl_bbox.py`: neuer Aufruf `same STL 3MF` (Einheit mm, Ecken der Bounding Box auf 0,01 mm gleich).
- `tests/check.sh`: vergleicht damit die beiden ausgelieferten Dateipaare in `stl/`.
- `README.md`: Tabelle nennt beide Formate, kurzer Hinweis dazu, Befehle ergänzt.

Geprüft:

- Befehle: genau wie im README ausgeführt, ohne Warnung oder Fehler. Die STL-Dateien in `stl/` sind
  byte-gleich mit frisch erzeugten, also aus demselben Quellstand.
- Bounding Box: Abweichung höchstens 0,0001 mm (Einsatz 182,07 × 130 × 42 mm, Trennwand
  90,24 × 40 × 3,2 mm). Gegenprobe: 0,02 mm Abweichung oder Einheit Zoll machen die Prüfung rot.
- Geometrie zusätzlich verglichen: gleich viele Dreiecke, gleiches Volumen, Punkte höchstens 0,0005 mm
  auseinander, Netz geschlossen.
- Selbsttest grün in 23 s (vorher 22 s).

Nicht geprüft: Öffnen in einem Slicer (keiner installiert). Der Selbsttest vergleicht die Dateien in `stl/`
miteinander, nicht mit dem Modell; veraltete Dateien erkennt er nicht.

Nicht geändert, weil nicht in den Kriterien: README „Lizenz“ und „Stand“ sowie `AGENTS.md` („What this
is“) nennen weiter nur STL.
