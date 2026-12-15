# Process feedback

Friction with the *setup process* (the AIProjectSetup skills and patterns), not with this project. The agent adds entries during wraps and the setup retrospective. Entries describe the process only: no names, paths, code or project details, because they may be sent upstream as a public issue (never in `private` mode, and only after you preview and approve them).

Mode: `feedback.mode` in `.setup/config.yml`. Entry format (setup retrospective entries use `new-project.<step>` or `retrofit.<step>` in place of `P-<id>`):

```markdown
- YYYY-MM-DD · P-<id> · <plugin version> · <host> · friction|missing|unused|bug|outdated
  What happened (process only): ...
  Source: <public URL> · <what the page says>
  Suggestion: ...
  Sent: no
```

The `Source` line is only for `outdated` (the process contradicts current practice or a tool's docs): a public page and what it says instead. Other types leave it out.

## Entries

