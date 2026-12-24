# 0014: Trennwand: wenig Spielraum bei `divider_clearance`

Status: Rohidee · Value: – · Stand: 2026-12-24
Quelle: Runner, 2026-12-24, bei Idee 0009
Berührt: src/params.scad, tests/check.sh (je nach Antwort)
Konflikte: –
Hängt ab von: Idee 0009

## Idee

- Klemmt die Trennwand im Teststück, soll `divider_clearance` größer werden. Von 0,3 bis 0,35 bleibt der Selbsttest grün;
  ab 0,4 überschneidet die um 1 mm (nach vorn) versetzte Trennwand das Raster nicht mehr, die Gegenprobe wird rot.
  Gemessen bei 0,4: Kollision erst ab etwa 1,1 mm Versatz.
- Zum Nachbessern nach dem Probedruck bleibt also kaum Spielraum.

## Akzeptanzkriterien

(fehlt — vor „Agent Ready“ eintragen)

## Offene Fragen

- Erst den Probedruck abwarten: Reichen 0,3 bis 0,35 mm?
- Falls nicht: Wie viel Spiel entlang der Wand ist in Ordnung (Gegenprobe z. B. mit 1,5 mm), oder soll das Raster tiefer greifen?

## Umsetzung

(trägt der Runner ein)
