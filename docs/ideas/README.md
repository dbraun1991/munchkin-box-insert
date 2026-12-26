# Ideen — Backlog

**Eine Idee pro Datei**, nummeriert wie die ADRs: `NNNN-kebab-case.md`, vier Stellen, nie
umnummeriert, neue Ideen bekommen die nächste freie Nummer. Ideen sind lebendige Dokumente.
Sobald etwas **entschieden** ist, kommt es als ADR nach [../adrs/](../adrs/) und wird hier nur
verlinkt.

**Schnell ablegen geht vor Vollständigkeit:** Eine Rohidee darf aus Titel, Kopf und ein paar
Stichpunkten bestehen.

## Wie der Backlog funktioniert

- `Value` (0–10, 10 = am wertvollsten) und `Agent Ready` setzt **du oder die Hauptsitzung** ([ADR 0002](../adrs/0002-main-session-directs-the-backlog.md)).
  Die Hauptsitzung tut das nur, wenn keine Frage offen ist, sonst fragt sie. Sie schreibt keinen Code.
- Vor `Agent Ready` braucht die Idee **Akzeptanzkriterien** („Was ist fertig?“), und
  alle Konflikte sind gelöst (`Konflikte: ADR … (…) — gelöst: …`).
- Der **Runner** (zweites Terminal, `/runner`, [ADR 0001](../adrs/0001-idea-backlog-with-runner-agent.md)) nimmt die Agent-Ready-Idee mit dem höchsten
  Value. Bei Gleichstand nimmt er die ältere. Er arbeitet eine nach der anderen, bis keine mehr übrig ist; unter 50 % Auslastung (5 h)
  auch bis zu drei gleichzeitig über Sub-Agents, wenn sie keine Datei gemeinsam haben. Es läuft immer nur ein Runner (Sperre `.runner/lock`).
  Protokoll: [RUNNER.md](RUNNER.md).
- Der Runner entscheidet nichts und schreibt keine ADRs. Bei offenen Fragen, Konflikten oder
  fehlenden Kriterien setzt er `Klärung nötig` und schreibt die Frage in die Idee. Ist der Test
  rot, setzt er seine Änderungen zurück und bricht den Lauf ab.
- Mit git committet er jede fertige Idee einzeln (pushen machst du); ohne git sichert er Dateien in `.runner/backup/`.
- Eine Idee, die von einer unfertigen Idee abhängt, wird übersprungen.
- Vor jeder neuen Idee prüft er die Auslastung (5 h unter 80 %, Woche unter 60 %), damit für
  die Hauptsitzung genug übrig bleibt.

**Status:** Rohidee → Agent Ready → In Arbeit → Umgesetzt · außerdem Klärung nötig, Verworfen.

```mermaid
stateDiagram-v2
  state "Agent Ready" as AgentReady
  state "In Arbeit" as InArbeit
  state "Klärung nötig" as Klaerung
  [*] --> Rohidee
  Rohidee --> AgentReady: du oder Hauptsitzung (Kriterien da, Konflikte gelöst)
  AgentReady --> Klaerung: Runner, offene Frage oder Konflikt
  AgentReady --> InArbeit: Runner nimmt sie
  InArbeit --> Umgesetzt: Test grün
  InArbeit --> Klaerung: Test rot, zurückgesetzt
  Verworfen
```

Ein Lauf des Runners:

```mermaid
flowchart TD
  S(["/runner"]) --> L{"Auslastung 5 h unter 80 %<br/>und Woche unter 60 %?"}
  L -- nein --> Z
  L -- ja --> W{"Agent-Ready-Idee übrig,<br/>deren Abhängigkeiten umgesetzt sind?"}
  W -- nein --> Z([Ende])
  W -- ja --> H["höchster Value,<br/>bei Gleichstand die ältere"]
  H --> K{"Frage, Konflikt oder<br/>fehlende Kriterien?"}
  K -- ja --> KN["Klärung nötig,<br/>Frage in die Idee"]
  KN --> W
  K -- nein --> U[umsetzen, Test]
  U -- grün --> G["Umgesetzt (git: Commit)"]
  G --> L
  U -- rot --> R["zurücksetzen, Klärung nötig"]
  R --> A([Lauf abgebrochen])
```

---

## Agent Ready

| # | Idee | Value | Hinweis |
|---|---|---|---|

## In Arbeit

| # | Idee | Value | Seit |
|---|---|---|---|

## Klärung nötig

| # | Idee | Value | Frage |
|---|---|---|---|

## Rohideen

| # | Idee | Value | Hinweis |
|---|---|---|---|
| [0014](0014-trennwand-spielraum-clearance.md) | Trennwand: wenig Spielraum bei `divider_clearance` | – | nach dem Probedruck entscheiden |
| [0016](0016-selbsttest-3mf-gegen-modell.md) | Selbsttest: 3MF-Dateien genauer prüfen | – | bisher nur Außenmaße gegen STL |
| [0017](0017-agents-md-thingiverse-ordner.md) | AGENTS.md: Ordner `thingiverse/` nachtragen | – | passt zu 0008 |
| [0018](0018-thingiverse-titelbild-mit-trennwaenden.md) | Thingiverse-Paket: Titelbild mit eingesetzten Trennwänden | – | Bild gibt es schon im README |

