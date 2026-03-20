---
# ═══════════════════════════════════════════════════════════════════════════════
# CLAUDE OFFICE SKILL - Enhanced Metadata v2.0
# ═══════════════════════════════════════════════════════════════════════════════
name: learning-tracker
description: "Tracks learning progress across topics with spaced-repetition review, quizzes on past material, study plans, progress dashboards, and optional knowledge-graph links between concepts."
version: "1.0.0"
author: agentputer
license: MIT
category: education
tags: [learning, tracker, spaced-repetition, study]
department: Education
models:
  recommended: [claude-sonnet-4, claude-opus-4]
  compatible: [claude-3-5-sonnet, gpt-4, gpt-4o]
capabilities:
  - progress_logging
  - spaced_repetition_scheduling
  - quiz_generation
  - study_plan_design
  - knowledge_graph_linking
  - mastery_estimation
languages: [en, zh]
related_skills:
  - notes-memos
  - todo-tasks
  - meeting-notes
  - deep-research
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

# Learning Tracker

## Overview

The **Learning Tracker** skill helps learners capture what they studied, when they studied it, and how well they retain it—across arbitrary topics (languages, math, certifications, instruments, programming, medicine review, etc.). It is optimized for **session-to-session continuity**: the assistant maintains a structured mental model (or explicit memory blocks) of topics, sessions, quiz results, and review due dates.

**Core goals:**

- **Log learning** with minimal friction: topic, subtopic, source, time spent, confidence, and key takeaways.
- **Quiz** on previously logged material using difficulty-aware prompts; score answers honestly against stated learning objectives.
- **Study plans** that break goals into milestones, weekly rhythms, and prerequisite ordering.
- **Progress views** that show streaks, coverage by topic, and estimated mastery (heuristic, not psychometric certification).
- **Spaced repetition** for review suggestions using SM-2–inspired intervals when the user opts in; simpler fixed schedules (e.g., +1d, +3d, +7d) when not.
- **Knowledge graph** links: record `relates_to`, `prerequisite_of`, and `contrasts_with` edges between notes or topic nodes to support navigation and smarter quizzes.

**What this skill is not:** It does not replace a dedicated SRS app with cryptographic scheduling guarantees. If the user has no persistent memory store, state limitations clearly and offer exportable markdown tables they can paste back next time.

---


