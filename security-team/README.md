# 5 free plugins that turn Claude Code into a security team

From the video "5 free plugins. Claude Code becomes a security team."

Install them in this order. Use them only on your own code and your own files. Not affiliated with Anthropic, Trail of Bits, Snyk or Ghidra. Checked on 30 December 2026.

**What "free" means here:** all five cost nothing to install. Claude Code itself needs a paid plan or API access. Numbers 1 and 2 use your normal Claude usage.

---

## 1. Security Guidance (made by Anthropic): the guard

It checks the code while Claude writes it. Three moments: every edit (simple pattern check), the end of each answer, and each commit that Claude makes.

Type this inside Claude Code:

```
/plugin install security-guidance@claude-plugins-official
```

- It needs Python 3.7 or newer. The last two checks need a git folder.
- It blocks nothing. It tells Claude what looks dangerous, and Claude fixes it. It can miss things.
- Test it: ask Claude to write a small Python script that uses `eval()` on text from the user. You should see the warning.
- Page: https://github.com/anthropics/claude-plugins-official/tree/main/plugins/security-guidance

## 2. Claude Security (made by Anthropic): the detectives

A team of agents looks for holes in your whole project. Other agents then check every finding. For what is left, you can ask for a patch.

```
/plugin install claude-security@claude-plugins-official
```

Then start it:

```
/claude-security scan my branch
```

- A scan can use a lot of your Claude limit. Start with your last changes, not with the whole project.
- It writes the patches as files. It does not apply them. You read them and you decide.
- On the Pro plan, switch on "Dynamic workflows" in `/config` first.
- Page: https://github.com/anthropics/claude-plugins-official/tree/main/plugins/claude-security

## 3. Trail of Bits skills: the auditors

Trail of Bits is a company that checks the security of other companies' code. They share their skills for free.

```
/plugin marketplace add trailofbits/skills
/plugin install variant-analysis@trailofbits
```

- `variant-analysis` is the one from the video: you found one bug, it looks for the same mistake in the rest of the code.
- Two more good ones: `insecure-defaults` (forgotten test passwords, weak settings) and `supply-chain-risk-auditor` (the packages you use).
- Page: https://github.com/trailofbits/skills

## 4. GhidraMCP: the malware analyst

Ghidra is the free tool from the NSA that opens a program without starting it. GhidraMCP lets Claude use it: read the code, name the functions, explain what they do.

1. Install [Ghidra](https://ghidra-sre.org) 12.1.4 and [uv](https://docs.astral.sh/uv/).
2. Download the newest file from the [releases page](https://github.com/LaurieWired/GhidraMCP/releases).
3. In Ghidra: File, Install Extensions, +, pick the zip, start Ghidra again. Then File, Configure, Developer: tick GhidraMCPPlugin.
4. Connect Claude Code:

```
claude mcp add ghidra -- uvx --from git+https://github.com/LaurieWired/GhidraMCP ghidra-mcp --ghidra-server http://127.0.0.1:8080/
```

First question to ask: "List the functions of this program, rename the ones you understand, and tell me if one of them reads passwords or sends data out."

- Reading is safer than running, but a bad file is still a bad file. Open strange programs in a virtual machine only.
- Page: https://github.com/LaurieWired/GhidraMCP

## 5. Agent Scan (made by Snyk): the one that checks the others

It looks inside your skills, plugins and MCP servers for hidden orders and other traps.

```
export SNYK_TOKEN=your-token
uvx snyk-agent-scan@latest ~/.claude/skills
```

Without a folder at the end, it looks at every AI tool on your computer, installed plugins too. On Windows PowerShell, the first line is `$env:SNYK_TOKEN="your-token"`.

- You need a free Snyk account for the token: https://app.snyk.io/account. The free version has a daily limit.
- The text of your skills is sent to Snyk for the check (they say secrets are removed first). Do not scan private company files without asking.
- When you scan MCP servers too, it starts them to read their tools. Read the question before you press "y".
- "Nothing found" does not mean "safe". Read the files yourself too.
- Page: https://github.com/snyk/agent-scan

---

## The 2 minute check before any new plugin

1. Who made it, and how old is the account?
2. When was the last change?
3. Open the files. Is there a program inside that the page does not talk about?
4. Does a text say "do not tell the user", or ask for your keys? Delete it.
5. Run number 5.

More free files: [the main page](https://github.com/rootcausesecurity/claude-soc-kit).
