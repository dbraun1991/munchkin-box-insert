# 0001: Kartenhalter für die Aufbewahrungsbox

Status: Rohidee · Value: – · Stand: 2026-12-23
Quelle: Diktat 2026-12-23, Foto docs/images/box-view.jpeg
Berührt: – (neu: OpenSCAD-Modell, STL, Selbsttest; Pfade legen die Kriterien fest)
Konflikte: –
Entscheidungen: ADR 0004 (Karten hochkant auf der langen Kante, Wände ≥ 2/3 Kartenhöhe), ADR 0005 (OpenSCAD)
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
- **Konzeptskizze** (Hauptsitzung, 2026-12-23, nur zur Einschätzung, nicht das Projektmodell):
  [Quelle](../sketches/0001-konzeptskizze.scad) · [schräg](../images/konzeptskizze-iso.png) ·
  [oben](../images/konzeptskizze-oben.png). Einsatz 182 × 129 × 42 mm, zwei Schächte 88 × 125 mm,
  Wände 2 mm, Wandhöhe 40 mm (≈ 71 % von 56 mm), Griffmulden vorn/hinten 29 mm breit bis 12 mm über
  Boden. Kapazität ca. 250 mm ≈ 830 Karten à 0,3 mm; geschätzt ca. 500 Karten → knapp die Hälfte frei.

- **[Vorschlag]** Getrennte Fächer für Tür- und Schatzkarten, dazu Platz für Erweiterungen.
- **[Vorschlag]** Druckfertige STL plus editierbares Quellmodell im Repo (so steht es in der Repo-Beschreibung).

## Akzeptanzkriterien

(fehlt — vor „Agent Ready“ eintragen)

## Offene Fragen

1. **„mind. 2/3 der Schächte abgedeckt“:** Heißt das, Griffmulden schneiden höchstens 1/3 der Schachtbreite (87 mm) aus?
2. **Fächer:** zwei Schächte (Tür / Schatz) oder Trennwände je Spiel/Erweiterung (bis zu 8 Fächer)?
3. **Freier Platz** (Skizze: knapp die Hälfte der Schächte leer, Karten können kippen): loser Schieber, feste Trennwände je Spiel/Erweiterung oder eigenes Fach für Würfel und Zähler?
4. **Weitere Teile:** Würfel, Stufenzähler, Figuren mit in die Box?
5. **Kartenmenge:** Stapeltiefe aller Tür- bzw. Schatzkarten in mm (oder Kartenzahl); mit oder ohne Hüllen?

Beantwortet: Innenmaße 184 × 131 × 64 mm · Karten 56 × 87 mm · hochkant auf der langen Kante,
Wände ≥ 2/3 (ADR 0004) · Drucker egal, wird später gesucht (ADR 0004) · OpenSCAD (ADR 0005).

## Umsetzung

(trägt der Runner ein)
