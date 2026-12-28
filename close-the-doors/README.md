# Close the five doors

The list from the video "5 doors AI hackers try first". Use it on your own computer and your own accounts, or where you are allowed to.

Two ways:

- **With Claude Code (5 minutes).** Copy the file `SKILL.md` of this folder to `~/.claude/skills/close-the-doors/SKILL.md`, open Claude Code and write: `check my five doors`. Claude only looks. It changes nothing until you say yes to one single step.
- **By hand.** Use the table below.

| | Door | How to see it | How to close it |
|---|---|---|---|
| 1 | The factory key: a default password | Make a list: router, camera, printer, network drive, admin pages. Did you ever change the password? If you don't know, the answer is no. | Change it before the device goes online. A long one, different for each device. |
| 2 | The forgotten door: a test page open to everybody | Linux: `sudo ss -tlnp` <br> Mac: `sudo lsof -nP -iTCP -sTCP:LISTEN` <br> Windows (PowerShell): `Get-NetTCPConnection -State Listen \| Sort-Object LocalPort` | `127.0.0.1` means only your computer can knock. `0.0.0.0`, `[::]` or `*` means the network can. Nobody needs it? Stop the program. |
| 3 | The ghost: a dormant account | Linux: `lastlog` or `last` <br> Windows: `Get-LocalUser \| Select-Object Name, Enabled, LastLogon` <br> Company: ask for every account without a login in 90 days. | Linux: `sudo usermod -L -e 1 NAME` <br> Windows (as administrator): `Disable-LocalUser -Name NAME` |
| 4 | The key under the mat: a token in a file | `gitleaks dir . --redact -v` (free: https://github.com/gitleaks/gitleaks) | Cancel the token first, on the site that made it. Then make a new one. Deleting the line is not enough: copies stay in the history. |
| 5 | The broken lock: a missing update | Ubuntu, Debian: `apt list --upgradable` <br> Mac: `softwareupdate -l` <br> Windows: `winget upgrade`, plus Windows Update | Install it. Start with what the internet can reach. The security team of the European Union says: within one day. |

## Can you see somebody at the door?

Do you run a website? This counts who knocks, and how often:

```
awk '{print $1}' access.log | sort | uniq -c | sort -rn | head
```

A human asks for a few pages a minute. A machine asks for hundreds. Search engines are machines too, so look at what it asks for: `/admin`, `/.env` and `/backup.zip` are not normal reading.

## Good to know

- `usermod -L` alone locks only the password. A login with an SSH key still works. That is why there is `-e 1`: the whole account ends.
- No key found by gitleaks does not mean there is no key. It knows the common shapes.
- Never try passwords on a device that is not yours. Not even "just to see".

## Where this comes from

- CERT-EU, the security team of the European Union's institutions, 16 December 2026: https://cert.europa.eu/blog/close-the-doors-before-the-break
- FBI, 13 November 2026: https://www.ic3.gov/CSA/2026/261113.pdf

Free. Not affiliated with Anthropic. More: https://github.com/rootcausesecurity/claude-soc-kit
