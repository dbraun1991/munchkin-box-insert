# 0009: Kleines Teststück vor dem großen Druck

Status: Rohidee · Value: 8 · Stand: 2026-12-24
Quelle: Diktat 2026-12-24, Analyse der Projekte four-/five-bolt-chain-guard
Berührt: neu: src/test_piece.scad, stl/test-piece.stl, stl/test-divider.stl; tests/check.sh, README.md
Konflikte: –
Hängt ab von: –

## Idee

Beim 5-Loch-Kettenschutz stand die Passung nur auf dem Papier und war falsch. Der Munchkin-Selbsttest prüft sie am
Modell, aber nicht das Spiel eines echten Druckers (0,3 mm an der Trennwand, 1 mm an der Karte).

- **[Vorschlag]** Ausschnitt aus dem echten Einsatz: ein Schacht in voller Breite, 30 mm tief, 15 mm hoch, dazu eine
  15 mm hohe Trennwand. Gemessen/gerechnet zusammen ca. 10 g; der volle Satz wiegt massiv ca. 215 g
  (Einsatz 101 g + 8 Trennwände à 14 g, PLA).
- Damit prüfbar: Trennwand gleitet hinein und hält, Karte (87 mm) passt zwischen die Zähne.
- Nicht prüfbar: Sitz in der Box. **[Vorschlag]** dafür optional der unterste Millimeter des Einsatzes als Passrahmen (ca. 13 g).

## Akzeptanzkriterien

- `src/test_piece.scad` schneidet das Teststück aus den echten Modulen (`params.scad`, `common.scad`), keine eigenen Maße für Raster, Schacht und Trennwand (ADR 0010).
- `part` = `rack` | `divider`; beide liegen druckfertig auf z = 0, ohne Stützmaterial.
- `stl/test-piece.stl` und `stl/test-divider.stl` per CLI erzeugt, zusammen höchstens 12 cm³.
- `tests/check.sh` rendert beide Teile mit; Selbsttest grün.
- README „Drucken“: Teststück zuerst drucken, was man prüft, und welcher Parameter bei „zu stramm“ / „zu locker“ geändert wird (`divider_clearance`, `card_clearance`).

## Offene Fragen

1. Teststück so übernehmen?
2. Auch den Passrahmen für die Box?

## Umsetzung

(trägt der Runner ein)
