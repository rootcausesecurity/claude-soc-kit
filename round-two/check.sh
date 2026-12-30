#!/usr/bin/env bash
# Round two: three read-only checks for your OWN Linux computer.
# Usage: sudo bash check.sh [seconds to listen, default 60]
# It changes nothing: no file, no program, no setting.
SECS="${1:-60}"; MAX=50
case "$SECS" in (*[!0-9]*|'') echo "seconds must be a number"; exit 2;; esac
[ "$(id -u)" -eq 0 ] || echo "Tip: run it with sudo, or you only see your own programs."

echo; echo "== 1. Programs that run, but whose file was deleted"
if command -v lsof >/dev/null; then
  R=$(lsof -nP +L1 2>/dev/null | awk 'NR>1 && $4=="txt"')
  [ -n "$R" ] && echo "$R" || echo "nothing found"
else echo "lsof is missing: sudo apt install lsof"; fi

echo; echo "== 2. Files that nobody can delete (the little i), this can take a minute"
for d in /etc /root /home /tmp /var/tmp /dev/shm /var/spool/cron /usr/local /usr/bin /opt; do
  [ -d "$d" ] && lsattr -Ra "$d" 2>/dev/null
done | awk '$1 ~ /^[-a-zA-Z]+$/ && $1 ~ /i/ {print; n++} END {if(!n) print "nothing found"}'

echo; echo "== 3. Very long names in DNS (listening for $SECS seconds)"
if ! command -v tcpdump >/dev/null; then echo "tcpdump is missing: sudo apt install tcpdump"
elif [ "$(id -u)" -ne 0 ]; then echo "needs sudo"
else
  timeout "$SECS" tcpdump -l -n -i any 'dst port 53' 2>/dev/null |
  awk -v m="$MAX" '{for(i=1;i<NF;i++) if($i ~ /^[A-Z0-9]+\?$/){q=$(i+1); sub(/\.$/,"",q); all++; if(length(q)>=m && !s[q]++){print length(q)" letters: "q; n++}}}
  END {if(!n) print "nothing found"; print all+0" questions read"}'
fi
echo; echo "Nothing found does not mean nobody is there. See README.md."
