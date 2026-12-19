# Usage-aware pacing for unattended runs (weekly threshold, no loop near the limit)

*Parked: 2026-12-18 (M8 planning, design question 4; maintainer note of 2026-12-09). Not committed to.*

**Idea:** pause an unattended run once the week's usage passes a set percentage, maybe with thresholds that depend on how far into the usage week it is, so an overnight run doesn't use up the week. Also (maintainer, 2026-12-19): don't start a loop when the 5-hour window is nearly used, so no loop is cut off mid-work; it could be a setting.

**Why not now:** 5-hour and weekly usage (`rate_limits.five_hour` and `rate_limits.seven_day`, `used_percentage`) are documented only in the status line's input, for Pro, Max and Ultra plans, after the session's first response ([status line](https://code.claude.com/docs/en/statusline), checked 2026-12-18). A headless `claude -p` loop has no status line. M8 stops on loops, `--max-budget-usd` (a client-side estimate) and an end time, and handles a usage limit when it's hit ([`milestones/m8-unattended-runs.md`](../milestones/m8-unattended-runs.md), design notes).

**Worth doing when:** a headless run can read its usage (a hook input, an output field, a command), or an M8 run uses up a week's usage that the maintainer wanted for interactive work.
