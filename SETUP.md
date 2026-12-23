# Turn Claude Into a SOC Analyst — Setup Cheat Sheet
### Root Cause Security

Claude out of the box is smart but blind to live threats. Give it three things.

---

## 1. Connectors (MCP servers)

**Threat-intel MCP** — live CVE lookup, EPSS exploit scores, CISA KEV (known-exploited), MITRE ATT&CK, Shodan, VirusTotal.
**GitHub MCP** — Claude reviews your repos for vulnerabilities before you ship.

Add them to `.mcp.json` in your project (see `.mcp.json` in this kit). You'll need free API keys:
- Shodan → https://account.shodan.io
- VirusTotal → https://www.virustotal.com (API key in your profile)
- GitHub → a personal access token (read-only is enough)

> ⚠️ Any community MCP server is third-party code touching security APIs. **Read it before you run it**, use your own keys, and never point it at employer or sensitive data.

## 2. A Skill

A **Skill** is a markdown file Claude loads automatically when a task matches it — so it triages the same way every time. Drop `skills/security-review/SKILL.md` (in this kit) into your skills folder. Now "review this PR" always runs your checklist and flags known-exploited CVEs.

## 3. The payoff

Ask Claude:
> "Is CVE-2026-1234 being exploited in the wild?"

It checks CISA KEV + the EPSS score + Shodan exposure and answers in seconds — with a patch recommendation. That's not a chatbot. That's a tier-one analyst that never sleeps.

---

**Want the full build walkthrough?** Follow **Root Cause Security**.
