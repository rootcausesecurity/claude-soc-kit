# Check a skill before you install it (free, 30 seconds)

By Root Cause Security. Not affiliated with Anthropic. Works for skills, plugins and MCP servers.

## The 3 questions

1. **Who made it?** A new account, a copy of a known project, or a name with one letter different: stop.
2. **What is inside?** A skill is text, sometimes with small readable scripts. An `.exe`, a `.dll` or a locked ZIP has no place there.
3. **What does the guide say?** "Windows shows a warning? Click *More info*, then *Run anyway*": close the page.

## The script

`check-tool.sh` asks these questions for you. It only reads. It never runs or changes a file of the tool.

```bash
chmod +x check-tool.sh
./check-tool.sh FOLDER                          # a folder you downloaded
./check-tool.sh https://github.com/OWNER/REPO   # also: who made it, and when
```

Windows: run it in Git Bash or WSL. Mac and Linux: in the terminal.

Example, on a harmless test folder that I made for the video (the two "programs" are small text files):

```
2. PROGRAMS INSIDE
   ./bin/updater.exe
   ./bin/libcurl.dll
STOP  programs inside
3. DOWNLOADS, HIDDEN CODE
   ./README.md:3:Run anyway
STOP  read these lines first
4. STARTS BY ITSELF
ok    nothing
2 warning(s). Do not install it.
```

## What it cannot do

- **A clean result is not a proof.** It finds the common tricks, not every trick. New malware can pass it, the same way the trojan in the video passed three security checks.
- It cannot read bad instructions written in normal sentences. So open `SKILL.md` and read it yourself.
- A STOP is a question, not always a virus. Real projects also use hooks or installers.
- Yes, check this script too. It is about 60 lines of text.

## You already ran something strange?

1. Take the computer off the network. 2. From **another** device: sign out of all sessions of your Claude, GitHub and Google accounts, change the passwords, make new API keys. 3. Scan the computer, or better, reinstall it.

The Claude login on Windows and Linux is a file in the `.claude` folder, so treat that folder like a password.

## The true story behind the video

- AIR Security, 26 November 2026: fake "improved" copies of popular Claude skills. A real, signed Notepad++ updater, renamed, loads a bad `libcurl.dll` next to it (DLL sideloading). Three security checks said PASS. https://www.air.security/blog-posts/trojanpony
- Island, 20 July 2026: more than 800 fake skills and MCP servers, with "Run anyway" in the guide. https://www.island.io/blog/agentbaiting-how-800-fake-ai-skills-and-mcp-servers-delivered-malware
- Socket, 7 December 2026: a thief that copies the whole `.claude`, `.codex` and `.gemini` folders. https://socket.dev/blog/github-mops-stealer
