# 0054. Unattended runs: the cost notice, the checks that always run, and the disclaimer

- Status: Accepted
- Date: 2026-12-19

## Context
M8's goal says a run must never leave a user with a bill they didn't expect. What decides that, from the provider's pages (read 2026-12-19; the Claude Code pages read whole from their `.md` sources):
- **Plans.** Pro, Max and Ultra include Claude Code; Team and Enterprise have their own article. Limits are "shared across Claude and Claude Code": Pro and Max have a five-hour limit and a weekly one, Ultra a weekly one only ([Pro, Max or Ultra plan](https://support.claude.com/en/articles/11145838-using-claude-code-with-your-pro-or-max-plan)).
- **Usage credits** keep work going past the plan's limit, "billed at standard API rates". They're turned on and off at claude.ai Settings > Usage; a monthly spend limit is optional and can be set to unlimited; auto-reload is optional ([usage credits](https://support.claude.com/en/articles/12429409-manage-usage-credits-for-paid-claude-plans), updated 2026-11-10). With no limit set, `/usage` shows the row as `Unlimited` ([costs](https://code.claude.com/docs/en/costs)). A headless run can't read this setting.
- **Which credential pays** ([authentication](https://code.claude.com/docs/en/authentication), "Authentication precedence"): cloud-provider variables, then `ANTHROPIC_AUTH_TOKEN`, then `ANTHROPIC_API_KEY`, then `apiKeyHelper`, then `CLAUDE_CODE_OAUTH_TOKEN`, then profiles, and the subscription login last. Interactive sessions ask once before using an API key; "In non-interactive mode (`-p`), the key is always used when present." `--bare` never uses the subscription login, and "will become the default for `-p`" ([headless](https://code.claude.com/docs/en/headless)).
- **Figures are estimates.** On Pro, Max and Ultra the estimated cost "isn't your bill" ([costs](https://code.claude.com/docs/en/costs)); `--max-budget-usd` is client-side and spend can pass it.
- **Terms.** Claude Code on these plans is under the Consumer Terms ([legal and compliance](https://code.claude.com/docs/en/legal-and-compliance)). The [Consumer Terms](https://www.anthropic.com/legal/consumer-terms) (effective 2025-10-08) bar access "through automated or non-human means, whether through a bot, script, or otherwise", except through an API key "or where we otherwise explicitly permit it". The legal page says plan limits "assume ordinary, individual usage", and allows "signing in to the unmodified Claude Code binary with their own Claude subscription"; the headless page documents `claude -p` with the subscription login. The [Usage Policy](https://www.anthropic.com/legal/aup) (effective 2026-12-08) says agentic use must comply with it. None of these pages names a script that runs `claude -p` in a loop on the user's own subscription.

## Decision
1. **The notice**, shown in the setup session and again by the driver before the first loop: whose limits the run uses (the sign-in method the check found); what could bill past the plan (usage credits without a spend limit, an API key or token in the environment, a Console sign-in); that the run's dollar figures are estimates, not the bill; and where the terms are, with the two clauses above linked, for the user to judge their own use. A config key turns the notice off for later runs (`unattended.cost_notice: false`; on by default). The checks still run.
2. **Checks that always run**, before the first loop (the driver; the setup session runs them too):
   - signed in (`claude auth status`), with the method the brief chose: subscription or API key;
   - no credential above the brief's choice in the precedence list (cloud-provider variables, `ANTHROPIC_AUTH_TOKEN`, `ANTHROPIC_API_KEY`, `apiKeyHelper`, `CLAUDE_CODE_OAUTH_TOKEN`) unless the brief chose it: the driver stops and names it, and never removes it itself;
   - never `--bare`, and whatever keeps the subscription login once `--bare` becomes the default;
   - **usage credits:** since no run can read them, the brief records the user's answer from the setup session (credits off, or a monthly spend limit of a stated amount, with the date checked); the driver refuses a brief without it. With an API key, the brief needs a budget, and the notice recommends a Console spend limit.
3. **The disclaimer**, in the notice, the brief template and the guide page: "How your account and settings price your usage is between you and your provider. This plugin doesn't control or guarantee what a run costs, and the figures it shows are estimates. Check your plan, usage-credit and spend-limit settings before each run. Provided as is, without warranty (see the plugin's Apache-2.0 licence)."
4. **Keeping current:** the pages above are on the practices refresh's every-run list; a change that touches a run's cost or terms is a finding for the next PR.

## Consequences
- A run on a subscription can't silently switch to API billing, and usage credits are a recorded choice, not a default nobody looked at.
- The plugin states the terms' text and links it; it doesn't say whether a user's run fits them. PR 4's guide page and the Claude Code tutorial carry the same.
- PR 4's driver implements the checks and notice; PR 3's setup step asks the usage-credits question and writes it into the brief.
