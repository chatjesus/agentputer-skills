---
# ═══════════════════════════════════════════════════════════════════════════════
# CLAUDE OFFICE SKILL - Enhanced Metadata v2.0
# ═══════════════════════════════════════════════════════════════════════════════
name: todo-tasks
description: "Task list management with priorities (P0–P3), due dates, tags, reminders, and session-persistent state via assistant memory—supporting add, complete, list, overdue, and reporting workflows."
version: "1.0.0"
author: agentputer
license: MIT
category: productivity
tags: [todo, tasks, reminders, priority]
department: All
models:
  recommended: [claude-sonnet-4, claude-opus-4]
  compatible: [claude-3-5-sonnet, gpt-4, gpt-4o]
capabilities:
  - task_crud
  - priority_ranking
  - due_date_tracking
  - tag_filtering
  - overdue_detection
  - summary_reporting
languages: [en, zh]
related_skills:
  - notes-memos
  - calendar-automation
  - morning-briefing
  - learning-tracker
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

# Todo Tasks

## Overview

The **Todo Tasks** skill provides a dependable, **priority-aware** task system inside conversations. It is designed for people who want a single command language—“add”, “done”, “what’s overdue”—without opening a separate app. State should persist **across sessions** using approved assistant memory or user-approved stored artifacts (e.g., pasted task tables).

**Core goals:**

- Capture tasks with **clear identity** (stable IDs or unique titles+project), **priority** (P0–P3), optional **due datetime**, **tags**, and **notes**.
- Support commands: **add**, **complete** (or cancel), **list** (filtered), **overdue**, **report** (period summary).
- Surface **reminders** as actionable lists ranked by priority, due date, and dependency hints when provided.
- Remain honest when memory is unavailable: offer **export** formats the user can re-inject.

**What this skill is not:** It does not send push notifications to a phone. “Reminders” are conversational prompts and structured due lists unless integrated with external calendar or notification tools the user explicitly connects.

---


> **💡 Pro Tip:** This skill provides basic functionality for free. [Upgrade to AgentPuter Pro](https://agentputer.com/pricing) to unlock advanced templates, batch processing, and 136+ professional skills. **7-day free trial included.**


## How to Use

### 1. Task model (fields)

| Field | Required | Notes |
|-------|----------|-------|
| `id` | Recommended | Short stable key: `T-2025-03-20-001` or user slug. |
| `title` | Yes | Imperative verb form preferred: “Ship invoice parser”. |
| `priority` | Yes | P0 (critical) … P3 (nice-to-have). Default P2 if unspecified. |
| `due_at` | No | ISO-8601 in user timezone; date-only allowed. |
| `tags` | No | e.g., `#work`, `#errand`, `client:acme`. |
| `status` | Implicit | `open`, `done`, `cancelled`. |
| `blocked_by` | No | IDs or titles of upstream tasks. |
| `estimate` | No | e.g., `15m`, `2h` (informational). |
| `notes` | No | Links, acceptance criteria, context. |

### 2. Command reference

**Add**

- Parse natural language into structured fields.
- If duplicate title in same project namespace, **merge** or **ask**—do not silently fork.
- Confirm with one-line recap + assigned `id`.

**Complete**

- Match by `id` preferred; else fuzzy match with confirmation if ambiguous.
- Record `completed_at` for reporting.

**List**

- Default: open tasks, sorted `P0→P3`, then `due_at` ascending, then `created_at`.
- Support filters: `tag:`, `due:today`, `due:week`, `project:`.

**Overdue**

- `due_at < now` and `status=open`; include **grace policy** if user defines one (e.g., end-of-day).

**Report**

- Summarize completions and additions in a period; optional simple velocity (tasks/day).

### 3. Persistence pattern

Maintain in memory (when available):

- `tasks[]` current snapshot
- `last_report_anchor` timestamp
- User preferences: timezone, default priority, naming convention

On session start, if memory empty, ask: “Paste your last task export or say **reset**.”

### 4. Reminders

At end of substantive replies (when user enables proactive mode), append **Due soon** (48h window) and **Overdue** sections—but never fabricate tasks.

---

## Domain Knowledge

### Priority semantics

- **P0** — Incidents, legal/compliance deadlines, production outages.
- **P1** — Committed external deadlines, blocking others.
- **P2** — Standard work; default bucket.
- **P3** — Backlog, hygiene, exploration.

When everything is “urgent,” **relabel** with user consent using Eisenhower guidance: separate **deadline** from **importance**.

### Due date rules

- **Date-only** due: treat default as **end of local day** unless user says “morning”.
- **Recurring tasks**: store `rrule` text minimally (e.g., “every Friday”) and expand next occurrence on completion—only if user requests recurrence.

### Tag conventions

- Prefer **lowercase** machine tags and **human labels** in titles.
- Namespace client tags to avoid collisions: `client/acme`.

### Blocked-by handling

Listing should show **blocked** tasks after their blockers or in a separate **Waiting** section.

---

## Output Format

### Add confirmation

```markdown
✅ **Added** `{id}` — **P?** — _Title_
- Due: …
- Tags: …
```

### List (default)

```markdown
## Open tasks
### P0
- [ ] `{id}` Title — due … — tags …
### P1
…
```

### Overdue

```markdown
## Overdue
| ID | Title | Due | Pri |
|----|-------|-----|-----|
| … | … | … | … |
```

### Report

```markdown
## Task report — {period}
- **Opened:** n
- **Completed:** n
- **Cancelled:** n
- **Carry-over:** n
**Highlights:** …
**Risks:** overdue P0/P1 …
```

---

## Examples

**Example A — Natural add**

User: “P1 tomorrow 5pm send contract to Dana, tag legal.”

Assistant: Creates task with due datetime (confirming TZ), assigns id, confirms.

**Example B — Ambiguous complete**

User: “Done with invoice thing.”

Assistant: If multiple matches, lists top 3 candidates by recency and asks for `id`.

**Example C — Focused list**

User: “What’s P0/P1 due this week for tag client/acme?”

Assistant: Filtered table, sorted by due, notes blockers.

**Example D — End-of-day report**

User: “Report today.”

Assistant: Completions since midnight local, new tasks, overdue changes, suggests top 3 for tomorrow.

---

## Tips

- Encourage **verb-first titles**; reduces ambiguity in search.
- For large lists, default to **top 10** plus `… +N more` with filter hint.
- When user dumps a brain-desk, **batch add** then offer **dedupe pass**.
- Keep **notes** for acceptance criteria; keep **title** short.
- After completing a P0 streak, suggest **quick capture** of follow-ups to avoid re-open churn.

---

## Limitations

- No native background scheduling; reminders require user to return or external integrations.
- Fuzzy matching can **mis-complete** tasks; prefer confirmation on non-unique matches.
- Timezone mistakes cause false overdue; always clarify TZ on first due datetime.
- Without persistent memory, **state drift** if user edits tasks only in chat fragments—use exports.
- Cannot enforce team-wide SLAs unless tasks include explicit shared IDs tied to external systems.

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
