# AIProjectSetup

A plugin and guide for setting up and running projects with an AI coding agent: how to start, keep context across sessions, record decisions and lessons, finish sessions cleanly, and keep improving the setup over time.

> **Status: planning (M0).** Nothing is installable yet. The design is in [`docs/plan.md`](docs/plan.md) and the decisions behind it are in [`docs/decisions/`](docs/decisions/).

## What it will be

- **A plugin** that holds the *process*: a setup interview for new projects, session start / checkpoint / wrap skills, decision records, lesson routing, context handling, and a feedback loop.
- **A guide** that explains the *why* behind every pattern, in plain language, including when you don't need it.
- **A pattern library and templates** that the setup interview builds from, and that you can copy by hand if your tool doesn't support plugins.

Built for Claude Code first. Skills are tool-neutral, and each tool gets an adapter under [`hosts/`](hosts/), so others (Codex, Gemini and more) can be added.

## Planned install (Claude Code)

```
claude plugin marketplace add JonCrenshaw/AIProjectSetup
claude plugin install aiprojectsetup@aiprojectsetup
```

Not available yet; see [`docs/now.md`](docs/now.md) for current status.

## Feedback

Projects set up with the plugin capture process feedback and offer to send it here as a GitHub issue, always with your approval. Feedback describes the process, never your project. Issues on this repo are public.

## License

[Apache-2.0](LICENSE)
