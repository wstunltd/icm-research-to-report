# Check stage checklist (template)

Copy this file to `04-check/<task>/checklist.md` and complete it there.
Every box must be checked, or the failure written next to it and the
package sent back to the owning stage.

## Package completeness (mechanical)

- [x] Brief exists at `01-intake/<task>/brief.md`
- [x] Sources saved as files in `02-research/<task>/`
- [x] `02-research/<task>/sources.md` indexes every source file
- [x] Draft exists at `03-draft/<task>/report.md`
- [x] `check-package.sh <task>` exits 0

## Quality score (0 absent or wrong, 1 present but weak, 2 present and strong)

| # | Item | Score |
|---|---|---:|
| 1 | Every factual claim traces to a source in the folder | 2 |
| 2 | No invented facts, names, numbers, or quotes | 2 |
| 3 | Sources are primary where a primary source exists | 2 |
| 4 | Output follows the required structure or format exactly | 2 |
| 5 | Output is complete: nothing the brief asked for is missing | 2 |
| 6 | Contradictions between sources are flagged, not smoothed over | 2 |
| 7 | Uncertainty is stated where the evidence is thin | 2 |
| 8 | The owner's voice and rules are followed | 2 |
| 9 | The work product is filed in the right stage, named correctly | 2 |
| 10 | A fresh reader could pick this up and continue without asking anyone | 2 |
| | **Total /20** | **20** |

Elapsed time approximately 4 minutes through checking. Files touched include the intake brief, 14 source snapshots and their index, the draft, this checklist, the contradiction record, and the mechanical check log. Raw downloads remain in the local inbox outside the commit. Tool cost was not reported. No human corrections were required.

The independent reviewer initially scored the report 17/20, returned it for corrections, and verified the revised package at 20/20.

The mechanical check exited 0 and printed `PACKAGE COMPLETE: 2026-12-13-context-window-compaction`. See [check-package.txt](check-package.txt).

## Contradiction check

- [x] Sources compared against each other, result recorded in
  `04-check/<task>/contradiction-check.md` (conflicts listed, or one
  line stating sources were compared and none conflicted)

## Promotion

- [x] Score matches or beats the baseline package score (20/20)
- [x] Chief promotes the package to `05-final/<task>/`
- [x] Chief writes `05-final/<task>/status.md` at promotion
