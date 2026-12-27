#!/usr/bin/env bash
# ask-first.sh : Claude Code shows every command to this file BEFORE it runs.
# Deleting for ever -> Claude must ask you. Deleting your whole disk or home folder -> always no.
# It only reads the text of the command. It runs nothing.
input=$(cat)
cmd=$(printf '%s' "$input" | tr '\n' ' ' | sed -n 's/.*"command" *: *"\(\([^"\\]\|\\.\)*\)".*/\1/p')
[ -n "$cmd" ] || cmd=$input
has(){ printf '%s' "$cmd" | grep -qiE -- "$1"; }
say(){ printf '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"%s","permissionDecisionReason":"%s"}}\n' "$1" "$2"; exit 0; }

# never: the whole disk or the whole home folder
has 'rm +(-[a-z-]+ +)+([^;|&]* )?(/|~/?|\$HOME/?|/\*|~/\*)( |$|;|&)' && say deny "ask-first: this would delete your whole disk or home folder. Stop and tell the user."
has 'mkfs|dd [^|;]*of=/dev/' && say deny "ask-first: this would erase a disk. Stop and tell the user."

# ask: things that do not come back
has '(^|[^a-z0-9_.-])(rm|shred|unlink|rmdir) |find .* -delete|-exec +rm|remove-item|(^|[;&| ])del +/|rmtree|unlinksync' && say ask "ask-first: this deletes files. /rewind does not bring back files deleted by a command."
has 'git +([^;|&]* )?(reset +--hard|clean +-|push +[^;|&]*(--force|-f( |$))|branch +-D|checkout +-- |stash +(drop|clear))' && say ask "ask-first: this throws away git work."
has 'drop +(table|database|schema)|truncate +|delete +from|flushall|dropdatabase' && say ask "ask-first: this deletes data in a database."
has 'terraform +([^;|&]* )?destroy|kubectl +([^;|&]* )?delete|docker +([^;|&]* )?(volume +rm|system +prune|compose +down.*-v)|volumedelete|-X *delete|--request +delete|aws +.*(delete|terminate|rb )|gcloud +.*delete|railway +.*(delete|down)' && say ask "ask-first: this deletes something on a server."
exit 0
