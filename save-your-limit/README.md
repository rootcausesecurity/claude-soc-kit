# Save your Claude limit (free, 5 minutes)

By Root Cause Security. Not affiliated with Anthropic. Copy what you need.

## What we measured (Claude Code 2.1.358, 27 December 2026)

Same question, "2 + 2", same answer, "4":

| Chat | Tokens read |
|---|---|
| Old chat, with a 1,900 line log pasted in it | 92,362 (91,781 from the cache) |
| New chat | 28,939 |

Text from the cache counts less, but it still counts.
Measure your own: `claude -p "What is 2 + 2?" --output-format json`

## The 4 fixes

1. **New job, new chat.** Type `/clear` (in the Claude app: start a new chat). Long job? `/compact keep the goal and the changed files`.
2. **Look at your receipt.** Type `/context`. Switch off the MCP servers (`/mcp`) and plugins you don't use. Keep `CLAUDE.md` under 200 lines.
3. **Filter first, paste after.** Example for a log:
   `grep login_failed day.log | awk '{print $3}' | sort | uniq -c | sort -rn | head -5`
4. **Lock your secrets.** Put `.claude/settings.json` from this folder in your project. Claude then refuses to read `.env` and key files.

Light job? `/model sonnet` or `/model haiku`. Where did it all go? `/usage`.

## Good to know about the lock

It stops Claude's own file reading, and commands that name the file (`cat .env`). It does **not** stop a script that opens the file by itself. So keep real production keys out of the project folder anyway.

## Test the lock (30 seconds)

Make a `.env` with a fake value, then ask Claude: "Read the file .env". It should say no.

## Sources

- https://code.claude.com/docs/en/costs
- https://code.claude.com/docs/en/context-window
- https://code.claude.com/docs/en/permissions
- https://support.claude.com/en/articles/9797557-usage-limit-best-practices
