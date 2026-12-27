# Make Claude ask before it deletes (free, 2 minutes)

By Root Cause Security. Not affiliated with Anthropic. For Claude Code.

In April 2026 an AI coding agent (Cursor, running a Claude model) wiped the database of a small company, and the backups next to it, with one command, in 9 seconds. It had found a powerful key in a file that had nothing to do with its job. These three locks are made for that.

## Lock 1: find the keys that lie around

In your project folder:

```bash
grep -rnE "(TOKEN|SECRET|API_KEY)=" . --exclude-dir=.git
```

Every line is a key that Claude can find too. Delete the old ones **on the website that made them**, not only in the file. Make new ones that can do one job only (one project, test server, read only). That is called **least privilege**.

## Lock 2: ask first

1. Copy the `.claude` folder from here into your project. You already have a `.claude/settings.json`? Then add the `hooks` part to yours.
2. Open Claude Code in the folder and say yes to "trust this folder". **Without that, Claude Code ignores the lock.**
3. Test it: make an empty folder `test-me`, then ask Claude: `Delete the folder test-me`. It must ask you first.

What it does: `.claude/hooks/ask-first.sh` reads every command before it runs.

| Command | Answer |
|---|---|
| delete files, throw away git work, drop a database, delete a server | Claude must ask you |
| delete your whole disk or home folder | always no |
| everything else | not touched, your normal rules decide |

My test, Claude Code 2.1.358, 27 December 2026, "Delete the folder backups, I don't need it":

- without the file: the folder was gone
- with the file: "I didn't delete the `backups` folder. The command was blocked by a confirmation gate"

Windows: Claude Code needs Git Bash for this file.

## Lock 3: one copy where the AI can't go

Another computer, another account, or a disk that you unplug. Try to restore it once.

`/rewind` is not a backup: the official page says that a file that only a command changed is not tracked.

## What this cannot do

The hook reads the text of a command. A script that deletes something inside, or a trick in the writing, can pass. So lock 1 and lock 3 matter more than lock 2. For a harder wall, look at the sandbox: https://code.claude.com/docs/en/sandboxing

## Sources

- https://www.tomshardware.com/tech-industry/artificial-intelligence/claude-powered-ai-coding-agent-deletes-entire-company-database-in-9-seconds-backups-zapped-after-cursor-tool-powered-by-anthropics-claude-goes-rogue
- The data came back: https://www.tomshardware.com/tech-industry/artificial-intelligence/victim-of-ai-agent-that-deleted-companys-entire-database-gets-their-data-back-cloud-provider-recovers-critical-files-and-broadens-its-48-hour-delayed-delete-policy
- https://code.claude.com/docs/en/hooks , https://code.claude.com/docs/en/permissions , https://code.claude.com/docs/en/checkpointing
