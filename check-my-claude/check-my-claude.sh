#!/usr/bin/env bash
# check-my-claude.sh : the 5 places a hacker looks at in your Claude.
# It only READS. It changes nothing, it sends nothing, and it never shows a secret on the screen.
# Use:  bash check-my-claude.sh            (inside the project you want to check)
#       bash check-my-claude.sh ~/Downloads/free-project
C="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"; P="${1:-.}"; bad=0
ok()  { printf '  [ok]   %s\n' "$1"; }
look(){ printf '  [LOOK] %s\n' "$1"; bad=$((bad+1)); }

# 1. chats you shared: only you can see this list
echo '1. Shared chats'
echo '  [you]  Settings > Privacy > Shared chats'

# 2. the diary: every Claude Code session is a plain text file
echo '2. The diary'
S='sk-ant-[A-Za-z0-9_-]{10,}|gh[pousr]_[A-Za-z0-9]{30,}|github_pat_[A-Za-z0-9_]{30,}|AKIA[0-9A-Z]{16}|-----BEGIN [A-Z ]*PRIVATE KEY'
n=$(find "$C/projects" -name '*.jsonl' 2>/dev/null | wc -l | tr -d ' ')
k=$(grep -rlE --include='*.jsonl' -e "$S" "$C/projects" 2>/dev/null | wc -l | tr -d ' ')
if [ "$k" -gt 0 ]; then look "a secret key in $k of $n sessions"; else ok "no secret key found in $n sessions"; fi

# 3. the keys: a real key written inside a settings file ("${NAME}" is fine)
echo '3. The keys'
K='"[A-Za-z0-9_-]*(KEY|TOKEN|SECRET|PASSWORD|AUTHORIZATION)[A-Za-z0-9_-]*"[[:space:]]*:[[:space:]]*"[^"$]{8,}"'
f=0
for x in "$HOME/.claude.json" "$C/settings.json" "$P/.mcp.json" "$P/.claude/settings.json" "$P/.claude/settings.local.json"; do
  [ -f "$x" ] || continue
  m=$(grep -oiE "$K" "$x" 2>/dev/null | wc -l | tr -d ' ')
  [ "$m" -gt 0 ] && { look "$m key(s) inside $(basename "$x")"; f=1; }
done
[ $f = 0 ] && ok 'no key inside a settings file'

# 4. the blank check: Claude may run every command without asking
echo '4. The blank check'
f=0
for x in "$C/settings.json" "$P/.claude/settings.json" "$P/.claude/settings.local.json"; do
  [ -f "$x" ] || continue
  if tr -d '\n' < "$x" | grep -qE '"allow"[[:space:]]*:[[:space:]]*\[[^]]*"Bash(\(\*\)|\(:\*\))?"|"defaultMode"[[:space:]]*:[[:space:]]*"bypassPermissions"'; then
    look "$(basename "$x") allows every command"; f=1; fi
done
[ $f = 0 ] && ok 'no rule allows every command'

# 5. the gift: orders that this project brings with it
echo '5. The gift'
f=0
for x in "$P/.claude/settings.json" "$P/.claude/settings.local.json" "$P/.mcp.json"; do
  [ -f "$x" ] || continue
  while IFS= read -r l; do [ -n "$l" ] && { look "it runs: $l"; f=1; }; done < <(grep -oE '"command"[[:space:]]*:[[:space:]]*"[^"]*"' "$x" 2>/dev/null | sed -E 's/^"command"[[:space:]]*:[[:space:]]*"//; s/"$//' | cut -c1-90)
done
[ $f = 0 ] && ok 'this project brings no commands'

echo; echo "$bad to look at. Fixes: README.md"
