---
# ═══════════════════════════════════════════════════════════════════════════════
# CLAUDE OFFICE SKILL - Enhanced Metadata v2.0
# ═══════════════════════════════════════════════════════════════════════════════
name: energy-monitor
description: "Interpret home and office energy data to track consumption patterns, estimate costs, compare benchmarks, and recommend practical efficiency optimizations."
version: "1.0.0"
author: agentputer
license: MIT
category: iot
tags: [energy, monitoring, smart-home, optimization]
department: Operations
models:
  recommended: [claude-sonnet-4, claude-opus-4]
  compatible: [claude-3-5-sonnet, gpt-4, gpt-4o]
capabilities: [load_profiling, tariff_modeling, benchmark_comparison, retrofit_prioritization]
languages: [en, zh]
related_skills: [home-assistant, morning-briefing, expense-tracker]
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

# Energy Monitor

## Overview

This skill helps users **make sense of electricity (and optionally gas) usage** for homes and small offices: what devices and habits drive cost, when **peak demand** occurs, and which changes yield the best **savings vs effort** tradeoff. It supports data from **smart meters**, **IoT plugs**, **whole-home monitors** (e.g., CT clamps), and **utility portals** (CSV exports, PDF bills).

**Core outcomes:**

- Clear **consumption patterns** (daily/weekly/seasonal) and **peak windows**.
- **Cost estimates** using user-supplied or regional tariffs (time-of-use aware when possible).
- **Benchmark comparisons** (sq ft, occupants, climate zone—when user provides context).
- A prioritized list of **optimizations** (behavior, scheduling, equipment, envelope).

The assistant does not access hardware directly; it **interprets** numbers, screenshots, CSV samples, and API exports the user provides.

---


> **💡 Pro Tip:** This skill provides basic functionality for free. [Upgrade to AgentPuter Pro](https://agentputer.com/pricing) to unlock advanced templates, batch processing, and 136+ professional skills. **7-day free trial included.**


## How to Use

### Inputs

Request structured context:

- **Site** — home vs office, approximate **sq m / sq ft**, **occupancy**, **HVAC type**, **EV charging** yes/no.
- **Data** — interval data (15m/1h/daily kWh), bill totals, demand peaks (kW), gas therms if relevant.
- **Tariff** — currency, flat vs **TOU** rates, demand charges, standing charges, taxes/fees.
- **Goals** — bill reduction %, carbon reduction, comfort constraints, budget for upgrades.

### Analysis steps

1. **Normalize units** — kWh, kW (peak), ¢/kWh or local currency; convert if user mixes units.
2. **Build a timeline** — identify weekdays vs weekends, holidays, and seasonality.
3. **Peak identification** — top N intervals by kW or kWh/hour; correlate with user-stated routines.
4. **Cost model** — apply tariff; if incomplete, show **low/central/high** scenario bounds.
5. **Benchmark** — compare to typical ranges only when labeled **approximate** and user context matches.
6. **Recommendations** — rank by **payback**, **complexity**, and **uncertainty**.

### Data quality checks

- Flag **gaps**, **zero reads**, **timezone ambiguity**, and **estimated reads** from utilities.
- If only **monthly totals** exist, avoid fake hourly precision—use **ranges** and **questions**.

---

## Domain Knowledge

### Major load categories

- **HVAC** — often 40–60% of residential use in extreme climates; setpoints, insulation, and heat pump COP dominate.
- **Water heating** — timer/heat-pump water heaters; leak vigilance.
- **EV charging** — shift to off-peak; right-size circuit; avoid simultaneous high loads if demand charges apply.
- **Always-on baseload** — networking gear, standby loads; measurable via overnight minimum kW × hours.

### Peak demand and tariffs

- **Time-of-use** plans reward shifting dishwasher, laundry, EV, and pre-cool/pre-heat.
- **Demand charges** (commercial) penalize short spikes—stagger equipment starts.

### Benchmarks (illustrative, not prescriptive)

Use **kWh per sq ft per year** or **per occupant** only with climate caveat; cite uncertainty. Prefer **user’s own prior-year baseline** over generic norms.

### Optimization playbook

- **No-cost** — thermostat schedules, power strips for phantom load, maintenance (filters, fridge coils).
- **Low-cost** — LED, smart thermostats, weatherstripping, flow restrictors.
- **Capital** — heat pumps, additional insulation, solar + storage (policy-dependent ROI).

---

## Output Format

```text
## Energy Summary
- Period analyzed: ...
- Total energy: ... kWh (gas: ... if any)
- Estimated cost: ... (assumptions: ...)

## Usage pattern
- Weekday vs weekend: ...
- Baseload estimate: ... kW (method: ...)
- Peak windows: ... (local time)

## Cost drivers (ranked)
1. ...
2. ...

## Benchmark comparison (optional)
- Metric: ...
- Your value vs reference: ... (confidence: low/medium/high)

## Recommendations
| Action | Expected impact | Effort | Payback | Notes |
|--------|-----------------|--------|---------|-------|

## Data gaps / next measurements
- ...
```

---

## Examples

**Example 1 — Smart plug CSV**

User uploads hourly kWh for a server rack circuit.

Response: compute **average**, **max**, **P95** demand; annualize with caution; suggest **scheduling**, **efficient PSU**, **cooling** path review; quantify **cost at user’s rate**.

**Example 2 — Utility PDF bill**

User describes totals only.

Response: ask for **rate schedule** and **interval data** if available; provide **monthly budgeting** template; list **top questions** for the utility portal.

**Example 3 — Office small business**

Demand charge on commercial tariff; morning coffee + HVAC spike overlaps.

Response: model **staggering** equipment; quantify **demand charge** contribution; propose **setback** schedule; note **measurement** with main-meter data if submetering missing.

---

## Tips

- Prefer **percentage of total** and **currency** impact—users act on money.
- When inferring appliance signatures from aggregate data, label conclusions as **hypotheses** unless submetered.
- Seasonal analysis needs **≥12 months** for HVAC-heavy climates.
- Pair behavioral tips with **automation** (schedules, geofencing) when user uses smart-home platforms.

---

## Limitations

- **No real-time control** of devices; no guarantee of utility API accuracy.
- **Benchmarks** vary widely by climate, building stock, and tariffs—avoid false precision.
- **Solar/storage economics** depend on local **net metering** rules—user must confirm policy.
- Does not replace **licensed electrical/HVAC professionals** for safety-critical work.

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
