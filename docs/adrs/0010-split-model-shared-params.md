# ADR 0010: Model split into insert and divider files with shared params.scad

Status: Accepted · Date: 2026-12-23

## Context
Idea 0001 built one OpenSCAD file, `src/munchkin-box-insert.scad`, with a `part` switch
(`insert` | `divider`). The print files are already separate STLs. User, 2026-12-23: „Die Dateien
sollen bitte einzeln liegen (Box und Trennwand)“, and on the proposal with a shared parameter file:
„ja, aufteilen mit gemeinsamer params.scad“.

## Decision
- `src/params.scad` holds all parameters (with Customizer comments), the derived values and the
  parameter `assert`s. It is the only place where a dimension is set.
- `src/insert.scad` builds only the insert, `src/divider.scad` only the divider; both `include`
  `params.scad`. The `part` switch and `src/munchkin-box-insert.scad` go away.
- Geometry both parts need (tooth rack, slot outline, strip in card direction) lives in one shared
  file as well, so the divider is always cut from the same rack as the insert.

## Consequences
- Insert and divider cannot drift apart in their dimensions.
- The OpenSCAD Customizer may only list parameters of the opened file, not of included ones; then
  dimensions are changed in `params.scad` directly. `-D` on the command line keeps working.
- The Thingiverse Customizer probably needs one self-contained file per part; idea 0002 has to
  generate those from the split sources (not verified yet).
- Supplements ADR 0005 (OpenSCAD, parametric); ADR 0005 stays valid.
