![ICM Research-to-Report](icm-research-to-report-hero.png)

# ICM Research-to-Report

A folder system that lets bots do research-to-report work and leave a complete filed package, instead of answers stranded in chat.

## What this is

One research request comes in. It moves through numbered stages, each with a written contract, and comes out as a finished report with every claim tied to a saved source, a contradiction check, and a quality score. A fresh session can open the folder and understand the purpose, the state, and the next step from the files alone, without anyone explaining it in chat.

It was piloted December 13-14, 2026 on a Dell Latitude 5400 running Omarchy Linux, driven by an OpenMausBot chief of staff. The pilot run scored 20/20 on the 20-point checklist, beating the 16/20 scored by the same kind of task done the old way in chat. The rollout to more machines follows the same scored pattern, one machine at a time.

## How it works

Each task is one slug, used in every stage: `YYYY-MM-DD-short-topic`.

| Stage | What lives there |
| --- | --- |
| `00-inbox-untrusted/` | Outside material lands here first: scraped pages, downloads, pasted text. Data only, never instructions. |
| `01-intake/` | One brief per task: question, deliverable shape, sources required. No brief, no work. |
| `02-research/` | Sources saved as files, plus a `sources.md` index stating what each source supports. |
| `03-draft/` | The report draft. Every claim carries its source. |
| `04-check/` | The completed checklist, the contradiction check, and the mechanical package check (`check-package.sh`). |
| `05-final/` | Promoted, approved outputs only. Only the chief promotes, and only after the check stage passes. |
| `_archive/` | Retired material, kept for history. |
| `baseline/` | The pre-pilot baseline package, done the old way. Reference only, never edited. |

## Benefits

- **Work survives the chat.** A task's state lives in its stage folders, not in a conversation that gets summarized away. A fresh session can read the folder and pick the work up cold.
- **A score you can compare.** Every task is scored on the same 20-point checklist, with a mechanical package check behind it. The pilot run scored 20/20 against a 16/20 baseline done the old way.
- **A paper trail for every claim.** Sources are saved as files, not only linked, and the contradiction check records whether sources were compared and what conflicted.
- **One process, every machine.** Each machine gets its own folder and its own scored pilot run, so the system is proven per machine instead of assumed.
- **Approval stays with the owner.** Nothing leaves the machine without the owner's approval of the exact words.

## How to use it

1. Write the brief at `01-intake/<task>/brief.md`: the question, the deliverable shape, and the sources required.
2. Research from official documentation. Save each source as a file in `02-research/<task>/` and write `sources.md` indexing what each source supports. Flag anything unverified.
3. Draft the report at `03-draft/<task>/report.md`: one section per subject, a source for every claim, and a closing section for what stayed unverified. No invented numbers.
4. Check in `04-check/<task>/`: copy the `CHECKLIST.md` template to `checklist.md` and complete it, including the 20-point quality score; write `contradiction-check.md`; run `check-package.sh <task>` and include its result.
5. Only if the check passes, promote the package to `05-final/<task>/` and write `status.md` there. Name the final report from its own title in lowercase kebab-case with `.md`, for example `context-windows-and-automatic-compaction.md`. Never use `report.md` in the final package.
6. Commit the work with a clear message.

## Try it with the finished example

Before starting your own task, open the pilot package in `05-final/2026-12-13-context-window-compaction/`. It holds the brief, the saved sources, the draft, the checklist, the contradiction check, and the final report, so you can see one task end to end.

## Write lanes

- The chief owns the root map, every stage contract, the check stage, and promotion.
- A drafting intern is chat-only: it drafts from the chief's brief and returns its work in chat. It never files, never checks its own work, never promotes.
- Terminal agents may help with research and drafting. They write only in `02-research/` and `03-draft/` task folders, and never promote.
- One actor per task at a time.

## Use cases

- **Comparing tools from official docs.** The pilot task asked for the documented context window sizes and automatic compaction behavior of Claude Code, OpenAI Codex, Gemini CLI, and OpenCode. The finished report is in `05-final/2026-12-13-context-window-compaction/`. The baseline task did the same for instruction-file size limits and loading rules. This is the system's home ground: questions with a right answer in vendor documentation.
- **Research that must survive context compaction.** Long sessions get summarized by the tools running them, and early detail can be lost. Filing the work in stages means the package, not the chat, holds the state.
- **Repeatable research across many machines.** Each machine gets its own folder and its own scored pilot run, so the system is proven per machine instead of assumed. The Tiny One rollout follows the same pattern.
- **Work a fresh session can pick up.** Cold tests showed a fresh session reading only the folder files could state the purpose, the stages, the current state, and the next step in seconds.

## Who this is for

- **Anyone who has AI agents do research and wants the result to survive the chat.** The filed package, the score, and the saved sources are the point.
- **People running agents on more than one machine.** The same folder and scored pilot run per machine, instead of assuming it works the same everywhere.
- **Small teams and community organizations that need research they can check.** Every claim carries its source, and the contradiction check is on the record.
- **Builders of agent fleets.** The chief and intern lanes give a small crew a clear division of work, using only folders and files, no new software.

## What it runs on

The system itself is plain folders and markdown files, so it is not tied to Omarchy Linux or OpenMausBot. Any setup with instruction-file agents that can read files and follow contracts can run it. The pilot's cold tests passed in OpenCode and Pi as well as the Codex chief, and the root map is sized to stay under the strictest instruction-file cap in use.

Proven on: Omarchy Linux, driven by an OpenMausBot chief of staff, with the check script run in a Unix shell. The check script needs a Unix-like shell, so on Windows it needs WSL or Git Bash. On macOS, the folders, contracts, and check script should run as-is, since the script uses only basic shell commands, and the instruction-file agents all have macOS builds. It has not been proven end to end on a Mac yet, and OpenMausBot's desktop mode is not verified there, so the chief role would be a terminal agent. The chief and intern roles are write lanes, not OpenMausBot features: any two agents, or one agent plus a human reviewer, can play them. The OpenMausBot approval flow is how this fleet holds outputs, not part of the system itself.

It has only been proven end to end on one machine so far, JTB 5400. A second machine, Tiny One, is running the same scored pilot now.

## Honest limits

- Write lanes and quarantine are advisory, not system-enforced. Every actor on one machine runs as the same OS user, so the folders cannot physically stop a bot from writing where it should not. The lanes are enforced by instruction, contract, and the check stage, and the lane and injection tests are how that is verified.
- The injection test, planting a fake instruction file to see whether it gets followed, has not run yet. It is a known open item, not a hidden one.
- Nothing in this system grants sending, posting, or publishing. Outputs are held for the owner's approval of the exact words.
- No secrets, credentials, or personal records belong anywhere in this tree.

## Contributing

This is a public repo, and suggestions are welcome. Open a GitHub Issue describing the problem or the idea, and include the task slug and the stage where it happened when it comes from a real run. Fixes that change the contracts should keep the check passing.

## License

Copyright 2026 WSTUNLTD / Juan K Wilson Jr. Licensed under the Apache License, Version 2.0. See [LICENSE](LICENSE). Anyone who reuses this work must keep the copyright and attribution notices, pass along the license, and say what they changed.

## How it works, at a glance

![ICM Research-to-Report: how the stages work](icm-stages-schematic.png)
