# ADR 0009: Dividers engage one tooth and are at least 0.8 × tooth pitch thick

Status: Accepted · Date: 2026-12-23

## Context
ADR 0007 left open whether a divider end engages one or two teeth; idea 0001 built both
(`teeth_engaged` = 1 | 2). The two-teeth head wraps the next tooth, sticks out 1.3 mm past the tooth
tips and costs about 4 mm stack depth per divider. Dividers were 2 mm thick. User, 2026-12-23: „Die
Dicke hilft beim Greifen eines Kartenstapels. Ich würde min. 80% der Zahndicke nehmen“, clarified as
tooth pitch: „ja, Rasterabstand, mindestens 3,2 mm ... bitte die Idee mit zwei genutzten Zähnen bei
einer Trennwand verwerfen“.

## Decision
- A divider end engages **one tooth**. The two-teeth variant is dropped: no parameter, no STL.
  This supersedes the "one or two teeth" point of ADR 0007; the rest of ADR 0007 stands.
- Divider thickness is **at least 0.8 × tooth pitch** (3.2 mm with the 4 mm pitch), enforced by an
  `assert`; default 3.2 mm. A thicker divider is easier to grip next to a card stack.

## Consequences
- With 15° (ADR 0008) a divider fits a notch up to 4 × cos 15° ≈ 3.86 mm minus clearance, so 3.2 mm
  fits; a larger pitch allows thicker dividers.
- Six dividers take about 7–8 mm more stack depth than with 2 mm; capacity stays well above need.
