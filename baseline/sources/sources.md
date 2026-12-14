# Sources index: ICM pilot baseline

Snapshots saved 2026-12-13 from the live vendor documentation pages, into this folder, so every claim in `baseline-report.md` traces to a file here, not only to a link.

| File | Source | What it supports in the report |
|---|---|---|
| `anthropic-memory.html` | Anthropic, Claude Code memory docs, https://code.claude.com/docs/en/memory | CLAUDE.md discovery and loading order; descendant files loading on file access; AGENTS.md fallback behavior; the size rules: 4 MiB skip, 200-line recommendation, 40,000-character on-demand cap, 200,000 / 150,000 at 1M. Snapshot verified to contain "4 MiB", "40,000 characters", and "200 lines". |
| `openai-agents-md.html` | OpenAI, Codex AGENTS.md guide, https://learn.chatgpt.com/docs/agent-configuration/agents-md | Codex discovery walk (CODEX_HOME, project root to working directory, one file per directory, override first); the `project_doc_max_bytes` budget. Snapshot verified to contain "32 KiB" and "project_doc_max_bytes". |
| `google-gemini-md.html` | Google, Gemini CLI project context guide, https://geminicli.com/docs/cli/gemini-md/ | GEMINI.md as the default context file name, `context.fileName`, global and workspace discovery, on-demand loading of nested files. Snapshot verified to contain "GEMINI.md" throughout. |
| `opencode-instructions.html` | OpenCode, instructions guide, https://opencode.ai/docs/instructions/ | OpenCode loading of AGENTS.md (global config first, then upward search), CLAUDE.md as per-directory fallback, nested files loading on file access, the `instructions` setting. Snapshot verified to contain "AGENTS.md" and "CLAUDE.md" throughout. |

Not snapshotted: OpenAI's Codex loader source (github.com/openai/codex, agents_md.rs), cited in the report for the truncation behavior; the guide snapshot above carries the same 32 KiB budget figure, and ABE's Dec 12, 2026 verification research corroborated it independently.
