# 0033. Guide site: Pages from `docs/` with internal docs excluded, branch build, lychee link check

- Status: Accepted
- Date: 2026-12-07
- Partly supersedes: [0003](0003-one-repo-plugin-guide-templates.md) ("skills link to their guide pages")

## Context
M5 publishes the guide on GitHub Pages (plan §2, decision 3: "published from `docs/`"). The M5 doc ([`milestones/m5-guide.md`](../milestones/m5-guide.md)) listed six questions to settle before any page is written. Two facts shaped the answers:

- `docs/` holds the guide pages (`patterns/`, later the tutorial and `hosts/`) next to this repo's internal docs: `plan.md`, `now.md`, `doc-map.md`, `decisions/`, `milestones/`, `ideas/`, `verification/`. They're public in the repo anyway; the point is that a newcomer shouldn't land on them.
- About 60 links in `docs/` point outside it, 27 of them from pattern pages to their `catalog/` files. A Pages site built from `docs/` can't serve files outside it.

Research was done from sources by a subagent on 2026-12-07; the sources are listed below. Claims marked *to check in PR 3* weren't confirmed by a source and are checked when the skeleton is built.

## Decision

1. **What gets published:** the site source stays `docs/`. `docs/_config.yml` lists the internal files and folders under `exclude:`, so only guide pages are published. No files move, so the doc map, the catalog's `guide:` paths, links between guide pages and links into `docs/` from elsewhere stay as they are. A new folder in `docs/` is published unless it is added to `exclude:`; the doc map's site row (PR 3) says so.
   - **Links from a guide page to anything not published** (`catalog/`, `skills/`, the repo-root `hosts/`, ADRs, verification notes, the README) use absolute `https://github.com/JonCrenshaw/AIProjectSetup/blob/main/…` URLs. Pages' Jekyll leaves a link it can't match unchanged, so a relative link out of the site 404s there. Links between guide pages stay relative `.md` links: Pages rewrites them to `.html`, anchors included, and they also work on github.com. **PR 3 switches the out-of-site links already on published pages** (`docs/patterns/README.md` and the pattern stubs) to absolute URLs, so the site has no broken links from the day it goes live; PRs 5–7 write new pages that way.
2. **Build:** Pages' **deploy from a branch** (`main`, `/docs`) with its built-in Jekyll. It needs no workflow, no `pages: write` or `id-token: write` token and no actions to keep pinned, so CI keeps a read-only token. An Actions build (`jekyll-build-pages`, the same gem set) gives control we don't need yet; switch if we need to block a deploy on a check or build something Jekyll can't. The maintainer picks the source in the repo settings (PR 3).
3. **Navigation:** the `just-the-docs` theme through `remote_theme`, ordered by `nav_order` and `parent` in each page's front matter: the tutorial first, then patterns grouped by tier (core, recommended, available later), then tool pages. No theme of our own, no custom CSS. *To check in PR 3:* that `remote_theme: just-the-docs/just-the-docs` builds on a branch build, how it treats pages without nav front matter (every page gets a title from its heading), and that heading anchors from Pages' kramdown match github.com's for the headings we link to (punctuation can differ). **Fallback:** `minima` with `header_pages` and hand-ordered index pages. github.com shows a page's front matter as a small table at the top; accepted.
4. **Link check:** `lychee --offline --include-fragments` over every Markdown file in the repo (guide, internal docs, catalog, skills): links inside the repo, anchors included, no network. Outside links aren't checked, since they break for reasons we don't control. The absolute links to this repo from guide pages are mapped back to local paths with lychee's `--remap` (*to check in PR 3*; fallback: a small `sh` step that checks those URLs' paths exist). **CI** runs it through `lychee-action`, pinned to a full commit SHA. **Locally**, `sh scripts/check-links.sh` runs lychee if it's on `PATH` and otherwise prints a visible `SKIPPED (lychee not installed; CI runs it)` and exits 0, so a wrap on a machine without it isn't blocked and CI stays the check that counts. lychee is a maintainer tool, not a user requirement, so it's named in the doc map's CI row (PR 3), not the README's Requirements.
5. **Skill and catalog links to the guide:** catalog files keep `guide: docs/patterns/<ID>.md`, a repo path, which is the machine-readable source; the site URL follows from it by rule. **Skills don't link to guide pages**: a skill's text is steps, and a link costs context and adds nothing a step needs. Where the plugin points a *user* at the guide (the end of `new-project`, the README), it uses the site URL, since an installed plugin has no copy of `docs/`. Plan decision 3's "skills link to their guide pages" changes to match.
6. **Newcomer test (PR 10):** two parts, both after the last page is live.
   - **Paper run:** a fresh-context subagent whose only source is the live site, read through a web-fetch tool. It may not read the repo on github.com or locally. It writes down every step and command it would run, from install to the first wrap, and every question the site left open.
   - **Live run:** a new session in an empty throwaway folder outside this repo (a small local-only code project, nothing pushed) follows the paper run's steps word for word: install from the marketplace as the site says, `new-project`, one `start` → change → `wrap`. The project's remote is `local`, so the wrap passes when it commits and reports push, PR and merge as skipped, as `wrap` step 7 says; the GitHub path was tested in M4.
   - **"Using only the guide"** means the site plus what the plugin itself shows once installed (skill prompts and output). That's using the product, not reading its source. Reading the repo, the README or the skill files on github.com doesn't count. It passes if no step needed a fact that isn't on the site; every question is fixed before the run is recorded in `docs/verification/m5-newcomer.md`.

