# Google yourself

From the video "3 Google searches hackers use on you. Three ways to get out of them." Free, by hand or with Claude (`SKILL.md` in this folder). Only for your own name, your own email, your own website.

Hackers don't start with code. They start with a search box. So be faster: search yourself first, in a private window.

## The list

Put your own details in. The quotes matter: they mean "exactly these words".

| Search | What it can find |
|---|---|
| `"Your Name"` | every page with your exact name |
| `"Your Name" "Your City"` | the real you, not somebody with the same name |
| `"your@email.com"` | old forums, lists, leaks that became web pages |
| `"0555 12 34 56"` (your number, also without spaces) | old ads, contact pages |
| `"Your Name" filetype:pdf` | old CVs, school lists, club papers |
| `"Your Name" filetype:doc OR filetype:docx OR filetype:xlsx` | lists somebody else put online |
| `"your username"` | old accounts you forgot |

And for your own website:

| Search | What it can find |
|---|---|
| `site:yoursite.com` | everything Google knows about it |
| `site:yoursite.com intitle:"index of"` | open folders, anybody can look inside |
| `site:yoursite.com filetype:pdf` | papers you forgot |
| `site:yoursite.com filetype:sql OR filetype:bak OR filetype:log` | backups and logs, this is urgent |
| `site:yoursite.com inurl:admin OR inurl:login` | login pages that strangers can find |

## Get out of it

1. **Your phone number, address or email is in the results:** Google's own page "Results about you" finds them and lets you ask for removal: https://myactivity.google.com/results-about-you . For adults, and not in every country yet. Newspapers and government pages stay.
2. **An old file or page is still there:** first delete it at the source (your account, or write to the owner of the page). Google only shows, it does not store the page. Then tell Google it is gone: https://search.google.com/search-console/remove-outdated-content (for pages that are not yours; for your own website use Search Console, "Removals").
3. **An open folder on your website:** Apache: one line in `.htaccess` (main folder): `Options -Indexes`. nginx: `autoindex off;`. Then open the folder address again: you want "403 Forbidden". (Tested on my own Apache.) Careful: this hides the list, not the files. Somebody who knows a file name can still open it, so move private files out of the website folder.
4. **A backup or a password file was open:** closing it is not enough. Somebody may have a copy. Change every password that was inside.

## Once a month

Ten minutes. Same list, same private window. Write down what is new.

## Where it comes from

- Google Help: "Find and remove personal info in Google Search results" https://support.google.com/websearch/answer/12719076 and "Refresh Outdated Content tool" https://support.google.com/webmasters/answer/7041154
- Huntress, "What Is Google Dorking?" https://www.huntress.com/cybersecurity-101/topic/google-dorking
- Fortune, 28 March 2016, quoting the Wall Street Journal: a hacker found the computer of a small dam near New York with a Google search (2013). https://fortune.com/2016/03/28/dorky-google-search-helped-hacker-bust-into-a-new-york-dam/

Not affiliated with Google or Anthropic.
