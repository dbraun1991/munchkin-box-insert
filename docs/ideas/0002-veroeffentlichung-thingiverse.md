# 0002: Veröffentlichung als Open Source auf Thingiverse

Status: Umgesetzt · Value: 6 · Stand: 2026-12-26
Quelle: Diktat 2026-12-23 („Hinterher open source, sodass es bei thingiverse hochgeladen werden kann“)
Berührt: neu: thingiverse/ (Skript, Beschreibung); .gitignore, README.md
Konflikte: ADR 0010 (geteiltes Modell) — gelöst: Einzeldateien werden nur erzeugt, Quelle bleibt src/
Hängt ab von: Idee 0001, Idee 0003, Idee 0009, Idee 0010, Idee 0011, Idee 0013, Idee 0015
Entscheidungen: ADR 0005 (OpenSCAD, Customizer), ADR 0006 (CC BY 4.0, Beschreibung EN + DE)

## Idee

Wenn der Einsatz fertig ist, wird er als Open Source veröffentlicht und auf Thingiverse hochgeladen.

- **[Vorschlag]** Das Repo liefert alles, was ein Thingiverse-Eintrag braucht: druckfertige STL,
  Quellmodell, Fotos/Renderbilder, ein kurzer Beschreibungstext (Druckeinstellungen, Maße, was hineinpasst).
- **[Vorschlag]** Mit OpenSCAD als Quellmodell lassen sich die Maße (Box, Karten, Fächer) als Parameter
  anbieten, sodass andere den Einsatz an ihre Box anpassen können.
- **[Vorschlag]** Name und Beschreibung nennen „Munchkin“ nur als Bezeichnung des Spiels, ohne Logo oder
  Kartenmotive aus dem Spiel (Markenrecht von Steve Jackson Games / Pegasus).

- Ziel ist das Profil des Nutzers: <https://www.thingiverse.com/dbraun1991/designs>.
- **Nur ein Modell wird veröffentlicht**, die schräge Variante (Diktat 2026-12-23: „ich möchte gerne die
  idee mit schräg weiterverfolgen. es soll nur ein modell am ende veröffentlicht werden. Die
  veröffentlichten dateien sind hinterher auch ggf. nicht änderbar (thingiverse)“). Die
  damalige Folge „erst nach passendem Probedruck veröffentlichen“ gilt nicht mehr fest, siehe unten.
  Varianten (parallel, Fischgrät) sind entfernt ([ADR 0011](../adrs/0011-single-angled-variant.md)).
- Hinweis (ADR 0010): Das Modell ist auf `params.scad` + `insert.scad` + `divider.scad` aufgeteilt. Der
  Thingiverse-Customizer braucht vermutlich je Teil eine eigenständige Datei → vor der Veröffentlichung
  per Skript zusammenfügen (prüfen, was Thingiverse heute verlangt).

- **Probedruck ist keine Voraussetzung für das Upload-Paket.** Der Nutzer überlegt, ihn auch vor dem
  Hochladen auszulassen (2026-12-24: „überlege den probedruck zu skippen. Löschen der datei in
  thingiverse ist ja möglich“). Die Beschreibung sagt deshalb ehrlich, dass noch nichts gedruckt ist.

## Akzeptanzkriterien

Der Runner baut nur das Paket. Er lädt nichts hoch, meldet sich nirgends an und braucht kein Token.

- **Ein Befehl:** `thingiverse/build.sh` erzeugt `dist/thingiverse/` jedes Mal komplett neu; `dist/`
  steht in `.gitignore`. Nur vorhandene Werkzeuge (Bash, OpenSCAD 2021.01, Python-Standardbibliothek).
- **Druckdateien:** alle fünf STL und beide 3MF aus `stl/`. Sind die STL gegenüber dem Modell veraltet
  (Prüfung aus Idee 0015), bricht das Skript mit Fehlermeldung ab.
- **Quellmodell:** je eine eigenständige `.scad` für Einsatz und Trennwand, per Skript aus `src/`
  zusammengefügt, ohne `include`/`use`. Parameter mit Customizer-Kommentaren stehen vorn. In einem
  leeren Ordner gerendert ergibt jede dieselbe Geometrie wie die STL in `stl/` (0,01 mm Toleranz);
  das Skript prüft das selbst.
- **Bilder:** Renderbilder (PNG, mindestens 1600 × 1200) von Einsatz, Trennwand und den Teststücken,
  aus dem Modell erzeugt. Keine Fotos, Logos oder Kartenmotive des Spiels.
