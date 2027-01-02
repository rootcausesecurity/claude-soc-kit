# What one link knows about you

From the video "You opened one link. I already know 5 things about you."

**Open it on your phone:** https://rootcausesecurity.github.io/claude-soc-kit/what-a-link-knows/

Yes, it is a link. Read the code first: it is one file, [index.html](index.html). It reads your own browser, shows you the result, sends nothing and saves nothing.

| # | What a page can learn | How | Who shares it |
|---|---|---|---|
| 1 | Your city | from your IP address | everybody, unless you use a VPN |
| 2 | Your phone | `Sec-CH-UA-Model`, or the user agent | Chrome on Android gives the exact model, an iPhone only says "iPhone" |
| 3 | Your battery | `navigator.getBattery()` | Chrome and Samsung Internet on Android, never an iPhone or Firefox |
| 4 | Your clock | `Intl.DateTimeFormat().resolvedOptions().timeZone` | almost every browser |
| 5 | Your fingerprint | a hidden canvas picture, hashed | Brave, Firefox, Safari and Tor Browser protect you better |

## For the analyst: the link shows you a harmless page

The criminal's server looks at the visitor first. A data centre, a VPN or a tool gets a normal shop, a recipe or an error 404. It is called cloaking. So look again the way a victim would:

1. From an isolated machine, never from your own.
2. First a plain visit: `wget -qO- https://THE-LINK`
3. Then as the victim: same country (a home connection there), same phone, same language, and the same referrer:
   `https_proxy=EXIT:3128 wget -qO- --user-agent="THE VICTIM'S BROWSER" --header='Sec-CH-UA-Model: "Pixel 9"' --header='Accept-Language: fr-FR' https://THE-LINK`
4. Two different pages for two visitors? That is your proof.
5. Block the name for everybody, for example in Unbound: `unbound-control local_zone THE-DOMAIN always_nxdomain`
6. Report it: the real company, the hosting provider, and Google Safe Browsing.

Some criminals also check the TLS fingerprint (JA3, JA4), so `wget` can still get the harmless page. A real browser in a sandbox is the next step.

Look only at links that were sent to you or to your company.

Sources: [Netcraft, 12 August 2026](https://www.netcraft.com/blog/detecting-cloaking-geofencing-evasion) · [Abnormal AI, 25 June 2026](https://abnormal.ai/blog/blacksite-aitm-phishing-kit-cloaked-gg) · [EFF on fingerprinting](https://ssd.eff.org/module/what-fingerprinting) · [MDN Battery API](https://developer.mozilla.org/docs/Web/API/Battery_Status_API) · [MDN Sec-CH-UA-Model](https://developer.mozilla.org/docs/Web/HTTP/Reference/Headers/Sec-CH-UA-Model)
