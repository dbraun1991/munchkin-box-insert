# 0010: README: Druckeinstellungen und Status-Checkliste

Status: Umgesetzt · Value: 6 · Stand: 2026-12-24
Quelle: Diktat 2026-12-24, Analyse der Projekte four-/five-bolt-chain-guard
Berührt: README.md
Konflikte: –
Hängt ab von: Idee 0009

## Idee

Beide Kettenschutz-READMEs haben Druckeinstellungen, das 5-Loch-README auch eine Status-Checkliste. Hier fehlt beides.

- Schicht 0,2 mm, Düse 0,4 mm, PLA (Box steht drinnen), kein Stützmaterial, Boden nach unten. 3 Wandlinien, 15 % Infill
  (Kettenschutz: 100 %, dort wirken Fahrkräfte).
- Checkliste: Modell, STL, Selbsttest, Teststück gedruckt, Trennwand und Karte passen, Passrahmen passt in die Box, voller Druck passt.

## Akzeptanzkriterien

- Unterabschnitt „Druckeinstellungen“ in „Drucken“: Werte wie oben, als „noch nicht im Druck erprobt“ gekennzeichnet; Druckbett mind. 185 × 135 mm; Gewicht massiv ca. 101 g Einsatz und 14 g je Trennwand (PLA).
- „Stand“ enthält die Checkliste; nur Modell, STL und Selbsttest sind abgehakt.

## Offene Fragen

Keine. Freigegeben (Nutzer, 2026-12-24: „Alle drei munchkin ideen freigeben, passrahmen auch“).

## Umsetzung

Runner, 2026-12-24.

- **README „Stand“:** Checkliste mit 7 Punkten; abgehakt sind nur Modell, STL-Dateien und Selbsttest.
- **README „Drucken“:** neuer Unterabschnitt „Druckeinstellungen“ mit allen Werten, als „noch nicht im Druck erprobt“ gekennzeichnet.
- **Test:** `tests/check.sh` vorher und nachher grün.
- **Kriterien geprüft:** alle 5 STL-Dateien neu gerendert und byte-gleich mit `stl/` ✓ · Einsatz 182,1 × 130 mm, passt auf
  185 × 135 mm ✓ · Gewicht aus dem STL-Volumen mit 1,24 g/cm³: Einsatz 81,3 cm³ = 100,8 g, Trennwand 11,4 cm³ = 14,1 g ✓.
- **Nicht geprüft:** echter Druck; die Druckeinstellungen sind Startwerte. Die übrigen Punkte der Checkliste hakt der Nutzer nach dem
  Druck ab.
