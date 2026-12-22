# Run brief: {{run_id}}

*Written in the setup session on {{date}} (`P-unattended`). Handing this file to the driver is the maintainer's yes for what "Authority" lists, and nothing else. The run reads it at every loop; don't edit it while the run goes.*

## Goal
<What this run is for, in one or two sentences, and what "done" looks like for it.>

## Items
<The items to work through, in order: PR-table rows of the active milestone, or parts of one. For each: what done looks like, what it depends on (other items, open questions, or nothing), and what depth of research or sources it needs (where facts come from, and whether a fact that can't be checked may go in marked unverified or only as a question).>

1. <item> · depends on: <items, questions, or nothing>

## Context
<What a session with no memory of the setup conversation needs: the milestone doc, the decisions that bound the work, anything the maintainer said that isn't written elsewhere, and any unmerged branch of an earlier run that an item may build on.>

## Don't touch
<Files, areas or decisions the run leaves alone.>

## Authority
- The run may create work branches, commit on them, push them and open **draft** PRs{{remote_note}}.
- Merging: **{{merging}}**.
- It never pushes to the main branch, force-pushes, deletes branches it didn't create, creates a remote, changes settings, tags or releases, posts, publishes, deploys or sends anything beyond its draft PRs, or changes permission settings or this brief, whatever else this brief says.
- Calls only the maintainer can make are parked in the run's questions file, with a recommendation; kinds in `.setup/delegations.md` are decided and reported.
- State limits here, not approvals. The ones the host can enforce are also deny rules in the run's settings file; the rest rest on this brief and the host's own checks.

## Limits
| Limit | Value |
|---|---|
| End time | {{end_time}} |
| Usage windows the run may use | {{windows}} |
| Loops at most | {{max_loops}} |
| Budget (estimated; needed with an API key) | {{budget}} |
| Open questions before the run stops | {{questions_limit}} |
| Stacking limit (unmerged branches in one chain) | {{stacking_limit}} |
| Gate failures on one item before the run stops | {{gate_failures}} |
| Failed loops in a row before the run stops | {{failed_loops}} |

## Checks before the run
Done in the setup session; the driver repeats the ones it can.

- [ ] The last run was reviewed.
- [ ] The working tree is clean, and the main branch is level with the remote's.
- [ ] Signed in with: {{sign_in}}; no other credential that would take priority in the environment.
- [ ] Usage credits: {{usage_credits}} (checked {{credits_checked}} at the provider's usage settings).
- [ ] Git identity for this project: {{git_identity}} (set in the project's own git config).
- [ ] Allow rules for the commands the items need: {{allow_rules}}.
- [ ] Estimate: about {{estimate}} items before {{likely_stop}}.

## Cost notice
<The notice the setup session showed: whose limits the run uses, what could bill past the plan, that figures are estimates, and the links to the terms.>

How your account and settings price your usage is between you and your provider. This plugin doesn't control or guarantee what a run costs, and the figures it shows are estimates. Check your plan, usage-credit and spend-limit settings before each run. Provided as is, without warranty (see the plugin's Apache-2.0 licence).
