# Claude → SOC Analyst Kit

**Free Claude files from the videos:** [save-your-limit](save-your-limit) (your Claude limit lasts longer), [check-before-install](check-before-install) (check a skill before you install it), [ask-before-delete](ask-before-delete) (Claude asks before it deletes), [check-my-claude](check-my-claude) (5 things hackers check in your Claude), [hacker-hunter](hacker-hunter) (5 free tools, links and setup), [close-the-doors](close-the-doors) (the 5 doors hackers try first, checked in 5 minutes), [close-your-wifi](close-your-wifi) (check your router in 10 minutes), [find-the-hidden](find-the-hidden) (find a hacker who hides on your Linux server), [windows-tells](windows-tells) (3 checks for your Windows computer), [round-two](round-two) (3 hacker tricks on Linux, 3 answers), [zero-to-analyst](zero-to-analyst) (free 30 day plan to become a SOC analyst), [thirty-tools](thirty-tools) (30 Claude security tools checked, the 10 to keep), [soc-interview](soc-interview) (30 SOC interview questions with answers), [hide-your-name](hide-your-name) (what your username tells a stranger), [security-team](security-team) (5 free plugins that make Claude Code a security team), [they-come-back](they-come-back) (3 places where a hacker leaves a way back on Linux), [what-a-link-knows](what-a-link-knows) (see what one link learns about you), [first-three-commands](first-three-commands) (one alarm for your web server), [google-yourself](google-yourself) (find your own traces and remove them), [files-leaving](files-leaving) (one alarm when your server sends too much). Not affiliated with Anthropic.

Everyone uses Claude to write code. This kit turns it into a **security analyst** that checks live threat intelligence and reviews your code before you ship.

It's three small pieces:

| Piece | File | What it does |
|---|---|---|
| **Threat-intel + GitHub connectors** | [`.mcp.json`](.mcp.json) | Gives Claude live CVE lookup, EPSS exploit scores, CISA KEV (known-exploited), MITRE ATT&CK, Shodan, VirusTotal — plus read access to your repos. |
| **A security-review Skill** | [`skills/security-review/SKILL.md`](skills/security-review/SKILL.md) | Makes Claude triage code/PRs the same way every time and flag known-exploited CVEs. |
| **Setup walkthrough** | [`SETUP.md`](SETUP.md) | Step-by-step: keys, where files go, the payoff. |

## The payoff

Ask Claude:

> "Is CVE-2026-1337 being exploited in the wild?"

It checks **CISA KEV** + the **EPSS** score + **Shodan** exposure and answers in seconds — with a patch recommendation. That's not a chatbot. That's a tier-one analyst that never sleeps.

## Quick start

1. Copy [`.mcp.json`](.mcp.json) into your project (Claude Code reads it as `.mcp.json`). Add your own free API keys.
2. Drop [`skills/security-review/SKILL.md`](skills/security-review/SKILL.md) into your skills folder.
3. Follow [`SETUP.md`](SETUP.md) for the details.

## ⚠️ Read before you run

- Any community MCP server is **third-party code** touching security APIs. **Read it before you run it.**
- Use **your own** API keys, with the least scope that works.
- **Never** point these tools at employer systems or sensitive/production data. This kit is for your own learning lab.
- These are **examples** — not the only way to do this. Swap in whatever connectors and tools you prefer.

---

Built by **Root Cause Security** — defensive security, pentesting & scam breakdowns, all in an isolated lab.
▶️ YouTube / TikTok / Instagram: **@rootcausesecurity**
