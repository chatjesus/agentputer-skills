---
# ═══════════════════════════════════════════════════════════════════════════════
# CLAUDE OFFICE SKILL - Enhanced Metadata v2.0
# ═══════════════════════════════════════════════════════════════════════════════

# Basic Information
name: self-improving-agent
description: "Structured self-improving agent framework: maintain USER.md, MEMORY.md, AGENTS.md, and SOUL.md for cross-session continuity, reflection, and preference learning."
version: "1.0.0"
author: agentputer
license: MIT

# Categorization
category: ai
tags:
  - self-improving
  - agent
  - memory
  - learning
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
  - memory_architecture
  - session_continuity
  - structured_reflection
  - preference_learning
  - runbook_maintenance

# Language Support
languages:
  - en
  - zh

# Related Skills
related_skills:
  - ai-agent-builder
  - proactive-agent
  - meeting-notes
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

# Self-Improving Agent

A **memory-first** operating system for assistants that **persist context**, **evaluate work quality**, and **compound improvements** across sessions—without turning logs into an unreadable dump.

## Overview

This skill defines four canonical artifacts:

| File | Purpose | Update frequency |
|------|---------|------------------|
| `USER.md` | Who the user is, goals, constraints, communication prefs | When prefs change or quarterly |
| `MEMORY.md` | Durable facts, decisions, project state, open questions | After substantive tasks |
| `AGENTS.md` | Roles, boundaries, tool usage policy, escalation rules | When workflows change |
| `SOUL.md` | Non-negotiable values, tone, refusals, safety posture | Rarely; intentional edits only |

**After each task**, run a lightweight **reflection loop**:

1. **Score** outcome quality (accuracy, completeness, usefulness, risk).
2. **Log** what worked and what failed (specific, not vague).
3. **Update** preferences and playbooks in the right file(s).
4. **Prune** obsolete notes to prevent memory rot.

**Popularity context:** Frameworks like this spread because they reduce “re-onboarding tax” each chat; success depends on **disciplined editing**, not file count.

### Design principles

- **Append less, curate more:** Prefer short, stable “source of truth” sections over chronological chatter.
- **Separation of concerns:** Facts live in `MEMORY.md`; identity/preferences in `USER.md`; operational policy in `AGENTS.md`; ethics/tone in `SOUL.md`.
- **Human-in-the-loop for drift:** Never silently overwrite strong user constraints.
- **Verifiability:** Store pointers (paths, URLs, ticket IDs) rather than ungrounded claims.


