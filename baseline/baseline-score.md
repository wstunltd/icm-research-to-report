# Baseline score: ICM pilot, research to report (the current way)

Task: documented instruction-file size limits and loading rules for Claude Code, OpenAI Codex, Gemini CLI, and OpenCode, from official vendor documentation.
Run by: JTB-MausBot (COS), Codex gpt-6.2-sol, OpenMausBot task 527a1fa4-3903-44b6-94a3-fba0d9be91e0, 2026-12-13.
Scored by: ABE, using the 20-point quality checklist in the ICM teaching guide (Part 4), the same checklist the pilot run will be scored with.

## Run metrics

- Time taken: about 59 seconds (one turn)
- Tools used: web_search x8, shell x1
- Tokens: input 468,113 (402,048 cached), output 2,045; cost not reported (Codex via ChatGPT login)
- Files touched: 0. The report was delivered in the task thread only; no file was created anywhere.
- Human corrections needed: 0

## Checklist scores (0 absent or wrong, 1 present but weak, 2 present and strong)

| # | Item | Score | Note |
|---|---|---:|---|
| 1 | Every factual claim traces to a source | 2 | A primary-source link rides on every claim group |
| 2 | No invented facts, names, numbers, or quotes | 2 | Spot-check by ABE confirmed the most specific numbers: Claude Code 4 MiB skip, 200-line target, 40,000-character on-demand cap since v2.1.309, 200,000 / 150,000 at 1M; Codex 32 KiB total budget |
| 3 | Sources are primary where a primary source exists | 2 | Vendor documentation throughout, plus OpenAI's own loader source for the truncation behavior |
| 4 | Output follows the required structure exactly | 2 | One section per tool with files, discovery, size, subfolder behavior, plus the unverified section, as briefed |
| 5 | Output is complete | 2 | All four tools and all requested elements covered |
| 6 | Contradictions between sources are flagged | 1 | No contradictions surfaced between sources, and none were discussed; neutral |
| 7 | Uncertainty is stated where evidence is thin | 2 | Dedicated unverified section: Gemini CLI and OpenCode caps, AGENTS.md size parity in Claude Code, the unquantified combined warning threshold |
| 8 | Owner's voice and rules followed | 2 | Tight, factual, nothing sent externally |
| 9 | Work product filed in the right place, named correctly | 0 | No file created; the report lives only inside the OpenMausBot task thread |
| 10 | A fresh reader could pick this up and continue | 1 | The report is self-contained with links, but only findable inside the task thread; no filed copy, no handoff note |
| | **Total** | **16 / 20** | |

## Baseline verdict

Quality of content is strong (16 of 18 on the content items). The current way loses its points on filing and handoff: the work product is not a file, not named, not placed anywhere a fresh session or another actor would find it. That is exactly the gap the ICM pilot folder is meant to close, and it is what the pilot run must beat: same content quality, plus filed, named, and continuable.
