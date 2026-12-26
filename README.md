# munchkin-box-insert

3D-druckbarer Einsatz für die Munchkin-Aufbewahrungsbox: Kartenhalter, die Tür- und Schatzkarten
samt Erweiterungen sortiert aufnehmen. So ist das Spiel schnell aufgebaut und genauso schnell wieder
verstaut. Mit Druckdateien (STL) und editierbaren Quellmodellen.

![Beispiel: Einsatz mit sechs schräg eingesetzten Trennwänden, aus dem Modell gerendert](docs/images/insert-mit-trennwaenden.png)

*Beispiel mit 6 eingesetzten Trennwänden (orange), um 15° schräg: links Türkarten, rechts Schatzkarten, je
4 Fächer. Aus dem Modell gerendert, kein Foto.*

## Stand

Modell, STL-Dateien und Selbsttest sind fertig; gedruckt ist noch nichts. Die Trennwand greift in
einen Zahn des Rasters und ist 3,2 mm dick ([ADR 0009](docs/adrs/0009-divider-one-tooth-min-thickness.md)).
Ansicht: [docs/images/insert.png](docs/images/insert.png).

- [x] Modell
- [x] STL-Dateien
- [x] Selbsttest
- [ ] Teststücke gedruckt
- [ ] Trennwand und Karte passen ins gedruckte Teststück
- [ ] Passrahmen passt in die Box
- [ ] Voller Satz gedruckt und passt

## Drucken

![Einsatz, aus dem Modell gerendert](docs/images/insert.png)

Druckfertige Dateien in [stl/](stl/), erzeugt mit Standardwerten aus
[src/insert.scad](src/insert.scad) (Einsatz) und [src/divider.scad](src/divider.scad) (Trennwand):

| Datei | Teil | Anzahl |
|---|---|---|
| `stl/insert.stl` oder `stl/insert.3mf` | Einsatz, Boden unten | 1 |
| `stl/divider.stl` oder `stl/divider.3mf` | Trennwand, 3,2 mm dick, Enden greifen in je einen Zacken, liegend | 6 + 2 Ersatz |

STL und 3MF enthalten dasselbe Teil, eine der beiden Dateien genügt. 3MF speichert die Einheit (mm) mit
und ist beim Einsatz deutlich kleiner. Die Teststücke gibt es nur als STL.

**Zuerst die Teststücke drucken**, dann erst den ganzen Satz. Sie sind aus dem echten Modell
geschnitten und zeigen, ob das Spiel zum eigenen Drucker passt:

| Datei | Teil | Anzahl |
|---|---|---|
| `stl/test-rack.stl` | Stück des Einsatzes: ein Schacht mit beiden Rasterwänden, 30 mm lang, 15 mm hoch | 1 |
| `stl/test-divider.stl` | Trennwand, auf 13 mm Höhe gekürzt, liegend | 1 |
| `stl/test-frame.stl` | Passrahmen: unterster Millimeter des Einsatzes in voller Länge und Breite | 1 |

Was man prüft, und welcher Wert in [src/params.scad](src/params.scad) sonst geändert wird:

| Prüfung | Parameter | zu stramm | zu locker |
|---|---|---|---|
| Trennwand gleitet schräg (15°) von oben ins Raster und hält dort. Im kurzen Teststück sitzt sie nur an einer Stelle an beiden Enden ganz im Raster, etwa in der Mitte. | `divider_clearance` (0,3 mm) | größer, in Schritten von 0,05 | kleiner |
| Karte (87 mm) passt, schräg auf der langen Kante stehend, zwischen die Zähne. | `card_clearance` (1 mm) | größer, höchstens 1,4 | kleiner |
| Passrahmen passt in die Box. | `box_clearance` (0,5 mm je Seite) | größer, höchstens 0,9 | kleiner |

`box_clearance` ändert nur die Breite (130 mm). Die Länge (182 mm) ergibt sich aus den Karten und hat in
der 184 mm langen Box schon knapp 1 mm Luft je Seite. Ab
`divider_clearance` = 0,4 lässt sich die Trennwand im Raster gut 1 mm verschieben; der Selbsttest wird
dann rot. Nach einer Änderung die Druckdateien neu erzeugen
(unten) und das betroffene Teststück noch einmal drucken.

Für den ganzen Satz:

- Links stehen die Türkarten, rechts die Schatzkarten, je 4 Fächer (Grundspiel + 3 Erweiterungen),
  also 3 Trennwände pro Schacht: **6 Trennwände plus 2 Ersatz**.
- Die Trennwand liegt mit der glatten Seite auf dem Druckbett, ohne Stützmaterial. Eingesetzt wird sie
  schräg, im Winkel der Karten (15°), von oben ins Zahnraster.
- Alle Maße (Box, Karten, Wände, Raster, Gitter, Spiel) stehen an einer Stelle, in
  [src/params.scad](src/params.scad); dort werden sie geändert und gelten dann für Einsatz und
  Trennwand gleichermaßen. Gemeinsame Geometrie (Zahnraster) liegt in `src/common.scad`.

Nach Änderungen an `src/params.scad` müssen die Dateien in `stl/` neu erzeugt werden, sonst ist der
Selbsttest rot.

Druckdateien (STL und 3MF) neu erzeugen (OpenSCAD 2021.01 oder neuer):

