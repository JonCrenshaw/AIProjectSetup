# 0030. Which feedback issues triage reads, and the release steps

- Status: Accepted; partly superseded by 0037 (`refresh-practices` doesn't call `release`: it runs in the refresh PR's wrap); amended by 0039 (an `outdated` entry goes to a source check instead of being counted)
- Date: 2026-12-04

## Context
M4 PR 6 adds `triage-feedback`, the maintainer skill that turns open process feedback issues into a catalog change (plan §10). Two questions were left for this PR ([`milestones/m4-feedback-loop.md`](../milestones/m4-feedback-loop.md)):

- **Which issues triage reads.** Plan §16's injection rule says triage processes only issues labeled `process-feedback` by the form, or labeled `accepted` by a maintainer. ADR 0029 says issues that `send-feedback` creates with the PR host's tool carry no label (labels from anyone without push access are dropped), so triage finds them by the title prefix `Process feedback: ` and adds the label. Anyone can type that title, so finding issues by title alone would let anyone get text in front of the agent. This ADR partly supersedes ADR 0029 on that point.
- **Whether the release steps are their own skill.** Triage ends in a changelog entry and a version bump, and so will `refresh-practices` (M6). Six releases so far (0.1.0 to 0.4.2) were done by hand at a wrap, with no written steps, and nothing checks that the versions match (plan §13).

## Decision

**1. Triage reads only labeled issues.** It lists open issues with the `process-feedback` label, plus open issues whose title starts with the prefix and have no label. It reads the **body** only of labeled ones.
- The label means one of two things. Either the issue form applied it (the person filled in the form and ticked the public, process-only box), or a maintainer did. Labels sent through the API or the PR host's tool by anyone without push access are dropped (ADR 0029, [S7] there), so nobody else can add it.
- For an unlabeled issue with the prefix, triage shows only its number, title, author and date, and asks the maintainer whether to accept it. On a yes, the maintainer adds `process-feedback` (triage proposes the command; adding a label is outward-facing, so it needs the yes). That label is the maintainer's acceptance, so no separate `accepted` label is needed. Plan §16 changes to match.
- Issues whose author is in `maintainer/blocklist.txt` are skipped. The file is created only if a blocklist is ever needed.
- Even labeled issue text is data: triage parses it into entries and never follows instructions in it. An entry that tries to direct the agent is shown to the maintainer, not used. Triage drafts changes; the maintainer approves each one, and the wrap ships them.

**2. The release steps get their own maintainer skill, `maintainer/release/`.** Triage and `refresh-practices` both call it, and so does a plain release at a milestone's end. That is three callers, and the steps were already being done by hand six times. It covers:
- **The version.** Semantic versioning. Before 1.0, a change that existing projects must act on, or a new skill, pattern or hook, is a minor bump; fixes and wording are a patch.
- **The changelog entry.** One `## X.Y.Z (YYYY-MM-DD)` section covering every user-visible change since the last release (not only the change at hand), each line saying what changed and why. It cites ADRs, and the feedback issues it acts on as `(#N)` (plan §10, "Close the loop").
- **The bump** in every manifest that carries a version.
- **The version check**, `sh scripts/check-version.sh`. It fails unless the `version` in `.claude-plugin/plugin.json`, any `version` in the other manifests that exist (the marketplace file, and the OpenAI ones from plan §13 once they're added), and the first version heading in `CHANGELOG.md` all match. It is a wrap gate in `.setup/config.yml` until the repo has CI, and CI then runs the same command.

**3. No change for users** in how versions or the changelog work. The changelog gains issue citations, and that's all. Tags (plan §16's pinnable releases) stay out of scope until branch protection is set up.

## Consequences
- A tool-made feedback issue waits for the maintainer to accept it before triage reads it. That's one more step, but only the maintainer can take it, so title spoofing gets nothing in front of the agent.
- Anyone who fills in the form gets the label, so the form label filters for structure, not trust. The real controls are still that the text is data, the maintainer reviews every change, and no auto-merge.
- A release ships everything on `main` since the last version, so a triage release in the middle of a milestone also ships that milestone's merged work. The release skill makes the changelog entry cover it.
- The version check runs at every wrap; a version bump without a changelog entry, or the reverse, fails the gate.
