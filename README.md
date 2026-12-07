# claude-savelog

A Claude Code slash command, `/savelog`, that copies the day's Remember plugin logs into Claude's memory folder and writes a daily summary (DONE + OPEN).

## Install
```sh
cp commands/savelog.md ~/.claude/commands/
```
Then edit the two paths in `savelog.md`:
- `<project>` → the folder that has your `.remember/` directory
- `<project-slug>` → your project's folder name under `~/.claude/projects/`

## Use
Type `/savelog` in Claude Code.
