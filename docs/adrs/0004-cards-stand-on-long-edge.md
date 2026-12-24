# ADR 0004: Cards stand on their long edge, walls cover at least 2/3 of the card height

Status: Accepted · Date: 2026-12-23

## Context
The insert holds base game + 3 expansions in the "Munchkin 3+4" box (inside 184 × 131 × 64 mm,
cards 56 × 87 mm, idea 0001). Two layouts fit: cards flat in stacks, or cards standing upright in
slots. Standing on the short edge is impossible (87 mm > 64 mm inside height). User, 2026-12-23:
„damit die Karten gut sitzen, aber auch gut herausnehmbar sind, soll mind. 2/3tel der Schachte und
mind. 2/3tel der Karten in der höhe abgedeckt sein. Karten sollen auf der langen kante stehen.“
On the printer: „egal, wird später gesucht.“

## Decision
- Cards **stand upright on their long (87 mm) edge** in slots; a standing card is 56 mm high.
- The slot walls cover **at least 2/3 of the card height**, i.e. at least 37.3 mm of the 56 mm
  (plus floor), so cards sit firmly but stay easy to pull out.
- No printer constraint for now; build volume is not a design input until a printer is chosen.

## Consequences
- The insert's walls and card tops stay below the 64 mm inside height of the box.
- Grip cut-outs may not lower the coverage below the 2/3 rule (exact reading of "2/3 der Schächte"
  is clarified in idea 0001).
- If a printer turns out too small, splitting the insert is a new idea, not a change to this ADR.
