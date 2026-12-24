# 0005: Selbsttest: Passprobe Trennwand im Raster

Status: Agent Ready · Value: 6 · Stand: 2026-12-23
Quelle: Runner, 2026-12-23, bei Idee 0001
Berührt: tests/check.sh (evtl. eine Hilfsdatei unter tests/)
Konflikte: –
Hängt ab von: Idee 0001, Idee 0006 (Trennwand 3,2 mm, ein Zahn), Idee 0007 (Modell aufgeteilt)

## Idee

- Bei 0001 hat der Runner einmalig mit einer Hilfsdatei geprüft, dass die Trennwand (1 und 2 Zacken)
  an Rasterpositionen ohne Überschneidung im Einsatz steht und daneben kollidiert, auch mit Fischgrät
  und mit `card_angle` = 0. Der Selbsttest `tests/check.sh` prüft das bisher nicht, nur Bounding Boxes.
- Vorschlag: diese Passprobe (Schnittmenge Einsatz ∩ eingesetzte Trennwand muss leer sein) und eine
  Karten-Probe in den Selbsttest aufnehmen, damit Parameteränderungen die Passung nicht unbemerkt brechen.

## Akzeptanzkriterien

- `tests/check.sh` enthält eine **Passprobe**: Trennwand (nach Idee 0006: 3,2 mm, ein Zahn) im Einsatz
  an mindestens drei Rasterpositionen je Schacht (vorn, Mitte, hinten), für
  `herringbone` = false und true sowie `card_angle` = 0 mit schlanken Werten (Wände 1,2 / Zähne 1,0 /
  Spiel 0,5). Schnittmenge Einsatz ∩ Trennwand ist jeweils **leer**.
- **Gegenprobe:** dieselbe Trennwand um 1 mm entlang der Wand versetzt → Schnittmenge **nicht leer**
  (sie sitzt also im Raster fest).
- **Karten-Probe:** eine Karte 87 × 0,3 × 56 mm im Winkel `card_angle` zwischen den Zahnspitzen
  überschneidet den Einsatz nicht.
- Hilfsdatei(en) unter `tests/`, die `src/params.scad`, `src/common.scad`, `src/insert.scad`/`src/divider.scad` per `use`/`include` nutzen (Idee 0007), keine
  Kopie des Modells. Nur OpenSCAD 2021.01 und Python-Standardbibliothek.
- Der ganze Selbsttest läuft in höchstens 2 Minuten und ist grün; ein absichtlich falscher Wert
  (z. B. `divider_clearance` = 0 mit Kollision) macht ihn rot (einmal von Hand geprüft, in
  „Umsetzung“ notiert).

## Offene Fragen

## Umsetzung

(trägt der Runner ein)
