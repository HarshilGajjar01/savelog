---
description: Save today's work log to memory (copy .remember logs + update daily summary)
---
Save today's log to memory:
1. Copy every `<project>/.remember/today-*.md` (strip `.done`) plus `recent.md`, `archive.md` into `~/.claude/projects/<project-slug>/memory/daily-logs/`, overwriting.
2. Read today's `.remember/today-<date>.md` and `now.md`, then write/update `memory/daily-<date>.md` (DONE + OPEN sections, link existing memories with [[slug]]).
3. Add one `MEMORY.md` index line for it if missing.
4. Reply in 3 lines: what was saved, file path, count of open items.
