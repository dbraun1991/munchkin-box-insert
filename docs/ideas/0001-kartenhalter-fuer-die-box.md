# 0001: Kartenhalter für die Aufbewahrungsbox

Status: Rohidee · Value: – · Stand: 2026-12-23
Quelle: Diktat 2026-12-23, Foto docs/images/box-view.jpeg
Berührt: – (noch offen, je nach CAD-Werkzeug)
Konflikte: –
Entscheidungen: ADR 0004 (Karten hochkant auf der langen Kante, Wände ≥ 2/3 Kartenhöhe)
Hängt ab von: –

## Idee

3D-gedruckter Kartenhalter, der in der Munchkin-Aufbewahrungsbox sitzt. „Weiteres folgt“ (Diktat).

- Inhalt: **Grundspiel + 3 Erweiterungen** (Diktat 2026-12-23).
- Box: die Box von „Munchkin 3+4“, Foto: [box-view.jpeg](../images/box-view.jpeg). Rechteckige Pappbox,
  im Foto liegen zwei Kartenstapel flach und hochformatig nebeneinander an der hinteren Wand, der
  Rest der Box ist leer.
- Boxmaße (Diktat 2026-12-23), außen / innen:
  - Länge 186 / **184 mm**
  - Breite 133 / **131 mm**
  - Höhe 65 / **64 mm**
- Kartenmaß: **56 × 87 mm** (Diktat 2026-12-23).
- Karten **stehen auf der langen Kante** (56 mm hoch), Schachtwände decken **mind. 2/3 der Kartenhöhe**
  (≥ 37,3 mm), damit sie gut sitzen und gut herausnehmbar sind. Drucker egal, wird später gesucht.
  → [ADR 0004](../adrs/0004-cards-stand-on-long-edge.md)
- **[Vorschlag] Anordnung:** zwei Schächte nebeneinander entlang der Boxlänge (2 × 87 mm + Spiel +
  3 Wände ≈ 182 mm ≤ 184 mm), Karten stehen quer zur Länge hintereinander, je Schacht ca. 125 mm
  Stapeltiefe, zusammen ca. 250 mm, genug für ca. 500 Karten. Alternative: ein Schacht quer
  (87 mm entlang der 131 mm), ca. 175 mm Stapeltiefe, dazu ein 40 mm breiter Streifen für Würfel o. Ä.

- **[Vorschlag]** Getrennte Fächer für Tür- und Schatzkarten, dazu Platz für Erweiterungen.
- **[Vorschlag]** Druckfertige STL plus editierbares Quellmodell im Repo (so steht es in der Repo-Beschreibung).

## Akzeptanzkriterien

(fehlt — vor „Agent Ready“ eintragen)

## Offene Fragen

1. **CAD-Werkzeug:** parametrisch per Code (OpenSCAD, CadQuery; der Runner baut und prüft) oder GUI (Fusion, FreeCAD)?
2. **„mind. 2/3 der Schächte abgedeckt“:** Heißt das, Griffmulden schneiden höchstens 1/3 der Schachtbreite (87 mm) aus?
3. **Fächer:** zwei Schächte (Tür / Schatz) oder Trennwände je Spiel/Erweiterung (bis zu 8 Fächer)?
4. **Weitere Teile:** Würfel, Stufenzähler, Figuren mit in die Box?
5. **Kartenmenge:** Stapeltiefe aller Tür- bzw. Schatzkarten in mm (oder Kartenzahl); mit oder ohne Hüllen?

Beantwortet: Innenmaße 184 × 131 × 64 mm · Karten 56 × 87 mm · hochkant auf der langen Kante,
Wände ≥ 2/3 (ADR 0004) · Drucker egal, wird später gesucht (ADR 0004).

## Umsetzung

(trägt der Runner ein)
