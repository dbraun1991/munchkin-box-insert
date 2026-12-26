# AGENTS.md

Guidance for AI coding agents (and humans) working in this folder. For humans there is
[README.md](README.md); the reasons behind decisions are in [docs/adrs](docs/adrs/README.md).

## What this is

A 3D-printable insert for the storage box of the card game Munchkin: holders that keep door and
treasure cards (expansions included) sorted, so the game sets up and packs away quickly. Deliverables
are print-ready STL files plus editable source models. Used by the owner and anyone printing it from
GitHub. Source model: OpenSCAD (ADR 0005); license CC BY 4.0, descriptions in English and German (ADR 0006).
Box inside 184 × 131 × 64 mm, cards 56 × 87 mm standing on the long edge (ADR 0004, idea 0001).

## Structure

```
README.md            — German overview: what it is, how to start, how to use
AGENTS.md            — this file
CLAUDE.md            — imports this file, so every Claude Code session here reads it
docs/ideas/          — German idea backlog: NNNN-kebab.md, README.md = backlog + template,
                       RUNNER.md = runner protocol (same in every project)
src/                 — the OpenSCAD model (ADR 0010): params.scad (all dimensions), common.scad
                       (shared rack geometry), insert.scad, divider.scad (one part each);
                       test pieces cut out of them: test_rack.scad, test_divider.scad, test_frame.scad
stl/                 — generated print files; regenerate from src/, never edit by hand:
                       insert and divider as STL and 3MF, test pieces test-rack.stl,
                       test-divider.stl, test-frame.stl
tests/               — self-test: check.sh (runs everything), stl_bbox.py (bounding boxes, 3MF
                       against STL), stl_compare.py (print files up to date), fit_probe.scad
                       (helper model of the fit probe)
docs/sketches/       — throwaway concept sketches (not the project model)
docs/adrs/           — decision records, English (immutable once accepted)
.claude/commands/runner.md — the /runner command
.claude/statusline.py      — status line; writes .runner/limits.json for the usage check
.runner/             — runner state (limits.json, backup/NNNN/), gitignored
```

## Conventions to preserve

- **Ideas vs. decisions.** Ideas live in `docs/ideas/` and may be rewritten freely. As soon as
  something is *decided*, record it as an ADR in `docs/adrs/` and link it from the idea.
- **ADRs are immutable once Accepted.** To change a decision, write a new ADR that supersedes the
  old one, set the old one's status to "Superseded by NNNN", and update `docs/adrs/README.md`.
- **Numbering**: ADRs and ideas are `NNNN-kebab-case.md`, four digits, separate ranges, next free
  number, never renumbered.
- **Code ↔ ADR coupling:** where code implements a decision, its comment says `ADR NNNN: <why>`.
- **Don't invent the idea.** Fill gaps with explicit open questions, mark own additions as
  **[Vorschlag]**.
- Idea files are German; this file and ADRs are English.

## Idea backlog and the runner agent

Ideas in `docs/ideas/` form a backlog that a separate **runner** session (second terminal,
`/runner`) implements ([ADR 0001](docs/adrs/0001-idea-backlog-with-runner-agent.md)). Full protocol: [docs/ideas/RUNNER.md](docs/ideas/RUNNER.md) — identical in every
project, master copy in `~/code/devland/_vorlage/`. In short:

- Each idea file has a header: `Status`, `Value` (0–10), `Quelle`, `Berührt`, `Konflikte`,
  `Hängt ab von`, and sections Idee / Akzeptanzkriterien / Offene Fragen / Umsetzung (German).
- `Value` and `Agent Ready` are set by the user or by the main session ([ADR 0002](docs/adrs/0002-main-session-directs-the-backlog.md): once criteria are
  complete and no question is open; otherwise it asks). The runner never sets them.
- The runner takes `Agent Ready` ideas by highest Value (tie: lower number), one after another (below 50 % 5-h usage also in parallel waves of up to 3 sub-agents with disjoint files, [ADR 0003](docs/adrs/0003-runner-parallel-waves-and-lock.md); only one runner at a time via `.runner/lock`), only while usage is below 80 % (5 h) and 60 % (week). It sets `Klärung nötig` instead
  of deciding, never writes ADRs, and rolls back + aborts the run when the self-test is red.
- **Main session** (conversation) is the **director, not a coder** ([ADR 0002](docs/adrs/0002-main-session-directs-the-backlog.md)): file and split ideas,
  write acceptance criteria, set Value / Agent Ready, ask when unclear, write ADRs on the user's
  decision. It never changes code or tests — only the runner implements. Do not edit files listed in
  `Berührt` of an idea that is `In Arbeit`.

### Runner settings

Read by `docs/ideas/RUNNER.md`. Keep them current.

| Setting | Value |
|---|---|
| ADR folder | `docs/adrs/` |
| Backlog ADRs | runner: [ADR 0001](docs/adrs/0001-idea-backlog-with-runner-agent.md), director: [ADR 0002](docs/adrs/0002-main-session-directs-the-backlog.md), parallel waves + lock: [ADR 0003](docs/adrs/0003-runner-parallel-waves-and-lock.md) |
| Safety net | git → runner commits each finished idea (`Idee NNNN: …`), never pushes |
| Self-test | `tests/check.sh` — renders all parts and test pieces headless (OpenSCAD 2021.01) and checks: rendering and asserts, bounding boxes, 3MF against STL, print files in `stl/` up to date, fit probe (divider, counter probe ±1 mm, card); must print "Selbsttest grün" (about 24 s) |

Files: `.claude/commands/runner.md` (`/runner`), `.claude/statusline.py` + `.claude/settings.json`
(status line, writes `.runner/limits.json`), `.runner/` (usage + per-idea backup),
`CLAUDE.md` (imports this file).
