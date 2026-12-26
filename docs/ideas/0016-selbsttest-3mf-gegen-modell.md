# 0016: Selbsttest: 3MF-Dateien genauer prüfen

Status: Rohidee · Value: – · Stand: 2026-12-26
Quelle: Runner, 2026-12-26, bei Idee 0015
Berührt: tests/check.sh, tests/stl_compare.py
Konflikte: –
Hängt ab von: Idee 0015

## Idee

- Seit Idee 0015 vergleicht der Selbsttest die STL-Dateien in `stl/` Punkt für Punkt mit dem Modell. Die beiden
  3MF-Dateien vergleicht er weiter nur über die Außenmaße mit der STL (Idee 0011).
- Lücke: Ändert sich etwas im Inneren (z. B. Gitter oder Zahnraster) bei gleichen Außenmaßen und werden nur die STL neu
  erzeugt, bleibt eine veraltete 3MF unbemerkt.
- **[Vorschlag]** Die Eckpunkte der 3MF genauso mit den frisch gerenderten STL vergleichen, ohne zusätzlichen Renderlauf.

## Akzeptanzkriterien

(fehlt — vor „Agent Ready“ eintragen)

## Offene Fragen

## Umsetzung

(trägt der Runner ein)