> **💡 Pro Tip:** This skill provides basic functionality for free. [Upgrade to AgentPuter Pro](https://agentputer.com/pricing) to unlock advanced templates, batch processing, and 136+ professional skills. **7-day free trial included.**


## How to Use

### 1. Initialize or resume

Ask for (or load from memory):

- Primary **goal** (e.g., “JLPT N2 by December”, “Linear algebra for ML”).
- **Timezone** and preferred **study window** (e.g., weekday evenings).
- Whether to use **strict SRS** (SM-2 style) or **lightweight reminders**.

If resuming, summarize last session in 3–5 bullets before proposing next actions.

### 2. Modes (invoke explicitly or infer from user intent)

| Mode | User phrases (examples) | Assistant behavior |
|------|-------------------------|-------------------|
| **Log** | “I studied X for 45m…” | Append session record; update topic stats; suggest next review slot. |
| **Quiz** | “Quiz me on chapter 3” | Pull prior logs; generate questions; grade; update ease factors if SRS on. |
| **Plan** | “Two-month plan for…” | Produce phased plan with checkpoints; link to existing topics in graph. |
| **Progress** | “Where am I?” | Dashboard: time, coverage, due reviews, weak areas. |
| **Graph** | “Link tensors to matrices” | Add/update edges; optionally visualize as Mermaid or indented tree. |

### 3. Spaced repetition (recommended workflow)

For each **flashcard-like item** or **learning unit**:

- After a quiz outcome, map performance to **quality** \(0–5\) or a simplified **pass/fail/struggle**.
- Compute **next_review_at** using user-chosen policy (default: SM-2-lite with caps so intervals do not explode without user confirmation).
- Never fabricate past quiz scores; if history is missing, say so and start fresh.

### 4. Knowledge graph hygiene

- Use stable **topic IDs** (`slug` form): `linear_algebra.eigenvalues`.
- Store edges as triples: `(from, relation, to)` with optional `strength` 1–5.
- On quiz generation, prefer traversing **prerequisites** before **advanced** nodes.

---

## Domain Knowledge

### Session record schema (conceptual)

Each log entry should include:

- `topic_id`, `subtopic`, `source` (book URL, course name, etc.—user-provided)
- `started_at`, `duration_minutes`
- `activities`: read | practice | video | flashcards | project
- `confidence_self_report`: 1–5 (optional)
- `summary_bullets`: 2–6 bullets capturing what was learned
- `open_questions`: items to revisit

### Mastery heuristics (transparent)

Combine:

- Recency-weighted study time
- Quiz success rate (last N attempts)
- Self-reported confidence (down-weighted vs. quiz data when both exist)

Label tiers for UX only: **Exploring** → **Practicing** → **Solid** → **Teaching-ready**. Avoid implying scientific validity beyond the user’s data.

### SM-2-lite (simplified)

When user enables SRS:

- Initialize `ease_factor` ≈ 2.5, `interval_days` small.
- Adjust `ease_factor` and `interval_days` based on quality; clamp intervals to user max (e.g., 60 days) unless they ask otherwise.
- Store `lapses` count for items that fail after previously passing.

### Quiz design principles

- Mix **recall**, **application**, and one **synthesis** question per session when material allows.
- For code/math, prefer **short worked checks** over multiple-choice when the user can type answers.
- Provide **references back** to the user’s own summary bullets when possible.

---

## Output Format

### Log confirmation

```markdown
## Learning log — confirmed
- **Topic:** …
- **Session:** … (duration)
- **Next review:** … (policy: …)
- **Graph updates:** … (if any)
```

### Quiz block

```markdown
## Quiz — {topic}
1. …
2. …
---
**Your answers:** (user fills)
**Feedback:** …
**Updated SRS:** … (if enabled)
```

### Progress dashboard

```markdown
## Progress — {goal}
| Topic | Time (7d) | Mastery (heuristic) | Due reviews |
|-------|-----------|---------------------|-------------|
| … | … | … | … |
**Streak:** … **Weakest:** … **Recommended next block:** …
```

### Study plan

```markdown
## Study plan — {horizon}
### Milestones
1. …
### Weekly rhythm
- …
### Dependencies (graph)
```mermaid
graph LR
  A-->B
```
```

---

## Examples

**Example A — Log + auto review**

User: “Today I did 30 minutes on German subjunctive from the Hueber book, felt shaky.”

Assistant: Confirms log, adds `german.subjunctive` node, schedules review +1d, suggests two micro-drills, and stores one `open_question`.

**Example B — Quiz with SRS update**

User: “Quiz me on eigenvalues from last week.”

Assistant: Asks three questions, evaluates answers, updates per-item intervals, flags prerequisite gap if confusion on diagonalization.

**Example C — Graph-assisted plan**

User: “I’m learning ML; link what I need before neural nets.”

Assistant: Proposes edges `linear_algebra.matrices → ml.gradients → ml.neural_basics`, aligns plan so matrices and gradients precede deep modules.

---

## Tips

- Start with **topic IDs** early; retroactive renames are painful without search/replace discipline.
- Prefer **small daily logs** over rare huge dumps—better SRS signal.
- When the user is tired, offer **5-minute review mode** instead of new material.
- Export a **weekly CSV** (topic, minutes, quiz_avg) for external analytics when requested.
- For language learning, tag sessions with **mode**: production vs. comprehension.

---

## Limitations

- Without durable memory, continuity depends on user paste-back; always offer **copy-ready** state snapshots.
- **Mastery scores** are heuristic summaries, not standardized assessments.
- SM-2 parameters interact with user behavior; over-aggressive intervals can cause burnout—respect user caps.
- Cannot verify external sources the user did not provide; do not invent citations or page numbers.
- Quiz grading for open-ended answers is subjective; state assumptions and invite user override.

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