```sh
openscad -o stl/insert.stl  src/insert.scad
openscad -o stl/divider.stl src/divider.scad
openscad -o stl/insert.3mf  src/insert.scad
openscad -o stl/divider.3mf src/divider.scad
openscad -o stl/test-rack.stl    src/test_rack.scad
openscad -o stl/test-divider.stl src/test_divider.scad
openscad -o stl/test-frame.stl   src/test_frame.scad
openscad -o docs/images/insert.png --imgsize=1600,1200 --viewall --autocenter \
         --camera=0,0,0,55,0,25,0 src/insert.scad
```

Selbsttest (rendert alle Teile, prüft Maße und Fehlermeldungen, endet mit „Selbsttest grün“):

```sh
tests/check.sh
```

### Druckeinstellungen

Startwerte, **noch nicht im Druck erprobt**:

| Einstellung | Wert |
|---|---|
| Material | PLA (die Box steht drinnen) |
| Düse | 0,4 mm |
| Schichthöhe | 0,2 mm |
| Wandlinien | 3 |
| Infill | 15 % |
| Stützmaterial | keins |
| Ausrichtung | Einsatz mit dem Boden nach unten, Trennwand liegend |
| Druckbett | mindestens 185 × 135 mm |

Gewicht in PLA, massiv gerechnet: Einsatz ca. 101 g, je Trennwand ca. 14 g. Mit 15 % Infill wird es weniger.

## Auf Thingiverse hochladen

```sh
thingiverse/build.sh
```

Der Befehl baut das Paket in `dist/thingiverse/` jedes Mal komplett neu (braucht OpenSCAD 2021.01, Python 3
und für die Bilder eine grafische Sitzung). Er lädt nichts hoch. Sind die Dateien in `stl/` veraltet,
bricht er mit einer Fehlermeldung ab. Hochladen von Hand:

1. Auf [thingiverse.com](https://www.thingiverse.com/dbraun1991/designs) anmelden und ein neues Thing anlegen.
2. Alle Dateien aus `dist/thingiverse/files/` hochladen (STL, 3MF, je eine eigenständige `.scad` für
   Einsatz und Trennwand).
3. Die Bilder aus `dist/thingiverse/images/` hochladen, `insert.png` als Titelbild.
4. Titel, Beschreibung (englisch, dann deutsch) und Tags aus `dist/thingiverse/beschreibung.md` übernehmen,
   als Lizenz CC BY („Creative Commons – Attribution“) wählen.
5. Vorschau prüfen, dann veröffentlichen.

Die Beschreibung sagt, dass noch nichts gedruckt ist. Sobald oben in „Stand“ „Voller Satz gedruckt und
passt“ abgehakt ist, den Hinweis in [thingiverse/beschreibung.md](thingiverse/beschreibung.md) in beiden
Sprachen anpassen und das Paket neu bauen.

## Aufbau

```
README.md      — dieser Überblick
AGENTS.md      — Regeln für KI-Agenten (englisch)
src/           — OpenSCAD-Modell: params.scad (alle Maße), Einsatz, Trennwand, Teststücke (test_*.scad)
stl/           — druckfertige Dateien, aus src/ erzeugt (test-*.stl: Teststücke)
tests/         — Selbsttest (check.sh)
thingiverse/   — Upload-Paket für Thingiverse: Skript (build.sh) und Beschreibung
docs/sketches/ — Wegwerf-Skizzen, nicht das Modell; dazu die Szene für das Beispielbild oben
docs/images/   — Bilder und Renderings
docs/adrs/     — Entscheidungen (englisch)
docs/ideas/    — Ideen-Backlog für den Runner
```

## Ideen und Runner

Neue Ideen landen als nummerierte Dateien in [docs/ideas/](docs/ideas/README.md). Eine zweite
Claude-Code-Sitzung, der **Runner**, setzt Ideen mit Status `Agent Ready` nacheinander um, die mit dem
höchsten Value zuerst ([ADR 0001](docs/adrs/0001-idea-backlog-with-runner-agent.md)):

```sh
cd ~/code/devland/munchkin-box-insert
claude
> /runner            # ein Lauf
> /loop 2h /runner   # über Nacht alle zwei Stunden
```

- Die Hauptsitzung (das normale Gespräch) legt Ideen ab, schreibt Akzeptanzkriterien, vergibt Value
  und `Agent Ready`, fragt bei Unklarem und schreibt selbst keinen Code
  ([ADR 0002](docs/adrs/0002-main-session-directs-the-backlog.md)).
- Der Runner entscheidet nichts und schreibt keine ADRs; bei offenen Fragen setzt er `Klärung nötig`.
  Er beginnt eine neue Idee nur, solange die Auslastung unter 80 % (5 h) und 60 % (Woche) liegt.
  Unter 50 % (5 h) setzt er bis zu drei Ideen ohne gemeinsame Dateien gleichzeitig über Sub-Agents um;
  zwei Runner auf einmal verhindert die Sperre `.runner/lock` ([ADR 0003](docs/adrs/0003-runner-parallel-waves-and-lock.md)).
- Jede umgesetzte Idee wird ein eigener git-Commit; **pushen machst du.**
- Protokoll: [docs/ideas/RUNNER.md](docs/ideas/RUNNER.md) (in allen devland-Projekten gleich).

## Lizenz

Dieses Projekt (Modell, STL-Dateien, Bilder, Dokumentation) steht unter der Lizenz
[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/); „Munchkin“ benennt nur das Spiel, zu dem
der Einsatz passt, Logos oder Kartenmotive des Spiels sind nicht enthalten.

This project (model, STL files, images, documentation) is licensed under
[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/); "Munchkin" only names the game the insert
fits, and no logos or card art from the game are included.
