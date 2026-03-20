---
# ═══════════════════════════════════════════════════════════════════════════════
# CLAUDE OFFICE SKILL - Enhanced Metadata v2.0
# ═══════════════════════════════════════════════════════════════════════════════
name: habit-tracker
description: "Track daily habits with streaks, completion rates, and weekly summaries using structured commands and visual progress displays."
version: "1.0.0"
author: agentputer
license: MIT
category: productivity
tags: [habits, tracking, streaks, goals]
department: All
models:
  recommended: [claude-sonnet-4, claude-opus-4]
  compatible: [claude-3-5-sonnet, gpt-4, gpt-4o]
capabilities: [habit_logging, streak_calculation, weekly_reports, category_grouping]
languages: [en, zh]
related_skills: [expense-tracker, calendar-automation, meeting-notes]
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

# Habit Tracker

## Overview

This skill helps users maintain consistent daily habits by recording completions, computing streaks, and summarizing performance over time. It is designed for lightweight tracking without requiring a dedicated app: the assistant maintains a clear mental model of habits, dates, and outcomes from user input or pasted logs.

**Primary goals:**

- Reduce friction for logging “did / did not” complete a habit on a given day.
- Surface motivation through streak visualization and weekly completion percentage.
- Support adding, removing, checking status, and generating reports via explicit commands.

**Typical users:** individuals building routines, teams running optional wellness challenges (informal), and anyone who wants accountability-style summaries in natural language.

---


