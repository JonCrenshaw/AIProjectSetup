# Run report: {{run_id}}

*The morning report (`P-unattended`). Each loop's wrap appends an entry; the driver writes the summary when the run ends. The review session reads it first and marks it reviewed.*

- Reviewed: <no | the date, in the review session | closed out without review, the date>

## Summary
*Written by the driver at the end of the run.*

- Ended: <time>, because <the stop condition that ended it>
- Loops: <n> · usage windows used: <n> · estimated cost: <figure> (an estimate, not the bill)
- Items done: <list, with each draft PR>
- Chains: <each chain of stacked branches, from its base, so the review starts there>
- Waiting on the maintainer: <n> open questions, <n> decisions taken under a delegation
- Offers the run didn't take: <collected from the loop entries, or "none">

## Loops

### Loop <n>: <item>
*Written by the loop's wrap.*

- Branch: <branch>, from <main | the branch it stacks on> · PR: <draft PR link | local commit only>
- Done: <what this loop finished, in a line or two>
- Gates: <passed | failed (first | second time on this item)>
- Questions: <Q-numbers parked> · delegated decisions: <Q-numbers>
- Pushes: <each push this loop made>
- Offers not taken: <add gates, create a remote, send feedback… or "none">
- Denied or blocked: <calls the permission checks denied, or "none">
- Stop condition found: <none | the condition, if this loop found one>
- Cost: <turns, estimated cost, time, from the loop's result>
