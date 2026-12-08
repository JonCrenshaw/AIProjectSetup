# Serve the guide from a custom domain

*Parked: 2026-12-08 (maintainer note during M5 PR 3). Not committed to.*

**Idea:** Serve the guide site from a custom domain the maintainer owns, instead of the default `<user>.github.io/AIProjectSetup/` address, possibly shared with other projects.

**Why it might matter:** A stable address that doesn't change if the repo moves or is renamed, and one place for related projects.

**Worth doing when:** the guide is complete (after M5, which has custom domains out of scope) and the maintainer has decided on the domain. It touches `docs/_config.yml` (`url`, `baseurl`), a `CNAME` file, the Pages settings, the README's guide link and every site URL the plugin shows users (ADR 0033, point 5).