## Consequences
- No files move. Pattern pages being rewritten in PRs 5–7 switch their `catalog/` links to absolute URLs as they go; the page format in `docs/patterns/README.md` (PR 5) says so.
- Excluding by list means a new internal file in `docs/` is published until it's added to `exclude:`. The doc map's site row (PR 3) makes that a check.
- The site deploys on every push to `main` even if CI failed on the branch; without branch protection (deferred, plan §16) the maintainer reads the PR's checks before merging. If that proves too weak, switch to an Actions build that deploys only after the check passes (point 2).
- The CI workflow uses only `pull_request` and push to `main`, top-level `permissions: contents: read`, no secrets and SHA-pinned actions. Bumping the pins is manual for now; the M6 refresh can pick it up.
- User projects are unaffected: their gates and CI stay their own.

## Sources (checked 2026-12-07)
- Pages publishing sources: https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site
- Jekyll on Pages, `exclude`, default plugins: https://docs.github.com/en/pages/setting-up-a-github-pages-site-with-jekyll/about-github-pages-and-jekyll
- Custom Pages workflows and their permissions: https://docs.github.com/en/pages/getting-started-with-github-pages/using-custom-workflows-with-github-pages
- Pages gem versions (Jekyll 3.10.0, jekyll-relative-links 0.6.1, jekyll-remote-theme 0.4.3): https://pages.github.com/versions.json
- jekyll-relative-links behavior (anchors kept, unmatched links left unchanged): https://github.com/benbalter/jekyll-relative-links and its `generator.rb`, `resolver.rb`
- Themes and `remote_theme`: https://docs.github.com/en/pages/setting-up-a-github-pages-site-with-jekyll/adding-a-theme-to-your-github-pages-site-using-jekyll
- just-the-docs navigation: https://just-the-docs.com/docs/navigation/main/order/
- minima `header_pages`: https://github.com/jekyll/minima/blob/2.5-stable/README.md
- lychee (`--offline`, `--include-fragments`): https://github.com/lycheeverse/lychee, https://lychee.cli.rs/guides/cli/ ; action: https://github.com/lycheeverse/lychee-action
- Actions security hardening (least privilege, SHA pinning, `pull_request_target`): https://docs.github.com/en/actions/reference/security/secure-use
- Workflow `permissions` (unlisted become `none`): https://docs.github.com/en/actions/writing-workflows/workflow-syntax-for-github-actions
- Fork PR tokens and secrets: https://docs.github.com/en/actions/writing-workflows/choosing-when-your-workflow-runs/events-that-trigger-workflows
