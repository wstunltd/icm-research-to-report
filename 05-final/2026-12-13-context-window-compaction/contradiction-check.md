# Contradiction check

Compared the saved first-party sources for the four tools. No unresolved direct contradictions were found. The following apparent differences concern scope or version and are labeled in the report.

- **Claude Code.** The Anthropic API window list includes 1M for Sonnet 4.6 and Opus 4.6. Claude Code's model configuration distinguishes extended-context availability, the 200K boundary without it, and the 400K auto setting on eligible native 1M models. The example at approximately 367K is the trigger on that auto setting.
- **Codex.** The product catalog calls 272,000 and 500,000 defaults for named models and gives 872,000 as a configurable ceiling for those same models. The config reference documents a separate automatic threshold with model defaults. These figures have different meanings.
- **Gemini CLI.** The Gemini 3 Flash Preview model page has separate input and output limits. The CLI configuration page describes the automatic threshold as a fraction of context usage, while the core guide confirms that automatic compression happens before sending history and the command reference describes the manual summary. The sources do not resolve whether automatic compression preserves particular turns or how the CLI recovers from a rejected request.
- **OpenCode.** The model catalog and compaction guide agree that V2 derives the applicable window from the model's input/context limits. The compaction guide distinguishes V2 summaries and retained recent context from V1 pruning. Native mode and summary mode have different representations.

The Gemini CLI section went back to research and draft during checking to tie the numeric example to the CLI model picker and verify automatic compression against the core guide.

Independent review flagged the missing numeric OpenCode example and incomplete native-mode and overflow details. The draft was returned for those corrections and for wording refinements to the Claude Code boundary and Codex threshold scope.
