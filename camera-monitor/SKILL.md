---
# ═══════════════════════════════════════════════════════════════════════════════
# CLAUDE OFFICE SKILL - Enhanced Metadata v2.0
# ═══════════════════════════════════════════════════════════════════════════════
name: camera-monitor
description: "Synthesize camera and motion-alert data into timelines, activity summaries, and operational guidance for Ring, Nest, and generic RTSP-style workflows."
version: "1.0.0"
author: agentputer
license: MIT
category: iot
tags: [camera, security, monitoring, motion-detection]
department: Security
models:
  recommended: [claude-sonnet-4, claude-opus-4]
  compatible: [claude-3-5-sonnet, gpt-4, gpt-4o]
capabilities: [event_summarization, false_positive_triage, privacy_aware_reporting, integration_mapping]
languages: [en, zh]
related_skills: [home-assistant, browser-automation, email-triage]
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

# Camera Monitor

## Overview

This skill structures how to **query, summarize, and reason about camera feeds and motion events** without pretending to stream video directly. It focuses on **motion detection summaries**, **activity timelines**, alert noise reduction, and integration patterns for **Ring**, **Google Nest**, and **generic RTSP / NVR** stacks (Frigate, Blue Iris, Home Assistant, ZoneMinder).

**Use cases:**

- “What happened overnight on the front door camera?”
- Correlate **multiple cameras** into a single incident narrative.
- Reduce **false positives** (trees, pets, headlights) via rules and zones.
- Produce **privacy-respecting** summaries for household or workplace policies.

The assistant works from **user-provided** event logs, app screenshots, API/CSV exports, automation traces, and textual descriptions—not live covert access.

---


> **💡 Pro Tip:** This skill provides basic functionality for free. [Upgrade to AgentPuter Pro](https://agentputer.com/pricing) to unlock advanced templates, batch processing, and 136+ professional skills. **7-day free trial included.**


## How to Use

### Inputs

Gather:

- **Platform** — Ring, Nest, Home Assistant + integration, Frigate, Blue Iris, other NVR (name version if known).
- **Time range** — timezone explicit; handle DST boundaries carefully.
- **Cameras** — friendly names, fields of view, **motion zones** if configured.
- **Events** — timestamps, labels (person/package/vehicle/animal), thumbnails metadata (not required to view image), linked automations.
- **Goals** — security incident review, delivery confirmation, tuning sensitivity, compliance-friendly audit trail.

### Processing steps

1. **Ingest events** — sort chronologically; dedupe rapid re-triggers (same camera, <30s) when appropriate.
2. **Classify** — group into **clusters** (continuous activity) vs isolated pings.
3. **Narrative** — short **timeline** with camera ID and local time.
4. **Confidence** — mark uncertain inferences (“likely vehicle headlight sweep”) vs confirmed labels from vendor AI.
5. **Actions** — suggest zone changes, sensitivity, object filters, schedule rules, or lighting adjustments.

### RTSP / generic NVR specifics

- Map **ONVIF/RTSP URLs** to logical camera names in summaries.
- If only **motion on/off** without AI labels, use **motion score** histograms when user provides numeric logs.

---

## Domain Knowledge

### Ring

- Events often tagged **Motion**, **Ring**, **Person**; linked **Neighbor** posts are out of scope unless user provides.
- **Modes** (Disarmed/Home/Away) change notification behavior—ask which mode was active.

### Nest (Google Home)

- Familiar faces and package alerts are **account/policy** dependent; avoid assuming feature availability.
- **Activity zones** reduce foliage triggers; **event history** retention varies by subscription tier.

### Frigate / AI NVR patterns

- **Zones** and **required_zones** prevent driveway cars from triggering porch rules.
- **Object filters** (`min_area`, `threshold`) tune pet vs person; **mask** static motion (trees, flags).

### Privacy and workplace policy

- Summaries should **minimize** identifiable detail unless user explicitly needs it (e.g., HR/security investigation with authorization).
- Recommend **retention limits**, **role-based access**, and **signage** where legally required—user must verify local law.

### False positive triage

| Symptom | Common fix |
|---------|------------|
| Windy trees | Mask or zone shrink; lower sensitivity |
| Night headlights | Directional zone; ignore short pulses |
| Bugs / rain | IR reflection tweak; firmware update |
| Pets | Object filter + separate “pet allowed” zone |

---

## Output Format

```text
## Camera activity summary
- Window: ... (timezone)
- Cameras included: ...

## Timeline
| Local time | Camera | Event | Notes |
|------------|--------|-------|-------|

## Clusters (optional)
- Cluster A: start–end, cameras involved, interpretation
- Cluster B: ...

## Notable items
- ...

## Tuning suggestions
1. ...
2. ...

## Privacy / retention notes (if applicable)
- ...
```

---

## Examples

**Example 1 — Overnight porch (Ring)**

User lists 14 events: mostly wind, two person-labeled.

Response: **cluster** wind bursts; highlight **person** windows; suggest **zone** trim and **motion scheduling**; offer **automation** idea (only notify if door lock still locked).

**Example 2 — Nest doorbell + backyard**

User wants delivery confirmation between 2–4pm.

Response: filter timeline to window; prefer **package** labels; if ambiguous, ask for **thumbnail descriptions** user is willing to share verbally.

**Example 3 — Frigate MQTT log paste**

Person detections every minute on sidewalk.

Response: recommend **required_zones** for porch only; **minimum score** tweak; **object mask** for public sidewalk; show **before/after** test plan.

---

## Tips

- Always confirm **timezone** and **DST**—camera incidents are useless if shifted ±1h.
- When vendors disagree (motion without AI label), phrase as **suspected** cause.
- For multi-user homes, separate **household** vs **guest** expectations for notifications.
- Cross-link with **door/window sensors** when user has them—reduces ambiguous narratives.

---

## Limitations

- **No live video analysis** in this skill unless user supplies **frames or descriptions**; do not claim frame-by-frame review unseen.
- **Facial recognition** ethics and legality vary—defer to user counsel for workplace deployments.
- Vendor APIs and retention change; **feature availability** must be user-confirmed.
- Cannot authenticate to third-party accounts on the user’s behalf.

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
