# 30 SOC interview questions, with short answers

For your first job as a SOC analyst (Tier 1). Free.

How to use it: read the question, look away, answer out loud. Then compare.
An interviewer wants to hear **how you think**, not a perfect sentence. A good shape for almost every answer is:

> **What it is → what I check → what I do → who I tell**

These are our own practice questions, not a leaked list from a company. Every company has its own rules, so in a real job their playbook comes first.

---

## The 3 from the video

**1. It is 3 a.m. The office printer connects to another country, every 60 seconds. Why?**
A printer has very few reasons to do that alone at night. Same address, same time between calls: this looks like *beaconing*, malware that calls home to its *command and control* (C2) server.
I check: where it connects to, which port, how much data, since when, and if other machines talk to the same address.
I do: isolate the printer or block the traffic, keep the logs, and open an incident.
*Strong answer adds:* "Some printers call their maker for updates or toner, so I check the address first."

**2. The same false alarm comes 50 times a day. Do you ignore it?**
Never. If everybody ignores alert 1 to 50, nobody sees number 51, the real one. I find out why it fires, and I ask for the rule to be fixed (*alert tuning*).
The exception must be **narrow**: this user **and** this machine, not "ignore this alert".
Example: the backup account reads thousands of files every night from the backup server. I filter that account *from that server only*. If the same account does it from a laptop, the alert still comes.

**3. Ransomware on a computer. Do you pull the plug?**
Not first. I cut the **network** (cable, Wi-Fi, or isolation in the EDR), so it cannot spread, and I leave the machine on. The memory can hold the running program, its connections, sometimes even keys. All of it is gone when the power goes.
*Strong answer adds:* "If I cannot take it off the network, then I do power it down, to stop the spread." That is also what the CISA ransomware guide says.

---

## Basics

**4. What is the difference between an event, an alert and an incident?**
An event is anything that happened (a login). An alert is an event a rule found interesting. An incident is an alert we checked, and it is a real problem.

**5. True positive, false positive, false negative?**
True positive: the alert is right. False positive: the alert is wrong, nothing bad happened. False negative: something bad happened and no alert came. The last one is the most dangerous, because nobody is looking.

**6. IDS and IPS?**
An IDS sees and warns. An IPS sits in the traffic and can also block. A wrong block can stop real work, so blocking rules need more care.

**7. SIEM and EDR?**
A SIEM collects logs from many places and lets you search and alert on them. An EDR sits on each computer, sees processes and files, and can isolate the machine.

**8. IOC and TTP?**
An IOC is a trace: a hash, an address, a domain. Easy to change for the attacker. A TTP is how they work: "Word starts PowerShell". Hard to change. Good detections look for behaviour, not only for traces.

**9. What is MITRE ATT&CK, and how do you use it?**
A public list of what attackers really do, sorted by goal (initial access, persistence, lateral movement...). I use it to name what I see and to guess what comes next.

**10. What happens when you type a web address and press Enter?**
DNS turns the name into an address, the computer opens a TCP connection, TLS makes it private, then HTTP asks for the page. An analyst can find traces at each step: DNS logs, firewall logs, proxy logs.

**11. TCP and UDP?**
TCP makes a connection first (SYN, SYN-ACK, ACK) and checks that everything arrives. UDP just sends. Many SYN with no answer can be a port scan.

**12. Hashing and encryption?**
Encryption can be reversed with the key. A hash cannot be reversed, it is a fingerprint. I use a hash to check if a file is known, without uploading the file itself.

---

## Logs

**13. Which Windows events do you know?**
4624 login worked. 4625 login failed. 4688 a process started. 4698 a scheduled task was created. 4720 a user was created. 1102 the security log was cleared. The last one is almost never normal on a workstation.

**14. Logon type 3 and type 10?**
Type 3 comes over the network, like a shared folder. Type 10 is Remote Desktop. Type 2 is a person at the keyboard.

