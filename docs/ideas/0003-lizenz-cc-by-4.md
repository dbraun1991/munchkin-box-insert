# 0003: Lizenz auf CC BY 4.0 umstellen

Status: Umgesetzt · Value: 5 · Stand: 2026-12-23
Quelle: Diktat 2026-12-23, ADR 0006
Berührt: LICENSE, README.md
Konflikte: –
Hängt ab von: –

## Idee

Das Repo wurde mit MIT-Lizenz angelegt. Entschieden ist CC BY 4.0 ([ADR 0006](../adrs/0006-license-cc-by-4.md)).

## Akzeptanzkriterien

- `LICENSE` enthält den vollständigen, unveränderten Lizenztext „Creative Commons Attribution 4.0
  International Public License“ (Quelle: https://creativecommons.org/licenses/by/4.0/legalcode.txt),
  davor eine Zeile `Copyright (c) 2026 Dominik Braun`. Der MIT-Text ist entfernt.
- `README.md` hat einen Abschnitt `## Lizenz` mit einem Satz auf Deutsch und einem auf Englisch:
  CC BY 4.0, Link auf https://creativecommons.org/licenses/by/4.0/, Hinweis, dass „Munchkin“ nur
  das Spiel benennt, zu dem der Einsatz passt, und keine Logos oder Kartenmotive enthalten sind.
- Ist der Lizenztext nicht abrufbar: `Klärung nötig`, keinen Text aus dem Gedächtnis einsetzen.

## Offene Fragen

## Umsetzung

2026-12-23, Runner.

- `LICENSE`: MIT-Text ersetzt durch Zeile `Copyright (c) 2026 Dominik Braun`, Leerzeile, danach der
  Lizenztext, frisch abgerufen von https://creativecommons.org/licenses/by/4.0/legalcode.txt
  (396 Zeilen, SHA-256 `9ba9550a…9411`).
- `README.md`: neuer Abschnitt `## Lizenz` am Ende, ein Satz Deutsch, ein Satz Englisch.

Selbsttest: kein Selbsttest vorhanden.

Prüfung der Kriterien:
- Lizenztext: `tail -n +3 LICENSE | cmp - legalcode.txt` → identisch (unverändert, vollständig, enthält
  die Überschrift „Creative Commons Attribution 4.0 International Public License“). Erste Zeile ist die
  Copyright-Zeile; `grep "Permission is hereby granted"` / „MIT License“ → kein Treffer.
- README: Abschnitt gelesen — CC BY 4.0, Link https://creativecommons.org/licenses/by/4.0/ in beiden
  Sätzen, Munchkin-Hinweis (nur Spielname, keine Logos/Kartenmotive) in beiden Sätzen.
- Text war abrufbar, nichts aus dem Gedächtnis eingesetzt.

Nicht geprüft: Darstellung des README auf GitHub.

Hinweis: Der README-Abschnitt „Stand“ nennt das CAD-Werkzeug noch als offen, obwohl ADR 0005
OpenSCAD festlegt — nicht Teil dieser Idee, nicht geändert.
