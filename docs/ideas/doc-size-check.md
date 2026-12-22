# Check the size of docs an agent must read whole

*Parked: 2026-12-21 (from the inbox, noted 2026-12-19). Not committed to.*

**Idea:** If an agent can only read a doc through a summary, the doc is too long for its job. Give the docs a session must read whole (`now.md`, milestone docs, the instructions file) a size check, and condense the ones that fail. Only the instructions file has a budget today. The table rows in M8's milestone doc are an example of the problem.

**Why it might matter:** a summary drops details without saying which, and these docs are the ones sessions act on.

**For outside docs the fix differs:** fetch the page's `.md` source whole and search it, rather than trusting a fetch that summarizes. That part may belong in the practices refresh's sources ([`maintainer/sources.md`](../../maintainer/sources.md)).

**Worth doing when:** a session misses something in a doc it was told to read, or the next milestone is planned.
