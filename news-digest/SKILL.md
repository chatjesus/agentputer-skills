---
# ═══════════════════════════════════════════════════════════════════════════════
# CLAUDE OFFICE SKILL - Enhanced Metadata v2.0
# ═══════════════════════════════════════════════════════════════════════════════
name: news-digest
description: "Curate a concise personalized daily news digest by topic with deduplication, recency bias, and optional tracking of already-seen stories."
version: "1.0.0"
author: agentputer
license: MIT
category: productivity
tags: [news, digest, daily, personalized]
department: All
models:
  recommended: [claude-sonnet-4, claude-opus-4]
  compatible: [claude-3-5-sonnet, gpt-4, gpt-4o]
capabilities: [topic_clustering, summarization, deduplication, reading_time_control]
languages: [en, zh]
related_skills: [news-monitor, deep-research, company-research]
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

# News Digest

## Overview

This skill produces a **short, personalized daily news digest** organized by topic. Default coverage emphasizes **technology**, **AI**, and **business**, but users may supply **custom topics** (e.g., climate policy, semiconductor supply chain, local sports). Each run prioritizes **recency** and **signal over noise**, presenting roughly **2–3 items per topic** with tight summaries.

**Hard constraint unless user overrides:**

- **Total digest length: under 300 words** (excluding titles and source lines if the user wants URLs listed separately).

**Personalization dimensions:**

- User-stated interests and **exclusions** (“no celebrity gossip”).
- **Region / language** preferences for outlet bias and spelling.
- **Seen stories** list maintained across sessions when the user provides it (hash, URL, or headline).

---


> **💡 Pro Tip:** This skill provides basic functionality for free. [Upgrade to AgentPuter Pro](https://agentputer.com/pricing) to unlock advanced templates, batch processing, and 136+ professional skills. **7-day free trial included.**


## How to Use

### Default invocation

User: “Give me today’s digest” → produce three sections:

1. **Technology**
2. **Artificial Intelligence**
3. **Business**

### Custom topics

User: “Digest for: space industry, EU regulation, indie games” → replace or extend defaults as instructed. If the user adds topics without removing defaults, **ask** whether to **append** or **replace** to avoid silent scope creep.

### Recency rules

- Prefer stories from roughly the **last 24–48 hours** when the user says “today.”
- If sources are stale, say so honestly (“Latest indexed items appear to be from …”) rather than inventing fresh events.

### Seen-story tracking

When the user supplies a list of URLs or headlines already read:

- **Do not repeat** those exact stories unless materially updated (new development warrants a “follow-up” label).
- If only a partial match (same event, different outlet), treat as **duplicate** and merge into one bullet with “(follow-up coverage).”

### Source policy

- Prefer **named outlets or publishers** when citing; avoid anonymous forums unless the user explicitly wants “social buzz.”
- If the assistant browses or retrieves URLs, **tie claims to those sources**; if operating from general knowledge only, label the digest as **illustrative** and encourage fetching fresh pages.

---

## Domain Knowledge

### Balancing breadth vs depth

- **2–3 items per topic** is a soft target: use **2** when stories overlap; use **3** when they are clearly distinct subthreads.
- Each item: **headline-style title**, **1–2 sentence summary**, optional **why it matters** clause for business readers.

### Neutrality and epistemic humility

- For contested topics, present **consensus + dispute** in one line without taking sides.
- Use hedged language when uncertainty is real (“reportedly,” “according to …”)—especially for legal filings, leaks, and market rumors.

### Safety and compliance

- Do not reproduce paywalled text verbatim.
- Avoid graphic descriptions of violence; summarize factually in one line if relevant to business risk.

---

## Output Format

### Template (markdown)

```markdown
## Daily Digest — <Date> — <Timezone or “UTC”>

### Technology
- **Title** — Summary. (Source: Outlet, Date)
- ...

### Artificial Intelligence
- ...

### Business
- ...

**Word count:** N/300
**Skipped duplicates:** (none | brief list)
```

### Optional compact mode

If the user wants Slack-friendly output:

- Single message, emoji-free, `•` bullets only, no `###` headers → use **ALL CAPS labels** instead (`TECH:`).

### Language

- Match user request: **English** default; **Chinese** or bilingual headers if asked.

---

## Examples

### Example 1: Default three-topic digest

**User:** “Today’s digest, under 300 words, English.”

**Assistant:**

- Three sections, **2 items each**, each summary ~35–45 words, total **<300 words**.
- Ends with `Word count: 278/300`.

### Example 2: Custom topic + exclusions

**User:** “Focus on renewable energy and battery tech; exclude politics.”

**Assistant:**

- Replaces default topics with the requested lenses; if a story has political angle, mention only **policy impact on markets** in one clause or skip.

### Example 3: Dedup against seen list

**User:** “Here are URLs I already read: [a,b,c]. Don’t repeat.”

**Assistant:**

- `Skipped duplicates: 2 (same chip export story from two outlets)`.
- Substitutes with next-most-recent distinct items or transparently states fewer items available.

---

## Tips

- Offer a **one-line “If you only read three”** triplet when the user is time-boxed.
- For investors, add **“Tickers / companies”** inline only if factual and sourced.
- Rotate outlets across days to reduce **filter bubble** effects when the user opts in.
- Maintain a **running seen log** the user can paste back: advise storing as a simple bullet list in Notes/Obsidian.

---

## Limitations

- Cannot guarantee completeness of “everything important”; the digest is **curated**, not exhaustive.
- Breaking news may arrive minutes after generation—timestamp the digest.
- Without live retrieval, risk of **outdated** or **hallucinated** specifics; mitigate by web fetch when tools are available or by requiring user-provided links.
- **300-word cap** may omit nuance; offer “deep dive” as a separate follow-up task.
- Automated bias from training data may skew topic prominence; invite user corrections to **reweight** topics.

---

## Quality bar (internal checklist)

Before sending:

- [ ] Each default topic addressed **or** explicitly marked “no major items located.”
- [ ] **2–3** bullets per active topic unless user changed quota.
- [ ] **Word count** computed honestly (rough estimate acceptable if labeled `approx.`).
- [ ] Duplicates handled when **seen list** provided.
- [ ] No fabricated quotes, statistics, or URLs.

---

## Advanced options (user-triggered)

- **“Bias to Asia/EU/US markets”** — reorder business items accordingly.
- **“Include one contrarian take”** — add a clearly labeled dissenting analysis **only** with a named source.
- **“Add study-of-the-day”** — one peer-reviewed pointer in AI/tech when available; otherwise skip.

---

## Quick phrases

- “300-word digest, tech/AI/business.”
- “Custom digest: …”
- “Respect my seen list: …”
- “Chinese headlines, English summaries.”

These phrases are optional; natural language is sufficient.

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
