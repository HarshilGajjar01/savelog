# savelog

Save your day's work log to a memory folder and write a DONE / OPEN summary.
It works with any AI coding agent, or with none.

- `bin/savelog`: a plain POSIX shell script that copies the logs (macOS, Linux, WSL, Git Bash).
- `savelog.md`: the `/savelog` prompt that tells an AI to run the script and write the summary.

## Install
```sh
git clone https://github.com/HarshilGajjar01/claude-savelog.git
cd claude-savelog && sh install.sh
```
This puts `savelog` in `~/.local/bin` and adds the `/savelog` command to every agent it finds:

| Agent | Installed to |
|---|---|
| Claude Code | `~/.claude/commands/savelog.md` |
| OpenAI Codex CLI | `~/.codex/prompts/savelog.md` |
| Cursor | `~/.cursor/commands/savelog.md` |
| opencode | `~/.config/opencode/commands/savelog.md` |
| Gemini CLI | `~/.gemini/commands/savelog.toml` |

For any other AI (ChatGPT, Copilot, Aider…), paste `savelog.md` in as a prompt.

## Configure
| Env var | Default | Meaning |
|---|---|---|
| `SAVELOG_LOG_DIR` | `./.remember` | Where your daily logs (`today-*.md`, `recent.md`, `archive.md`) live |
| `SAVELOG_MEM_DIR` | `./memory` | Where copies and summaries are written |
| `SAVELOG_BIN_DIR` | `~/.local/bin` | Install location for the script |

## Use
Type `/savelog` in your agent, or run `savelog` in a terminal to copy the logs only.
