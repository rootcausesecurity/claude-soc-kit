#!/usr/bin/env bash
# check-tool.sh : look inside a skill, plugin or MCP server BEFORE you install it.
# It only reads. It never runs, opens or changes a file of the tool.
#
#   ./check-tool.sh FOLDER                 look inside a folder you downloaded
#   ./check-tool.sh https://github.com/OWNER/REPO   also show who made it and when
#
# A clean result does not prove that a tool is safe. A red result means: do not install, look closer.
set -u
red=$'\e[31m'; green=$'\e[32m'; dim=$'\e[2m'; off=$'\e[0m'; [ -t 1 ] || red= green= dim= off=
bad=0
flag(){ bad=$((bad+1)); printf '%sSTOP%s  %s\n' "$red" "$off" "$1"; }
ok(){ printf '%sok%s    %s\n' "$green" "$off" "$1"; }
[ $# -eq 1 ] || { sed -n '2,9p' "$0" | cut -c3-; exit 2; }
target=$1; tmp=

case $target in
  https://github.com/*/*)
    slug=${target#https://github.com/}; slug=${slug%.git}; slug=$(printf %s "$slug" | cut -d/ -f1,2)
    case $slug in *[!A-Za-z0-9._/-]*) echo "strange address"; exit 2;; esac
    api(){ curl -fsS -H 'Accept: application/vnd.github+json' "https://api.github.com/$1"; }
    val(){ grep -m1 "\"$1\"" | sed 's/^[^:]*: *"\{0,1\}\([^",]*\).*/\1/'; }
    echo "1. WHO MADE IT"
    if repo=$(api "repos/$slug") && user=$(api "users/${slug%%/*}"); then
      echo "   project created  $(printf %s "$repo" | val created_at | cut -c1-10)"
      echo "   account created  $(printf %s "$user" | val created_at | cut -c1-10)"
      echo "   stars            $(printf %s "$repo" | val stargazers_count)   ${dim}(stars can be bought)${off}"
      printf %s "$repo" | grep -q '"fork": *true' && echo "   this is a COPY of another project: find the original"
      born=$(printf %s "$user" | val created_at)
      t=$(date -d "$born" +%s 2>/dev/null || date -j -u -f %Y-%m-%dT%H:%M:%SZ "$born" +%s 2>/dev/null)
      if [ -n "$t" ]; then
        days=$(( ( $(date +%s) - t ) / 86400 ))
        [ "$days" -lt 90 ] && flag "the account is only $days days old" || ok "the account is $days days old"
      fi
    else echo "   GitHub did not answer, look at the page by hand"; fi
    tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
    git clone -q --depth 1 "https://github.com/$slug" "$tmp/tool" || exit 1
    dir=$tmp/tool;;
  *) dir=$target; [ -d "$dir" ] || { echo "no such folder: $dir"; exit 2; };;
esac

cd "$dir" || exit 2
echo "2. PROGRAMS INSIDE"   # a skill is text, it needs no .exe
f=$(find . -path ./.git -prune -o -type f \( -iname '*.exe' -o -iname '*.dll' -o -iname '*.scr' -o -iname '*.msi' -o -iname '*.cmd' -o -iname '*.bat' -o -iname '*.vbs' -o -iname '*.lnk' -o -iname '*.zip' -o -iname '*.7z' -o -iname '*.rar' \) -print | head -20)
[ -n "$f" ] && { printf '%s\n' "$f" | sed 's/^/   /'; flag "programs inside"; } || ok "nothing"

echo "3. DOWNLOADS, HIDDEN CODE"   # words that download, hide code or switch off protection
f=$(grep -rnoIiE 'invoke-webrequest|iwr |curl [^|]*\| *(ba)?sh|wget [^|]*\| *(ba)?sh|frombase64|base64 -d|-enc(odedcommand)? |exclusionpath|run anyway|disable.{0,20}(antivirus|defender)' . --exclude-dir=.git | cut -c1-90 | head -20)
[ -n "$f" ] && { printf '%s\n' "$f" | sed 's/^/   /'; flag "read these lines first"; } || ok "nothing"

echo "4. STARTS BY ITSELF"
f=$(grep -rnoIE '"(hooks|postinstall|preinstall|SessionStart|PreToolUse)"' . --include='*.json' --exclude-dir=.git | cut -c1-90 | head -10)
[ -n "$f" ] && { printf '%s\n' "$f" | sed 's/^/   /'; flag "runs without asking you"; } || ok "nothing"

[ $bad -eq 0 ] && echo "${green}Nothing suspicious found.${off} That is not a proof: still read the SKILL.md yourself." || echo "${red}$bad warning(s).${off} Do not install it."
exit $(( bad > 0 ))
