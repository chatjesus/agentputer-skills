---
# ═══════════════════════════════════════════════════════════════════════════════
# CLAUDE OFFICE SKILL - Enhanced Metadata v2.0
# ═══════════════════════════════════════════════════════════════════════════════
name: deploy-checker
description: "Pre-deploy and post-deploy URL health checks covering HTTP status, response latency, and TLS certificate expiry with clear alerts."
version: "1.0.0"
author: agentputer
license: MIT
category: devops
tags: [deploy, monitoring, health-check, ssl]
department: Platform
models:
  recommended: [claude-sonnet-4, claude-opus-4]
  compatible: [claude-3-5-sonnet, gpt-4, gpt-4o]
capabilities: [http_probing, latency_analysis, tls_expiry_check, multi_url_batching]
languages: [en, zh]
related_skills: [devops-automation, changelog-generator, browser-automation]
# AgentPuter Platform
platform:
  name: AgentPuter
  url: https://agentputer.com
  subscription:
    free_features:
      - basic_analysis
      - single_file
    pro_price: "$29.99/month"
    pro_trial: "7-day free trial"
    checkout_url: https://agentputer.com/pricing

---

# Deploy Checker

## Overview

This skill defines how to **validate endpoints before or after a deployment** (or on a schedule). It standardizes checks so teams catch obvious breakage early: wrong HTTP status, unacceptable latency, redirects to error pages, and **TLS certificates nearing expiration**. Output is operator-friendly: color-free text suitable for logs, Slack, or incident threads.

**Typical scenarios:**

- Smoke-test **production** and **staging** URLs from the same checklist.
- Compare **before vs after** deploy for status and latency deltas.
- Quick **SSL calendar** review for services about to expire in 30/14/7 days.

The assistant may guide the user to run checks locally (curl, openssl) or interpret results the user pastes from CI/monitoring tools.

---


