# M5 PR 9: a page named `claude.md` is read as instructions

*Seen 2026-12-09 in the Claude desktop app (Code tab, Windows), M5 PR 9.*

## What happened

Writing the guide's Claude Code page as `docs/hosts/claude.md`, the session at once got that file's full text injected as project instructions, labeled `docs\hosts\CLAUDE.md`. The page was renamed `docs/hosts/claude-code.md`; the doc map's tool-pages row says not to use the name.

## Why, and how sure

Seen, not looked up: the injection came right after the file was written, and the label shows the file was matched as `CLAUDE.md`. Windows filesystems ignore case by default, so `claude.md` matches that name. The [memory docs](https://code.claude.com/docs/en/memory.md) cover how `CLAUDE.md` files are found; they weren't re-read for this note, so check there before relying on more than the observation. Not checked: macOS or Linux.

## Scope

A rule for this repo only, not the plugin: this repo's guide has one page per tool, which makes `claude.md` a natural name. The plugin writes no file of that name in user projects, and naming a user's own files is outside its process.
