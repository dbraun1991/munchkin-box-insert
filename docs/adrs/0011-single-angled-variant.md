# ADR 0011: One variant only — angled, same direction; no parallel, no herringbone

Status: Accepted · Date: 2026-12-23

## Context
ADR 0008 made the card angle a parameter with 0° as a parallel variant and left same direction vs.
herringbone as a parameter; idea 0001 implemented and tested both. User, 2026-12-23: „ich möchte gerne
die idee mit schräg weiterverfolgen. es soll nur ein modell am ende veröffentlicht werden. Die
veröffentlichten dateien sind hinterher auch ggf. nicht änderbar (thingiverse)“, and on the choice to
slim the model: „ja, verschlanken, parallel und fischgrät raus“.

## Decision
- The model knows **one form**: cards angled (default 15°, ADR 0008), both slots in the **same
  direction**.
- The **parallel variant** (`card_angle` = 0 with slim walls) is no longer supported or tested.
  `card_angle` stays a parameter; the existing `assert`s reject values where the geometry does not fit.
- The **`herringbone` parameter** and its mirrored slot are removed.
- Only this one model is published, and only after a test print in the real box has been approved
  by the user (idea 0002), since published files may not be changeable afterwards.

## Consequences
- Supersedes the points "0° = parallel" and "same direction vs. herringbone is a parameter" of
  ADR 0008; the 15° decision of ADR 0008 stands.
- Simpler model, faster self-test; the published source offers no variants that were never printed.