- **Texte:** `thingiverse/beschreibung.md` ist eingecheckt und wird ins Paket kopiert. Inhalt: Titel,
  Beschreibung englisch und danach deutsch, Tags, Lizenz CC BY 4.0, Link zum GitHub-Repo. Die
  Beschreibung nennt Box- und Kartenmaße, Stückzahlen (1 Einsatz, 6 + 2 Trennwände),
  Druckeinstellungen aus dem README und den Rat, zuerst die Teststücke zu drucken.
- **Ehrlicher Stand:** Solange im README „Voller Satz gedruckt und passt“ nicht abgehakt ist, steht in
  beiden Sprachen gut sichtbar: nur am Modell geprüft, noch nicht gedruckt. „Munchkin“ nur als Name
  des Spiels, mit Hinweis „inoffiziell“ / “unofficial”.
- **README:** kurzer Abschnitt mit dem Befehl und den Schritten zum Hochladen von Hand; „Aufbau“ nennt
  `thingiverse/`.
- Paket einmal gebaut, Dateiliste in „Umsetzung“; Selbsttest grün.

## Offene Fragen

Keine für die Umsetzung. Freigegeben (Nutzer, 2026-12-24: „ja, idee 0002 ergänzen und auf agent ready
setzen“). Ob vor dem Hochladen gedruckt wird, entscheidet der Nutzer beim Hochladen.

Beantwortet: Lizenz CC BY 4.0 · Beschreibung englisch und deutsch (ADR 0006) · Hochladen machst du
selbst, der Runner bereitet nur die Dateien vor (Veröffentlichung ist eine Handlung nach außen).

## Umsetzung

2026-12-26, Runner (globaler Lauf). Es wurde nichts hochgeladen.

**Geändert**

- `thingiverse/build.sh` (neu): baut `dist/thingiverse/` komplett neu, rund 23 s.
- `thingiverse/merge_scad.py` (neu): fügt `params.scad`, `common.scad` und das Teil zu einer Datei zusammen.
- `thingiverse/beschreibung.md` (neu): Titel, Beschreibung EN + DE, Tags, Lizenz, Repo-Link.
- `.gitignore`: `dist/`. `README.md`: Abschnitt „Auf Thingiverse hochladen“, `thingiverse/` in „Aufbau“.

**Paket** (`dist/thingiverse/`)

```
beschreibung.md
files/   insert.stl  divider.stl  test-rack.stl  test-divider.stl  test-frame.stl
         insert.3mf  divider.3mf  insert.scad  divider.scad
images/  insert.png  divider.png  test-rack.png  test-divider.png  test-frame.png
```

**Geprüft**

- Ein Befehl: zweimal gebaut (einmal in einer Kopie, aus `/` gestartet), Ergebnis identisch, eine fremde Datei im
  alten Paket war danach weg. `dist/` wird von git ignoriert.
- Druckdateien: alle 5 STL und 2 3MF im Paket. Gegenprobe in einer Kopie mit geändertem `hex_bar`: Abbruch mit
  „stl/insert.stl passt nicht zum Modell“, kein Paket bleibt liegen. Die 3MF werden wie im Selbsttest nur über die
  Außenmaße mit der STL verglichen (Rohidee 0016).
- Quellmodell: beide `.scad` ohne `include`/`use`, Parameter vorn. Das Skript rendert sie in je einem leeren Ordner und
  vergleicht die Eckpunkte mit `stl/` (0,01 mm): gleich (3860 und 8 Eckpunkte).
- Bilder: 5 PNG, je 1600 × 1200, alle angesehen: Teile vollständig im Bild, nur das Modell.
- Texte und ehrlicher Stand: gegen README und Kriterien gelesen; der Hinweis „noch nicht gedruckt“ steht in beiden
  Sprachen ganz oben, „inoffiziell“ / „unofficial“ in Titel und Text. Ist der Satz gedruckt, wird der Hinweis von Hand
  angepasst (steht im README).
- `tests/check.sh`: Selbsttest grün.

**Nicht geprüft**

- Der Customizer auf Thingiverse selbst. Dessen Entwicklerseite war nicht abrufbar (Zertifikat abgelaufen). Eine
  [andere Quelle](https://dr-lex.be/3d-printing/customizer.html) berichtet, dass er nur ASCII-Zeichen verträgt und oft
  nicht funktioniert; die `.scad` im Paket sind deshalb reines ASCII, das Skript prüft das.
- Wie Thingiverse die Formatierung der Beschreibung darstellt; vor dem Veröffentlichen die Vorschau ansehen.
- Die Bilder brauchen eine grafische Sitzung; ohne Bildschirm nicht getestet.
