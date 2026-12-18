# A maintainer skill for trial runs of a skill

*Parked: 2026-12-18 (M6 close, skill candidate). Not committed to.*

**Idea:** A maintainer-only skill (not shipped) for trying a skill on throwaway projects: build small projects with the planted conditions the check needs, run the skill in each (a fresh-context agent with simulated answers, or a desktop session the maintainer's session answers), and record what happened against the done-when in `docs/verification/`.

**Why it might matter:** M6 did this from memory three times (PR 10's and PR 11's trials, PR 12.5's live checks), each time working out again where the projects go, how answers reach the run, and what to record. PR 12.5's run also found that a session won't edit instruction or settings files on a yes relayed from another session.

**Worth doing when:** the next milestone needs a trial run (M8's overnight run is likely), so the steps are written down before the fourth time.
