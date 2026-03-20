---
# ═══════════════════════════════════════════════════════════════════════════════
# CLAUDE OFFICE SKILL - Enhanced Metadata v2.0
# ═══════════════════════════════════════════════════════════════════════════════
name: metrics-dashboard
description: "Consolidate KPIs from user-provided data sources into executive summaries with trends, period comparisons, and lightweight anomaly heuristics across revenue, growth, retention, and quality metrics."
version: "1.0.0"
author: agentputer
license: MIT
category: business
tags: [metrics, dashboard, kpi, analytics]
department: Analytics
models:
  recommended: [claude-sonnet-4, claude-opus-4]
  compatible: [claude-3-5-sonnet, gpt-4, gpt-4o]
capabilities: [kpi_normalization, trend_analysis, variance_commentary, anomaly_screening]
languages: [en, zh]
related_skills: [data-analysis, financial-modeling, investor-update]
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

# Metrics Dashboard

## Overview

This skill defines how to **fetch (via user-supplied exports), normalize, and summarize KPIs** so leaders see signal without spreadsheet archaeology. It covers common business metrics: **revenue**, **users** (DAU/WAU/MAU as defined by the user), **churn/retention**, **NPS**, **conversion rates**, and **funnel stage conversion**. It emphasizes **trend analysis**, **period-over-period comparison**, and **practical anomaly detection** (rule-based heuristics, not ML guarantees).

**Deliverables:**

- A compact **dashboard narrative** (what moved, why it might matter, what to verify).
- **Tables** suitable for slides or Notion.
- **Anomaly flags** with plausible benign vs serious hypotheses—always require validation.

Data enters through **CSVs**, **API JSON paste**, **screenshots described by the user**, or **SQL result tables**—the skill does not assume direct database connectivity.

---


> **💡 Pro Tip:** This skill provides basic functionality for free. [Upgrade to AgentPuter Pro](https://agentputer.com/pricing) to unlock advanced templates, batch processing, and 136+ professional skills. **7-day free trial included.**


## How to Use

### Inputs

- **Metric definitions** — exact formulas (e.g., churn denominator, trial-to-paid window).
- **Granularity** — daily/weekly/monthly; **timezone** for date bucketing.
- **Periods** — current vs comparison (WoW, MoM, QoQ, YoY) as requested.
- **Segments** — plan tier, region, channel, platform—only analyze if data provided.
- **Targets** — optional plan/budget numbers for variance.

### Processing pipeline

1. **Parse & clean** — coerce types, handle nulls, align calendars (avoid partial last week).
2. **Compute deltas** — absolute and **percentage** change; guard divide-by-zero.
3. **Trend classify** — up / flat / down using **meaningful thresholds** (noise bands).
4. **Anomaly screen** — z-score or robust median deviation **if sample size sufficient**; else use **rule triggers** (e.g., >30% WoW on stable metric).
5. **Synthesis** — 5–10 bullet **executive summary** + detail appendix.

### Supported metric families (examples)

- **Revenue** — MRR/ARR, new vs expansion vs churn; **net revenue retention** if components exist.
- **Users** — signups, activations, active users; **stickiness** (DAU/MAU) if defined.
- **Churn** — logo vs revenue; **cohort retention** tables when cohort CSV provided.
- **NPS** — score + response volume; flag **low-N** volatility.
- **Conversion** — visit→signup→activation→paid; stage-to-stage rates with **funnel counts**.

---

## Domain Knowledge

### Comparison hygiene

- **YoY** beats **MoM** for seasonality (retail holidays, B2B Q4).
- **Same-length periods** when comparing months with different business days—note bias.
- **Cumulative YTD** vs **run-rate**—never mix without labeling.

### Anomaly heuristics (non-exhaustive)

| Signal | First-pass hypotheses |
|--------|----------------------|
| Spike in signups | campaign launch, bot traffic, partner email blast |
| Drop in activation | broken onboarding, SDK release, tracking gap |
| NPS collapse | small sample, one angry segment, product outage |
| Revenue dip | invoicing timing, downgrade batch, FX |

Always list **data quality checks** (missing events, duplicate rows, timezone shift).

### Visualization guidance (textual)

- For slides: **sparkline description** or small multiples table instead of ASCII charts when plain text.
- Call out **base sizes** under every rate (“3/120 = 2.5%”).

### Executive narrative patterns

- **Headline** — the one movement that matters.
- **Drivers** — top 2–3 segments or steps explaining the move.
- **Risks** — what could reverse the trend next period.
- **Decisions** — what leadership should decide or measure next.

---

## Output Format

```text
## Metrics snapshot — [Period]
- Definitions (short): ...
- Data quality notes: ...

## Executive summary (5–7 bullets)
- ...

## Core KPI table
| KPI | Current | Prior | Δ abs | Δ % | Comment |
|-----|---------|-------|-------|-----|---------|

## Trends
- Revenue: ...
- Users: ...
- Quality (NPS/CSAT): ...

## Anomalies / alerts
| Metric | Observation | Severity | Likely checks |
|--------|-------------|----------|---------------|

## Recommended follow-ups
1. ...
2. ...
```

Severity for internal triage: **info / watch / urgent** (user may remap).

---

## Examples

**Example 1 — Weekly growth email**

User pastes DAU and signups for 8 weeks.

Response: compute **WoW**; mark **holiday dip** if dates align; **stickiness** only if DAU/MAU defined; **anomaly** if last week +40% with flat marketing spend—suggest **verification**.

**Example 2 — Quarterly board KPIs**

MRR bridge components provided.

Response: **waterfall narrative** (new, expansion, churn, reactivation); **NRR** if computable; compare **QoQ** and **YoY**; flag **concentration** if top customer % given.

**Example 3 — NPS only**

12 responses this week, score swings wildly.

Response: emphasize **low sample**; show **rolling 8-week** if data exists; **no** overconfident conclusions.

---

## Tips

- Ask for **definitions once**, reuse consistently across updates.
- When users mix **GA4** and **internal DB** metrics, **never merge** without mapping table.
- Prefer **cohort** views for retention—aggregate churn can hide composition effects.
- For conversion, always show **numerator and denominator**.

---

## Limitations

- **Heuristic anomalies are not statistical guarantees**—small samples fool simple rules.
- No **live API** access unless user integrates elsewhere; skill consumes **what user provides**.
- Cannot detect **tracking breakage** with certainty—surface as hypothesis when metrics step-change without product explanation.
- **Causal claims** require experiments or user-validated context—default to **correlation** language.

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
