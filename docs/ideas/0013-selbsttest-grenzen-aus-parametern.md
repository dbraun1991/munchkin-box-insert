# 0013: Selbsttest: Box-Grenzen aus params.scad statt fest

Status: Rohidee · Value: – · Stand: 2026-12-24
Quelle: Runner, 2026-12-24, bei Idee 0009
Berührt: tests/check.sh
Konflikte: –
Hängt ab von: Idee 0009

## Idee

- `tests/check.sh` prüft Einsatz und Passrahmen gegen fest eingetragene 183 × 130 mm. Das README rät bei zu lockerem
  Sitz, `box_clearance` zu verkleinern; dann wird der Selbsttest rot (ausprobiert mit 0,4: „TOO BIG“, 130,2 mm), obwohl
  das Teil noch in die Box passt.
- Ebenso bei geänderten Boxmaßen.

## Akzeptanzkriterien

(fehlt — vor „Agent Ready“ eintragen)

## Offene Fragen

- Grenzen aus `box_length`, `box_width`, `box_clearance` berechnen, oder die festen Werte als bewusste Schranke behalten?

## Umsetzung

(trägt der Runner ein)
