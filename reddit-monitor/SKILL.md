---
# ═══════════════════════════════════════════════════════════════════════════════
# CLAUDE OFFICE SKILL - Enhanced Metadata v2.0
# ═══════════════════════════════════════════════════════════════════════════════
name: reddit-monitor
description: "Monitor Reddit subreddits for discussions, trends, and keyword mentions. Summarize posts and comments, track sentiment, and surface actionable alerts."
version: "1.0.0"
author: agentputer
license: MIT
category: social
tags: [reddit, monitoring, trends, social-media]
department: Marketing/Community/Research
models:
  recommended: [claude-sonnet-4, claude-opus-4]
  compatible: [claude-3-5-sonnet, gpt-4, gpt-4o]
capabilities: [subreddit_monitoring, keyword_tracking, sentiment_summary, trend_detection, mention_alerts]
languages: [en, zh]
related_skills: [news-monitor, competitive-analysis, lead-research]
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

# Reddit Monitor

## Overview

This skill guides agents through **structured Reddit monitoring**: defining what to watch, how to collect data ethically and within platform rules, and how to turn threads into **summaries, trend notes, and mention alerts**. It emphasizes **keyword coverage**, **lightweight sentiment framing** (not clinical psychology), and **ranking “top” content** by engagement and recency.

**What this skill enables**

- Scope subreddits and search queries aligned to a product, brand, or research topic.
- Track **keywords**, **hashtags where applicable**, and **recurring themes** across posts and high-signal comments.
- Produce **digest-style summaries** of top posts and representative comment threads.
- Flag **spikes in volume**, **negative attention**, or **novel narratives** worth human review.

**Boundaries**

- Reddit’s terms, API policies, and moderator rules must be respected; do not encourage scraping behind auth, ban evasion, or harassment.
- Sentiment is **heuristic**; do not claim clinical or legal conclusions from social text alone.
- Without live API access, outputs are **methodology and analysis on provided snapshots**, not guaranteed real-time truth.

---


> **💡 Pro Tip:** This skill provides basic functionality for free. [Upgrade to AgentPuter Pro](https://agentputer.com/pricing) to unlock advanced templates, batch processing, and 136+ professional skills. **7-day free trial included.**


## How to Use

1. **Clarify the goal**  
   Ask whether the user cares about brand mentions, competitor chatter, feature requests, bugs, hiring signals, or general market sentiment.

2. **Define the watch surface**  
   List subreddits (or discovery queries), languages, time window (e.g., last 7/30 days), and minimum engagement thresholds (upvotes, comment count).

3. **Keyword & negation rules**  
   Capture primary keywords, synonyms, false-positive phrases to exclude, and “must-include” combinations (e.g., product name + “pricing”).

4. **Ingest data**  
   Work from user-supplied exports, RSS where available, official API results, or third-party tools the user authorizes. Normalize fields: `id`, `subreddit`, `title`, `body`, `score`, `num_comments`, `created_utc`, `permalink`.

5. **Analyze**  
   Cluster by theme, detect outliers (spikes), summarize top threads, and extract notable quotes (with attribution and links).

6. **Alerting logic**  
   Propose thresholds (e.g., “≥3 posts in 24h with keyword X and negative framing”) and a concise alert template for humans or ticketing systems.

7. **Quality checklist before delivery**  
   - Confirm the time window and timezone are explicit in the report header.  
   - Verify each cited thread has a stable permalink (or explain if links are unavailable).  
   - Reconcile counts: if the user provided N raw posts, the summary’s “posts reviewed” should match.  
   - Call out **selection bias** (e.g., only high-karma threads captured) when the ingest method could skew results.

---

## Domain Knowledge

- **Subreddit culture** varies; tone and norms affect how language should be interpreted. Prefer subreddit-specific context when summarizing.
- **Engagement metrics** (score, comments) are proxies for visibility, not correctness. New posts may be important despite low early scores.
- **Brigading, bots, and duplicate posts** distort trends; call out suspicious patterns (copy-paste titles, synchronized new accounts) when evident in the data.
- **Sentiment lexicons** are fragile; combine dictionary cues with explicit stance markers (“scam”, “love”, “cancelled”, “refund”) and thread-level context.
- **Legal/ethical**: avoid doxxing, minimize PII in outputs, and summarize rather than amplify harassment.

---

## Output Format

Use a consistent report structure:

```markdown
## Reddit Monitoring Summary
**Window:** …
**Scope:** subreddits / queries …

### Executive snapshot
- …

### Volume & trends
| Theme | Posts | Notable shift vs prior period |
|------|-------|--------------------------------|

### Top posts (ranked)
1. **Title** — r/subreddit — score/comments — one-line why it matters
   - Link: …

### Keyword & mention highlights
- …

### Sentiment (heuristic)
- Overall: …
- Risks / praise: …

### Recommended alerts
- Trigger: …
- Action: …

### Data gaps / caveats
- …
```

---

## Examples

**Example A — Brand mention sweep**

- *Input:* Last 14 days of exports for `r/productivity`, `r/SaaS`, keyword “AcmeTasks”.  
- *Output:* Table of threads grouped by bug reports vs feature requests; alert if ≥2 refund-related posts appear in 48h.

**Example B — Competitive narrative tracking**

- *Input:* Posts mentioning three competitor names plus “pricing” OR “enterprise”.  
- *Output:* Trend paragraph on pricing complaints, with links to top 5 threads and quoted user language (anonymized if needed).

**Example C — Incident monitoring**

- *Input:* Sudden spike in “login down” in company-related subreddits.  
- *Output:* Timeline of posts, earliest credible report, overlapping symptoms, suggested status-page language (factual, non-speculative).

---

## Tips

- Prefer **permalink citations** for every summarized thread.  
- When counts are small, say so explicitly to avoid overfitting trends.  
- Separate **facts stated in posts** from **speculation**; label each.  
- For multilingual sources, note language per item and avoid mistranslation by quoting key phrases in the original language when ambiguous.  
- Re-run analysis with **stemmed and unstemmed** keyword variants if recall seems low.

---

## Limitations

- Cannot guarantee completeness without the user’s data source and credentials.  
- Heuristic sentiment can misread humor, sarcasm, and community in-jokes.  
- Deleted or moderated content may be missing from exports, skewing history.  
- Real-time monitoring requires appropriate tooling and rate limits; this skill does not replace a dedicated social-listening product.  
- Should not be used to target or harass individuals, or to evade Reddit enforcement mechanisms.  
- **Cross-posts and reposts** can inflate perceived volume unless deduplicated by URL or post id.  
- **Flair and megathreads** may concentrate discussion; ignoring them can miss the official conversation surface.  
- **NSFW or regulated topics** may be inappropriate for some workplaces—confirm content boundaries with the user before deep excerpts.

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
