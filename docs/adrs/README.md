# Architecture Decision Records (ADRs)

Hier stehen die wichtigen Entscheidungen des Projekts: Kontext, Entscheidung und Konsequenzen.
Die ADRs selbst sind auf Englisch geschrieben.
Eine akzeptierte ADR wird nicht umgeschrieben. Ändert sich etwas, entsteht eine neue ADR, und die
alte bekommt den Status „Superseded by NNNN“.

Format: `NNNN-kurzer-titel.md` mit Status, Context, Decision, Consequences.

| Nr. | Titel | Status |
|-----|-------|--------|
| [0001](0001-idea-backlog-with-runner-agent.md) | Ideen-Backlog mit Runner-Agent (`/runner`) | Accepted |
| [0002](0002-main-session-directs-the-backlog.md) | Hauptsitzung führt den Backlog (Value, Kriterien), schreibt keinen Code | Accepted |
| [0003](0003-runner-parallel-waves-and-lock.md) | Runner may run parallel waves of sub-agents; one runner at a time (lock) | Accepted |
| [0004](0004-cards-stand-on-long-edge.md) | Karten stehen auf der langen Kante, Wände decken mind. 2/3 der Kartenhöhe | Accepted |
| [0005](0005-openscad-parametric-model.md) | Parametrisches Modell in OpenSCAD | Accepted |
| [0006](0006-license-cc-by-4.md) | Lizenz CC BY 4.0, Beschreibung englisch und deutsch | Accepted |
| [0007](0007-loose-dividers-in-tooth-rack-lattice.md) | Lose Trennwände im Zahnraster, Gitter in Boden und Stirnwänden, keine Griffmulden | Accepted; Punkt „1 oder 2 Zacken“ ersetzt durch 0009 |
| [0008](0008-cards-angled-15-degrees.md) | Karten in der Draufsicht 15° schräg | Accepted; Parallel-/Fischgrät-Punkte ersetzt durch 0011 |
| [0009](0009-divider-one-tooth-min-thickness.md) | Trennwand greift in einen Zahn, Dicke ≥ 0,8 × Rasterabstand (3,2 mm) | Accepted |
| [0010](0010-split-model-shared-params.md) | Modell aufgeteilt: insert.scad + divider.scad, gemeinsame params.scad | Accepted |
| [0011](0011-single-angled-variant.md) | Nur eine Variante: schräg, gleiche Richtung; parallel und Fischgrät entfernt | Accepted |
