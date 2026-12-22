# Set up an unattended run

Part of [`start`](SKILL.md), read when the user asks to set up a run. An ordinary interactive session that ends with a brief the user agreed to. Implements [`P-unattended`](../../catalog/patterns/P-unattended.md) (ADRs 0050 to 0054, 0058 and 0059 in the plugin repository).

## Project facts to read

`.setup/config.yml`, with these defaults (key reference: [`catalog/config.md`](../../catalog/config.md)):

| Key | Default |
|---|---|
| `unattended.questions_limit` | `10` |
| `unattended.stacking_limit` | none (no limit) |
| `unattended.gate_failures` | `2` |
| `unattended.failed_loops` | `2` |
| `unattended.cost_notice` | `true` |

They are starting values for the brief. The run reads the brief, not the config.

## Steps

1. **Can a run start here?** Check these first, and say what's in the way before any other work:
   - **The host can run loops:** the host adapter's "Unattended loop" row. No capability: say so and stop. If the row says the driver isn't built yet, say that a run means starting each loop by hand, and let the user decide whether to go on.
   - **The last run was reviewed.** Look at every `.setup/local/runs/*/report.md`. One with loop entries and `Reviewed: no`: say what is still open in it, and offer the review ([`run-review.md`](run-review.md)) or closing it out without one. No new run until one of those is done.
   - **`.setup/local/` is gitignored.** If not, offer to add it.
   - **A clean tree, on a main branch level with the remote's.** Unfinished work goes through a wrap first; the run would otherwise stop at it.

2. **The items.** Draft them from `now.md`, the active milestone's PR table and what the user asked for, in order. For each: what done looks like, what it depends on, and what depth of research and sources it needs, including whether a fact that can't be checked may go in marked unverified. Unmerged branches of an earlier run that an item needs are listed under the brief's Context. Ask the user what the files don't answer, since nobody can ask later.
   - **Decisions already known to be open:** name each one with the items that wait on it, and settle it now if the user can. One parked call can hold up most of a run.
   - **Items that change the same code:** look at which files each will touch. Two "independent" ones that change the same lines will conflict in the review. Join them into one item, or make one depend on the other: it then stacks and is written on top of the first, though a squash merge can still ask for a conflict to be settled. Or tell the user to expect it.

3. **Limits.** Propose an end time, how many usage windows the run may use, the most loops, a budget, and the limits from the table above. A budget is required with an API key. Merging is off: no merge mode exists yet.

4. **Permissions** (ADR 0052). Work out which commands the items need: the gates, the test runner and build tool, package installs, any program an item names. Propose one exact allow rule for each, never for an outward-facing command (push, merge, release, publish, issues, messages) or a commit. For each, the user picks where it goes: this run's own settings file (the default), or `permissions.allow` and the project's settings, as [`P-permissions`](../../catalog/patterns/P-permissions.md) says. Say which commands could change something outside the project.

5. **Identity and sign-in.** Show the name and email git will commit as and where they come from. If they aren't set in the project's own git config, offer to set them there (a no-reply address if the repository is public). Check that the program that runs the loops is signed in, by the adapter's row; it may not share the app's sign-in. The user signs in themselves.

6. **Costs** (ADR 0054).
   - **Notice,** unless `unattended.cost_notice` is `false`: whose limits the run uses, what could bill past the plan (usage credits without a spend limit, an API key or token in the environment, pay-as-you-go sign-in), that the run's figures are estimates and not the bill, and where the provider's terms are, with the adapter's links. End with the disclaimer in the brief template.
   - **Checks,** always: the sign-in method the user chose, and no credential in the environment that would take priority over it. Name one if found, never its value; the user removes it.
   - **Ask whether usage credits are off, or have a monthly spend limit, and of how much.** No run can read that setting. Ask the user to look at it now, and write the answer and today's date into the brief. No answer, or credits on with no limit: no run until the user changes that.

7. **Estimate** how many items will finish before something stops the run: from how the items depend on each other and on calls likely to be parked, and from the limits. Name the limit most likely to end it, and let the user change the brief.

8. **Show the brief** in full, from [`templates/brief.md`](../../catalog/templates/brief.md), and ask for a yes. State limits in it, not approvals. On a yes, write to `.setup/local/runs/<run id>/` (the run id is `YYYY-MM-DD-HHMM`):
   - `brief.md`;
   - `questions.md` from its template, holding any question carried over from the last run, copied in with `Status: open` (it counts toward the limit);
   - `report.md` from its template, with `Reviewed: no`, `Ended: not yet` and no loop entries;
   - the run's settings file, unless the driver writes it: the allow rules the user agreed to, a deny rule for each thing the brief's "never" list names that the host can match (merging, pushing to the main branch, force pushes, creating a remote, releases, issues and comments), and deny instead of prompting, in the form the adapter's row gives. If the host can't take one, say that only the brief limits this run.

9. **Get setup's own changes onto the main branch.** If setup changed a tracked file (`.gitignore`, an allow rule, a decision settled in step 2), offer the wrap and merge it first: loops start from the main branch, and stop at uncommitted work. If the wrap doesn't merge (no remote, or `wrap.merge` is `false`), offer the merge itself, with a yes. Then check again: on the main branch, with those changes in it, a clean tree, level with the remote.

10. **Start it.** Give the user the command from the adapter's row, or start the driver with their yes where the host lets you. Handing over the brief is the maintainer's yes for the run's own branches and draft PRs, so say that. Ask the user not to work in this folder until the run ends, and to keep the machine awake. Then end the session.
