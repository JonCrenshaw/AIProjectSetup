---
title: Wrap tied to shipping
parent: Patterns
nav_order: 7
---

# Wrap tied to shipping (`P-wrap`)

*Tier: core · Pattern file: [`catalog/patterns/P-wrap.md`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/catalog/patterns/P-wrap.md) · Skills: [`wrap`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/wrap/SKILL.md), [`checkpoint`](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/skills/checkpoint/SKILL.md)*

The wrap is how work reaches the main branch. Tidying up comes first, then the git steps, and the git steps wait for your yes.

## What it is

When work looks finished, or you say you're done, the agent offers to wrap:

1. **Checkpoint:** rewrite `now.md`; file any loose decisions and lessons.
2. **Consistency pass:** check the change against the doc map and report any doc that should have changed but didn't. It also asks whether the change respects the load-bearing principle.
3. **Notes and feedback:** triage the inbox; log any friction with the process itself.
4. **Gates:** run the project's checks (tests, linters) listed in `.setup/config.yml`. A failure stops the wrap.
5. **Git, with your yes:** commit → push → pull request → merge → main branch clean. The same yes covers waiting for the pull request's checks: it merges once they pass, and a failing check stops it. If your repository requires checks and allows auto-merge, those required checks decide, and GitHub merges even if the session ends first ([ADR 0047](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0047-retrofit-fixes-and-wrap-waits-for-checks.md)).

It ends with the next step and a suggestion: carry on in this session, or start a fresh one. Commits, pull requests and merges happen only in the wrap. The one exception is pushing the work branch early, with your yes, when a check can only run remotely, such as CI on a pull request ([ADR 0035](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0035-early-push-for-remote-only-checks.md)). Merges always wait for the wrap.

**If you'd rather not be asked each time,** tell the agent it has standing permission to commit and merge. It writes that into `AGENTS.md` with the date, and once that's on your main branch, later wraps say what they'll do and carry on. A failing check still stops them, and creating a repository or publishing anything still asks. Delete the sentence to go back to being asked. The agent won't suggest this itself ([ADR 0057](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0057-standing-permission-and-intake-fixes.md)).

**In an unattended run** nobody is there to say yes. The brief you agreed to beforehand is the yes for the run's own branches and draft pull requests, and nothing else, so the wrap stops at the draft ([ADR 0051](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0051-unattended-authority.md)). Your standing permission doesn't let a run merge.

## Why

If tidying up is a separate step you have to remember to ask for, it gets skipped whenever work is merged some other way, which is most of the time. Tying it to shipping means every merge made through the agent has passed the consistency pass: `now.md` is current, the docs match the code, and the gates passed ([ADR 0009](https://github.com/JonCrenshaw/AIProjectSetup/blob/main/docs/decisions/0009-wrap-tied-to-shipping.md)).

Asking before the git steps keeps outward-facing actions in your hands. A push or a merge is visible to others and hard to take back. Where the tool has a permission system, push and merge are kept off its allowlist, so its own check stays in place, and in a mode that asks, the tool asks too. Where it can guard commands, a merge is blocked if `now.md` wasn't updated on the branch.

### In a session

*Without it:* the agent finishes a feature and you merge the pull request from the browser. The README still describes the old install command, `now.md` still says the feature is in progress, and the next session starts by trying to finish it.

*With it:* the agent offers to wrap. The consistency pass notes the README's install line changed meaning and fixes it. `now.md` is rewritten with the next step, the gates pass, and the agent asks "commit, push, open the PR and merge?". You say yes, and main is clean with docs that match.

## When you don't need it

Projects without version control: the wrap shrinks to checkpoint, consistency pass and notes triage. Projects without a remote or a pull-request host stop after the commit; `project.remote: local` makes that the expected end.

## Start small

Make it a habit to end every piece of work by asking the agent to: rewrite `now.md`, check which docs the change affects, run the tests, then commit and open the pull request. Merge only after that. Add gates to `.setup/config.yml` as you find checks worth running every time. Once CI runs them, make that CI job a required check on your main branch, unless it skips some pull requests (a path filter): a required check that never reports blocks the merge forever.

## Related

- [`P-capture`](P-capture.md): saving as you go, so the wrap tidies rather than rescues.
- [`P-now`](P-now.md): rewritten at every wrap.
- [`P-docs`](P-docs.md): the doc map the consistency pass checks against.
- [`P-gates`](P-gates.md): the checks it runs, mirrored in CI.
- [`P-feedback`](P-feedback.md): process friction the wrap logs.
- [`P-permissions`](P-permissions.md): why push and merge stay off the allowlist.
- [`P-context`](P-context.md): the "carry on or start fresh" suggestion.
