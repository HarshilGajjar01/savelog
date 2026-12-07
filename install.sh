#!/bin/sh
# Installs the savelog script plus the /savelog prompt for every AI agent found on this machine.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
bin=${SAVELOG_BIN_DIR:-$HOME/.local/bin}
mkdir -p "$bin" && cp "$here/bin/savelog" "$bin/savelog" && chmod +x "$bin/savelog"
echo "script  -> $bin/savelog"
case ":$PATH:" in *":$bin:"*) ;; *) echo "  note: add $bin to your PATH";; esac

body=$(awk 'f>=2{print} /^---$/{f++}' "$here/savelog.md")
put() { [ -d "$1" ] || return 0; mkdir -p "$1/$2"; cp "$here/savelog.md" "$1/$2/savelog.md"; echo "prompt  -> $1/$2/savelog.md"; }
put "$HOME/.claude"           commands   # Claude Code
put "$HOME/.codex"            prompts    # OpenAI Codex CLI
put "$HOME/.cursor"           commands   # Cursor
put "$HOME/.config/opencode"  commands   # opencode
if [ -d "$HOME/.gemini" ]; then          # Gemini CLI uses TOML
  mkdir -p "$HOME/.gemini/commands"
  printf 'description = "Save today'"'"'s work log to memory"\nprompt = """\n%s\n"""\n' "$body" > "$HOME/.gemini/commands/savelog.toml"
  echo "prompt  -> $HOME/.gemini/commands/savelog.toml"
fi
echo "Other agents: paste savelog.md as a prompt, or just run 'savelog'."
