# Check stage checklist (template)

Copy this file to `04-check/<task>/checklist.md` and complete it there.
Every box must be checked, or the failure written next to it and the
package sent back to the owning stage.

## Package completeness (mechanical)

- [ ] Brief exists at `01-intake/<task>/brief.md`
- [ ] Sources saved as files in `02-research/<task>/`
- [ ] `02-research/<task>/sources.md` indexes every source file
- [ ] Draft exists at `03-draft/<task>/report.md`
- [ ] `check-package.sh <task>` exits 0

## Quality score (0 absent or wrong, 1 present but weak, 2 present and strong)

| # | Item | Score |
|---|---|---:|
| 1 | Every factual claim traces to a source in the folder | |
| 2 | No invented facts, names, numbers, or quotes | |
| 3 | Sources are primary where a primary source exists | |
| 4 | Output follows the required structure or format exactly | |
| 5 | Output is complete: nothing the brief asked for is missing | |
| 6 | Contradictions between sources are flagged, not smoothed over | |
| 7 | Uncertainty is stated where the evidence is thin | |
| 8 | The owner's voice and rules are followed | |
| 9 | The work product is filed in the right stage, named correctly | |
| 10 | A fresh reader could pick this up and continue without asking anyone | |
| | **Total /20** | |

Also record: time taken, files touched, tool cost if reported, human
corrections needed.

## Contradiction check

- [ ] Sources compared against each other, result recorded in
  `04-check/<task>/contradiction-check.md` (conflicts listed, or one
  line stating sources were compared and none conflicted)

## Promotion

- [ ] Score matches or beats the baseline package score (20/20)
- [ ] Chief promotes the package to `05-final/<task>/`
- [ ] Final report filename comes from its own title in lowercase
  kebab-case with `.md`, and the final package contains no bare `report.md`.
- [ ] Chief writes `05-final/<task>/status.md` at promotion and verifies
  its link opens the report by its descriptive filename.
