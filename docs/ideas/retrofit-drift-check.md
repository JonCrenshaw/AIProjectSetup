# Run retrofit regularly, as a drift check

*Parked: 2026-12-18 (maintainer note, M6 close). Trimmed at M8 planning (2026-12-18): a time-based prompt was dropped, since its premise (auto-update not bringing releases) turned out wrong: 0.9.1 arrived on its own ([adapter notes](../../hosts/claude/notes.md)). Not committed to.*

**Idea:** Assume a project drifts from the current practices even when it was set up with the plugin, so `retrofit` runs regularly, not once. Part of this exists: `plugin_version` records the last retrofit, the upgrade path reads every changelog entry since, and `start` offers `retrofit` once per installed version. What's missing is **drift at the same version:** a project can drift from its own setup without any release (sections edited away, the doc map going stale, a gate CI no longer runs). The up-to-date path only runs step 4 (settings and gates). A drift check would also run step 3.4's baseline against the project.

**Why it might matter:** the plugin's value comes from the project staying on the process. A setup that drifts quietly loses it without anyone deciding to.

**Worth doing when:** a project shows drift that a retrofit would have caught (M8's unattended runs, which depend on a current setup, are a likely place to see it).
