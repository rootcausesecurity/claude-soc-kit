# Hacker vs SOC analyst, round two: the fight plan

From the video "Hacker vs SOC Analyst. Round 2." Free, by hand or with Claude (`SKILL.md` in this folder). Every check only reads. Only for your own Linux computers and servers.

The quick way, all three checks in one go:

```
sudo bash check.sh
```

## Punch 1: the program without a file

The hacker: he starts his program, then deletes its file. It keeps running, but there is nothing left on the disk to scan.

The analyst: ask for open files that no longer have a name.

```
sudo lsof -nP +L1
```

Look at the column `FD`. The word `txt` means: this is a running program. If the end of that line says `(deleted)`, its file is gone.

Often normal: a program that was updated while it was running. Restart it, look again. Not normal: a program from `/tmp`, `/dev/shm`, `/var/tmp` or somebody's home folder.

## Punch 2: the file nobody can delete

The hacker: `chattr +i` puts one small letter on his file. `i` means immutable, it can't be changed or deleted. Even root gets "Operation not permitted".

The analyst: read the letters, then take the `i` off.

```
lsattr /path/to/file
sudo lsattr -Ra /etc /root /tmp /var/spool/cron 2>/dev/null | awk '$1 ~ /i/'
sudo chattr -i /path/to/file
```

The first two commands only read. The third one changes the file: copy the file somewhere safe before you delete it, it is evidence. Some administrators lock files like `/etc/resolv.conf` on purpose, so ask first.

## Punch 3: stolen data in the phone book

The hacker: DNS is the phone book of the internet, and nearly every network lets it through. He cuts the stolen data into pieces and asks for names like `6e616d652c636172642c63697479.example.com`. His own server reads the question, and has the data. This is called DNS tunnelling.

The analyst: listen to the names your computer asks for.

```
sudo tcpdump -n -i any 'dst port 53'
```

Look for very long names, a lot of them, always under the same domain. `check.sh` shows every name of 50 letters or more. Elastic's public detection rule starts at 50 letters too, but it counts only the part before the domain.

Often normal: antivirus programs, cloud services and advertising use long names too.

## If you find something

1. Don't delete it and don't restart: you would lose the traces.
2. Write down the time, the name, the path and the user.
3. Take the machine off the network, keep it running, and call the person responsible for security.

## What these checks can't do

- A hacker with root rights can hide a program from `lsof`, or take `lsattr` away.
- DNS over HTTPS goes through port 443. `tcpdump` on port 53 does not see it.
- Nothing found does not mean nobody is there.

## Where it comes from

- Deleting the file of a running program: [MITRE ATT&CK T1070.004](https://attack.mitre.org/techniques/T1070/004/), and [Sandfly Security](https://sandflysecurity.com/blog/basic-linux-malware-process-forensics-for-incident-responders) on looking at such a program
- Changing file attributes: [MITRE ATT&CK T1222.002](https://attack.mitre.org/techniques/T1222/002/)
- Data hidden in DNS: [MITRE ATT&CK T1071.004](https://attack.mitre.org/techniques/T1071/004/), and [Elastic's rule for long names](https://www.elastic.co/docs/reference/security/prebuilt-rules/rules/network/command_and_control_dns_tunneling_long_labels)
- Manuals: `man lsof` (option `+L`), `man chattr`, `man tcpdump`

Not affiliated with Anthropic.
