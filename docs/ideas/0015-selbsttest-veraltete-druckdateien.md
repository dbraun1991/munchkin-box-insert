# 0015: Selbsttest: veraltete Druckdateien in stl/ erkennen

Status: Rohidee · Value: – · Stand: 2026-12-24
Quelle: Runner, 2026-12-24, bei Idee 0011
Berührt: tests/check.sh
Konflikte: –
Hängt ab von: –

## Idee

Der Selbsttest rendert die Teile frisch und prüft diese. Die ausgelieferten Dateien in `stl/` vergleicht
er nur untereinander (STL gegen 3MF, Idee 0011). Wird das Modell geändert und das Neuerzeugen vergessen,
bleibt der Test grün.

- **[Vorschlag]** Die frisch gerenderten STL-Dateien mit denen in `stl/` vergleichen. Kostet keine
  zusätzliche Renderzeit.

## Akzeptanzkriterien

(fehlt — vor „Agent Ready“ eintragen)

## Offene Fragen

- Rot oder nur Hinweis? Wer `params.scad` für den eigenen Drucker anpasst, bekäme sonst Rot, bis die
  Dateien neu erzeugt sind.

## Umsetzung

(trägt der Runner ein)