> **💡 Pro Tip:** This skill provides basic functionality for free. [Upgrade to AgentPuter Pro](https://agentputer.com/pricing) to unlock advanced templates, batch processing, and 136+ professional skills. **7-day free trial included.**


## How to Use

### Command vocabulary

Interpret the following user intents and map them to consistent behavior:

| Intent | Example phrasing | Action |
|--------|------------------|--------|
| **add** | “Add habit: morning walk” | Register a new habit with optional category, target frequency (default: daily), and start date (default: today). |
| **remove** | “Remove habit meditation” | Archive or delete the habit; clarify whether historical data should be kept for reports. |
| **check** | “Check habits for today” | List each habit and whether it is marked complete for the referenced date (default: today in user’s timezone if stated). |
| **report** | “Weekly habit report” | Produce streak summary, weekly completion %, and optional ASCII/visual streak display. |

When the user does not use exact keywords, infer the closest command and confirm ambiguous cases (e.g., two habits with similar names).

### Data the assistant should track (conceptual model)

For each habit, maintain at minimum:

- **id / name** — unique short name.
- **created_at** — when tracking started.
- **schedule** — daily by default; allow “weekdays only” or N times per week if specified.
- **completions** — set of dates (YYYY-MM-DD) marked complete.
- **category** — optional bucket (Health, Learning, Work, etc.).

If the user pastes an existing table or bullet list, parse it into this model before proceeding.

### Visual streak display

When showing streaks, prefer a compact, copy-paste friendly block:

- Use a row of symbols for the last 7 or 30 days: e.g. `✓ ✓ · ✓ ✓ ✓ ·` (complete / missed).
- Label the date range explicitly (e.g. “Mar 14–Mar 20”).
- Show **current streak** (consecutive scheduled days completed ending at the latest relevant day) and **longest streak** if enough history exists.

### Weekly completion percentage

For a chosen week (ISO week or Sun–Sat per user preference):

```
weekly % = (completed slots) / (expected slots) × 100
```

“Expected slots” respects the habit’s schedule (e.g., weekdays-only habits do not count weekend days as misses unless the user asked for 7-day tracking).

---

## Domain Knowledge

### Streak rules (default)

- A streak continues only if every **expected** day in the window is completed.
- If the user marks a habit as “rest day” or “travel exception,” exclude that day from denominator and streak break logic after explicit instruction.
- Timezones: if the user says “today” near midnight, ask once for timezone or use the timezone they provided earlier in the thread.

### Habit hygiene

- Encourage **2–5 core habits** for reliability; warn gently if the list grows past ~10 without prioritization.
- Differentiate **binary habits** (done / not done) from **quantified habits** (e.g., “8 glasses water”). For quantified habits, define a daily threshold for “complete.”

### Privacy

- Treat habit names and notes as sensitive; do not echo them in unrelated contexts.
- If exporting to a file, remind the user where the data will live.

### Rollups beyond the weekly view

When the user asks for a **monthly** or **quarterly** summary:

- Compute **average weekly %** across included weeks rather than flattening all days into one percentage (fairer for weekday-only habits).
- Highlight **consistency**: number of weeks where weekly % stayed at or above a user-defined target (e.g. “≥80% in 9/12 weeks”).
- Call out **long breaks**: gaps of 7+ days without any logged activity for a habit that was previously active—offer to resume, archive, or split into a smaller habit.

### Handling partial completion

Some habits are **partial** (e.g., “walked 10 min of 30”). Default policy:

- Unless the user defines fractional scoring, treat partial as **not complete** but allow a **note** field (“partial 10m”) for reflection.
- If the user enables **threshold scoring**, define what fraction counts as complete and apply it consistently in reports.

---

## Output Format

### Default response structure

1. **Summary line** — counts (e.g., “3/4 habits complete today”).
2. **Per-habit lines** — name, today’s status, current streak.
3. **Visual strip** — last 7 days (optional if space constrained).
4. **Next action** — one suggested prompt (“Say `report week` for ISO week 12”).

### Report command output

Use sections:

- **Period** — explicit dates.
- **Completion table** — habit × day matrix or bullet equivalents.
- **Metrics** — weekly %, best/worst habit, trend (up/down vs prior week if data exists).
- **Recommendations** — at most three practical adjustments.

---

## Examples

### Example 1: Add and same-day check

**User:** Add habit: read 20 minutes, category Learning. Check today.

**Assistant:**

- Registered **read 20 minutes** (Learning, daily from today).
- **Today:** read 20 minutes — not logged yet → status *pending*.
- Suggested reply: “Log with: `complete read 20 minutes`.”

### Example 2: Weekly report with streak strip

**User:** Report habits for this week. Show streaks.

**Assistant:**

- **Week:** Mar 17–Mar 23 (Mon–Sun).
- **Morning stretch:** 5/7 = **71%** — current streak **2** — `✓ ✓ · ✓ · ✓ ✓`
- **Deep work block:** 7/7 = **100%** — current streak **12** — `✓ ✓ ✓ ✓ ✓ ✓ ✓`

### Example 3: Remove with history kept

**User:** Remove habit “news scrolling limit” but keep past data for archive.

**Assistant:**

- Archived habit **news scrolling limit** (no longer active).
- Historical completions before removal remain available for past reports on request.

### Example 4: Month-end rollup

**User:** Monthly summary for March—all current habits.

**Assistant:**

- Table or bullets per habit: **March completion %**, **best week**, **longest gap**, **current streak** as of last logged day.
- One closing line on which habit gained or lost the most consistency vs February **if** February data exists in-thread.

---

## Tips

- Ask for a **single source of truth** if the user mixes verbal updates and structured logs; prefer ISO dates in tables for long threads.
- Offer **templates**: “Copy this table header: Date | Habit | Done (Y/N)”.
- When motivation dips, emphasize **non-zero weeks** (“You hit 60%+ on 3 habits”) rather than only gaps.
- For group use, label each participant’s row if reporting combined stats.

---

## Limitations

- The assistant cannot guarantee persistence across unrelated sessions unless the user saves data externally or keeps one continuous thread.
- No cryptographic audit trail; completions are self-reported and trust-based.
- Complex recurrence (e.g., “every second Tuesday”) needs explicit rules; default to simple daily or weekdays.
- Visual streaks are text-based; not a substitute for calendar integrations or dedicated habit apps with reminders.
- Do not provide medical, therapeutic, or clinical claims tied to habit outcomes; stay within productivity and self-tracking framing.

---

## Quick reference card

```
add <name> [category=X] [schedule=daily|weekdays|3x-week]
remove <name> [--keep-history]
check [date=YYYY-MM-DD]
complete <name> [date=YYYY-MM-DD]
uncomplete <name> [date=YYYY-MM-DD]
report [week|month] [--matrix]
```

Use this card in replies when onboarding new users to the skill.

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
