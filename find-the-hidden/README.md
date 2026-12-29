# Find the hidden hacker

From the video "3 commands hackers use to disappear. See them anyway." Free, by hand or with Claude (`SKILL.md` in this folder). Every check only reads. Only for your own Linux servers.

## First, today: switch the second diary on

It is called process accounting. It writes down every program that ends: name, user, time. It only knows what happens AFTER you switch it on.

- Ubuntu, Debian: `sudo apt install acct` (it starts by itself)
- Red Hat, Rocky, Fedora: `sudo dnf install psacct`, then `sudo systemctl enable --now psacct`
- Test it: run `ls`, then `sudo lastcomm | head`

Good to know: it keeps program names, not the words typed after them, and it stops writing when the disk is almost full.

## Trick 1: he tells the server to forget his history

The hacker: `unset HISTFILE`. Nothing he types is saved.

You:
- What did the web user run? `sudo lastcomm --user www-data | head -40` (the web user should almost never run `tar`, `id` or a shell)
- Empty or redirected history files: `sudo find /root /home -maxdepth 2 -name '.*_history' -ls` (size 0, or a link to `/dev/null`, needs a question)

## Trick 2: he gives his file an old date

The hacker: `touch -r index.php thumb.php`. His file now shows the date of an old one.

You:
- One file: `stat thumb.php`, and compare **Modify** with **Change**. `touch` can't choose the Change time.
- A whole folder, old date but changed this week:

```
sudo find /var/www -type f -ctime -7 -mtime +30 -printf '%CY-%Cm-%Cd %CH:%CM  says %TY-%Tm-%Td  %p\n'
```

Not every line is a hacker: updates, backups and unzipped files also keep old dates. Look for the one file that nobody can explain.

## Trick 3: he takes the name of a system process

The hacker: `exec -a "[kworker/0:3]" ./update`. In the list his program looks like the real ones.

You: real kernel threads have parent 2 (kthreadd). This shows names in brackets with another parent:

```
ps -eo pid,ppid,user,stat,args --no-headers | awk '$5 ~ /^\[/ && $4 !~ /Z/ && $1 != 2 && $2 != 2'
```

Empty is good. If a line appears, ask what it really is: `sudo ls -l /proc/THE_PID/exe`. A real kernel thread has no file there.

## If you find something

1. Don't delete it and don't restart: you would lose the traces.
2. Write down the time, the process number and the path. Take a copy of the disk or a snapshot if you can.
3. Take the server off the network, keep it running, and call the person responsible for security.

## What these checks can't do

- A hacker with root can change logs, move the clock or hide deeper. So send your logs to another machine, where he can't reach them.
- Nothing found does not mean nobody is there.

## Where it comes from

- BPFDoor, a real Linux backdoor, used all three tricks: Sandfly Security, 11 May 2022. https://sandflysecurity.com/blog/bpfdoor-an-evasive-linux-backdoor-technical-analysis/ . It used the names of ordinary services, not kworker.
- In use for about five years before that: CSO Online, May 2022. https://www.csoonline.com/article/3659802/stealthy-linux-implant-bpfdoor-compromised-organizations-globally-for-years.html
- Fake kworker names are still used in 2026: Eclypsium. https://eclypsium.com/blog/linux-malware-fake-kernel-threads/
- The tricks in MITRE ATT&CK: T1690, T1070.006, T1036.011. https://attack.mitre.org/software/S1161

Not affiliated with Anthropic.
