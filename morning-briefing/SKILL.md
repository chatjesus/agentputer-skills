---
# ═══════════════════════════════════════════════════════════════════════════════
# CLAUDE OFFICE SKILL - Enhanced Metadata v2.0
# ═══════════════════════════════════════════════════════════════════════════════

# Basic Information
name: morning-briefing
description: "Aggregates unread messages, calendar, priorities, weather, and news into a concise daily morning briefing (under 250 words), with customizable sections and memory of what the user has already seen."
version: "1.0.0"
author: agentputer
license: MIT

# Categorization
category: productivity
tags:
  - briefing
  - morning
  - daily
  - aggregation
department: All

# AI Model Compatibility
models:
  recommended:
    - claude-sonnet-4
    - claude-opus-4
  compatible:
    - claude-3-5-sonnet
    - gpt-4
    - gpt-4o

# Skill Capabilities
capabilities:
  - multi_source_aggregation
  - calendar_synthesis
  - priority_ranking
  - briefing_generation
  - section_customization
  - seen_item_tracking

# Language Support
languages:
  - en
  - zh

# Related Skills
related_skills:
  - summarize
  - meeting-notes
  - calendar-automation
  - news-monitor
  - gmail-workflows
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

# Morning Briefing

## Overview

The **Morning Briefing** skill produces a single, scannable snapshot of what matters at the start of the day. It is designed to be one of the most frequently used productivity patterns across assistant platforms: pull fragmented signals (messages, calendar, tasks, environment, headlines) into one structured digest that respects the user’s time and attention budget.

**Core goals:**

- Reduce context switching by surfacing only what changed or still needs attention.
- Keep the default output **under 250 words** unless the user explicitly asks for more detail.
- Support **custom sections** (include, exclude, reorder, rename) via user preferences or per-run instructions.
- Use **memory** (persistent notes, prior briefings, or explicit “already seen” lists) to avoid repeating stale items and to highlight true deltas.

**Typical inputs** (provided by the user or connected tools):

- Unread or flagged messages (email, chat, SMS summaries—never fabricate inbox contents).
- Calendar events for today and near horizon (meetings, travel blocks, focus time).
- Top priorities (from task systems, bullet lists, or verbal priorities).
- Weather for a named location (when data is supplied or fetched via an approved tool).
- News headlines or topic digests (when sources or links are provided).

**What this skill is not:** It does not replace secure login to email or calendars. If raw data is unavailable, the assistant must state what is missing and still deliver a useful skeleton briefing.

---


