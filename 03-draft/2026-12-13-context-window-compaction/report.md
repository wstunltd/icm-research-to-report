# Context windows and automatic compaction

Official documentation reviewed December 14, 2026. The limits below are in tokens. Each section distinguishes model capacity, the tool's effective context, and the trigger for summarization where the vendor documents those separately.

## Claude Code

- **Window.** Anthropic lists 1 million for models such as Claude Sonnet 5 and Opus 4.7, and 200,000 for models outside its 1M list. In Claude Code, Sonnet 4.6 and Opus 4.6 can use extended 1M context, with availability depending on plan or provider. With auto-compaction enabled, sessions without extended context compact at the 200K boundary. [Anthropic context windows][claude-limits] · [Claude Code model configuration][claude-model]
- **Automatic behavior.** As the session approaches the auto-compact window, Claude Code summarizes the conversation. The summary carries forward user requests and key code snippets, but can lose detailed early instructions. Claude Code reloads the project-root CLAUDE.md and unscoped rules after compaction. If a large file or tool result immediately fills the window after several attempts, Claude Code stops retrying and reports an error. For models on the documented 400K auto setting, compaction runs at about 367K even though the model supports 1M. [How Claude Code works][claude-work] · [Claude Code context window][claude-context] · [Claude Code model configuration][claude-model]
- **Controls.** Use `/compact` with optional focus instructions, or adjust the auto-compact window with `/autocompact`, `autoCompactWindow`, `--autocompact`, or `CLAUDE_CODE_AUTO_COMPACT_WINDOW`. [Claude Code context window][claude-context] · [Claude Code model configuration][claude-model]

## OpenAI Codex

- **Window.** OpenAI's Codex model catalog lists a default of 272,000 for GPT-6.3 Astra and 500,000 for GPT-6.2 Sol. The catalog documents up to 872,000 for either through `model_context_window` in `config.toml`. [Codex models][codex-models] · [Codex configuration][codex-config]
- **Automatic behavior.** Codex compacts conversation history at a token threshold. With no override it uses the model default. The threshold can count the full active context (`total`, the default) or only growth after the carried compaction prefix (`body_after_prefix`). The provider configuration distinguishes local compaction from a remote protocol that sends compaction triggers through Responses. [Codex configuration][codex-config]
- **Controls.** Set `model_auto_compact_token_limit` to change the threshold. Use `/compact` in the CLI to replace earlier turns with a concise summary and free room for future context. [Codex configuration][codex-config] · [Codex CLI commands][codex-commands]

## Gemini CLI

- **Window.** The CLI's Auto (Gemini 3) option can select Gemini 3 Flash Preview. For that model, Google lists 1,048,576 input tokens and a separate 65,536-token output limit in the Gemini API. [Gemini CLI model selection][gemini-selection] · [Gemini 3 Flash Preview][gemini-flash]
- **Automatic behavior.** Gemini CLI compresses conversation history before sending it to the model. The configurable fraction of context usage that triggers compression is `model.compressionThreshold`, with a documented default of `0.5` (50%). [Gemini CLI core][gemini-core] · [Gemini CLI configuration][gemini-config]
- **Controls.** Changing `model.compressionThreshold` requires a restart. The manual `/compress` command replaces chat context with a high-level summary to reduce token usage in future turns. [Gemini CLI configuration][gemini-config] · [Gemini CLI commands][gemini-commands]

## OpenCode

- **Window.** OpenCode V2 derives its compaction window from the selected model's input limit capped at its context limit. With only one limit defined it uses that limit. Model configuration can override those values. The official example sets a 1,050,000-token context limit and a 1,000,000-token input limit for GPT-6.1 Sol, yielding a 1,000,000-token compaction window before the buffer. [OpenCode models][opencode-models] · [OpenCode compaction][opencode-compaction]
- **Automatic behavior.** V2 turns automatic compaction on by default and reserves a 15% buffer with a minimum of 16,000 tokens. Its summary mode summarizes the conversation and keeps roughly 15,000 tokens of recent history beside the summary by default. With automatic compaction enabled, a request rejected as too long is compacted and retried once, with a second rejection returned as an error. With neither model limit defined, there is no proactive trigger and the one-time overflow recovery still applies. Where supported, provider-native compaction replaces older history with an encrypted item and keeps recent messages and attachments within the retention budget. The guide identifies the earlier V1 behavior as tail-turn retention and pruning. [OpenCode compaction][opencode-compaction]
- **Controls.** Configure `compaction.auto`, `compaction.background`, `compaction.keep.tokens`, and `compaction.buffer`. For manual compaction, issue a POST to `/api/session/{sessionID}/compact` through OpenCode's API. [OpenCode compaction][opencode-compaction]

## Unverified in the saved primary sources

- **Claude Code:** A single exact trigger across versions, plans, models and cloud environments. [Claude Code model configuration][claude-model]
- **Codex:** Numeric default auto-compaction thresholds for each model and the exact history retained by each automatic mode. [Codex configuration][codex-config]
- **Gemini CLI:** A CLI-wide maximum, exactly which turns automatic compression keeps outside the summary, and recovery after a model rejects an oversized request. [Gemini CLI configuration][gemini-config] · [Gemini CLI commands][gemini-commands]
- **OpenCode:** The installed version and provider/model configuration on this computer. The documented settings above apply to V2. [OpenCode compaction][opencode-compaction]

[claude-context]: ../../02-research/2026-12-13-context-window-compaction/claude-context.txt
[claude-model]: ../../02-research/2026-12-13-context-window-compaction/claude-model.txt
[claude-limits]: ../../02-research/2026-12-13-context-window-compaction/claude-limits.txt
[claude-work]: ../../02-research/2026-12-13-context-window-compaction/claude-work.txt
[codex-models]: ../../02-research/2026-12-13-context-window-compaction/codex-models.txt
[codex-config]: ../../02-research/2026-12-13-context-window-compaction/codex-config.txt
[codex-commands]: ../../02-research/2026-12-13-context-window-compaction/codex-commands.txt
[gemini-config]: ../../02-research/2026-12-13-context-window-compaction/gemini-configuration.txt
[gemini-commands]: ../../02-research/2026-12-13-context-window-compaction/gemini-reference.txt
[gemini-flash]: ../../02-research/2026-12-13-context-window-compaction/gemini-flash.txt
[opencode-models]: ../../02-research/2026-12-13-context-window-compaction/opencode-models.txt
[opencode-compaction]: ../../02-research/2026-12-13-context-window-compaction/opencode-compaction.txt
[gemini-core]: ../../02-research/2026-12-13-context-window-compaction/gemini-core.txt
[gemini-selection]: ../../02-research/2026-12-13-context-window-compaction/gemini-selection.txt
