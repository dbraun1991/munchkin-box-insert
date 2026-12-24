# munchkin-box-insert

3D-druckbarer Einsatz für die Munchkin-Aufbewahrungsbox: Kartenhalter, die Tür- und Schatzkarten
samt Erweiterungen sortiert aufnehmen. So ist das Spiel schnell aufgebaut und genauso schnell wieder
verstaut. Mit Druckdateien (STL) und editierbaren Quellmodellen.

## Stand

Noch kein Modell. Maße, Kartenmengen und das CAD-Werkzeug sind offen, siehe
[Idee 0001](docs/ideas/0001-kartenhalter-fuer-die-box.md).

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
