# check-my-claude

Hackers check 5 things in your Claude. Check them first.

The script only **reads**. It changes nothing, it sends nothing, and it never shows a secret on the screen. It is short: read it before you run it.

```bash
bash check-my-claude.sh                          # inside your project
bash check-my-claude.sh ~/Downloads/free-project # a project you just downloaded, BEFORE you open it with Claude
```

Mac and Linux: any terminal. Windows: Git Bash.

| | What the hacker looks for | How you fix it |
|---|---|---|
| 1 | **Shared chats.** Anyone with the link can read them. In July 2026 some were found on Google. | claude.ai > Settings > Privacy > Shared chats. Set the old ones to private. Copies that people already made stay out there. |
| 2 | **The diary.** Claude Code saves every session as plain text in `~/.claude/projects`, for 30 days by default. A key you pasted is in there. | Change that key first. Then `claude purge --dry-run` shows what would go, and `claude purge` deletes the history of one project on this computer. |
| 3 | **The keys.** A real API key written inside `.mcp.json` or `.claude.json`. | Write the name, not the key: `"API_KEY": "${API_KEY}"`. Keep the real one outside the project. |
| 4 | **The blank check.** A rule that allows every command: `"Bash"`, `"Bash(*)"` or `bypassPermissions`. | Type `/permissions` in Claude Code and remove it. Allow small things instead, for example `Bash(npm test:*)`. |
| 5 | **The gift.** A downloaded project can bring its own hooks and tools. They run after you click "I trust this folder". | Read `.claude/settings.json` and `.mcp.json` first. If you don't understand a command in there, don't open the project. |

What it cannot do: it knows the most common key formats, not all of them. "No key found" is a good sign, not a guarantee.

Sources
- Where Claude Code keeps its files: https://code.claude.com/docs/en/claude-directory
- Shared chats: https://support.claude.com/en/articles/16762437-public-links-for-shared-chats and https://techcrunch.com/2026/07/27/psa-your-claude-shared-chats-and-artifacts-may-have-ended-up-on-google/
- Malware that copies the whole `.claude` folder: https://socket.dev/blog/github-mops-stealer
- Project files that ran commands (fixed since): https://research.checkpoint.com/2026/rce-and-api-token-exfiltration-through-claude-code-project-files-cve-2025-59536/

Not affiliated with Anthropic. For your own computer only.
