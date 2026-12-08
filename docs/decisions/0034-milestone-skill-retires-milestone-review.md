# 0034. A `milestone` skill runs planning and close; `P-milestone-review` retires into `P-milestones`

- Status: Accepted
- Date: 2026-12-08

## Context
`P-milestones` has described a planning review (whole roadmap, orphans, ideas) since M3.5 and a milestone close (doc map pass, ideas pruned, feedback summary) since M4, but no skill ran either. Planning ran from the pattern file at M3.5, M4 and M5 planning, and the M4 close ran from memory and a list in `now.md` ("come up twice" several times over). Each time, a step could be skipped or the outcome left unrecorded.

Plan §5 also listed an optional pattern, `P-milestone-review`: at milestone close, check the instructions file against its size budget, look for skills nobody used, and look for skill candidates. It was an idea with no pattern file, and plan §16 already relied on it for the size budget. Its checks run at the same moment as `P-milestones`' close and read the same things, so a separate pattern would mean two closes.

## Decision
1. **New skill `milestone`** (`skills/milestone/`), with two modes:
   - **Plan:** the planning review, then the doc from the template with the review recorded in its first log line. It also reads the feedback log's unsent entries for `P-milestones` and `P-ideas` and applies them, so a project doesn't repeat a planning mistake it already logged while waiting for a release.
   - **Close:** the doc map pass, ideas pruned and process feedback summarized (as before), plus the three checks from `P-milestone-review`. The outcome goes in the doc's last log line.
   The skill finds the roadmap through the doc map's design or roadmap row, or asks; no new config key (no second project has needed one).
2. **`P-milestone-review` retires.** Its checks become part of `P-milestones`' close. It never had a pattern file, so there's none to mark `tier: retired`; plan §5 keeps the row as retired so the ID isn't reused.
3. `wrap` (closing a milestone) and `start` (when the next step is planning one) hand over to the skill instead of repeating its steps.

## Consequences
- Planning and close run the same way each time, and every review is recorded. `P-milestones` keeps the what and why; the steps live in the skill.
- Projects that use `P-milestones` get the close's three new checks with the next release; nothing to change by hand. A project that never turns on `P-milestones` gets no size-budget check at close (the wrap still checks it per change).
- `P-milestone-review` is no longer one of the optional patterns named as "available later".
- Unused-skill and skill-candidate checks are best with transcript access; without it they read the milestone log and ask the user.
