# Host adapter contract

Every AI tool supported by this plugin gets an adapter folder under `hosts/<tool>/`. The adapter documents how it provides each capability below, or what it does when the tool can't.

Shared skills refer to these capabilities by name. Adding a tool means filling in this table for it; it never means editing the skills.

| Capability | What it means |
|---|---|
| Install / manifest | How the plugin is packaged and installed for this tool |
| Instructions file name | The file the tool reads for project instructions (`CLAUDE.md`, `AGENTS.md`, `GEMINI.md`, …), and any audit the tool offers for it (stale rules, missing files, contradictions) |
| Local-only files | Per-user files the tool writes inside the project that must not be committed (they go in `.gitignore`) |
| Run a skill | How a skill is invoked, by the user or by the model |
| Fresh-context subagent | How to run a reviewer that shares none of the current session's context, and what of that context the host passes on anyway |
| Session-start event | Something that runs automatically when a session starts |
| Session-end event | Something that runs automatically when a session ends |
| Pre-compaction event | Something that runs before the conversation is summarized |
| Post-compaction event | Something that runs after summarization, to reload state |
| Context usage visible | Whether the user or agent can see how full the context window is |
| Transcript access | Whether earlier session transcripts can be read, for how long, and whether the adapter provides a reader that summarizes them in a fresh context |
| Pre-command guard | Whether a command (e.g. a merge) can be checked and blocked before it runs |
| Wait for PR checks | How the agent waits up to 30 minutes for a pull request's checks after the wrap's yes, how it reads whether the repository requires checks and allows auto-merge, and how it turns auto-merge on and off (ADR 0047) |
| Permission model | How allowed and approval-required commands are configured |
| Unattended loop | How a driver starts a fresh non-interactive session with a prompt, a settings file and caps; reads whether it failed and what it cost; and waits out a usage limit (ADR 0049) |
| Persistent memory | Any built-in memory, and what belongs there vs in project docs |

The Claude adapter's answers are in [`claude/notes.md`](claude/notes.md). Fallbacks for tools without a capability are in [`docs/plan.md`](../docs/plan.md) §7 and in each pattern file's "With host capabilities" section.
