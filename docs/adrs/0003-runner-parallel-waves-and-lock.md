# ADR 0003: Runner may run parallel waves of sub-agents; one runner at a time (lock)

Status: Accepted · Date: 2026-12-10

## Context
The runner (ADR 0001) works through `Agent Ready` ideas strictly one at a time and has become the
bottleneck. User, 2026-12-10: „Könnte ein runner auch selbstständig subagents losschicken (unter 50% sessionauslastung) ? das wäre super. er ist aktuell bottleneck“ The user chose: change the shared protocol for **all** devland
projects, at most **3** sub-agents at a time, and add a **lock** against two runner sessions at once
(on 2026-12-10 two `/runner` sessions in `urlaub_gesäuse` worked on the same idea and overwrote each other).

## Decision
- While the 5-hour usage is **below 50 %** (week below 60 %), the runner may run a **parallel wave**
  of up to **3 ideas**, each implemented by a sub-agent. Otherwise it works one idea at a time as before
  (new ideas only below 80 % / 60 %).
- Ideas in one wave must not share any affected file (`Berührt` plus new files) and must not depend on
  each other. The runner session is the coordinator: only it writes idea headers, the backlog README,
  backups, new idea files and commits; sub-agents change only their listed files.
- One self-test per wave. Red → all ideas of the wave are rolled back, set to `Klärung nötig`, and the
  run is aborted.
- **Lock:** `.runner/lock` (start time, heartbeat, current idea). A second runner stops when the lock's
  heartbeat is younger than 3 hours; an older lock counts as orphaned and is removed. The lock is
  released at the end of every run.
- Details: `docs/ideas/RUNNER.md` (sections "Lock" and "Parallel waves"); master copy in
  `~/code/devland/_vorlage/`.

## Consequences
- More ideas per run while usage is low; the 50 % threshold keeps headroom for the main session.
- Ideas that share a central file (e.g. one `index.html`) still run one after another.
- A red wave throws away the work of up to 3 ideas; they have to be restarted one by one.
- A crashed run blocks further runs for up to 3 hours (or until `.runner/lock` is deleted by hand).
