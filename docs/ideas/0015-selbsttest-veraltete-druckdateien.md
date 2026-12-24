# 0015: Selbsttest: veraltete Druckdateien in stl/ erkennen

Status: Agent Ready · Value: 5 · Stand: 2026-12-24
Quelle: Runner, 2026-12-24, bei Idee 0011
Berührt: tests/check.sh, README.md; ggf. neu: tests/stl_compare.py
Konflikte: –
Hängt ab von: Idee 0009, Idee 0011

## Idee

Der Selbsttest rendert die Teile frisch und prüft diese. Die ausgelieferten Dateien in `stl/` vergleicht
er nur untereinander (STL gegen 3MF, Idee 0011). Wird das Modell geändert und das Neuerzeugen vergessen,
bleibt der Test grün.

- **[Vorschlag]** Die frisch gerenderten STL-Dateien mit denen in `stl/` vergleichen. Kostet keine
  zusätzliche Renderzeit.

## Akzeptanzkriterien

- `tests/check.sh` vergleicht alle fünf STL in `stl/` (Einsatz, Trennwand, drei Teststücke) mit den frisch gerenderten: gleiche Eckpunkte mit 0,01 mm Toleranz, Reihenfolge in der Datei egal.
- Abweichung oder fehlende Datei → **rot**, mit Dateiname und Hinweis auf die Befehle zum Neu-Erzeugen im README.
- Kein zusätzlicher Renderlauf; nur Python-Standardbibliothek.
- Einmal auf einer Kopie außerhalb des Repos geprüft und in „Umsetzung“ notiert: ein geänderter Parameter ohne neue STL wird rot.
- README „Drucken“: ein Satz, dass nach Änderungen an `params.scad` die Dateien in `stl/` neu erzeugt werden müssen, sonst ist der Selbsttest rot. Selbsttest mit Standardwerten grün.

## Offene Fragen

Keine. Freigegeben (Nutzer, 2026-12-24: „Hört sich gut an. so machen und für den runner vorbereiten“).

## Umsetzung

(trägt der Runner ein)
