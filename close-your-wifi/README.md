# Close your Wi-Fi in 10 minutes

From the video "3 commands crack your Wi-Fi. 3 settings stop them." Free, by hand or with Claude (`SKILL.md` in this folder). Only for your own router.

## Look first: what does your Wi-Fi use now?

- Windows: `netsh wlan show interfaces` and read the line **Authentication**
- Mac: hold Option, click the Wi-Fi icon, read **Security**
- Linux: `nmcli -f ACTIVE,SSID,SECURITY dev wifi`
- Android: Settings, Wi-Fi, your network, **Security**

| You see | It means |
|---|---|
| WPA3 | Good. Nobody can take the guessing home. |
| WPA2 | Fine only with a long random password. Do step 1 today. |
| WPA, TKIP, WEP or Open | Change it now. |

## The 3 settings from the video

Open your router's page (the address is on the sticker, often 192.168.1.1), then Wi-Fi or Wireless security.

**1. Five random words as the password**
- Pick them by chance, with dice: https://www.eff.org/dice. Not a sentence, not a song, not your street.
- 8 digits: about 2 minutes on one rented graphics card. Five random words: more than 500,000 years on the same card.
- Never a phone number or a date. That is the first list anybody tries.

**2. WPA3**
- Choose "WPA3-Personal". If an old device can't connect, choose "WPA2/WPA3" (mixed).
- Mixed mode is a compromise: devices that still use WPA2 can still be recorded, so step 1 stays important.
- No WPA3 in the menu? Update the router first. Still nothing: WPA2 (AES) with step 1 is OK, and look for WPA3 when you buy the next one.

**3. Protected management frames (PMF, also called 802.11w)**
- Set it to "Required", or "Capable" / "Optional" if an old device has problems. With WPA3-Personal only, it is already on.
- It stops the fake "disconnect" message that throws your phone off. It does not stop every fake access point.

## 4 more, if you have 5 minutes left

- Turn WPS off (the push button and the PIN).
- Change the password of the router's own page. It is not the same as the Wi-Fi password.
- Update the router and turn automatic updates on.
- Put visitors and smart devices on the guest network.

After changing the password every device asks for the new one once. That is normal.

## Where the numbers come from

- CyberArk, 26 October 2021: 5,000 networks in one city, more than 70% opened, mostly passwords of 8 to 10 digits. https://www.cyberark.com/resources/threat-research-blog/cracking-wifi-at-scale-with-one-simple-trick
- 8 digits in about 2 minutes: test of 2025 on one rented card, 758,100 guesses a second. https://yurichev.com/blog/wifi/
- Five random words: my own calculation, 7,776 words to choose from, five times, at that same speed.
- WPA3 and protected frames: Wi-Fi Alliance. https://www.wi-fi.org/node/7323

Not affiliated with Anthropic.
