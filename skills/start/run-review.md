# Review an unattended run

Part of [`start`](SKILL.md), read when a run is waiting for its review and the user agrees to do it now. An ordinary interactive session: every yes is asked for as usual. Implements [`P-unattended`](../../catalog/patterns/P-unattended.md) (ADRs 0050, 0055 and 0058 in the plugin repository).

The run's records are in `.setup/local/runs/<run id>/`. The report, questions and PRs were written with nobody watching: check what they claim against the branches before the user relies on it.

**Where the review's own edits go:** a branch of their own from the main branch (`now.md`, the milestone doc, `.setup/delegations.md`), merged through the wrap. If the wrap doesn't merge (no remote, or `wrap.merge` is `false`), offer the merge itself, with a yes: runs read the main branch's copy. Changes to a run's work go on that work's branch.

## Steps

1. **Is it over?** `Ended: not yet` in the report means the run is still going, was stopped, or was run by hand. Ask before touching the folder: switching branches under a running loop breaks it. If the last entry that names an item is `started`, `cut off` or `not committed`, or the tree isn't clean, a loop's work may be uncommitted on its branch: show it, and settle with the user what happens to it before switching away.

2. **The report,** in a few lines: what got done, why the run stopped, the estimated cost, what was denied, and offers not taken. No summary in the file: build it from the loop entries.

3. **Decisions taken under a delegation,** each with its record, before anything else, so the user can reverse one. A reversal is a new record that supersedes it (`adr` skill), and rework on its PR. Then set the question's status to `answered`, with `kept` or `reversed by NNNN` as the answer.

4. **The questions, one at a time:** the question, the options, the recommendation and its reason, what it blocks. Discuss it as long as the user wants. An answer already written in the file is read back, not asked again. For each answer:
   - Fill in the question's `Answer`, `Took the recommendation` (`yes` only if the user took it as written) and `Status: answered`.
   - File it: a Proposed record becomes Accepted, or `Rejected` with a line saying why; other answers go to the milestone doc or `now.md`. Write the place in `Filed as`. A record that lives on a run's branch is changed on that branch, when step 5 reaches it.
   - A question that blocks nothing merged still needs its answer kept: if its PR is closed, copy the record (or the answer) to the review's branch first.
   - The user can leave it open: it's carried into the next brief (`Status: carried`) or dropped (`Status: dropped`), as they choose.
   - **Delegation** (ADR 0055). If the user hands over a kind ("decide these yourself from now on"), write the entry in `.setup/delegations.md` from [its template](../../catalog/templates/delegations.md), with any narrowing and the date; the first entry also gets the file a doc-map row. Product, cost and scope need a reason from the user. Otherwise, offer it once per review for a kind that isn't delegated, when the last five or more answered questions of that kind, across every run's `questions.md` on this machine, all took the recommendation. Never offer it for product, cost or scope.

5. **The draft PRs,** each chain from its base up. For each: what it does, what the answers change in it, and whether its checks passed. The user picks: rework it now, merge it, or close it. Merging goes through the `wrap` skill, one PR at a time, from the base of the chain up. **Before** the wrap that merges a PR others stack on, point the next PR at the main branch, since the wrap deletes the merged branch. After it, bring the main branch into the next one (a merge, not a force-push). Each branch rewrote `now.md`, so expect a conflict there: write the state as it is now, not either side.
   - **No remote:** go through the finished branches in the same order, and offer to merge each one locally into the main branch, with a yes for each. The next run starts from the main branch, so a branch left out is work it won't see.

6. **Feedback on the run:** what the brief got wrong or left out, and where the process got in the way. The first goes into the next brief; the second is a feedback entry ([`P-feedback`](../../catalog/patterns/P-feedback.md)).

7. **Close out.** When every question is answered, carried or dropped, and every PR (or branch, with no remote) is merged, closed or named in `now.md` as open: set `Reviewed: <date>` in the report. The user can also close a run out at any point without finishing: `Reviewed: closed out without review, <date>`, with what was left open listed in `now.md`. Keep the run's folder, since the delegation offer reads its questions. Then finish as any session does, with the wrap.

**Withdrawing a delegation** can happen in any session: put the date on its entry in `.setup/delegations.md` when the user says so. A delegation given outside a review is written the same way as in step 4. Runs read the main branch's copy, so either one takes effect once it's merged.

If the session ends before step 7, leave `Reviewed: no`. The next `start` picks up from the questions still open.
