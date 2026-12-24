# 0002: Veröffentlichung als Open Source auf Thingiverse

Status: Rohidee · Value: – · Stand: 2026-12-24
Quelle: Diktat 2026-12-23 („Hinterher open source, sodass es bei thingiverse hochgeladen werden kann“)
Berührt: – (README, Ordner für Druckdateien und Fotos, ggf. LICENSE)
Konflikte: –
Hängt ab von: Idee 0001, Idee 0003, Idee 0009, Idee 0010
Entscheidungen: ADR 0005 (OpenSCAD, Customizer), ADR 0006 (CC BY 4.0, Beschreibung EN + DE)

## Idee

Wenn der Einsatz fertig ist, wird er als Open Source veröffentlicht und auf Thingiverse hochgeladen.

- **[Vorschlag]** Das Repo liefert alles, was ein Thingiverse-Eintrag braucht: druckfertige STL,
  Quellmodell, Fotos/Renderbilder, ein kurzer Beschreibungstext (Druckeinstellungen, Maße, was hineinpasst).
- **[Vorschlag]** Mit OpenSCAD als Quellmodell lassen sich die Maße (Box, Karten, Fächer) als Parameter
  anbieten, sodass andere den Einsatz an ihre Box anpassen können.
- **[Vorschlag]** Name und Beschreibung nennen „Munchkin“ nur als Bezeichnung des Spiels, ohne Logo oder
  Kartenmotive aus dem Spiel (Markenrecht von Steve Jackson Games / Pegasus).

- **Nur ein Modell wird veröffentlicht**, die schräge Variante (Diktat 2026-12-23: „ich möchte gerne die
  idee mit schräg weiterverfolgen. es soll nur ein modell am ende veröffentlicht werden. Die
  veröffentlichten dateien sind hinterher auch ggf. nicht änderbar (thingiverse)“). Folge: erst
  veröffentlichen, wenn ein Probedruck in der echten Box passt und vom Nutzer freigegeben ist.
  Varianten (parallel, Fischgrät) sind entfernt ([ADR 0011](../adrs/0011-single-angled-variant.md)).
- Hinweis (ADR 0010): Das Modell ist auf `params.scad` + `insert.scad` + `divider.scad` aufgeteilt. Der
  Thingiverse-Customizer braucht vermutlich je Teil eine eigenständige Datei → vor der Veröffentlichung
  per Skript zusammenfügen (prüfen, was Thingiverse heute verlangt).
- Aus den Kettenschutz-Projekten (2026-12-24): Das 5-Loch-Modell wurde ohne Probedruck auf GitHub gestellt, und seine
  Schrauben passen nicht zum angegebenen Lochkreis. Das bestätigt die Regel oben: erst Probedruck, dann Thingiverse.

## Akzeptanzkriterien

(fehlt — vor „Agent Ready“ eintragen)

## Offene Fragen

Beantwortet: Lizenz CC BY 4.0 · Beschreibung englisch und deutsch (ADR 0006) · Hochladen machst du
selbst, der Runner bereitet nur die Dateien vor (Veröffentlichung ist eine Handlung nach außen).

## Umsetzung

(trägt der Runner ein)
