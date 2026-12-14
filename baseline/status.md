# Status: ICM pilot baseline package

Last updated: 2026-12-13 by ABE.

## What this is

The baseline half of the ICM research-to-report pilot on JTB 5400: one real research task done the current way (a plain OpenMausBot task, no folder structure), then remediated to a complete, filed package at Juan Wilson's direction on 2026-12-13 ("get to 20 points first before next phase").

## State of the work

- Baseline task: DONE. Run by JTB-MausBot (COS) on 2026-12-13 in about 59 seconds; report in `baseline-report.md`.
- Original score of the run as delivered: 16/20 (`baseline-score.md`). Points were lost on filing (report lived only in a chat thread), handoff (nothing told a fresh reader the work existed), and the contradiction check (never performed or recorded).
- Remediation: DONE 2026-12-13. Brief filed, four vendor source snapshots saved with an index, contradiction check performed and recorded (no material contradictions), this status note written, and a fresh-session read test passed (see below).
- Re-score of the remediated package: 20/20 (`baseline-score-v2.md`).

## How a fresh reader picks this up

1. Read `brief.md` for what was asked and why.
2. Read `baseline-report.md` for the answer.
3. Read `contradiction-check.md` for how the answer was cross-checked.
4. Read `baseline-score-v2.md` for the quality bar this sets.

## What happens next

Phase B of the pilot builds the ICM stage folder structure in the parent folder (`~/Projects/icm-pilot-research/`). In Phase C, a comparable research task runs through that structure, and its output is scored on the same checklist against this package's 20/20. The pilot passes only if the folder structure, without ABE hand-carrying the filing, produces a package as complete as this remediated one.

## Fresh-session read test

On 2026-12-13, a fresh Pi session (FreeLLMAPI auto, no prior context) was opened in this folder and asked to state what the folder is, what state the work is in, and what happens next, from the files alone. Result recorded in `baseline-score-v2.md`.