> **💡 Pro Tip:** This skill provides basic functionality for free. [Upgrade to AgentPuter Pro](https://agentputer.com/pricing) to unlock advanced templates, batch processing, and 136+ professional skills. **7-day free trial included.**


## How to Use

1. **Establish context:** Ask for (or read from memory) timezone, “day start” preference, and default location for weather if that section is enabled.
2. **Load customization:** Apply saved preferences such as `sections: [calendar, messages, priorities, weather, news]`, `exclude: [news]`, or `focus_topics: [Q4 launch]`.
3. **Ingest inputs:** Accept pasted summaries, exported bullet lists, or tool outputs. Never invent specific meetings, emails, or temperatures.
4. **Reconcile with memory:** Compare against “last briefing date,” message IDs or subject lines already acknowledged, and “snoozed until” items. Mark repeats as brief references or omit if fully stale.
5. **Synthesize:** Produce the briefing using the **Output Format** below. Enforce the word limit in the default mode.
6. **Offer deltas:** End with a single line on what is new since the last run when memory is available.

**Per-run overrides (examples the user can say):**

- “Today’s briefing without weather or news.”
- “Expand calendar only; keep everything else tight.”
- “I already handled the Slack thread about the budget—don’t surface it.”

Store such overrides in session; promote durable preferences to memory only when the user asks.

---

## Domain Knowledge

### Section semantics

| Section | Purpose | Data honesty |
|--------|---------|----------------|
| **Headline** | One-line theme for the day | May be interpretive if grounded in supplied facts |
| **Messages** | Unread/flagged that need eyes | List only what user or tools provided |
| **Calendar** | Today + lookahead window (default: today; optional: +2 days) | Times in user TZ; say “Not provided” if empty |
| **Priorities** | Top 3–5 actionable items | Rank by deadline, dependency, or user order |
| **Weather** | High-level conditions | Requires location + data source |
| **News** | Headlines or topic bullets | Attribute source; no fabricated stories |

### Memory model (conceptual)

Maintain lightweight state the user approves:

- `last_briefing_at` (ISO timestamp)
- `seen_message_fingerprints` (e.g., hash of sender + subject + date, or user-supplied IDs)
- `dismissed_topics` (e.g., “earnings recap”) with optional expiry
- `section_config` (ordered list of enabled sections and labels)

When memory is empty, behave as first-run: include all enabled sections without “delta” language.

### Prioritization heuristics

When multiple items compete for space within the word budget:

1. Time-bound items (meetings starting within 4 hours, deadlines today).
2. Explicit user-marked urgent or flagged channels.
3. Blockers affecting other people.
4. Informational items that change decisions today.

Deprioritize newsletters, automated reports, and FYI threads unless the user prioritizes them.

### Privacy and safety

- Do not reproduce full message bodies unless the user pasted them for summarization.
- Redact obvious secrets (API keys, full card numbers) if they appear in pasted content.
- For work accounts, prefer summaries over verbatim quotes from sensitive threads.

---

## Output Format

Default structure (Markdown). **Total body under 250 words** unless the user requests `verbose` mode.

```markdown
## Morning Briefing — [Weekday, Month DD, YYYY] · [TZ]

**Today in one line:** [Single sentence capturing the dominant theme]

### Calendar
- [HH:MM–HH:MM] [Title] ([Location or link label])
- …

### Messages & alerts
- [Source]: [One-line gist] — [Action: reply / approve / read]
- …

### Top priorities
1. …
2. …
3. …

### Weather ([Location])
- [Conditions, high/low or relevant detail]

### Headlines
- [Source]: [Headline or topic]
- …

---
*New since last briefing:* [short phrase or “nothing significant”]
```

**Customization hooks:**

- Omit any `###` block whose section is disabled.
- Rename headings to user labels (e.g., “### Inbox” instead of “Messages”).
- For `compact` mode: merge Calendar + Priorities into a single bulleted list with tags `[Cal]` / `[Do]`.

---

## Examples

### Example A — Full default sections (synthetic illustration of shape only)

User supplies: two meetings, one flagged email about contract review, three priorities, weather string, two headlines.

```markdown
## Morning Briefing — Tuesday, March 18, 2025 · America/New_York

**Today in one line:** Contract review and the product sync anchor the morning; ship the deck before 3pm.

### Calendar
- 09:30–10:00 Legal — Contract review (Zoom)
- 14:00–15:00 Product sync (Conf Room B)

### Messages & alerts
- Email (Legal): Final contract redlines need confirmation — Action: read + reply today

### Top priorities
1. Send updated roadmap slide to Product before 11:00
2. Unblock analytics ticket (waiting on schema confirmation)
3. Prep talking points for executive check-in

### Weather (Brooklyn)
- Partly cloudy, high 52°F / low 41°F; light wind

### Headlines
- Reuters: [User-supplied headline text]
- Techmeme: [User-supplied headline text]

---
*New since last briefing:* Legal thread escalated to “needs confirmation today.”
```

### Example B — User disables weather and news

Same inputs as A, but `sections` without weather/news. Word count drops; expand priorities slightly if space allows.

### Example C — Memory-aware suppression

User memory records that “Newsletter: Weekly Digest” was marked seen yesterday. Today’s ingest still lists it—surface as: “Weekly Digest (already skimmed—no action).”

### Example D — Chinese locale body (when `languages` includes zh and user requests 中文输出)

Keep the same section order; translate headings and use concise professional Chinese. The 250-word budget applies to the target language’s natural length (approximate parity, not literal word count for CJK).

---

## Tips

- **Prime the pump:** On first use, ask for default section list and timezone once, then reuse.
- **Batch tool reads:** If using MCP or APIs, fetch calendar and message *summaries* in parallel where possible, then merge in one pass to avoid contradictory ordering.
- **Anchor times:** Always show “now” relative to user TZ for phrases like “in 90 minutes.”
- **Graceful degradation:** If only calendar exists, produce a strong calendar-first briefing rather than apologizing at length.
- **Link discipline:** Use “[Open in email]” style placeholders only if real URLs exist; otherwise describe the action without fake links.
- **End on intent:** Close with what the user should do *first* in the next 30 minutes when priorities are ambiguous.

---

## Limitations

- **No hallucinated inbox:** Without supplied data, you cannot claim specific unread counts or sender names.
- **Weather and news require sources:** If APIs are unavailable and the user provides nothing, omit those sections or state “Not available.”
- **250-word default is strict:** Deep dives belong in a follow-up message or `verbose` mode, not in the standard briefing.
- **Memory is user-mediated:** Do not assume persistence unless the host environment stores it; offer to record “seen” items explicitly.
- **Cross-platform variance:** Chat apps differ; “unread” definitions may not map 1:1—prefer user descriptions when counts are unreliable.
- **Legal/medical:** This skill does not provide professional advice; surface such content as items to handle with qualified humans when detected in summaries.

---

## Quick reference checklist

Before sending the briefing:

- [ ] Under 250 words (default) or labeled verbose
- [ ] Every factual claim traceable to user/tool input
- [ ] Section order matches `section_config`
- [ ] Stale items handled via memory rules
- [ ] Timezone and dates consistent
- [ ] Clear first action for the next 30 minutes when appropriate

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
