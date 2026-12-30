# From zero to SOC analyst: a free 30 day plan

From the video "5 free sites to become a SOC analyst. In this order." About 45 minutes a day, no money, no experience needed. With Claude as your coach if you like (`SKILL.md` in this folder), it works without Claude too.

A SOC analyst (security operations center) is the person who reads the alarms of a company and finds out: is this an attack, or not?

30 days don't make you an analyst. They give you the basics, a first report you can show, and an honest answer to the question "do I like this work?"

## Days 1 to 7: Linux, like a game
Site: [OverTheWire, Bandit](https://overthewire.org/wargames/bandit/)

- Start at level 0. Every level hides the password of the next one.
- Two levels a day are enough. Stuck for 20 minutes? Read the hint on the page, then `man` and the name of the command.
- Write every new command in a notebook, in your own words.
- Done when: you can find a file, read it and search in it without looking it up.

## Days 8 to 14: what a SOC does
Site: [LetsDefend](https://letsdefend.io), plan "Basic"

- Start with the free course SOC Fundamentals, then Network Fundamentals and Windows Fundamentals.
- After each lesson, explain it out loud in three sentences. If you can't, read it again.
- Done when: you can say what a SIEM is, what a false alarm is, and what you do first when an alarm rings.

## Days 15 to 21: be the detective
Site: [KC7](https://kc7cyber.com)

- Free cases in the browser. You get the logs of a company and you ask questions with KQL, a search language that analysts use at work too.
- Make an account, guest progress is not saved.
- Two or three beginner cases are plenty. After each one write five lines: who, what, when, how, what next.
- Done when: you can filter a table by a name and by a time without help.

## Days 22 to 26: see it from the other side
Site: [PortSwigger Web Security Academy](https://portswigger.net/web-security)

- One subject a day, only the easiest labs ("Apprentice"): path traversal, access control, authentication, SQL injection, cross-site scripting.
- After each lab, answer one question: what would this look like in a log?
- Only attack the labs of the site. The same thing on somebody else's website is a crime.

## Days 27 to 30: your first real report
Site: [Malware Traffic Analysis](https://malware-traffic-analysis.net/training-exercises.html)

- Take a new exercise, for example [Easy as 123](https://www.malware-traffic-analysis.net/2026/02/28/index.html). You are the analyst, one Windows computer is infected, and you have the recording of its traffic.
- You need [Wireshark](https://www.wireshark.org) (free). A good first filter: `http.request or tls.handshake.type eq 1`
- **These recordings can contain real malware.** Open them in a virtual machine, best Linux. Never on your work computer, and never run a file you find inside.
- Write one page: which computer, which user, when, what happened, what to do now. Then compare it with the answers on the site.
- This page is the first piece of your portfolio.

## Then
- Do one exercise a week and keep the reports.
- Read job offers for "SOC analyst" or "security analyst" in your city, and count which words come back. Learn the top three.
- TryHackMe is good too. Its free part has many rooms, its complete SOC path needs a paid plan (as of April 2026).

Checked on 30 December 2026. Free offers change, look at the site before you plan. We are not paid by any of these sites. Not affiliated with Anthropic.
