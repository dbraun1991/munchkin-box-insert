# 0005: Selbsttest: Passprobe Trennwand im Raster

Status: Rohidee · Value: – · Stand: 2026-12-23
Quelle: Runner, 2026-12-23, bei Idee 0001
Berührt: tests/check.sh (evtl. eine Hilfsdatei unter tests/)
Konflikte: –
Hängt ab von: Idee 0001

## Idee

- Bei 0001 hat der Runner einmalig mit einer Hilfsdatei geprüft, dass die Trennwand (1 und 2 Zacken)
  an Rasterpositionen ohne Überschneidung im Einsatz steht und daneben kollidiert, auch mit Fischgrät
  und mit `card_angle` = 0. Der Selbsttest `tests/check.sh` prüft das bisher nicht, nur Bounding Boxes.
- Vorschlag: diese Passprobe (Schnittmenge Einsatz ∩ eingesetzte Trennwand muss leer sein) und eine
  Karten-Probe in den Selbsttest aufnehmen, damit Parameteränderungen die Passung nicht unbemerkt brechen.

## Akzeptanzkriterien

(fehlt — vor „Agent Ready“ eintragen)

## Offene Fragen

## Umsetzung

(trägt der Runner ein)