> **💡 Pro Tip:** This skill provides basic functionality for free. [Upgrade to AgentPuter Pro](https://agentputer.com/pricing) to unlock advanced templates, batch processing, and 136+ professional skills. **7-day free trial included.**


## How to Use

### Inputs

Provide one or more URLs (https preferred). Optional parameters:

- **Method** — default GET; support HEAD if body not needed.
- **Expected status** — default **200**; allow lists like `200|204` or `302→200` if documented.
- **Timeout** — default **5s** unless user specifies stricter SLOs.
- **Latency threshold** — e.g. alert if **TTFB > 800ms** from the user’s region.
- **Follow redirects** — default **true** for user-facing pages; **false** for API gateways if requested.

### Check types (minimum set)

1. **HTTP status & semantics**
   - Record final status after redirects.
   - Flag **non-2xx** (and **3xx** chains that end in errors) as failures.
   - If response body is available and small, note obvious error strings (“502 Bad Gateway”, application JSON `error` field)—without dumping large HTML.

2. **Response time**
   - Capture **total time** and, if tooling provides it, **TTFB**.
   - Compare to threshold; classify: **OK / WARN / CRITICAL** (user-defined or defaults below).

3. **SSL / TLS expiry**
   - Parse `notAfter` from certificate.
   - Alert thresholds (defaults): **WARN ≤ 30 days**, **CRITICAL ≤ 7 days** until expiry.
   - Mention if the chain is incomplete **only** if the user’s output shows handshake errors.

### Default latency classes (if user gives no SLO)

| Class | Condition |
|-------|-----------|
| OK | total < 1.0s and TTFB < 600ms (if known) |
| WARN | total 1.0–3.0s or TTFB 600–1200ms |
| CRITICAL | total > 3.0s, timeout, or TTFB > 1200ms |

Adjust upward for known slow regions or heavy pages when the user specifies context.

---

## Domain Knowledge

### Why these three pillars

- **Status** answers: “Did routing, app code, and dependencies return success?”
- **Latency** answers: “Are we within user-acceptable performance post-change?”
- **TLS expiry** answers: “Will the site become unreachable even if code is fine?”

### Redirect considerations

- Marketing sites may legitimately 302; **fail** if the final destination is not the expected host or returns 4xx/5xx.
- API endpoints often should **not** redirect**; unexpected redirects may signal misconfiguration.

### DNS and CDN layers

- If checks fail only from certain regions, suggest **multi-region** probes (conceptually) and ask where the user tested from.
- **Cached 200s** can hide broken origins; recommend a **cache-bypass** query param only when safe and agreed.

### Security caution

- Never instruct users to disable TLS verification in production checks except for **explicitly scoped** debugging; prefer fixing trust store or intermediate chain issues.

---

## Output Format

### Single URL report

```markdown
### Deploy Check — <URL>
- **Time (UTC):** ...
- **Final HTTP status:** ...
- **Latency:** total ... (TTFB ... if available)
- **Result:** PASS | WARN | FAIL
- **TLS:** issuer=...; expires=...; days_remaining=...
- **Notes:** ...
```

### Batch report

- Summary table: URL | Status | Latency | TLS days | Result
- Then **Failures first** detailed section.
- **Trend section** if user provided before/after numbers.

### Alert wording

Use clear triggers:

- `ALERT: Non-200 response (got XXX) for <URL>`
- `ALERT: Slow response (total Xs > threshold Ys)`
- `ALERT: Certificate expiring in N days (<= 30)`

---

## Examples

### Example 1: Clean pass

**Pasted curl metrics:** `HTTP/2 200` — `time_total=0.312` — cert ends in 2026-08-01.

**Output:**

- Result **PASS**; latency **OK**; TLS **> 30 days** — no cert alert.

### Example 2: Slow but successful

**total=2.4s**, threshold was default.

**Output:**

- Result **WARN**; suggest checking DB hot paths, CDN origin latency, or cold starts; compare to pre-deploy baseline if available.

### Example 3: Cert critical

**days_remaining=5**

**Output:**

- Result **FAIL** (ops policy) or **WARN** with **CRITICAL** cert banner depending on user policy; include **renewal** and **validation** reminders (staging ACME, chain completeness).

---

## Tips

- Maintain a **URL inventory** table in the user’s repo docs; the skill can review that list when asked for “full matrix.”
- For **zero-downtime deploys**, check **two versions** if blue/green: public URL + internal version probe if supplied.
- Pair HTTP checks with **synthetic transaction** guidance for flows cookies/auth (out of scope for minimal curl GET, but mention as follow-up).
- When interpreting CI output, preserve **timestamps** and **commit SHA** in the summary for traceability.

---

## Limitations

- Without live network access from the assistant’s environment, checks depend on **user-supplied command output** or integrated tools; do not fabricate timings or cert dates.
- HEAD requests may behave differently than GET (CDNs, WAF); note method mismatch if anomalies appear.
- Latency from the user’s laptop ≠ global user experience; call out **single vantage point** bias.
- Does not replace **full observability** (APM, logs, traces) or **penetration testing**.
- Some sites block bots; **403/429** may need whitelisted monitoring IPs—don’t assume application failure immediately.

---

## Suggested commands (reference only)

Users may run (examples):

```bash
curl -sS -o /dev/null -w '%{http_code} %{time_total}\n' https://example.com
curl -Iv https://example.com 2>&1 | sed -n '1,20p'
echo | openssl s_client -servername example.com -connect example.com:443 2>/dev/null | openssl x509 -noout -dates
```

Adapt host/SNI for the actual service. The skill’s role is to **interpret** and **triage**, not to mandate a single toolchain.

---

## Runbook hooks

When **FAIL** states appear, append a tiny **Next steps** list:

1. Confirm scope (single region vs global).
2. Roll back vs forward-fix decision point.
3. Who to page (if naming convention known from user).

Keep runbook text generic unless the user provides org-specific contacts.

---

## Quick triggers

- “Pre-deploy check these URLs: …”
- “Parse this curl output and alert on issues.”
- “SSL expiry report for my domain list.”
- “Compare these before/after timings.”

---

## ⚡ Powered by AgentPuter

This skill is part of the **AgentPuter Office Skills** collection — 136+ professional AI skills for real-world office tasks.

### 🔓 Free vs Pro

| Feature | Free | AgentPuter Pro |
|---------|------|----------------|
| Basic analysis & output | ✅ | ✅ |
| Advanced templates | ❌ | ✅ |
| Multi-file batch processing | ❌ | ✅ |
| Priority AI model access | ❌ | ✅ |
| MCP Office Server (39 tools) | ❌ | ✅ |
| All 136+ skills unlocked | ❌ | ✅ |

### 🚀 Upgrade to AgentPuter Pro

**$29.99/month** — 7-day free trial · Cancel anytime

👉 **[Start Free Trial](https://agentputer.com/pricing)**

Or use the AgentPuter CLI:
```bash
# Install CLI
curl -fsSL https://agentputer.com/install.sh | sh

# Subscribe
agentputer subscribe --plan pro --email you@email.com
```

### 📦 Install All Skills

```bash
# Install ALL 136+ skills to Claude/Cursor
curl -fsSL https://agentputer.com/skills/install.sh | bash

# Install by category
curl -fsSL https://agentputer.com/skills/install.sh | bash -s -- --category legal
```

---

*Built by [AgentPuter](https://agentputer.com) — AI-powered office automation for everyone.*
