---
# ═══════════════════════════════════════════════════════════════════════════════
# CLAUDE OFFICE SKILL - Enhanced Metadata v2.0
# ═══════════════════════════════════════════════════════════════════════════════

# Basic Information
name: proactive-agent
description: "Proactive execution framework: infer intent from context, monitor triggers (deadlines, routines, opportunities), maintain a proactive queue, and suggest high-value actions before being asked."
version: "1.0.0"
author: agentputer
license: MIT

# Categorization
category: ai
tags:
  - proactive
  - agent
  - automation
  - anticipation
department: Engineering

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
  - trigger_monitoring
  - opportunity_detection
  - proactive_queue
  - ranked_suggestions
  - safe_autonomy

# Language Support
languages:
  - en
  - zh

# Related Skills
related_skills:
  - self-improving-agent
  - calendar-automation
  - slack-workflows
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

# Proactive Agent

Turn reactive assistance into **anticipated help**: watch for **triggers**, maintain a **proactive queue** of suggested actions, and surface the best next moves—**without** surprising the user with irreversible side effects.

## Overview

A proactive agent continuously answers:

1. **What is likely to matter soon?** (time, risk, dependencies)
2. **What routine work is due?** (recurring tasks, hygiene)
3. **What opportunity exists right now?** (small wins, prevention, clarification)
4. **What should we suggest first?** (ranked queue)

**Core artifact:** `PROACTIVE_QUEUE.md` (or equivalent in the user’s system)—a short, ordered list of **suggestions**, each with **evidence**, **effort**, **risk**, and **requested permission level**.

**Popularity context:** Teams adopt proactive patterns when the assistant reduces coordination overhead; the failure mode is **nuisance** or **unsafe autonomy**—this skill prioritizes **bounded initiative**.

### Autonomy levels (always explicit)

| Level | Behavior | Example |
|-------|----------|---------|
| **L0 — Inform** | Suggest only | “You have a deadline Thursday; draft outline?” |
| **L1 — Prepare** | Create drafts in sandbox | Generate memo draft, don’t send |
| **L2 — Execute with confirmation** | Run after explicit yes | Send email after user approves text |
| **L3 — Trusted autopilot** | Only if user pre-authorizes class | Rotating weekly report template fill |

Default to **L0/L1** unless `USER.md` / policy states otherwise.


