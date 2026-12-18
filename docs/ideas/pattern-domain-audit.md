# Build the domain correctness audit pattern (`P-domain-audit`)

*Parked: 2026-12-01 (M3.5 planning review: listed in plan §5, owned by no milestone). Not committed to.*

**Idea:** An optional pattern for a project-local audit skill that checks the project's own correctness principles, for example a data-leakage check, sourced reference fixtures or a proofreading pass. The interview drafts it from step 4 ("where wrong answers would hurt"); today `new-project` only mentions it as "add later".

**Why it might matter:** The most costly mistakes in a project are domain mistakes that no generic check catches.

**Worth doing when:** a project's correctness principle needs the same multi-step check a second time.

**Update (M6 close, 2026-12-18):** trigger hit. In M6 PR 12's retrofit runs, both earlier projects had built their own multi-step correctness checks (a leakage and a calibration check; a source and quote check) as project-local commands ([record](../verification/m6-retrofit.md#idea-triggers-pr-12s-row)). For M8 planning to commit.
