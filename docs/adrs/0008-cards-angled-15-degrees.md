# ADR 0008: Cards stand at 15° in plan view

Status: Accepted; points "0° = parallel" and "herringbone parameter" superseded by ADR 0011 · Date: 2026-12-23

## Context
Two slots of 87 mm cards, three tooth-rack walls (ADR 0007) and clearances need 188 mm with robust
values (walls 2 mm, teeth 1.5 mm, card clearance 1 mm); the box is 184 mm inside. Parallel cards
only fit with thin walls and 0.7 mm per side left (idea 0001, variant A). User, 2026-12-23: „die
karten nicht parallel zur wand, sondern leicht versetzt, sodass die breite nicht ins gewicht Fällt.
Die Zinken der Trennwände müssten dann allerdings angepasst werden.“ After the main session's
calculation: „15 grad hört sich gut an. je nach juction bei den trennwänden ist die schräg vs
Fischgrätmuster entscheidung nicht nötig“.

## Decision
- Cards and dividers are turned **15° in plan view** against the rack walls; a card then needs
  87 × cos 15° ≈ 84.1 mm across. The angle is a parameter `card_angle` (default 15°, 0° = parallel).
- With 15° the robust values fit: walls 2 mm, teeth 1.5 mm, card clearance 1 mm → about 182.2 mm.
- Tooth rack and divider ends are shaped for the angle (asymmetric teeth).
- **Same direction vs. herringbone** in the two slots is not decided by itself: it follows from the
  divider–rack junction design. It is a parameter; the default is whichever the junction needs.

## Consequences
- Front and back of each slot leave a triangular gap of about 22.5 mm depth; capacity drops from
  about 830 to about 655 cards (enough for an estimated 500).
- Cards no longer depend on a tight width tolerance.