## Umgesetzt

| # | Idee | Value | Datum · Ergebnis |
|---|---|---|---|
| [0001](0001-kartenhalter-fuer-die-box.md) | Kartenhalter für die Aufbewahrungsbox | 9 | 2026-12-23 · Modell, 3 STL, Selbsttest `tests/check.sh` (grün; in AGENTS.md eintragen), README „Drucken“ |
| [0003](0003-lizenz-cc-by-4.md) | Lizenz auf CC BY 4.0 umstellen | 5 | 2026-12-23 · LICENSE = CC BY 4.0, README-Abschnitt Lizenz |
| [0006](0006-trennwand-ein-zahn-3-2-mm.md) | Trennwand 3,2 mm, ein Zahn; parallel + Fischgrät entfernen | 8 | 2026-12-23 · Dicke 3,2 + 2 asserts, 2-Zacken/Fischgrät raus, `stl/divider.stl`, Selbsttest grün |
| [0007](0007-modell-aufteilen-params.md) | Modell aufteilen: Einsatz und Trennwand einzeln, gemeinsame params.scad | 7 | 2026-12-23 · `src/params.scad`, `common.scad`, `insert.scad`, `divider.scad`; alte Datei weg, STL byte-gleich, Selbsttest grün |
| [0005](0005-selbsttest-passprobe-trennwand.md) | Selbsttest: Passprobe Trennwand im Raster | 6 | 2026-12-23 · `tests/fit_probe.scad` + Abschnitt 3 in `check.sh`: Passprobe, Gegenprobe ±1 mm, Karten-Probe; grün in 39 s |
| [0004](0004-readme-stand-und-aufbau-aktualisieren.md) | README „Stand“ und „Aufbau“ nach dem Modell aktualisieren | 4 | 2026-12-23 · README „Stand“ (fertig, nicht gedruckt, ADR 0009, Bild) und „Aufbau“ (src, stl, tests, sketches, images) |
| [0009](0009-probedruck-teststueck.md) | Kleines Teststück vor dem großen Druck | 8 | 2026-12-24 · 3 Teststücke (`src/test_*.scad`, `stl/test-*.stl`), README „Drucken“, Selbsttest parallel, grün in 23 s |
| [0010](0010-druckeinstellungen-und-status.md) | README: Druckeinstellungen und Status-Checkliste | 6 | 2026-12-24 · README „Druckeinstellungen“ (noch nicht erprobt) und Checkliste in „Stand“, Selbsttest grün |
| [0011](0011-3mf-dateien.md) | Druckdateien zusätzlich als 3MF | 4 | 2026-12-24 · `stl/insert.3mf`, `stl/divider.3mf`, Vergleich mit STL in `tests/check.sh`, README-Befehle, Selbsttest grün |
| [0013](0013-selbsttest-grenzen-aus-parametern.md) | Selbsttest: Box-Grenzen aus params.scad statt fest | 5 | 2026-12-26 · Boxwerte in der `DIM`-Ausgabe, Grenzen in `tests/check.sh` daraus berechnet, Selbsttest grün |
| [0015](0015-selbsttest-veraltete-druckdateien.md) | Selbsttest: veraltete Druckdateien in `stl/` erkennen | 5 | 2026-12-26 · `tests/stl_compare.py`, Vergleich der fünf STL mit dem Modell in `tests/check.sh`, README-Satz, Selbsttest grün |
| [0002](0002-veroeffentlichung-thingiverse.md) | Veröffentlichung auf Thingiverse: Upload-Paket bauen | 6 | 2026-12-26 · `thingiverse/build.sh` baut `dist/thingiverse/`, Beschreibung EN + DE, README-Abschnitt, Selbsttest grün; Hochladen macht der Nutzer |
| [0008](0008-agents-md-selbsttest-passprobe.md) | AGENTS.md: Selbsttest und Teststücke nachtragen | 3 | 2026-12-26 · AGENTS.md „Structure“ und „Runner settings“ (Prüfungen, etwa 24 s), Selbsttest grün |

## Verworfen

| # | Idee | Grund |
|---|---|---|
| [0012](0012-agents-md-teststuecke.md) | AGENTS.md: Teststücke und neue Selbsttest-Dauer | in 0008 aufgenommen |

---

## Hintergrund (kein Backlog)

| Datei | Inhalt |
|---|---|
| [RUNNER.md](RUNNER.md) | Protokoll des Runner-Agenten (in allen Projekten gleich) |

## Vorlage

```markdown
# NNNN: Titel der Idee

Status: Rohidee · Value: – · Stand: YYYY-MM-DD
Quelle: Diktat YYYY-MM-DD / ADR … / Runner, YYYY-MM-DD, bei Idee NNNN
Berührt: – (Dateien, die eine Umsetzung ändert, z. B. index.html)
Konflikte: – (z. B. ADR 0002 (…) — gelöst: …)
Hängt ab von: – (z. B. Idee 0006)

## Idee

## Akzeptanzkriterien

(fehlt — vor „Agent Ready“ eintragen)

## Offene Fragen

## Umsetzung

(trägt der Runner ein)
```
