# Context: 04 Check

## What belongs here
Per task, in `04-check/<task>/`:
- `checklist.md`: the stage checklist (template: `04-check/CHECKLIST.md`)
  completed for this task, including the 20-point quality score.
- `contradiction-check.md`: the recorded source comparison.
- The output of the mechanical package check.

Stage-level files that live here permanently: `CHECKLIST.md` (the
template) and `check-package.sh` (the mechanical check).

## What comes in
A complete draft from `03-draft/<task>/` and its source set from
`02-research/<task>/`.

## What must go out
Either a passing package (checklist complete, contradiction check
recorded, package check passing, score recorded) ready for the chief to
promote, or a failed package sent back to the stage that owns the
failure, with the failure written in the checklist.

## The check that ends this stage
All three, no exceptions:
1. `CHECKLIST.md` items all checked for this task.
2. The contradiction check is performed and recorded: conflicts found
   and flagged in the draft, or one explicit line stating sources were
   compared and none conflicted.
3. `check-package.sh <task>` exits 0.

Before approving promotion, verify that the working draft is
`03-draft/<task>/report.md`, as required by `check-package.sh`. At
promotion, verify that the final report uses its own title in lowercase
kebab-case with `.md`, that the final package has no bare `report.md`,
and that `status.md` links to the descriptive filename.

## What not to do here
- The actor who drafted a task does not check it alone; the chief
  checks, or a second actor does.
- No fixing the draft silently during check. Failures go back a stage
  and are fixed there, so the trail stays honest.

last_verified: 2026-12-14
