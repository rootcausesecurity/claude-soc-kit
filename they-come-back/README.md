# They come back

From the video "3 commands hackers use to come back. Throw them out." Free, by hand or with Claude (`SKILL.md` in this folder). Every check only reads. Only for your own Linux servers.

You found the hacker, you stopped his program, you restarted the server. Tomorrow he is back. Here are three places to look, and what a clean answer looks like.

## Trick 1: one more line in your login file

The hacker adds one line to `~/.profile` or `~/.bashrc`. Every time you log in, his program starts again.

You: Linux keeps a clean copy of these files in `/etc/skel`. Compare.

```
diff /etc/skel/.profile ~/.profile
```

No answer = no change. A line that starts with `>` is a line that was added. (Red Hat, Rocky, Fedora: the file is called `.bash_profile`.)

All users at once:

```
for h in /home/*; do for f in .profile .bash_profile .bashrc .bash_logout; do
  [ -f "$h/$f" ] && [ -f "/etc/skel/$f" ] && sudo diff "/etc/skel/$f" "$h/$f" | grep '^>' | sed "s|^|$h/$f  |"
done; done
```

`root` has its own clean copy on Ubuntu and Debian: `sudo diff /usr/share/base-files/dot.profile /root/.profile`, and the same with `dot.bashrc` and `/root/.bashrc`.

Many lines are normal: your own aliases, Node, Rust, Conda. Look for the line that nobody can explain: a hidden folder, a name you don't know, `curl`, `base64`, an `&` at the end.

## Trick 2: a file that every program reads first

The hacker writes one path in `/etc/ld.so.preload`. From now on almost every program loads his library first. Then `ls`, `cat` and `ps` can show you what HE wants.

You: use a program that doesn't load libraries. A static `busybox` has everything inside.

```
sudo apt install busybox-static
busybox cat /etc/ld.so.preload
```

"No such file or directory" is the good answer: on a normal server this file does not exist. A few products for monitoring or security use it, so ask before you delete. If `busybox` shows a line and the normal `cat` does not, somebody is hiding it from you.

- Is your busybox really static? `file $(which busybox)` must say "statically linked".
- Same trick in the settings: `grep -rs LD_PRELOAD /etc/environment /etc/profile /etc/profile.d ~/.profile ~/.bashrc`

## Trick 3: a fake `top` in front of the real one

`top` shows what is running. The hacker puts his own `top` in a folder that Linux searches first. It shows everything, except him.

You: ask which one you are using.

```
which top
```

Good: `/usr/bin/top`. Not good: a folder with a dot in front (`/bin/.local/bin`), `/tmp`, `/dev/shm`.

The tools hackers like to replace, all at once:

```
for p in top ps ls ss lsof ldd crontab netstat; do which $p; done | grep -v '^/usr/bin/\|^/bin/[a-z]*$\|^/usr/sbin/'
```

Empty is good. Then ask your package manager if the real files were changed:

```
sudo dpkg --verify procps coreutils lsof cron libc-bin | grep '^..5'      # Ubuntu, Debian
sudo rpm -V procps-ng coreutils lsof cronie glibc-common | grep '^..5'    # Red Hat family
```

Empty is good. A `5` in the answer means: this is not the file you installed.

## If you find something

1. Don't delete it and don't restart: you would lose the traces.
2. Write down the time, the path and the line. Take a snapshot if you can.
3. Take the server off the network, keep it running, and call the person responsible for security.
4. He had the rights to write there, so one line is never the whole story. The safe end is a new server from a clean image, with new keys.

## What these checks can't do

- A hacker inside the kernel can lie to `busybox` too. Then only a look from outside helps: the disk on another machine, or the network.
- Nothing found does not mean nobody is there.

## Where it comes from

- perfctl, a real Linux malware: login file `~/.profile`, a library that loads before the others, and its own `top`, `ldd`, `lsof` and `crontab`. When somebody logs in, it stops its noisy work and waits. Aqua Nautilus, 3 October 2024. https://www.aquasec.com/blog/perfctl-a-stealthy-malware-targeting-millions-of-linux-servers/
- Quasar Linux (QLNX), 2026: a line in `.bashrc` and a library in `/etc/ld.so.preload`. Trend Micro, 4 May 2026. https://www.trendmicro.com/en/research/26/e/quasar-linux-qlnx-a-silent-foothold-in-the-software-supply-chain.html
- MITRE ATT&CK: T1546.004 (login files), T1574.006 (preload), T1574.007 (PATH). https://attack.mitre.org/techniques/T1546/004

Not affiliated with Anthropic.
