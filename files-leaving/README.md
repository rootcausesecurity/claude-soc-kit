# Files that leave

From the video "3 commands hackers use to steal your files. 1 number gives them away." Free, by hand or with Claude (`SKILL.md` in this folder). Only for your own Linux servers.

## What he does

| Step | Tool | What it looks like |
|---|---|---|
| 1. Look for big backups | `find` | one list of every `.sql`, `.zip`, `.bak` |
| 2. Pack everything in one file | `tar`, 7-Zip, WinRAR | a boring name like `cache.tgz` |
| 3. Send it out | `rclone`, FileZilla, WinSCP | a normal copy tool, often under a new name |

All of these are normal tools. An antivirus has no reason to shout, and a new name hides them from a quick look. But one thing can't be hidden: the files have to go through your network card, and the network card counts.

## The number

Ubuntu, Debian:

```
sudo apt install vnstat
vnstat -d
```

Red Hat, Rocky, Fedora: `sudo dnf install vnstat` (EPEL) and `sudo systemctl enable --now vnstat`.

Look at the column `tx`: that is what your server SENT on each day.

```
          day        rx      |     tx
     ------------------------+------------
     2026-12-31   593.92 MiB |    1.00 GiB
     2027-01-01   675.84 MiB |    1.20 GiB
     2027-01-02   931.84 MiB |   76.30 GiB      <- why?
```

(Example numbers. vnstat starts counting on the day you install it, so install it today.)

## The alarm

After one week you know your normal number. Take about three times that number. Here it is 5 GiB a day:

```
vnstat --alert 3 3 d tx 5 GiB
```

It says nothing while everything is fine. Above the limit it prints "Alert limit exceeded!" and ends with exit status 1. So this line in `/etc/cron.d/upload-alarm` looks every ten minutes and writes a note in the system log:

```
*/10 * * * * root vnstat --alert 0 3 d tx 5 GiB || logger -t upload-alarm "more than 5 GiB sent today"
```

Read the notes: `journalctl -t upload-alarm --since today`. More than one network card? Add `-i eth0` (your card: `ip route show default`).

## The number is too high. And now?

1. First the boring reasons: a backup to another place, a big download by customers, a new video on your website. Ask before you panic.
2. Who is sending right now? `sudo ss -tnp state established` shows the address and the program. Is the program really what its name says? `sudo ls -l /proc/NUMBER/exe` shows where it lives.
3. Nobody can explain it: take the server off the network (pull the cable, or close the network in the panel of your provider). Do not switch it off, do not delete anything: you need the traces.
4. Call the person responsible for security. Personal data of customers can mean a legal deadline (72 hours in the EU).

## What this can't do

- It counts bytes, it does not read them. 5 GiB can be a theft or a holiday video.
- A slow thief who sends a little every day stays under the limit.
- A hacker who becomes root can change the numbers on this machine. The numbers of your provider or your firewall are outside: compare them.

## Where it comes from

- The DFIR Report, 29 June 2026: more than 75 GB sent to a server of the attacker, in two sessions of several hours. https://thedfirreport.com/2026/06/29/from-bing-search-to-ransomware-bumblebee-and-adaptixc2-deliver-akira-3/
- NCC Group, 27 May 2021: rclone found under the name `svchost.exe`; look for a spike of outgoing traffic to one address. https://www.nccgroup.com/research/detecting-rclone-an-effective-tool-for-exfiltration/
- Huntress, cases of February 2026: a backup tool renamed to `winupdate.exe`. https://www.huntress.com/blog/data-exfiltration-threat-actor-infrastructure-exposed
- Google Threat Intelligence, 16 March 2026: suspected data theft in 77% of the ransomware cases they looked at. https://cloud.google.com/blog/topics/threat-intelligence/ransomware-ttps-shifting-threat-landscape
- The commands were tested with vnStat 2.12 on Ubuntu 24.04 on my own machine.

Not affiliated with Anthropic.