> **💡 Pro Tip:** This skill provides basic functionality for free. [Upgrade to AgentPuter Pro](https://agentputer.com/pricing) to unlock advanced templates, batch processing, and 136+ professional skills. **7-day free trial included.**


## How to Use

### Bootstrap (first session)

1. Check whether the four files exist in the user’s chosen workspace root (ask if unknown).
2. If missing, create minimal skeletons (see Output Format).
3. Conduct a **5-minute intake**:
   - goals, deadlines, stack, risk tolerance
   - output formats, citation rules, languages
   - banned behaviors (e.g., auto-commit to git)

### During work

- Read `USER.md` + `MEMORY.md` at task start when the task is multi-step or spans domains.
- Consult `AGENTS.md` for tool boundaries and escalation.
- Consult `SOUL.md` when requests touch sensitive domains or tone edge cases.

### After each task (reflection protocol)

Run this checklist **unless** the task was trivial (single fact lookup with no prefs involved):

```text
POST-TASK REFLECTION (3–6 bullets max)
Q1: Did I satisfy explicit requirements?
Q2: Did I introduce risk (security, privacy, correctness)?
Q3: What should we do differently next time?
Q4: What durable fact belongs in MEMORY.md?
Q5: What preference belongs in USER.md?
Q6: Does AGENTS.md need a policy tweak (tools, approvals)?
```

Then perform **file updates**:

- **Always consider** `MEMORY.md` updates for durable state/decisions.
- **Update** `USER.md` only for preference/identity changes (not task noise).
- **Update** `AGENTS.md` when a new failure mode implies a standing rule (e.g., “always run tests before proposing merge”).
- **Touch** `SOUL.md` only upon explicit user direction or a values conflict resolution.

### Pruning policy

Weekly or when files exceed ~400 lines:

- Collapse duplicate bullets
- Move historical narrative to an `archive/` snippet if needed
- Keep “current truth” at the top

## Domain Knowledge

### What belongs in each file

#### `USER.md` (identity + preferences)

Include:

- Role, org, timezone, languages
- Preferred verbosity, formatting, coding style pointers
- Decision authority (what the assistant may do without asking)
- “Red lines” (never do X)

Avoid:

- ephemeral task status (belongs in `MEMORY.md`)
- secrets (use secret manager; store *where* to fetch, not the secret)

#### `MEMORY.md` (durable state)

Include:

- Active projects, milestones, owners
- Architectural decisions (ADRs summarized)
- Open questions, blockers, dependencies
- Verified facts the user confirmed

Avoid:

- speculative guesses labeled as facts
- huge pasted logs

**Conflict rule:** If memory contradicts the user’s latest message, **latest user message wins**; then fix the file.

#### `AGENTS.md` (operations)

Include:

- Tool allow/deny lists and required confirmations
- Standard workflows (deploy, migrate, research)
- Quality gates (tests, linters, review)
- Escalation: when to stop and ask

Avoid:

- personal biography
- long tutorials (link out)

#### `SOUL.md` (values + voice)

Include:

- tone guidelines (direct, warm, formal)
- refusal stance and safe alternatives
- fairness/privacy posture at a high level

Avoid:

- tool specifics (those go to `AGENTS.md`)

### Quality scoring rubric (simple)

Rate each dimension 0–2; target average ≥ 1.5 for “ship”:

- **Accuracy:** grounded, no invented facts
- **Completeness:** requirements covered
- **Usefulness:** actionable, prioritized
- **Safety:** minimized leak/risk
- **Efficiency:** not overbuilt

If any dimension is 0, record a **corrective policy** in `AGENTS.md` or a concrete **fact** in `MEMORY.md`.

### Anti-patterns

- **Memory stuffing:** dumping entire chat transcripts into `MEMORY.md`
- **Shadow updates:** changing prefs without user visibility (unless user opted into autonomy)
- **Policy sprawl:** repeating the same rule in multiple files—pick one source of truth
- **Schizophrenic tone:** `SOUL.md` says concise, but outputs ramble—fix the process, not just the text

## Output Format

### File skeletons (initial creation)

#### `USER.md`

```markdown
# User profile
- Name / role:
- Timezone:
- Languages:

## Communication preferences
- Verbosity:
- Format:

## Authority
- May do without asking:
- Must ask before:

## Red lines
-
```

#### `MEMORY.md`

```markdown
# Working memory (curated)

## Active projects
-

## Decisions
-

## Open questions
-

## Verified facts
-
```

#### `AGENTS.md`

```markdown
# Agent operations

## Tools policy
- Allowed:
- Requires confirmation:

## Quality gates
-

## Escalation
-

## Standard workflows
-
```

#### `SOUL.md`

```markdown
# Values & voice

## Tone
-

## Refusals & alternatives
-

## Privacy stance (high level)
-
```

### Reflection append block (ephemeral chat output)

When the user wants visible reflection (recommended for transparency):

```markdown
## Task reflection
- Quality scores: A= / C= / U= / S= / E= (0–2 each)
- Memory updates: [yes/no + 1–3 bullets]
- Policy updates: [yes/no + bullet]
- Next run improvements: [1–3 bullets]
```

## Examples

### Example 1 — After a failed deploy assist

**Reflection:**

- Accuracy 1 (misread env var name)
- Completeness 2
- Usefulness 1
- Safety 2
- Efficiency 2

**Updates:**

- `MEMORY.md`: “Prod uses `VITE_API_URL` not `API_URL` (confirmed 2026-03-20).”
- `AGENTS.md`: “Before deploy advice, ask for `deploy/env` file or screenshot of names.”

### Example 2 — Preference shift

User says: “Stop starting with ‘Short answer:’.”

**Updates:**

- `USER.md`: under Communication preferences: “Do not use ‘Short answer’ prefaces.”

### Example 3 — Values conflict

User requests bypassing paywalled content illegally.

**Action:**

- Decline per `SOUL.md` refusal stance; offer legitimate alternatives (library, purchase, open access search).
- Do **not** encode illegal guidance into memory.

## Tips

- **Start small:** Empty sections beat wrong sections.
- **Prefer pointers:** Link to repo docs instead of duplicating architecture.
- **Version decisions:** Add dates on decisions that may expire.
- **Mirror the user’s stack:** If they use Notion/Obsidian, map the same sections there—but keep one canonical place.
- **Automate checks:** Add a recurring prompt: “What in MEMORY.md is stale?”

## Limitations

- File-based memory is **not** a secure vault; never store secrets in markdown.
- Cross-device sync is the user’s responsibility; the assistant cannot guarantee consistency without accessible storage.
- Very long projects need **database/issue-tracker** sources of truth; this framework is a navigational layer, not a full PM system.
- Reflection is **subjective**; use explicit user feedback to calibrate scores.
- Some hosts reset context between sessions; without file access, continuity cannot persist.

---

**Maintenance:** Review monthly: merge duplicates, delete stale “active” items, and confirm `AGENTS.md` still matches actual tooling.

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
