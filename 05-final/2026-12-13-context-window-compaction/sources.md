# Source index

All entries are first-party pages saved December 14, 2026. Raw responses landed in the untrusted inbox. The files here preserve readable page text, with HTML scripts, styles and templates omitted and crawler front matter removed from Markdown. Community notes and redirect placeholders were excluded.

| Saved file | Official source | Supports |
|---|---|---|
| [claude-context.txt](claude-context.txt) | [Claude Code context window](https://code.claude.com/docs/en/context-window) | Automatic and manual behavior, what survives compaction |
| [claude-model.txt](claude-model.txt) | [Claude Code model configuration](https://code.claude.com/docs/en/model-config#context-window-and-auto-compaction) | 200K and 1M availability, default thresholds, configurable windows |
| [claude-limits.txt](claude-limits.txt) | [Anthropic model context windows](https://platform.claude.com/docs/en/build-with-claude/context-windows#context-window-sizes-by-model) | Model capacities and what counts against them |
| [claude-work.txt](claude-work.txt) | [How Claude Code works](https://code.claude.com/docs/en/how-claude-code-works#when-context-fills-up) | Conversation summaries, manual focus, handling repeated refills |
| [codex-models.txt](codex-models.txt) | [Codex models](https://developers.openai.com/codex/models) | Product defaults and configurable ceilings |
| [codex-config.txt](codex-config.txt) | [Codex configuration reference](https://developers.openai.com/codex/config-reference) | Context size, automatic threshold, and provider protocol |
| [codex-commands.txt](codex-commands.txt) | [Codex CLI slash commands](https://developers.openai.com/codex/cli/slash-commands) | Manual summarization using /compact |
| [gemini-configuration.txt](gemini-configuration.txt) | [Gemini CLI configuration](https://geminicli.com/docs/reference/configuration) | Automatic compression threshold, default and restart requirement |
| [gemini-reference.txt](gemini-reference.txt) | [Gemini CLI commands](https://geminicli.com/docs/reference/commands#compress) | Manual chat-context compression |
| [gemini-flash.txt](gemini-flash.txt) | [Google Gemini 3 Flash Preview model](https://ai.google.dev/gemini-api/docs/models/gemini-3-flash-preview) | Separate API input and output limits |
| [opencode-compaction.txt](opencode-compaction.txt) | [OpenCode compaction](https://opencode.ai/docs/compaction/) | V2 algorithm and settings, manual API, overflow recovery, V1 distinction |
| [opencode-models.txt](opencode-models.txt) | [OpenCode models](https://opencode.ai/docs/models/) | Model catalog and configurable input and context limits |
| [gemini-core.txt](gemini-core.txt) | [Gemini CLI core](https://geminicli.com/docs/core/) | Automatic compression before sending history to the model |
| [gemini-selection.txt](gemini-selection.txt) | [Gemini CLI model selection](https://geminicli.com/docs/cli/model/) | Gemini 3 Flash Preview as a model used by Auto (Gemini 3) |

## Unverified

- Claude Code's precise trigger across all plans, models, versions and cloud environments varies. The report states the documented examples and exceptions.
- Codex's numeric default automatic threshold for each model and the exact contents retained by each automatic compaction path were not established by the saved docs.
- Gemini CLI's exact automatic summary boundaries, overflow recovery after rejected requests, and a universal CLI-wide maximum were not established by the saved docs. The model page supplies an API limit for one named model.
- OpenCode has model-specific limits. The saved V2 behavior does not establish the installed version or effective configuration on this computer.
