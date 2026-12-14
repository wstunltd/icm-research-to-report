# Context: 05 Final

## What belongs here
Promoted, checked packages only, per task in `05-final/<task>/`:
the final report, its sources index, and a `status.md` written by the
chief at promotion: what it is, what state it is in, what happens next.

Name the final report from its own title in lowercase kebab-case with
`.md`, for example `context-windows-and-automatic-compaction.md`. The
final package must not contain a bare `report.md`. Keep the working draft
at `03-draft/<task>/report.md` for the package check.

## What comes in
A package that passed `04-check/` in full. Nothing else. Promotion is
done by the chief personally, never by the drafter, never by a terminal
agent.

## What must go out
The finished report, ready for Juan. If the report is ever sent, posted,
or published, that happens outside this folder, through the OpenMausBot
approval flow, with Juan's approval of the exact words.

## The check that ends this stage
The package in `05-final/<task>/` is complete on its own: a fresh
reader can open the folder and understand the question, the answer, the
sources, the score, and the state, without asking anyone.

Verify that `status.md` links to the report by its descriptive filename
and that the link resolves in the final folder.

## What not to do here
- No edits after promotion. A correction means a new check cycle, and
  the change is noted in `status.md`.
- No drafts, no partial packages, no "almost final" work.

last_verified: 2026-12-14
