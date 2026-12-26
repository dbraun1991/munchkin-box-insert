# 0013: Selbsttest: Box-Grenzen aus params.scad statt fest

Status: Umgesetzt · Value: 5 · Stand: 2026-12-26
Quelle: Runner, 2026-12-24, bei Idee 0009
Berührt: tests/check.sh, src/params.scad (nur echo-Zeile)
Konflikte: –
Hängt ab von: Idee 0009

## Idee

- `tests/check.sh` prüft Einsatz und Passrahmen gegen fest eingetragene 183 × 130 mm. Das README rät bei zu lockerem
  Sitz, `box_clearance` zu verkleinern; dann wird der Selbsttest rot (ausprobiert mit 0,4: „TOO BIG“, 130,2 mm), obwohl
  das Teil noch in die Box passt.
- Ebenso bei geänderten Boxmaßen.

## Akzeptanzkriterien

- `tests/check.sh` berechnet die Grenzen für Einsatz und Passrahmen aus den Werten des Modells: Länge und Breite = Box innen − 2 × `box_clearance`, Höhe = `box_height`. Keine festen 183 / 130 / 64 mehr.
- Die Werte kommen aus der `DIM`-Ausgabe von `params.scad` (dort ergänzen), nicht aus einer zweiten Kopie. Keine Maßänderung am Modell.
- Mit Standardwerten bleiben die Grenzen 183 × 130 × 64 mm; Selbsttest grün.
- Einmal auf einer Kopie außerhalb des Repos geprüft und in „Umsetzung“ notiert: `box_clearance` = 0,4 meldet kein „TOO BIG“ mehr; ein Einsatz, der größer als die Grenze ist, wird weiterhin rot.

## Offene Fragen

Keine. Freigegeben (Nutzer, 2026-12-24: „Hört sich gut an. so machen und für den runner vorbereiten“).

## Umsetzung

2026-12-26 (Runner)

- `src/params.scad`: Die `DIM`-Ausgabe enthält zusätzlich `box_length`, `box_width`, `box_height` und `box_clearance`.
  Nur die echo-Zeile ist geändert, keine Maße.
- `tests/check.sh`: Neue Funktion `box_check` berechnet die Grenzen für Einsatz und Passrahmen aus der `DIM`-Zeile des
  jeweiligen Teils (Länge und Breite − 2 × `box_clearance`, Höhe = `box_height`). Die festen 183 / 130 / 64 sind weg.
  Fehlt ein Wert in der Ausgabe, wird der Test rot.

Geprüft:

- Standardwerte: Grenzen 183 × 130 × 64 mm, Selbsttest grün in 23 s.
- Kopie außerhalb des Repos, `box_clearance` = 0,4: Grenze 183,2 × 130,2 mm, Einsatz und Passrahmen 130,2 mm breit, kein
  „TOO BIG“, Selbsttest grün.
- Kopie, Einsatz in `insert.scad` um 1 % vergrößert (183,89 × 131,30 mm): „TOO BIG“, Selbsttest rot.
- Kopie ohne `box_clearance` in der `DIM`-Ausgabe: Selbsttest rot.

Nicht ausprobiert: geänderte Boxmaße. Sie laufen über dieselbe Rechnung.
