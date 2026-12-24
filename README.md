# munchkin-box-insert

3D-druckbarer Einsatz für die Munchkin-Aufbewahrungsbox: Kartenhalter, die Tür- und Schatzkarten
samt Erweiterungen sortiert aufnehmen. So ist das Spiel schnell aufgebaut und genauso schnell wieder
verstaut. Mit Druckdateien (STL) und editierbaren Quellmodellen.

## Stand

Noch kein Modell. Maße, Kartenmengen und das CAD-Werkzeug sind offen, siehe
[Idee 0001](docs/ideas/0001-kartenhalter-fuer-die-box.md).

## Drucken

![Einsatz, aus dem Modell gerendert](docs/images/insert.png)

Druckfertige Dateien in [stl/](stl/), erzeugt aus dem Modell
[src/munchkin-box-insert.scad](src/munchkin-box-insert.scad) mit Standardwerten:

| Datei | Teil | Anzahl |
|---|---|---|
| `stl/insert.stl` | Einsatz, Boden unten | 1 |
| `stl/divider-1-tooth.stl` | Trennwand, Enden greifen in 1 Zacken, liegend | 6 + 2 Ersatz |
| `stl/divider-2-teeth.stl` | Trennwand, Enden greifen in 2 Zacken, liegend | 6 + 2 Ersatz |

- Links stehen die Türkarten, rechts die Schatzkarten, je 4 Fächer (Grundspiel + 3 Erweiterungen),
  also 3 Trennwände pro Schacht: **6 Trennwände plus 2 Ersatz**.
- Trennwände gibt es in zwei Varianten. Zuerst je eine von beiden probedrucken und die nehmen, die
  besser im Raster sitzt; davon dann alle 8 drucken. Die 2-Zacken-Variante hat an beiden Enden einen
  Kopf auf einer Seite; auf dieser Seite bleiben neben der Trennwand etwa 4 mm frei.
- Die Trennwand liegt mit der glatten Seite auf dem Druckbett, ohne Stützmaterial. Eingesetzt wird sie
  schräg, im Winkel der Karten (15°), von oben ins Zahnraster.
- Alle Maße (Box, Karten, Wände, Raster, Gitter, Spiel) sind Parameter oben in der `.scad`-Datei und
  lassen sich im OpenSCAD-Customizer ändern.

STL-Dateien neu erzeugen (OpenSCAD 2021.01 oder neuer):

```sh
openscad -o stl/insert.stl          -D 'part="insert"' src/munchkin-box-insert.scad
openscad -o stl/divider-1-tooth.stl -D 'part="divider"' -D teeth_engaged=1 src/munchkin-box-insert.scad
openscad -o stl/divider-2-teeth.stl -D 'part="divider"' -D teeth_engaged=2 src/munchkin-box-insert.scad
openscad -o docs/images/insert.png --imgsize=1600,1200 --viewall --autocenter \
         --camera=0,0,0,55,0,25,0 -D 'part="insert"' src/munchkin-box-insert.scad
```

Selbsttest (rendert alle Teile, prüft Maße und Fehlermeldungen, endet mit „Selbsttest grün“):

```sh
tests/check.sh
```

## Aufbau

```
README.md      — dieser Überblick
AGENTS.md      — Regeln für KI-Agenten (englisch)
docs/ideas/    — Ideen-Backlog für den Runner
docs/adrs/     — Entscheidungen (englisch)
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