**15. 200 failed logins, then one that works. What do you think?**
Maybe guessing, and it succeeded. I check: one account or many? One address or many? What did that session do after the login? If I cannot explain it fast, I ask to disable the account and end its sessions.

**16. Many accounts, one failed login each. What is it?**
*Password spraying*: one common password tried on many accounts, slowly, so no account gets locked.

**17. What does Sysmon give you that normal Windows logs do not?**
More detail: process start with hash and parent (event 1), network connections per process (event 3), files created (event 11), DNS queries (event 22).

**18. Word starts PowerShell. What happened?**
A document almost never needs PowerShell. Probably a macro or an exploit ran code. I read the full command line, look at what PowerShell started and where it connected, isolate the machine, and look for the same mail in other mailboxes.

**19. What do you look for in DNS logs?**
Very long or random names, a lot of queries to one strange domain, domains that are only a few days old. Long random names under one domain can be data that leaves through DNS (*DNS tunnelling*).

**20. The time in two logs does not match. Why does it matter?**
Without the same clock you cannot say what came first. I check the time zones, put everything in UTC, and write it in the timeline.

---

## Situations

**21. A user says "I clicked on the link". What do you do first?**
I thank them, because people who fear punishment stay silent. Then: did they type a password, or open a file? Password: reset it and end the sessions. File: isolate the computer. Then I search who else got the mail and remove it.

**22. How do you check a suspicious mail?**
The real sender and the reply address, SPF, DKIM and DMARC results, where the links really go, the attachment in a sandbox. I never open it on my own machine.

**23. You find a strange file. Do you upload it to VirusTotal?**
I search the **hash** first. An upload can be downloaded by others, and the file may hold company data, or tell the attacker that we found it.

**24. The CEO's laptop shows an alert. The CEO has a meeting in 5 minutes. What now?**
Same steps as for everyone, but I call my lead at once. I say the risk in one sentence, and the person who is allowed to decide takes the decision. I write down who decided and when.

**25. Ten alerts at the same time. Which one first?**
The one with the biggest damage if it is real: an important machine, an admin account, an attack that still runs. Not the oldest one. I also look if several alerts are the same story.

**26. When do you escalate?**
When it is real and bigger than my playbook, when I need rights that I do not have, or when my time for this alert is over. I give: what, where, when, what I already checked, what I think.

---

## You

**27. Tell me about something you built or solved.**
Take one small real thing: a home lab, a training case, a report. What was the problem, what did you do, what did you learn. One minute.

**28. You do not know the answer to a question. What do you say?**
"I do not know that one. This is how I would find out." Then say how. Inventing an answer is the worst choice: in a SOC, a wrong sure answer costs more than a question.

**29. How do you stay up to date?**
Name two sources that you really read, and one thing you learned this month. For example the CISA list of vulnerabilities that are used in real attacks (KEV).

**30. Do you have questions for us?**
Yes. "How many alerts does one analyst handle in a shift?" "Who fixes the rules?" "What does a good first six months look like?" The answers tell you if it is a good team.

---

## Practise with Claude

Copy this into Claude (or another assistant):

```
You are a friendly but strict interviewer for a Tier 1 SOC analyst job.
Ask me ONE question at a time from the list below. Wait for my answer.
After each answer: give a score from 0 to 5, say one thing that was good,
one thing that was missing, and ask one short follow-up question.
Do not give me the answer before I try.
After 10 questions: my total, my 3 weak subjects, and what to practise this week.
If I say something wrong, correct it clearly.

[paste the questions here]
```

An assistant can be wrong too. If its correction sounds strange, check it in the official documentation.

---

Sources for the facts: CISA #StopRansomware Guide (isolate first, power down only if you cannot disconnect, keep volatile evidence), Microsoft documentation (event numbers, logon types), Sysmon documentation, MITRE ATT&CK.

Made by Root Cause Security. Not affiliated with Anthropic, Microsoft or MITRE. Nobody can promise you a job, but you can walk in prepared.
