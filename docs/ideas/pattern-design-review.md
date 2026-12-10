# Build the EGM design-stage pattern (`P-design-review`)

*Parked: 2026-12-01 (M3.5 planning review: listed in plan §5, owned by no milestone). Not committed to.*

**Idea:** An optional pattern that recommends the Elephant-Goldfish Model (EGM) plugin for features that need a spec, and links our ADRs and milestone docs to its design docs instead of duplicating them (plan §12). The interview would offer it for code projects with significant features.

**Why it might matter:** Design-stage work with a fresh-context review catches problems before code exists, and EGM already does it well (ADR 0012).

**Worth doing when:** a project set up with the plugin has a feature big enough to need a spec. (At M5 planning, 2026-12-05: the guide explains how the two plugins fit together in M5 PR 7, without building the pattern.)

**Update ([practices review 2026-12-09](../verification/practices-review-2026-12-09.md)):** EGM added a lighter flow, `egm-lite` (its PRs #419 and #438, merged 2026-11-17 and 11-18): a critique pause, a checklist, the work, a fresh-context review and a resolution gate, with the spec review before the work optional. That fits smaller features than the full flow, so "a feature big enough to need a spec" may set the trigger too high: reconsider it as "a feature big enough for a fresh-context review before merging".
