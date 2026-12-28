# Turn Claude into a hacker hunter: 5 free things

The five tools from the video, with the links, the setup and one first question for each. All five are free. They work with Claude Code.

You do not need all five. Start with number 1, it takes two minutes.

| | Tool | What Claude can do with it |
|---|---|---|
| 1 | VirusTotal | check a link, a file, a domain or an IP address |
| 2 | 818 security skills | follow the steps of a security analyst |
| 3 | SkillSpector, by NVIDIA | check a skill before you install it |
| 4 | CVE MCP server | tell you which security hole to fix first |
| 5 | Wazuh MCP server | read the alarms of your own computers |

## 1. The magnifying glass: VirusTotal

Official: https://github.com/VirusTotal/virustotal-mcp

```
claude mcp add --transport http virustotal https://ai.virustotal.com/mcp
```

Open Claude Code, type `/mcp`, choose virustotal, sign in in the browser.

Ask: `Use VirusTotal to check this link before I open it: ...`

Careful: zero alarms does not mean safe, a new trap has no report yet. And never send private files: what you submit is shared with other security people.

## 2. The library: 818 security skills

https://github.com/mukul975/Anthropic-Cybersecurity-Skills (a community project, not made by Anthropic)

```
git clone https://github.com/mukul975/Anthropic-Cybersecurity-Skills.git
```

Do not install all 818. Check the one you need with number 3, read it, then copy its folder:

```
mkdir -p ~/.claude/skills
cp -r Anthropic-Cybersecurity-Skills/skills/analyzing-email-headers-for-phishing-investigation ~/.claude/skills/
```

The dog from number 3 barks at this one too. Open it and see why, it is good practice.

Ask: `Check the headers of this email. Is it a phish?`

Careful: some of these skills are attack guides. Use them only on systems you own or are allowed to test.

## 3. The dog: SkillSpector, by NVIDIA

https://github.com/NVIDIA/SkillSpector

```
uv tool install --python 3.13 skillspector
skillspector scan ./the-skill --no-llm
```

A whole folder of skills at once, with a report:

```
skillspector scan ./skills --recursive --no-llm --report markdown=report.md
```

What happened when I let it loose on all 818 (version 2.14.0, pattern check only, 28 December 2026): 269 "do not install", 265 "caution", 284 "safe". I opened the ten with the worst result: no virus. One of them explains how to remove viruses. It names dangerous commands, so the dog barks. Analysts call that a false positive.

I did not open all 269. So a bark means: read it first. And silence does not mean it is safe.

## 4. The wanted list: CVE MCP server

https://github.com/mukul975/cve-mcp-server

```
git clone https://github.com/mukul975/cve-mcp-server.git
cd cve-mcp-server
python -m venv venv
source venv/bin/activate
pip install -e .
claude mcp add cve-mcp -- "$PWD/venv/bin/python" -m cve_mcp.server
```

On Windows: `venv\Scripts\activate`, and use the full path of `venv\Scripts\python.exe`.

It works without any key for the CISA list, the NVD and the EPSS score.

Ask: `Is CVE-2026-145459 used by real attackers? Should I fix it today?`

Why: more than 100,000 new holes were published in 2026. CISA added 383 to its list of holes that are used in real attacks. Fix those first.

## 5. The alarm: Wazuh

Wazuh itself, free and open source: https://wazuh.com
The connection to Claude: https://github.com/alokemajumder/Wazuh-MCP-Server

This one takes an evening. You need a Wazuh server (4.8 or newer) and Docker. Follow the Quick Start of the project, it gives you a token, then:

```
claude mcp add --transport http wazuh http://localhost:3000/mcp --header "Authorization: Bearer YOUR_TOKEN"
```

Ask: `Who logged in at 3 in the morning? Show me the alarms of last night.`

Careful: leave it read only, that is the default. Your logs go to Claude when you ask, so at work ask your company first.

## Three rules

1. Read it before you install it. That includes this page.
2. Only your own systems, or systems you are allowed to test.
3. Claude can be wrong. You decide, not the tool.

Checked on 28 December 2026. Not affiliated with Anthropic, NVIDIA, VirusTotal or Wazuh.
