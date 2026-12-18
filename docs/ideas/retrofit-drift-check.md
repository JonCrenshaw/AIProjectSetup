# Run retrofit regularly, as a drift check

*Parked: 2026-12-18 (maintainer note, M6 close). Not committed to.*

**Idea:** Assume a project drifts from the current practices even when it was set up with the plugin, so `retrofit` runs regularly, not once. Part of this exists: `plugin_version` records the last retrofit, the upgrade path reads every changelog entry since, and `start` offers `retrofit` once per installed version. Two parts are missing:
- **Drift at the same version:** a project can drift from its own setup without any release (sections edited away, the doc map going stale, a gate CI no longer runs). The up-to-date path only runs step 4 (settings and gates). A drift check would also run step 3.4's baseline against the project.
- **A time-based prompt:** the per-version offer depends on the user installing each release, and auto-update brought neither 0.8.0 nor 0.9.0 to the maintainer's machine. A `start` offer when the last retrofit is older than N days (a config key, like `staleness.recap_after_days`), recorded in `.setup/` so the date travels with the project.

**Why it might matter:** the plugin's value comes from the project staying on the process. A setup that drifts quietly loses it without anyone deciding to.

**Worth doing when:** M8 planning (unattended runs depend on a project's setup being current), or a project shows drift that a retrofit would have caught.
