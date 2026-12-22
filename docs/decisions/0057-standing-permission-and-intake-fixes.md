# 0057. A standing permission in the instructions file is a yes for the wrap; setup fixes from the intake trial

- Status: Accepted
- Date: 2026-12-21
- Partly supersedes: [0009](0009-wrap-tied-to-shipping.md) (the wrap asks every time)
- Amends: [0051](0051-unattended-authority.md) (its statement of the `P-wrap` rule for interactive sessions), [0056](0056-deeper-intake-and-vision.md) (the goldfish check and the retrospective)

## Context
M8 PR 2.5's trial of `new-project` on 0.10.0 ([record](../verification/m8-trial-runs.md), PR 2.5 section) met its done-when and showed four problems:
1. The goldfish reader wasn't cold. Claude Code copied eight of the user's interview messages into the subagent's first request, though the prompt held none. The docs say a subagent doesn't see the conversation. Probes showed the same for other agent types, and no setting was found that stops it.
2. The user never saw the reader's list. Twelve items came back; the agent showed seven merged proposals, dropped two points without saying so, and never said what the check was. The maintainer had to ask.
3. The user gave permission to commit and merge, and setup wrote it into the instructions file. The wrap says a go-ahead from an earlier session doesn't count, so the two contradicted each other.
4. The retrospective shared a message with the gap list and the git identity. The user answered "no feedback", and two overrides the agent had itself named were lost.

## Decision
1. **A standing permission written in the project's instructions file is the yes for the wrap's git steps it names** (maintainer, 2026-12-21).
   - It counts only as committed on the main branch, so a work branch or an outside PR can't grant it to itself.
   - It can cover the commit, the push of the work branch, the PR and the merge. It never covers creating a remote or changing its visibility, pushing to the main branch, publishing, sending feedback, or deleting remote data other than the merged work branch.
   - The wrap still says what it will do and lists the files, then carries on. Failing gates and checks still stop it.
   - The agent never suggests it. It writes it only when the user gives it in their own words, dated.
   - A go-ahead the host remembers still doesn't count: nobody can read or withdraw it in the project.
   - Unattended runs follow their brief (0051). A standing permission doesn't let a run merge.
   - The host's allowlist is unchanged (0036).
2. **The goldfish reader is told what doesn't count.** Its prompt says that messages from the session that started it aren't available to a new session: they can't settle an item, and anything the next step needs that only they say is itself a gap.
3. **The user sees the reader's whole list,** in a message of its own that first says what the check is. Items may be shortened, not merged or dropped without saying so.
4. **The retrospective gets its own message,** and overrides the agent noticed are shown as draft entries, logged only on a yes.

Rejected: always asking (the user had already decided, in writing); a different agent type for the reader (the probes got the messages too); a separate headless process for the reader (it needs its own sign-in, and other hosts may have none).

## Consequences
- A user who wants fewer questions has one readable place to say so, and one sentence to delete.
- In a shared project the permission covers everyone's sessions, so setup says that when reading it back.
- The reader is asked to ignore what it was passed, which is weaker than not having it. The host notes record the behavior, to be rechecked at practices reviews.
- Projects set up earlier need no change. One whose instructions file already has such a sentence now has it honored. `retrofit` doesn't propose putting the replaced sentence back, and its own retrospective (step 8) follows point 4.
