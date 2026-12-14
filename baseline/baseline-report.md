# Instruction-file limits and loading rules

Baseline checked against official documentation on December 13, 2026. The Codex truncation rule was also checked against OpenAI's source code.

## Claude Code

- **Files and discovery.** At launch, Claude Code loads `~/.claude/CLAUDE.md`, any managed `CLAUDE.md`, and project instructions from the working directory and its ancestors, skipping the filesystem root. Project names are `CLAUDE.md`, `.claude/CLAUDE.md`, and `CLAUDE.local.md`. It loads descendant `CLAUDE.md` and `CLAUDE.local.md` automatically when Claude reads, writes, or edits a file in that subdirectory. [Anthropic loading guide](https://code.claude.com/docs/en/memory#how-claudemd-files-load)
- **`AGENTS.md` support.** Since v2.1.277, Claude Code can load `AGENTS.md` and `.claude/AGENTS.md` from the working directory and its ancestors. By default, these are project fallbacks when the startup path has no project Claude instruction file. In fallback mode, a nested `AGENTS.md` loads when the Read tool opens a file there and that directory has no Claude instruction file of its own. Settings can enable both formats. [Anthropic `AGENTS.md` guide](https://code.claude.com/docs/en/memory#agentsmd)
- **Size.** Claude Code skips `CLAUDE.md` files over **4 MiB** and recommends keeping each under **200 lines**. With a 200K context window, startup warnings begin at **40,000 characters per file**. Since v2.1.309, on-demand Claude instruction files truncate at **40,000 characters** with a 200K context window. With a 1M window, the limit is **200,000 characters** on Opus 4.6 and Sonnet 4.6, and **150,000 characters** on later models. [Anthropic size and truncation rules](https://code.claude.com/docs/en/memory#my-claudemd-is-too-large)

## OpenAI Codex

- **Files and discovery.** At startup, Codex checks `$CODEX_HOME` (default `~/.codex`), then walks from the project root to the current working directory. It takes at most one file per directory, preferring `AGENTS.override.md`, then `AGENTS.md`, then configured fallback names at project level. With no project root, the project search checks only the current directory. Nested files load automatically when they lie on the startup path. Discovery stops at the working directory. [OpenAI `AGENTS.md` guide](https://learn.chatgpt.com/docs/agent-configuration/agents-md#how-codex-discovers-guidance)
- **Size.** `project_doc_max_bytes` defaults to **32 KiB total** for project instruction files. The file that crosses the remaining budget is truncated to fit, and later project files are skipped once the budget is exhausted. [OpenAI guide](https://learn.chatgpt.com/docs/agent-configuration/agents-md#how-codex-discovers-guidance), [OpenAI loader source](https://github.com/openai/codex/blob/main/codex-rs/core/src/agents_md.rs)

## Gemini CLI

- **Files and discovery.** The default is `GEMINI.md`. `context.fileName` can specify one or more names. Gemini CLI loads `~/.gemini/GEMINI.md` and searches configured workspace directories and their ancestors. Nested files load automatically on demand when a tool accesses a file or directory. Discovery starts there and walks up to a trusted root. [Google project context guide](https://geminicli.com/docs/cli/gemini-md/)
- **Size.** I found no documented instruction-file size cap or truncation rule. The documented `context.discoveryMaxDirs` default of **200** counts directories searched. [Google configuration reference](https://geminicli.com/docs/get-started/configuration-v1/#context)

## OpenCode

- **Files and discovery.** The current V2 guide says OpenCode loads `~/.config/opencode/AGENTS.md`, then searches upward from the workspace toward home, stopping at the project root for workspaces outside home. `CLAUDE.md` is a per-directory fallback, with `~/.claude/CLAUDE.md` as the global fallback. Reading a file or listing a directory automatically loads nested `AGENTS.md` files between the target and the workspace. The `instructions` setting can add files, globs, and URLs. [OpenCode instructions guide](https://opencode.ai/docs/instructions/), [V2 migration guide](https://opencode.ai/docs/migrate-v1/)
- **Size.** I found no documented instruction-file size cap or truncation rule. [OpenCode instructions guide](https://opencode.ai/docs/instructions/)

## Unverified in primary documentation

I could not verify a size cap or truncation rule for Gemini CLI or OpenCode, or whether Claude Code applies the same size limits to directly loaded `AGENTS.md` files as it does to `CLAUDE.md`. Anthropic also mentions a combined startup warning threshold without specifying its value in the memory guide. [Google context guide](https://geminicli.com/docs/cli/gemini-md/), [OpenCode instructions guide](https://opencode.ai/docs/instructions/), [Anthropic memory guide](https://code.claude.com/docs/en/memory)

---
*Produced by JTB-MausBot (COS), OpenMausBot task 527a1fa4-3903-44b6-94a3-fba0d9be91e0, "OMARCHY | JTB 5400: ICM Baseline Research | 2026-12-13", as the ICM pilot baseline (the current way, no folder structure). Filed by ABE 2026-12-13.*
