---
# ═══════════════════════════════════════════════════════════════════════════════
# CLAUDE OFFICE SKILL - Enhanced Metadata v2.0
# ═══════════════════════════════════════════════════════════════════════════════
name: investor-update
description: "Draft concise, professional investor update emails and reports with standard sections for monthly and quarterly cadences, KPIs, financials, challenges, and explicit asks."
version: "1.0.0"
author: agentputer
license: MIT
category: finance
tags: [investor, update, fundraising, reports]
department: Finance
models:
  recommended: [claude-sonnet-4, claude-opus-4]
  compatible: [claude-3-5-sonnet, gpt-4, gpt-4o]
capabilities: [narrative_framing, kpi_synthesis, risk_disclosure, fundraising_asks]
languages: [en, zh]
related_skills: [investment-memo, company-research, financial-modeling]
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

# Investor Update

## Overview

This skill produces **credible, investor-grade updates** for startups and growth-stage companies: the right **tone** (confident, transparent, concise), the right **structure**, and **numbers that match the story**. It supports **monthly** (lighter, operational) and **quarterly** (deeper, strategic) formats.

**Standard sections (always adapt to stage):**

1. **Highlights** — wins, momentum, proof points.
2. **KPIs** — core metrics with period comparison; define methodology briefly if non-obvious.
3. **Financials** — runway, burn, revenue (if applicable), cash position—only what user authorizes sharing.
4. **Challenges** — what is hard, what you are doing about it; no burying bad news.
5. **Ask** — specific help: intros, hiring, customer pilots, follow-on terms, expert advice.

The assistant **must not invent** financial figures or customer names. Use placeholders or ask for missing data.

---


> **💡 Pro Tip:** This skill provides basic functionality for free. [Upgrade to AgentPuter Pro](https://agentputer.com/pricing) to unlock advanced templates, batch processing, and 136+ professional skills. **7-day free trial included.**


## How to Use

### Inputs

- **Audience** — angels, seed fund, Series A+ board, strategic investor; relationship warmth.
- **Cadence** — monthly vs quarterly; **reporting period** dates.
- **Facts** — metrics table, narrative bullets, hiring changes, product shipped, pipeline (qualitative OK).
- **Tone** — default professional, concise; optional “founder voice” notes (short sentences, more personality).
- **Sensitivity** — what **cannot** be shared externally; mark **confidential** header if user requests.

### Monthly vs quarterly

| Aspect | Monthly | Quarterly |
|--------|---------|------------|
| Length | ~0.5–1 page email body | ~1–2 pages + optional appendix |
| KPI depth | Snapshot + MoM | MoM + QoQ trends, commentary |
| Strategy | Short “focus this month” | Themes, roadmap adjustments |
| Financials | High level (runway/burn) | More context on variance |

### Drafting order

1. **Highlights** from verified wins only.
2. **KPI table** with **prior period** and **notes** on definitions.
3. **Financials** block—if incomplete, list **explicit questions** instead of guessing.
4. **Challenges** paired with **mitigations**.
5. **Ask** with **one primary ask** and optional secondary.

---

## Domain Knowledge

### What investors scan for

- **Trajectory** — are key metrics improving, and is the story consistent with last update?
- **Runway and discipline** — burn vs milestones; capital efficiency.
- **Risk awareness** — thoughtful handling of setbacks builds trust.
- **Strategic clarity** — why this quarter’s priorities matter.

### Disclosure hygiene

- Separate **facts** vs **projections**; label projections explicitly.
- Avoid **unverifiable superlatives** (“best in class”) unless sourced.
- **Material events** (financing signed, major churn, key departures) should not be omitted if user includes them in inputs.

### Email vs PDF

- **Email** — subject line pattern: `[Company] Investor Update — Mar 2026`; scannable bullets; link to deck only if user provides.
- **PDF** — cover metadata, page numbers, consistent headings; optional **appendix** for charts.

### Fundraising-aware language

When user is **actively raising**, align **Ask** with stage-appropriate **use of funds** and **milestone de-risking**—without making regulatory claims (not legal advice).

---

## Output Format

**Email skeleton**

```text
Subject: [Company] Investor Update — [Period]

Hi everyone,

[1–2 sentence snapshot]

Highlights
- ...

KPIs ([definitions if needed])
| Metric | This period | Prior | Notes |
|--------|-------------|-------|-------|

Financials
- Cash / runway / burn / revenue (as provided)
- ...

Challenges & mitigations
- ...

Ask
- Primary: ...
- Secondary (optional): ...

Thanks,
[Name]
```

**Quarterly add-on:** short **CEO letter** paragraph (3–5 sentences) framing the quarter’s theme.

---

## Examples

**Example 1 — Seed SaaS monthly**

User provides MRR, logo churn count, cash, burn, two product launches.

Response: **Highlights** tied to launches; **KPI** table MRR + churn; **runway** months; **Challenge** enterprise sales cycle + **mitigation** pilot program; **Ask** intro to two named ICPs—user fills names.

**Example 2 — Pre-revenue quarterly**

User provides burn, headcount, technical milestone.

Response: emphasize **milestone proof**; **Financials** runway only; **Challenges** hiring; **Ask** advisor intro for **specific** domain—no fabricated metrics.

**Example 3 — Down quarter**

User explains pipeline slip and recovery plan.

Response: **transparent** KPI movement; **mitigations** concrete; **Ask** could be customer intros—not defensive tone.

---

## Tips

- Lead with **one sentence** that a busy GP can quote.
- Use **consistent metric definitions** month to month (e.g., “active users” definition).
- Put **bad news** before **Ask**—trust first.
- Offer optional **TL;DR** 3 bullets for mobile readers.
- If user is bilingual audience, offer **EN + ZH** versions only when requested (keep numbers identical).

---

## Limitations

- **Not legal, tax, or investment advice**; no guaranteed return language.
- **Cannot verify** user-supplied numbers—repeat them faithfully or flag inconsistencies user should reconcile.
- Does not replace **formal board materials** or **regulated disclosures**.
- No **fabricated** customer logos, revenue, or pipeline—use placeholders.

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
