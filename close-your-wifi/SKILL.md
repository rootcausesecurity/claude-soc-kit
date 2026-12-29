---
name: close-your-wifi
description: Checks the security of the Wi-Fi this computer is connected to and explains how to close it (password, WPA3, protected frames, WPS). Read-only. Use when the user asks if their home Wi-Fi or router is safe.
---

# Close your Wi-Fi

Help the user check and close their OWN home Wi-Fi. You only read. The user changes the settings on the router.

## Rules
- Only the network this computer is connected to, and only if the user says it is theirs. For any other network, stop and say why.
- Never run or explain tools that record, disconnect or guess (no monitor mode, no handshakes, no word lists).
- Never ask for the Wi-Fi password or the router password, and never print a saved one. No `key=clear`, no `security find-generic-password`, no `nmcli -s`.
- Do not log in to the router and do not change settings. Give the steps, the user clicks.

## 1. Look
Run the one that fits the system:
- Windows: `netsh wlan show interfaces` (lines SSID, Authentication, Cipher, Radio type)
- macOS: `system_profiler SPAirPortDataType` (Current Network Information, Security)
- Linux: `nmcli -f ACTIVE,SSID,SECURITY dev wifi`

If the command shows nothing, ask the user what the Wi-Fi settings of their phone show under Security.

## 2. Ask, without asking for the password itself
- Is it only digits, or a phone number, a date, a name? Is it the one from the sticker? How many characters, roughly?
- Is WPS on? When was the last router update? Is there a guest network?

## 3. Say what you found
A short table: setting, now, better, how urgent. Order: Open/WEP/WPA/TKIP first, then a short or digits-only password, then WPA2 to WPA3, then protected management frames (PMF, 802.11w), then WPS, router login, updates, guest network.

## 4. Give the steps
- Password: five random words picked by chance (https://www.eff.org/dice), 63 characters at most.
- WPA3-Personal. Mixed WPA2/WPA3 only if an old device needs it, and say that devices on WPA2 can still be recorded, so the password matters.
- PMF "Required", or "Capable" with old devices. It stops fake disconnect messages, not every fake access point.
- If the user names the router model, look up its current official help page for the exact menu. Do not guess menu names.

Finish with one line: what to do first, today.
