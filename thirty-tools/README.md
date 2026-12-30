# 30 Claude security tools, checked on 30 December 2026

**How I checked:** licence, stars and last update of all 30, and the full page of the 10 to keep. I did **not** install or audit them. Read a tool before you trust it, start read-only, and never connect it to your employer's systems without a yes.

"MCP" is the plug that connects Claude to another program. A "skill" is a file with instructions that Claude follows.

## Keep these 10

| # | Tool | What it does | How to start | Careful |
|---|---|---|---|---|
| 1 | [Wazuh MCP Server](https://github.com/alokemajumder/Wazuh-MCP-Server) | Ask your SIEM about alerts, agents and weak spots | Docker + Wazuh 4.8 or newer, quick start on its page | Read-only by default. 14 tools can act (block, isolate): leave them off |
| 2 | [VirusTotal MCP](https://github.com/w0h1v/mcp-virustotal) | Look up a hash, link, IP or domain | Node 20+, your own VirusTotal key, npm package `@burtthecoder/mcp-virustotal` | A link VirusTotal does not know is sent to it. No private links. 4 requests a minute on the public tier |
| 3 | [CVE MCP Server](https://github.com/mukul975/cve-mcp-server) | How bad is a CVE, and is it already used in attacks (NVD, EPSS, CISA KEV) | Python 3.10+, no key needed | What you look up goes to those public services |
| 4 | [817 security skills](https://github.com/mukul975/Anthropic-Cybersecurity-Skills) | Ready instructions: log analysis, threat hunting, incident response | `npx skills add mukul975/Anthropic-Cybersecurity-Skills` | Community project, **not** made by Anthropic. Some skills teach attacks: only on your own systems. Do not load all 817, pick a few |
| 5 | [GhidraMCP](https://github.com/LaurieWired/GhidraMCP) | Read a program's code with Claude inside Ghidra (free) | Ghidra + Python 3.10+, steps on its page | It can rename things in your project. Open malware only in a virtual machine |
| 6 | [JADX AI MCP](https://github.com/zinja-coder/jadx-ai-mcp) | The same for Android apps | JADX + its plugin | No login on it. Never start it with `--host 0.0.0.0` |
| 7 | [Trail of Bits skills](https://github.com/trailofbits/skills) | Code audit methods from a security audit company | In Claude Code: `/plugin marketplace add trailofbits/skills`, then `/plugin menu` | About 40 plugins. Take the 2 or 3 you need |
| 8 | [Security Review by Anthropic](https://github.com/anthropics/claude-code-security-review) | Lists the holes in your code changes | Already in Claude Code: `/security-review` | The GitHub version is "not hardened against prompt injection": trusted pull requests only |
| 9 | [SkillSpector by NVIDIA](https://github.com/NVIDIA/SkillSpector) | Scans a skill **before** you install it, 71 patterns | `uv tool install --python 3.13 git+https://github.com/NVIDIA/skillspector.git` then `skillspector scan ./my-skill/ --no-llm` | Without the AI part it is a quick check. A low score is not a promise |
| 10 | [Agent Scan by Snyk](https://github.com/snyk/agent-scan) | Finds hidden orders and poisoned tools in what your AI already uses | Snyk token + uv, then `uvx snyk-agent-scan@latest` | A scan can start your MCP servers. Use a sandbox for ones you do not trust |

**Only have 10 minutes?** Do 8 and 9. No key, no server.

## 8 good ones, but...

- [IDA Pro MCP](https://github.com/mrexodia/ida-pro-mcp): needs IDA Pro (paid). The free IDA does not work.
- [Binary Ninja MCP](https://github.com/fosdickio/binary_ninja_mcp): needs Binary Ninja.
- [radare2 MCP](https://github.com/radareorg/radare2-mcp): good if you already know radare2.
- [Shodan MCP](https://github.com/w0h1v/mcp-shodan): IP lookups are fine with a key, searches with filters need a paid plan.
- [promptfoo](https://github.com/promptfoo/promptfoo): for people who build their own AI app.
- [garak by NVIDIA](https://github.com/NVIDIA/garak): tests AI models, not networks.
- [Cisco MCP Scanner](https://github.com/cisco-ai-defense/mcp-scanner): checks MCP servers, the basic check needs no key.
- [Awesome MCP Security](https://github.com/Puliczek/awesome-mcp-security): a reading list, not a tool.

## 6 that attack

HexStrike AI, Claude-Red, Pentest AI Agents, Burp AI Agent, Metasploit MCP, Claude-OSINT.

They are made for paid security tests. No links here on purpose. Without written permission from the owner of the system, using them can be a crime.

## 6 to skip

| Tool | Why | Take this instead |
|---|---|---|
| MCP for Security (cyproxio) | Closed in March 2026 | - |
| Semgrep MCP | Closed, moved into Semgrep | The normal [Semgrep](https://github.com/semgrep/semgrep) |
| Splunk MCP (livehybrid) | Closed | The official Splunk MCP Server on Splunkbase |
| WireMCP | Last change July 2025 | - |
| Volatility MCP (Gaffx) | Last change July 2025 | - |
| BloodHound MCP (MorDavid) | Last change June 2025, no licence | - |

An old tool is not always a bad tool. But a security tool that nobody repairs is a risk you do not need.

---
Made by [Root Cause Security](https://github.com/rootcausesecurity). Independent, not affiliated with Anthropic or with any of these projects. For your own systems only.
