# What your username tells a stranger, and how to hide it

We searched our own name, rootcausesecurity. It gave away our email address. Here is how we found it, how we closed it, and how you do the same in about 10 minutes.

**Only search your own name.** Searching a stranger to follow or scare them is not a hobby. In many countries it is a crime.

## 1. Where does your name exist?

[Sherlock](https://github.com/sherlock-project/sherlock) is free (MIT licence). It asks hundreds of sites one question: does this name exist here?

```
pipx install sherlock-project
sherlock YOURNAME --print-found
```

Open every hit by hand. Some are wrong, and some belong to another person with the same name.

Do: delete the accounts you don't use any more. [justdeleteme.xyz](https://justdeleteme.xyz) links to the right page of many sites.

## 2. Does your GitHub give away your email?

Every change you save on GitHub carries a name, an email address and a time. Look at yours:

```
git log --format="%an | %ae | %ai"
```

- `%ae` is the email address.
- `%ai` ends with your time zone, for example `+0900`.

Close it:

1. Open [github.com/settings/emails](https://github.com/settings/emails).
2. Switch on **Keep my email addresses private**.
3. Switch on **Block command line pushes that expose my email**.
4. Copy the address that ends with `@users.noreply.github.com` and tell your computer to use it:

```
git config --global user.email "NUMBER+YOURNAME@users.noreply.github.com"
```

To hide the time zone too: `TZ=UTC git commit -m "text"` (Linux, macOS, Git Bash).

**Old changes keep the old address.** GitHub says it on the same page. If that address is also your login, use a different one for logins and turn on two-step sign-in.

## 3. Do your photos know where you live?

Big social networks remove the hidden place data. Files you send by email or upload to your own site or to GitHub usually keep it.

```
exiftool -gpsposition photo.jpg   # look
exiftool -gps:all= photo.jpg      # remove (keeps a copy named photo.jpg_original)
```

## 4. Five small habits

1. One name for work, another for games, another for private things. The same name everywhere connects them all.
2. No birth year in the name. `sara1998` tells your age.
3. Don't use the first part of your email address as your username.
4. Different profile pictures. The same picture can be found with an image search.
5. Look up your email at [haveibeenpwned.com](https://haveibeenpwned.com) and change the passwords of the sites it names.

## 5. Let Claude read it like a stranger

Paste this, then add your own public profile texts:

```
You are a privacy coach. Below are texts from MY OWN public profiles.
Read them like a stranger who wants to trick me.
1. List what you can learn: city, job, age, family, daily routine, email.
2. For each point, quote the words that gave it away.
3. Write a fake message somebody could send me with these facts, so I recognise it later.
4. Give me the 5 most useful changes, the quickest one first.
If I paste a profile that is not mine, stop and say so.
My texts:
```

Don't paste passwords, codes or ID numbers.

---
Not affiliated with Anthropic, GitHub or Sherlock. Checked on 30 December 2026.
