# 0001: Kartenhalter für die Aufbewahrungsbox

Status: Umgesetzt · Value: 9 · Stand: 2026-12-23
Quelle: Diktat 2026-12-23, Foto docs/images/box-view.jpeg, Skizze docs/images/draufsicht.jpeg
Berührt: README.md; neu: src/munchkin-box-insert.scad, stl/*.stl, tests/check.sh, tests/stl_bbox.py, docs/images/insert.png
Konflikte: –
Entscheidungen: ADR 0004 (Karten hochkant auf der langen Kante, Wände ≥ 2/3 Kartenhöhe), ADR 0005 (OpenSCAD), ADR 0007 (Trennwände im Raster, Gitter), ADR 0008 (Karten 15° schräg)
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
- **Karten 15° schräg** in der Draufsicht ([ADR 0008](../adrs/0008-cards-angled-15-degrees.md)), damit die
  Breite reicht. Skizze (Hauptsitzung, nur zur Einschätzung): [Quelle](../sketches/0001-konzeptskizze-schraeg.scad) ·
  Fischgrät [oben](../images/skizze-schraeg-oben-fischgraet.png) / [schräg](../images/skizze-schraeg-iso-fischgraet.png) ·
  gleiche Richtung [oben](../images/skizze-schraeg-oben-gleich.png) / [schräg](../images/skizze-schraeg-iso-gleich.png).
  Gleiche Richtung oder Fischgrät folgt aus der Verbindung Trennwand–Raster (Nutzer: Entscheidung
  „nicht nötig“), also Parameter.

- **[Vorschlag]** Getrennte Fächer für Tür- und Schatzkarten, dazu Platz für Erweiterungen.
- **[Vorschlag]** Druckfertige STL plus editierbares Quellmodell im Repo (so steht es in der Repo-Beschreibung).

## Akzeptanzkriterien

**Modell** `src/munchkin-box-insert.scad` (ADR 0005, 0007, 0008)
- Alle Maße sind Parameter oben in der Datei, mit Customizer-Kommentaren, Standardwerte:
  - Box innen 184 × 131 × 64 mm, Abstand Einsatz–Box je Seite mind. 0,5 mm
  - Karte 87 mm lang × 56 mm hoch, `card_angle` = 15° (Draufsicht, 0° = parallel zur Wand)
  - Spiel Karte–Zahnspitzen 1 mm (gesamt, quer gemessen nach Drehung)
  - Boden 2 mm, Wandhöhe über Boden 40 mm
  - Rasterwände (Außenwand links, Mittelwand, Außenwand rechts) 2 mm voll, Zahnrippen 1,5 mm tief,
    Rasterabstand 4 mm (entlang der Wand), senkrecht über die ganze Schachttiefe, Zahnform passend
    zum Winkel
  - Stirnwände (vorn, hinten) 2 mm
  - Gitter: Waben, Öffnung 10 mm, Stege 2 mm, voller Rand 4 mm
  - Trennwand 2 mm dick, Spiel im Raster 0,3 mm, `teeth_engaged` = 1 oder 2
  - `herringbone` = true/false (rechter Schacht gespiegelt oder gleiche Richtung); Standard: die
    Variante, die die gewählte Verbindung Trennwand–Raster braucht; Wahl in „Umsetzung“ begründen
  - `part` = `insert` | `divider` (Customizer-Auswahl)
- Einsatz: zwei Schächte (links Tür, rechts Schatz), Zahnraster an beiden Außenwänden innen und an
  beiden Seiten der Mittelwand; Rasterwände voll; Boden und Stirnwände als Wabengitter mit vollem
  Rand; keine Griffmulden.
- Trennwand: flacher Streifen, so hoch wie die Wände, Enden passend zum schrägen Zahnprofil, greifen
  je nach `teeth_engaged` in einen oder zwei Zähne; steht im Raster im Winkel `card_angle`; ohne
  Stützmaterial liegend druckbar. Mit `card_angle` = 0 entsteht die parallele Variante.
- `assert()` im Modell, das bei falschen Parametern abbricht:
  - Einsatz außen ≤ Box innen − 2 × 0,5 mm in Länge und Breite; Höhe ≤ 64 mm
  - Boden + Kartenhöhe ≤ 64 mm (Deckel geht zu)
  - Wandhöhe ≥ 2/3 × Kartenhöhe (ADR 0004)
  - Abstand gegenüberliegender Zahnspitzen ≥ 87 × cos(`card_angle`) + Spiel
- Nur Funktionen, die OpenSCAD 2021.01 kann. Kommentare `ADR NNNN: …` an den Stellen, die eine
  Entscheidung umsetzen. Preview muss in vertretbarer Zeit laufen (Wabengitter z. B. mit `render()`).

**Druckdateien** `stl/` — erzeugt mit der OpenSCAD-Kommandozeile, nicht von Hand
- `insert.stl` (Boden unten), `divider-1-tooth.stl`, `divider-2-teeth.stl` (liegend), alle mit
  Standardwerten.

**Selbsttest** `tests/check.sh`
- Rendert alle drei Teile headless in ein temporäres Verzeichnis; Exit ≠ 0 bei ERROR, WARNING oder
  fehlgeschlagenem `assert`. Prüft zusätzlich, dass `card_angle` = 0 mit schlanken Werten
  (Wände 1,2 / Zähne 1,0 / Spiel 0,5) ebenfalls rendert.
- `tests/stl_bbox.py` (nur Python-Standardbibliothek, ASCII- und Binär-STL) prüft die Bounding Box:
  Einsatz ≤ 183 × 130 × 64 mm; jede Trennwand passt in einen Schacht.
- Läuft grün durch.

**README.md** — Abschnitt `## Drucken` (deutsch): welche Dateien, wie viele Trennwände
(6 + 2 Ersatz, Variante 1 oder 2 Zacken nach Probedruck), wie man die STLs neu erzeugt und den
Selbsttest startet. Ein Renderbild des Einsatzes (`docs/images/insert.png`, aus dem Modell erzeugt).

## Offene Fragen

Keine. Bewusst offen und als Parameter gelöst: 1 oder 2 Zacken (`teeth_engaged`, Probedruck),
gleiche Richtung oder Fischgrät (`herringbone`, folgt aus der Verbindung).

Beantwortet: Innenmaße 184 × 131 × 64 mm · Karten 56 × 87 mm · hochkant auf der langen Kante,
Wände ≥ 2/3 (ADR 0004) · Drucker egal (ADR 0004) · OpenSCAD (ADR 0005) · Trennwände im Raster, links
Tür / rechts Schatz, je 4 Fächer, 6 + 2 Trennwände, Wabengitter in Boden und Stirnwänden, Rasterwände
voll, keine Griffmulden (ADR 0007) · Karten 15° schräg statt knapp parallel (ADR 0008) ·
Kartenmenge: nicht nötig.

## Umsetzung

Runner, 2026-12-23.

**Dateien**
- `src/munchkin-box-insert.scad` (neu): parametrisches Modell. Alle Maße oben als Customizer-Parameter
  mit den Standardwerten aus den Kriterien, dazu `divider_head_wall` = 1 mm (Wandstärke des Kopfs der
  2-Zacken-Trennwand, sonst unbestimmtes Maß). `part` = `insert` | `divider`. Einsatz 182,07 × 130 × 42 mm,
  Schacht 88,04 mm zwischen den Wandflächen, 85,04 mm zwischen den Zahnspitzen, 126 mm tief. Boden und
  Stirnwände Wabengitter (10/2 mm, Rand 4 mm je Schachtfeld), Rasterwände voll, keine Griffmulden.
  `assert()` für alle vier Regeln plus `part`/`teeth_engaged`. Kommentare `ADR 0004/0005/0007/0008`.
- `stl/insert.stl`, `stl/divider-1-tooth.stl`, `stl/divider-2-teeth.stl` (neu), mit der OpenSCAD-CLI
  erzeugt (Befehle im README).
- `tests/check.sh`, `tests/stl_bbox.py` (neu): Selbsttest.
- `docs/images/insert.png` (neu): Renderbild aus dem Modell.
- `README.md`: Abschnitt `## Drucken`.

**Verbindung Trennwand–Raster (gewählt, wie in den Kriterien verlangt)**
- Sägezähne, asymmetrisch: die untere Flanke (Richtung −Y) jedes Zahns läuft genau im Kartenwinkel,
  die andere geht steil zur Wand zurück. Das Raster der rechten Wand eines Schachts ist um
  Schachtbreite × tan(15°) ≈ 23,6 mm (mod 4 mm) versetzt, damit an beiden Wänden eine passende Flanke auf
  derselben Linie liegt. Die Trennwand liegt mit ihrer +Y-Seite (0,3 mm Spiel) an diesen Flanken an,
  ihre Enden füllen spitz die Kerbe darunter. Verschiebbar in 4-mm-Schritten, versetzt sitzt sie fest.
- `teeth_engaged` = 2: an beiden Enden ein Kopf auf der −Y-Seite, der den nächsten Zahn umgreift und in
  die nächste Kerbe reicht; über dem umgriffenen Zahn ein 45°-Giebel statt einer flachen Decke. Kopf
  nur auf einer Seite → die Trennwand liegt flach mit der +Y-Seite auf dem Bett, ohne Stütze.
  **Folge:** der Kopf ragt 1,3 mm über die Zahnspitzenlinie, Karten auf der Kopfseite halten an den
  Enden ca. 4 mm Abstand zur Trennwand (pro 2-Zacken-Trennwand ca. 4 mm weniger Stapeltiefe). Anders
  geht es mit 2 mm Wandstärke bei 4 mm Rasterabstand nicht: wer zwei Zähne greift, muss um einen Zahn
  herum. Nach dem Probedruck entscheiden.
- **`herringbone` = false** (gleiche Richtung) als Standard: Mit dieser Verbindung sind beide Schächte
  dann reine Verschiebungen voneinander, jede Trennwand passt ohne Wenden in jeden Schacht. Fischgrät
  (`true`) funktioniert ebenso (geprüft); die Trennwände für den rechten Schacht werden dann umgedreht
  eingesetzt (das Profil ist über die Höhe gleich, umgedreht = gespiegelt).
- `card_angle` gilt in der Draufsicht gegen die Stirnwände (0° = Karten parallel zur Vorder-/Rückwand,
  quer zu den Rasterwänden); so entsteht mit 0 die parallele Variante.

**Prüfung**
- `tests/check.sh`: **grün** — rendert Einsatz, beide Trennwände sowie card_angle = 0 mit Wänden 1,2 /
  Zähnen 1,0 / Spiel 0,5 (alle drei Teile) ohne ERROR/WARNING; Bounding Box Einsatz 182,07 × 130,00 ×
  42,00 ≤ 183 × 130 × 64; Trennwände 90,24 × 40 × 2,00 bzw. 91,17 × 40 × 5,86 passen in einen Schacht
  (Länge ≤ Schachtbreite/cos α + Dicke·tan α, Höhe ≤ Wandhöhe). Laufzeit ca. 12 s.
- `assert` geprüft durch falsche Werte: `wall_height=30` und `box_length=170` brechen mit Fehlermeldung ab
  (Exit 1).
- Passprobe (einmalig, Hilfsdatei außerhalb des Repos): Trennwand-Profil (1 und 2 Zacken) im Einsatz an
  Rasterpositionen y = 8, 40, 100 mm, beide Schächte, gleiche Richtung und Fischgrät, auch card_angle = 0
  schlank → Schnittmenge mit dem Einsatz leer; 1 mm neben einer Rasterposition → Kollision (sitzt also
  fest im Raster). Karten 87 × 0,3 × 56 bei 15° zwischen den Zahnspitzen → keine Kollision.
- Druckorientierung der Trennwände per Renderbild und Bounding Box geprüft (flache Seite bei z = 0, Kopf
  nach oben). Preview: Einsatz mit `render()` ca. 7 s.
- Nur OpenSCAD 2021.01 benutzt (lokal installiert, damit gerendert).

**Nicht geprüft:** echter Druck (Passung im Raster, Spiel 0,3 mm, Halt von 1 vs. 2 Zacken, dünne Spitzen
am Kopf der 2-Zacken-Variante), Passung in der echten Box, Thingiverse-Customizer.
**Nicht angepasst:** README-Abschnitt „Stand“ („Noch kein Modell“) und „Aufbau“ (ohne `src/`, `stl/`,
`tests/`) — nicht in den Kriterien, siehe Rohidee 0004. Selbsttest in AGENTS.md → „Runner settings“
eintragen: `tests/check.sh` (macht die Hauptsitzung).
