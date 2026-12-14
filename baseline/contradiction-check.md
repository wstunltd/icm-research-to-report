# Contradiction check: ICM pilot baseline

Performed by ABE, 2026-12-13, as the recorded check the baseline run did not include.
Scope: every load-bearing claim in `baseline-report.md`, compared against (a) the four vendor documentation snapshots in `sources/`, and (b) ABE's independent Dec 12, 2026 verification research on the same tools (deep research report, cross-checked again by Scout the same day).

## Result

**No material contradictions found.** The report's numbers appear in the vendor pages themselves, and the two research passes agree with the report and with each other on every shared claim.

## Claim-by-claim comparison

| Claim in the baseline report | Snapshot check | Dec 12 verification check | Verdict |
|---|---|---|---|
| Codex `project_doc_max_bytes` defaults to 32 KiB total; the crossing file truncates, later files are skipped | OpenAI snapshot contains "32 KiB" and "project_doc_max_bytes" | ABE research: same 32 KiB combined stop, from the official Codex guide; Scout: same | Agree |
| Claude Code skips CLAUDE.md over 4 MiB; 200-line recommendation; on-demand files cap at 40,000 characters (200K), 200,000 / 150,000 (1M) | Anthropic snapshot contains "4 MiB", "40,000 characters", "200 lines" | ABE research documented the separate auto-memory cap (first 200 lines / 25 KB of MEMORY.md); independent secondary sources checked against the Anthropic docs on Dec 13 confirm the report's CLAUDE.md figures, including the v2.1.309 start for the on-demand cap | Agree |
| Claude Code loads descendant CLAUDE.md files when a file in that subdirectory is read, written, or edited | Anthropic snapshot is the cited loading guide | ABE research and Scout both found subfolder instruction files are NOT loaded at startup; they load just-in-time on access. The report says exactly that | Agree (see nuance 1) |
| Gemini CLI default context file is GEMINI.md; nested files load on demand when a tool accesses the directory | Google snapshot is the cited guide and uses GEMINI.md throughout | ABE research: same file name and on-demand behavior | Agree (see nuance 1) |
| OpenCode loads AGENTS.md (global config, then upward search), CLAUDE.md as fallback, nested files on access; no documented size cap found | OpenCode snapshot contains AGENTS.md and CLAUDE.md loading rules throughout | Scout's verification found OpenCode auto-loads root instruction files; neither research pass found a documented OpenCode size cap either | Agree |
| No documented size cap found for Gemini CLI | Google snapshot and configuration reference carry directory-search settings, no file size cap | Neither Dec 12 research pass found a Gemini CLI file size cap | Agree |

## Two wording nuances, recorded so they are not mistaken for contradictions

1. **"Loads automatically" vs "loads on demand."** The report says subfolder files load automatically *when a file there is accessed*. The Dec 12 verification says subfolder files are *not* auto-loaded, meaning not at startup. Both describe the same just-in-time behavior from opposite ends. No conflict.
2. **Two different 200-line figures for Claude.** The report's 200 lines is Anthropic's recommendation for CLAUDE.md length. ABE's research cited 200 lines / 25 KB as the hard loading cap for MEMORY.md, the auto-memory index. Different files, different rules. No conflict.

## What this check does not cover

Vendor documentation changes. These snapshots are dated 2026-12-13; a future pilot run must re-snapshot rather than trust these copies.
