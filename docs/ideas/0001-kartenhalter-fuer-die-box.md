# 0001: Kartenhalter für die Aufbewahrungsbox

Status: Rohidee · Value: – · Stand: 2026-12-23
Quelle: Diktat 2026-12-23, Foto docs/images/box-view.jpeg, Skizze docs/images/draufsicht.jpeg
Berührt: README.md; neu: src/munchkin-box-insert.scad, stl/*.stl, tests/check.sh, tests/stl_bbox.py
Konflikte: –
Entscheidungen: ADR 0004 (Karten hochkant auf der langen Kante, Wände ≥ 2/3 Kartenhöhe), ADR 0005 (OpenSCAD), ADR 0007 (Trennwände im Raster, Gitter)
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

Entwurf, Standardwerte stehen unter Vorbehalt von Frage 1.

**Modell** `src/munchkin-box-insert.scad` (ADR 0005, 0007)
- Alle Maße sind Parameter oben in der Datei, mit Customizer-Kommentaren, Standardwerte:
  - Box innen 184 × 131 × 64 mm, Abstand Einsatz–Box je Seite mind. 0,5 mm
  - Karte 87 mm lang × 56 mm hoch, Spiel Karte–Zahnspitzen 0,5 mm (gesamt)
  - Boden 2 mm, Wandhöhe über Boden 40 mm
  - Rasterwände (Außenwand links, Mittelwand, Außenwand rechts) 1,2 mm voll, Zahnrippen 1,0 mm tief,
    Rasterabstand 4 mm, senkrecht über die ganze Schachttiefe
  - Stirnwände (vorn, hinten) 2 mm
  - Gitter: Waben, Öffnung 10 mm, Stege 2 mm, voller Rand 4 mm
  - Trennwand 2 mm dick, Spiel im Raster 0,3 mm, `teeth_engaged` = 1 oder 2
  - `part` = `insert` | `divider` (Customizer-Auswahl)
- Einsatz: zwei Schächte (links Tür, rechts Schatz), Zahnraster an beiden Außenwänden innen und an
  beiden Seiten der Mittelwand; Rasterwände voll; Boden, Stirnwände als Wabengitter mit vollem Rand;
  keine Griffmulden.
- Trennwand: flacher Streifen, so hoch wie die Wände, Enden spitz passend zum Zahnprofil, greifen je
  nach `teeth_engaged` in einen oder zwei Zähne; ohne Stützmaterial liegend druckbar.
- `assert()` im Modell, das bei falschen Parametern abbricht:
  - Einsatz außen ≤ Box innen − 2 × 0,5 mm in Länge und Breite; Höhe ≤ 64 mm
  - Boden + Kartenhöhe ≤ 64 mm (Deckel geht zu)
  - Wandhöhe ≥ 2/3 × Kartenhöhe (ADR 0004)
  - Abstand zwischen gegenüberliegenden Zahnspitzen ≥ Kartenlänge + Spiel
- Nur Funktionen, die OpenSCAD 2021.01 kann. Kommentare `ADR NNNN: …` an den Stellen, die eine
  Entscheidung umsetzen.

**Druckdateien** `stl/` — erzeugt mit der OpenSCAD-Kommandozeile, nicht von Hand
- `insert.stl` (Boden unten), `divider-1-tooth.stl`, `divider-2-teeth.stl` (liegend).

**Selbsttest** `tests/check.sh`
- Rendert alle drei Teile headless in ein temporäres Verzeichnis; Exit ≠ 0 bei ERROR, WARNING oder
  fehlgeschlagenem `assert`.
- `tests/stl_bbox.py` (nur Python-Standardbibliothek, ASCII- und Binär-STL) prüft die Bounding Box:
  Einsatz ≤ 183 × 130 × 64 mm; jede Trennwand passt in einen Schacht.
- Läuft grün durch.

**README.md** — Abschnitt `## Drucken` (deutsch): welche Dateien, wie viele Trennwände
(6 + 2 Ersatz, Variante nach Probedruck), wie man die STLs neu erzeugt und den Selbsttest startet.

## Offene Fragen

1. **Platz in der Breite:** Mit den zuerst vorgeschlagenen Maßen (Wände 2 mm, Zähne 1,5 mm, 1 mm
   Spiel) braucht der Einsatz 188 mm, die Box hat 184 mm. Zwei Wege:
   - **A, knapp parallel:** Rasterwände 1,2 mm, Zähne 1,0 mm, 0,5 mm Spiel → 182,6 mm. Klemmt, wenn
     eine Karte 0,5 mm breiter ist als 87 mm.
   - **B, Karten schräg** (Nutzer, 2026-12-23: „die karten nicht parallel zur wand, sondern leicht
     versetzt, sodass die breite nicht ins gewicht Fällt. Die Zinken der Trennwände müssten dann
     allerdings angepasst werden.“): Karten und Trennwände in der Draufsicht um einen Winkel gedreht,
     die Karte braucht quer nur 87 × cos(Winkel). Rechnung Hauptsitzung mit den bequemen Maßen
     (2 mm / 1,5 mm / 1 mm):

     | Winkel | Karte quer | Einsatz breit | nutzbare Tiefe je Schacht | Kapazität ca. |
     |---|---|---|---|---|
     | 0° | 87,0 | 188,0 ❌ | 125 mm | 830 Karten |
     | 10° | 85,7 | 185,5 ❌ | 108 mm | 720 Karten |
     | 12° | 85,2 | 184,3 ❌ | 104 mm | 695 Karten |
     | 15° | 84,1 | 182,2 ✓ | 98 mm | 655 Karten |

     Vorn und hinten bleibt je Schacht ein Dreieck frei (Tiefe 87 × tan(Winkel)). Zähne und Enden der
     Trennwände werden schräg bzw. unsymmetrisch.
   - [Vorschlag] Winkel als Parameter `card_angle` (0° = Variante A), Standard 15°.
   - Laufen beide Schächte in dieselbe Richtung schräg oder gespiegelt (Fischgrät)?

Beantwortet: Innenmaße 184 × 131 × 64 mm · Karten 56 × 87 mm · hochkant auf der langen Kante,
Wände ≥ 2/3 (ADR 0004) · Drucker egal (ADR 0004) · OpenSCAD (ADR 0005) · Trennwände im Raster, links
Tür / rechts Schatz, je 4 Fächer, 6 + 2 Trennwände, 1 oder 2 Zacken als Parameter, Wabengitter in
Boden und Stirnwänden, Rasterwände voll, keine Griffmulden (ADR 0007) · Kartenmenge: nicht nötig.

## Umsetzung

(trägt der Runner ein)
