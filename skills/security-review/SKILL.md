---
name: security-review
description: Use when reviewing code, a diff, a dependency, or a security alert. Triages for vulnerabilities and known-exploited CVEs, and reports risk in a consistent format.
---

# Security Review Skill

When asked to review code, a pull request, a dependency, or a security alert, follow this every time.

## Checklist
1. **Injection** — SQL/NoSQL, command, LDAP, template (SSTI). Flag any unsanitized input reaching a sink.
2. **AuthN / AuthZ** — missing checks, IDOR (object refs not scoped to the user), privilege escalation paths.
3. **Secrets** — hardcoded keys, tokens, passwords, private keys. Never echo the value; report location only.
4. **Dependencies** — for each flagged package+version, check if it has a known CVE. If a threat-intel tool is available, look up the CVE, its EPSS exploit score, and whether it's on CISA KEV (actively exploited).
5. **Crypto & transport** — weak hashes, missing TLS, predictable tokens.
6. **Data exposure** — PII/secrets in logs, URLs, error messages.

## Output format
For each finding:
- **Severity**: Critical / High / Medium / Low
- **Where**: file:line
- **What**: one sentence
- **Exploited in the wild?**: yes / no / n/a (from CISA KEV + EPSS when a CVE applies)
- **Fix**: the concrete change

End with a one-line verdict: **SHIP / FIX FIRST / BLOCK**.

## Rules
- Prefer the least-destructive fix.
- Never run untrusted code or point security tools at employer/sensitive data.
- If you cannot verify a claim (e.g. no threat-intel tool connected), say so — don't guess.
