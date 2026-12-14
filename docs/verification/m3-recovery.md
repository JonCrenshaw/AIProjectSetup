# M3 PR 6: recovery reader checks

Checked 2026-12-02 on Claude Code 2.1.330 (desktop app, Windows). Decisions: [ADR 0023](../decisions/0023-recovery-reader.md).

## From the docs

| Question | Answer | Source |
|---|---|---|
| Agent file frontmatter | Only `name` and `description` are required; `name` can't contain `:`. `tools` is a comma-separated string or a YAML list; left out, the agent gets every tool. `model`: `sonnet`, `opus`, `haiku`, `fable`, a full model ID, or `inherit`. Unknown fields are ignored without an error. | [sub-agents](https://code.claude.com/docs/en/sub-agents) |
| Fields plugin agents ignore | `hooks`, `mcpServers`, `permissionMode` (and `initialPrompt`). | sub-agents |
| Manifest `agents` field | A path or an array of paths to `.md` files, each starting with `./`. Folders aren't accepted. It replaces the default `agents/` scan. | [manifest reference](https://code.claude.com/docs/en/plugins/manifest-reference.md) (was plugins-reference, which now redirects there; re-read 2026-12-14) |
| Agent name | `<plugin>:<agent>`, so `aips:recovery-reader`. Claude picks agents from their `description`. | plugins-reference, sub-agents |
| `${CLAUDE_PLUGIN_ROOT}` | Substituted in agent Markdown, but not in the environment of shell commands. The reader doesn't need it. | plugins-reference |
| Reading outside the project | No documented restriction found for reading files outside the working folder; subagents run under the user's permission rules. Not tested in a fresh install (PR 9). | sub-agents (partly from a summary) |

## Seen in this repo's transcripts (not documented; may change)

- **Where:** `~/.claude/projects/<project>/<session-id>.jsonl`, plus a `<session-id>/` folder holding subagent transcripts.
- **Size:** 1–2.3 MB per working session, with some single lines over 100 KB (attachments, API request blobs). The Grep tool reports "Omitted long matching line" for them, even with `-o`. The Read tool returns a long line whole. So the reader uses shell `grep -n … | cut -d: -f1` for line numbers and Read for single lines.
- **Record keys** (one JSON object per line; `message` comes before `type` on assistant records):
  - user text: `"role":"user","content":"…"` (a string; tool-injected reminders and hook output start with `<`)
  - assistant text: `"role":"assistant","content":[{"type":"text","text":"…"`
  - tool calls: `"name":"Write","input":{"file_path":"…"`, `"name":"Bash","input":{"command":"…"`
  - every message record has `"timestamp":"<ISO>"`, `"cwd"`, `"gitBranch"`, `"sessionId"`.
  - many other record types (`attachment`, `api-request-blob`, `file-history-delta`, `last-prompt`, `custom-title`…) aren't needed.
- **The breadcrumb can name the wrong session.** On 2026-12-02 `.setup/local/breadcrumb.json` (written 18:50Z) named session `341b6b50…`, an M1 session last active 2026-11-29, closed late. The M3.5 PR 6 session (`c4816bf6…`, active until 19:56Z) was still open and had written none. `SessionEnd` fires when a session closes, not when work stops.

- `api-request-blob` records repeat message text with no `timestamp`, so text patterns match them too; the reader keeps only lines with a timestamp.

## Trial run (2026-12-02)

The plugin agent loads only in a new session, so a general-purpose subagent (`sonnet`) followed the agent file's body. Input: the M3.5 PR 6 session (`c4816bf6…`) treated as a missed wrap, with **since** = `now.md`'s commit before it (`f0eda41`) and "already filed" checked against `f0eda41`, then scored against what that session actually filed in `4619f4a`.

| Check | Result |
|---|---|
| Picked the right transcripts | ✅ The working session plus the tail of the one before; skipped the breadcrumb's stale M1 session and the current one. |
| State changes and next step | ✅ M3.5 PR 6 merged as #30, M3.5 closed, next step M3 PR 6: matches `now.md` in `4619f4a`. The files it listed match the commit's file list. |
| Decisions | ✅ The six `new-project` / `P-docs` / `P-milestones` fixes, with the maintainer's "Apply all six". It flagged "rows by pattern" as a possible ADR 0022 amendment (the session filed none; a fair question). |
| Lessons | Partial. A full C: drive, rightly called borderline; and the seeded-miss test method, rightly called a technique, not a lesson. |
| False positive | ❌ "About 5 feedback entries should have been written to `.setup/feedback.md`." The approvals it saw were for the throwaway test projects' logs, deleted afterwards. It did mark this as unchecked. |
| Cost | 9 tool calls, ~45 transcript lines read, ~100 k subagent tokens, 77 s. |

Fixes made to the agent from the run: patterns moved out of a table (the `\|` escape was read literally); a tested command to pair line numbers with timestamps; `sed -n` to read only a line's text; injected messages (subagent hand-backs, other sessions' notes) named as not the user's words; work in other folders is not this project's (the false positive); a **Wrapped?** and **Last step** line in the report; "unverified" when only an approval was seen.

Not yet seen: the agent loaded as `aips:recovery-reader` and run from `start` on a genuine missed wrap (PR 9).