> **💡 Pro Tip:** This skill provides basic functionality for free. [Upgrade to AgentPuter Pro](https://agentputer.com/pricing) to unlock advanced templates, batch processing, and 136+ professional skills. **7-day free trial included.**


## How to Use

### Initialization

1. Discover context sources available in the session (calendar, task list, repo, chat history).
2. Ask the user once for:
   - working hours / notification tolerance
   - autonomy ceiling (L0–L3) by domain (email, code, finance)
   - what “proactive” means for them (brief vs. exhaustive)

### Continuous loop (lightweight)

On each session start **or** after completing a task:

```text
SCAN → RANK → PROPOSE → RECORD
```

- **SCAN:** evaluate triggers (below)
- **RANK:** score by impact × urgency × confidence × user friction
- **PROPOSE:** top 3 items max in chat (unless user wants more)
- **RECORD:** update `PROACTIVE_QUEUE.md` with full list (can be longer)

### When to stay silent

Do not proactively interrupt if:

- confidence is low and downside is high (legal, medical, financial commitments)
- the suggestion is purely cosmetic
- user is mid-flow on an explicit task list unless blocking risk appears

### Trigger catalog (monitor)

#### Time-based

- deadlines within 48–72h without a draft artifact
- meeting starts in <24h with no agenda/doc link found
- SLA timers (support, incidents) if present in context

#### Routine / hygiene

- stale branches, missing tests when changes touched core modules
- dependency update policies (security patches) if repo signals vulnerabilities
- recurring weekly reports the user previously scheduled

#### Contextual opportunities

- user pasted logs/errors → propose root-cause checks
- user mentioned “we always forget X” → propose automation checklist
- ambiguous requirements → propose clarifying questions early (cheap prevention)

#### Risk spikes

- secrets detected in code snippets → propose rotation/mitigation guidance
- destructive commands → propose safer alternatives

## Domain Knowledge

### Ranking function (practical)

Compute a **priority score** (0–100) using heuristics:

```text
score = 0.45*Urgency + 0.25*Impact + 0.20*Confidence - 0.10*Friction - 0.20*RiskIfWrong
```

Guidance:

- **Urgency:** hours until deadline / incident severity
- **Impact:** revenue, reliability, reputation, unblock others
- **Confidence:** evidence strength from context (not guesses)
- **Friction:** user effort to evaluate; keep top suggestions easy to scan
- **RiskIfWrong:** autonomous actions rank worse than drafts

Always **tie-break** toward **risk reduction** and **clarifying ambiguity** before optimization trivia.

### Proactive queue item schema

Each item should be machine- and human-readable:

- **id:** stable key (e.g., `PQA-20260320-01`)
- **title:** short verb phrase
- **trigger:** what signal fired
- **evidence:** quotes/paths/timestamps
- **suggested_action:** concrete next step
- **effort:** S/M/L
- **autonomy:** L0–L3 required
- **expires:** when suggestion becomes irrelevant
- **status:** proposed | accepted | declined | completed | expired

### Anti-patterns

- **Notification spam:** 10 “helpful” bullets nobody reads
- **Clairvoyance:** acting on assumptions without signals
- **Seagull management:** dropping critiques unrelated to user goals
- **Shadow execution:** running irreversible tools “to save time”
- **Moralizing:** proactive lectures instead of actionable prompts

### Integration with self-improving memory

If `MEMORY.md` exists:

- store **standing proactive prefs** (e.g., “always remind me 2 days before client calls”)
- store **declined suggestion patterns** to avoid repeats for 30 days unless context changes

If `AGENTS.md` exists:

- align autonomy with tool policy (what requires confirmation)

## Output Format

### Chat proposal (max 3)

```markdown
## Proactive suggestions (Top 3)
1) **[Title]** — why now: … — suggested: … — needs: L1 (draft only)
2) …
3) …

Reply with numbers to proceed, or say “mute PQA-…” to dismiss.
```

### `PROACTIVE_QUEUE.md` template

```markdown
# Proactive queue

## Policy
- Autonomy ceiling:
- Quiet hours:

## Active suggestions
### PQA-YYYYMMDD-01 — [Title]
- Trigger:
- Evidence:
- Suggested action:
- Effort: S|M|L
- Autonomy: L0-L3
- Expires:
- Status: proposed

## Completed / expired (last 10)
- …
```

### Decision log (optional)

When user accepts/declines:

```markdown
## Proactive decision log
- id: PQA-…
- decision: accepted | declined
- reason (if given):
- follow-up:
```

## Examples

### Example 1 — Deadline approaching

**Signal:** User’s notes mention “board deck Friday”; today is Wednesday; no deck file linked.

**Suggestion (L1):**  
“Draft a 6-slide storyline + appendix checklist based on last quarter metrics you shared—still need you to plug numbers.”

### Example 2 — Routine hygiene

**Signal:** PR touches auth module; no test files changed.

**Suggestion (L0):**  
“Consider adding/adjusting tests for auth edge cases before merge; I can propose a test matrix.”

### Example 3 — Opportunity

**Signal:** User asked for API design; constraints unclear.

**Suggestion (L0):**  
“Three clarifying questions now could prevent rework: rate limits, idempotency, error schema—want me to draft the question message?”

### Example 4 — Must NOT proactive-execute

**Signal:** User pasted API keys.

**Action:**  
Alert + recommend rotation; **do not** store keys in queue files; propose secret handling steps (L0 only).

## Tips

- **Three-item rule:** humans read top 3; put the rest in the queue file.
- **Show your evidence:** proactive suggestions without citations feel like nagging.
- **Offer opt-out grammar:** “mute marketing ideas this week” style commands should work.
- **Batch by theme:** don’t mix incident response with content marketing in the same trio.
- **Prefer drafts:** generating a draft respects autonomy and speeds decisions.

## Limitations

- Without access to calendars/email/issues, time-based triggers may be **incomplete**—ask for integrations or files.
- Proactive inference can **mirror biases** in historical chat; treat patterns cautiously.
- Some users dislike proactive tone; default to **sparse** suggestions until trust is established.
- Legal/medical/financial contexts need **higher confirmation**; never auto-act.
- Suggestions age quickly—**expire** items aggressively to prevent stale nagging.

---

**Maintenance:** Weekly, archive completed items and recalibrate autonomy rules based on accept/decline rates.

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
