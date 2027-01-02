# The first three commands

From the video "3 commands hackers type first. One command catches them all." Free, by hand or with Claude (`SKILL.md` in this folder). Only for your own Linux servers.

## What he asks

On test servers that wait for hackers, a visit takes about 20 seconds and about 20 commands. Some of the first questions:

| He types | He wants to know |
|---|---|
| `w` | Who is logged in? Is an admin here right now? |
| `nproc` | How many processor cores? Is this machine strong enough to mine coins? |
| `uptime` | How long since the last restart? "Up 400 days" means old updates and nobody watching. |

You type these commands too. Your WEB SERVER never does. That is the whole trick: watch the user of the web server, not the commands.

## The alarm: one rule

Ubuntu, Debian:

```
sudo apt install auditd
id -u www-data        # 33 on Ubuntu and Debian
sudo auditctl -a always,exit -F arch=b64 -S execve -F uid=33 -k webuser
```

Red Hat, Rocky, Fedora: auditd is already there, the user is `apache` or `nginx` (`id -u nginx`), use that number.

From now on Linux writes down every program that this user starts. To keep the rule after a restart, put the same line without the word `auditctl` in `/etc/audit/rules.d/webuser.rules` and run `sudo augenrules --load`.

## Look

```
sudo ausearch -k webuser --format text
```

The answer is plain English:

```
At 11:46:38 system, acting as www-data, successfully executed /usr/bin/w
At 11:46:38 system, acting as www-data, successfully executed /usr/bin/nproc
At 11:46:38 system, acting as www-data, successfully executed /usr/bin/uptime
```

Short list, counted:

```
sudo ausearch -k webuser -sv yes --raw | aureport -x --summary
```

Empty or always the same two or three programs is good. Some websites really start programs (ImageMagick, ffmpeg, git): write those down once, everything else is a question.

## If you see `w`, `nproc`, `uptime`, `id` or `sh` there

1. Don't restart and don't delete: you would lose the traces.
2. Look up the time in the log of your web server (`access.log`): which address called which page in that second?
3. Take the server off the network, keep it running, and call the person responsible for security.

## What this can't do

- It shows what happens AFTER you switch the rule on.
- A hacker who becomes root can delete the rule and the log. Send the log to another machine.
- Busy servers that start many programs write a lot. Look at the size of `/var/log/audit` after one day.

## Where it comes from

- SANS Internet Storm Center, 30 March 2026: 6 test servers, 1,206,566 visits, about 20 commands and about 20 seconds each. https://isc.sans.edu/diary/32840
- "Ghost Without Shell", 26 June 2026: 11 test servers, 177,622 visits in 15 days, `nproc` 6,053 times, `uptime` 3,619 times. https://arxiv.org/abs/2606.28006
- SANS Internet Storm Center, 15 January 2026: a real attacker looks who is logged in with `w`. https://isc.sans.edu/diary/32632
- The rule was tested on Ubuntu 24.04 on my own machine.

Not affiliated with Anthropic.
