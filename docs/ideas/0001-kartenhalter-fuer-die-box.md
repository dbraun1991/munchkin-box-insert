# 0001: Kartenhalter für die Aufbewahrungsbox

Status: Rohidee · Value: – · Stand: 2026-12-23
Quelle: Diktat 2026-12-23, Foto docs/images/box-view.jpeg, Skizze docs/images/draufsicht.jpeg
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
- **Trennwände je Spiel und Erweiterung**, Griffmulde nicht unbedingt nötig (Diktat 2026-12-23).
  Skizze des Nutzers: [draufsicht.jpeg](../images/draufsicht.jpeg) (Draufsicht, „recht rough“):
  - Rechteck = Einsatz, eine **Mittelwand** teilt ihn in zwei Hälften (= die zwei Schächte).
  - Linke Außenwand, beide Seiten der Mittelwand und rechte Außenwand tragen ein **Zickzack-Raster**
    (Zähne über die ganze Schachttiefe); Vorder- und Rückwand haben keins.
  - Die **Trennwand** ist ein loses Teil, im Querschnitt ein flacher Streifen mit **spitzen Enden**,
    die in das Raster greifen. Trennwände liegen damit parallel zu den Karten und lassen sich in
    Rasterschritten verschieben, je nach Kartenmenge.
  - Deutung durch die Hauptsitzung, vom Nutzer zu bestätigen (Frage 1).
- **Boden und Wände als Gitterstruktur**, für weniger Material (Diktat 2026-12-23).
- **Keine Griffmulden:** „Karten sind in der box“ (Diktat 2026-12-23) — die Karten werden zum Spielen
  herausgenommen, nicht aus dem Einsatz gezogen. Deutung: außer Karten kommt nichts hinein.
- **Offen beim Nutzer:** ob eine Trennwand in einen oder in zwei Zacken des Rasters greift.

- **[Vorschlag]** Getrennte Fächer für Tür- und Schatzkarten, dazu Platz für Erweiterungen.
- **[Vorschlag]** Druckfertige STL plus editierbares Quellmodell im Repo (so steht es in der Repo-Beschreibung).

## Akzeptanzkriterien

(fehlt — vor „Agent Ready“ eintragen)

## Offene Fragen

1. **Deutung der Skizze:** lose Trennwände mit spitzen Enden, die in ein senkrechtes Zickzack-Raster an
   Außenwänden und Mittelwand greifen, verschiebbar in Rasterschritten. Stimmt das?
2. **Ein oder zwei Zacken:** vom Nutzer noch offen. [Vorschlag] Als Parameter bauen (`teeth_engaged`
   = 1 oder 2), der Runner liefert beide Varianten als STL, entschieden wird nach einem Probedruck.
3. **Gitter:**
   - [Vorschlag] Wabenmuster (Sechsecke), Öffnung 10 mm, Stege 2 mm, umlaufender voller Rand 4 mm.
     Waben statt Rechteckgitter, damit die Kartenkante auf dem Boden immer auf Stegen aufliegt und
     nicht in eine Rille rutscht.
   - Welche Flächen? [Vorschlag] Boden, Vorder- und Rückwand als Gitter; die Wände mit Zickzack-Raster
     (Außenwände links/rechts, Mittelwand) voll, weil die Zähne die Trennwände tragen. Oder sollen auch
     diese ein Gitter bekommen?
4. **[Vorschlag] Maße der Trennwände und des Rasters** (alles Parameter, ADR 0005):
   - Rasterabstand 4 mm, Zahntiefe 1,5 mm, Zähne als senkrechte Rippen (druckbar ohne Stütze)
   - Trennwand 2 mm dick, so hoch wie die Schachtwände (40 mm), Spiel 0,3 mm im Raster
   - Aufteilung: links Türkarten, rechts Schatzkarten, je Schacht 4 Fächer (Grundspiel + 3 Erw.)
     → 3 Trennwände je Schacht, 6 Stück + 2 Ersatz

Beantwortet: Innenmaße 184 × 131 × 64 mm · Karten 56 × 87 mm · hochkant auf der langen Kante,
Wände ≥ 2/3 (ADR 0004) · Drucker egal, wird später gesucht (ADR 0004) · OpenSCAD (ADR 0005) ·
Trennwände je Spiel und Erweiterung · keine Griffmulden, nur Karten in der Box · Boden und Wände als
Gitter (alle Diktat 2026-12-23) · Kartenmenge: nicht mehr nötig, die verschiebbaren Trennwände
gleichen sie aus (Kapazität ca. 830 Karten).

## Umsetzung

(trägt der Runner ein)
