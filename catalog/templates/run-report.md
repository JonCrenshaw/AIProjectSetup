# Run report: {{run_id}}

*The morning report (`P-unattended`). The setup session creates it. Each loop opens an entry before it starts work and its wrap completes it; the driver writes the summary when the run ends. The review session reads it first, adds a `## Review` section at the end for its own notes, and marks it reviewed.*

- Reviewed: <no | the date of the review | closed out without review, the date>

## Summary
*Written by the driver at the end of the run.*

- Ended: <not yet | the time>, because <the stop condition that ended it>
- Loops: <n> · usage windows used: <n> · estimated cost: <figure> (an estimate, not the bill)
- Items done: <list, with each draft PR>
- Chains: <each chain of stacked branches, from its base, so the review starts there>
- Waiting on the maintainer: <n> open questions, <n> decisions taken under a delegation
- Offers the run didn't take: <collected from the loop entries, or "none">

## Loops

### Loop <n>: <item>
*Opened when the loop picks its item, completed by its wrap. A loop that only finds a stop condition writes `### Loop <n>: no item`, with the stop condition as its one line.*

- Status: <started | done | part done: what's left | parked: Q-numbers | gates failed (<n>, counting this item's failed loops) | not committed (<n>, the same count): why | cut off>
- Branch: <branch>, from <main | the branch it stacks on> · PR: <draft PR link | pushed, no PR | local commit only>
- Done: <what this loop finished, in a line or two>
- Gates: <passed | which failed | none, and what was run instead>
- Questions: <Q-numbers parked> · delegated decisions: <Q-numbers>
- Pushes: <each push this loop made>
- Left for the review: <what `now.md` or the milestone log should say beyond "merged", or "none">
- Process feedback: <where the process itself got in the way, with no project details, or "none">
- Offers not taken: <add gates, create a remote, send feedback… or "none">
- Denied or blocked: <calls the permission checks denied, or "none">
- Stop condition found: <none | items done | nothing independent left | questions limit | gates failing | git identity | uncommitted work the run didn't make>
- Cost: <turns, estimated cost, time, from the loop's result, added by the driver>
