# Phase B build note: ICM pilot folder, JTB 5400

Built 2026-12-13 by ABE, per the approved 27-step plan (Steps 7 to 15)
and the teaching guide in the playbooks library.

## What was built

- Stage folders, flat, one level: `00-inbox-untrusted`, `01-intake`,
  `02-research`, `03-draft`, `04-check`, `05-final`, `_archive`, each
  with a `CONTEXT.md` contract (in/out, the check that ends the stage,
  what not to do here).
- Root map `AGENTS.md`: 86 lines. Stages, routing, task movement, write
  lanes, hard rules. Under the 60 to 150 line target and far under the
  Codex 32 KiB combined cap.
- Pointer files `CLAUDE.md` and `GEMINI.md`: one line each, both
  pointing at `AGENTS.md`. One map, many doors.
- Check stage machinery: `04-check/CHECKLIST.md` template (package
  completeness, the 20-point quality score, contradiction check,
  promotion gate) and `04-check/check-package.sh`, a mechanical check
  that exits 0 only when a task package has every expected file.
  Verified live: run against a nonexistent task it reported all six
  items missing and exited 1.
- `ENFORCEMENT.md`: the honest audit of where each hard rule is
  enforced outside Markdown, and which rules are advisory only
  (write lanes and quarantine discipline; compensated by the Phase C
  lane and injection tests).

## Write lanes, set in two places

- In the root map (above).
- In the bots' own OpenMausBot profile instructions, updated
  2026-12-13: the chief's profile now states it owns the map, the
  contracts, the check stage, and promotion; the Intern's profile keeps
  its original text and adds that in this folder it drafts only from
  the chief's brief and returns everything in chat, never filing,
  checking its own work, or promoting.

## Gate 2 check (from the teaching guide)

- Root map within line limit: yes, 86 lines.
- Every stage has a contract and a named check: yes.
- Write lanes written in the map and in the helpers' instructions: yes.
- Build committed in Git: yes, see the commit following this note.

## Not yet done

Phase C (cold proof): walk tests in OpenCode and Pi, navigation test
(the pilot run of a comparable research task), injection test, lane
test, scored comparison against the 20/20 baseline package.
