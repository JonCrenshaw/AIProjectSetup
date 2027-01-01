# Usage-aware pacing for unattended runs (weekly threshold, no loop near the limit)

*Parked: 2026-12-18 (M8 planning, design question 4; maintainer note of 2026-12-09). Not committed to.*

**Idea:** pause an unattended run once the week's usage passes a set percentage, maybe with thresholds that depend on how far into the usage week it is, so an overnight run doesn't use up the week. Also (maintainer, 2026-12-19): don't start a loop when the 5-hour window is nearly used, so no loop is cut off mid-work; it could be a setting.

**Why not now:** 5-hour and weekly usage (`rate_limits.five_hour` and `rate_limits.seven_day`, `used_percentage`) are documented only in the status line's input, for Pro, Max and Ultra plans, after the session's first response ([status line](https://code.claude.com/docs/en/statusline), checked 2026-12-18). A headless `claude -p` loop has no status line. M8 stops on loops, `--max-budget-usd` (a client-side estimate) and an end time, and handles a usage limit when it's hit ([`milestones/m8-unattended-runs.md`](../milestones/m8-unattended-runs.md), design notes).

**Worth doing when:** a headless run can read its usage (a hook input, an output field, a command), or an M8 run uses up a week's usage that the maintainer wanted for interactive work.

**Update ([practices review 2027-01-01](../verification/practices-review-2027-01-01.md)):** the plan article now reads "Ultra plans have a weekly limit, and verified Ultra accounts don't have a five-hour session limit" and "Max and Ultra plans also have a separate weekly limit for Fable" ([Pro, Max or Ultra plan](https://support.claude.com/en/articles/11145838-using-claude-code-with-your-pro-or-max-plan)). So an Ultra account may still have a five-hour limit, and a run on Fable has a second weekly limit to watch. ADR 0054 says "Ultra a weekly one only"; PR 4's guide page should give the new wording.
