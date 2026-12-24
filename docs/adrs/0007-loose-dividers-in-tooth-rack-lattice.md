# ADR 0007: Loose dividers in a tooth rack; lattice floor and end walls

Status: Accepted; point "one or two teeth" superseded by ADR 0009 · Date: 2026-12-23

## Context
Idea 0001: the insert holds base game + 3 expansions, cards standing on the long edge (ADR 0004).
The concept sketch (docs/sketches/0001-konzeptskizze.scad) left about half of the two slots empty,
so cards would tip over. The user's top-view sketch (docs/images/draufsicht.jpeg) shows a middle wall,
zig-zag racks on the side walls and loose dividers with pointed ends. User, 2026-12-23: „Trennwände
je Spiel und Erweiterung, Griffmulde nicht unbedingt nötig“, „Boden und Wände sollen Gitterstruktur
haben, weniger material. griffmulde nicht nötig, Karten sind in der box. Ob trennwände in eine oder in
zwei zacken greifen ist noch offen“, and on the main session's proposal: „ja, so übernehmen, Wände mit
Raster bleiben voll“.

## Decision
- A **middle wall** splits the insert into two slots: **door cards left, treasure cards right**,
  each with **4 compartments** (base game + 3 expansions).
- The left and right outer walls and both faces of the middle wall carry a **zig-zag tooth rack**
  (vertical ribs over the full slot depth). **Loose dividers** with pointed ends sit in the rack and
  can be moved in rack steps. 3 dividers per slot, printed as 6 + 2 spare.
- Whether a divider end engages **one or two teeth** stays open: it is a model parameter, both
  variants are delivered as STL and the user decides after a test print.
- **Floor, front and back walls are a hexagonal lattice** (less material); hexagons so a card edge
  always rests on bars. The **rack walls stay solid**.
- **No grip cut-outs**; only cards go into the box.
- Dimensions (tooth pitch, depths, thicknesses, lattice cell) are parameters (ADR 0005); their
  defaults live in idea 0001's acceptance criteria, not here.

## Consequences
- Card counts per set need not be known; the dividers absorb the differences.
- The width budget is tight: two 87 mm card slots plus three rack walls must fit into 184 mm, so the
  rack walls and teeth are thin (see idea 0001).
