# ADR 0005: Parametric model in OpenSCAD

Status: Accepted · Date: 2026-12-23

## Context
The insert needs an editable source model next to the STL files (idea 0001), and it will be
published on Thingiverse (idea 0002), whose Customizer runs OpenSCAD files. The runner implements
ideas and must be able to build and check the model itself. Options: OpenSCAD or CadQuery
(code), Fusion or FreeCAD (GUI, built by hand). User, 2026-12-23: „OpenSCAD ok“.

## Decision
- The source model is **OpenSCAD** (`.scad`), fully parametric: box inside dimensions, card size,
  wall thickness, clearances and slot layout are top-level variables.
- Parameters use OpenSCAD Customizer comments so the file works in the Thingiverse Customizer.
- STL files are generated from the `.scad` with the OpenSCAD command line, never edited by hand.
- The self-test renders the model headless and checks the rules that are measurable (fits inside
  the box, wall coverage per ADR 0004).

## Consequences
- The runner can implement and verify model changes without a GUI.
- Locally installed: OpenSCAD 2021.01. Features newer than that release are not used, so the file
  also opens in older and online versions.
- Organic shapes are harder in OpenSCAD; acceptable for a box insert.
