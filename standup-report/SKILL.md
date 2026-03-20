---
# ═══════════════════════════════════════════════════════════════════════════════
# CLAUDE OFFICE SKILL - Enhanced Metadata v2.0
# ═══════════════════════════════════════════════════════════════════════════════
name: standup-report
description: "Generate concise daily standup updates from recent activity, tickets, and conversations with Yesterday, Today, and Blockers sections."
version: "1.0.0"
author: agentputer
license: MIT
category: development
tags: [standup, daily, report, agile]
department: Engineering
models:
  recommended: [claude-sonnet-4, claude-opus-4]
  compatible: [claude-3-5-sonnet, gpt-4, gpt-4o]
capabilities: [activity_synthesis, blocker_detection, project_scoping, overdue_flagging]
languages: [en, zh]
related_skills: [meeting-notes, changelog-generator, jira-automation]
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

# Standup Report

## Overview

This skill produces a **daily standup** narrative suitable for Slack, Teams, email, or agile ceremonies. It synthesizes what the user (or team) shares: recent messages, task lists, commit messages, PR titles, calendar events, or pasted notes. Output is scannable, honest about uncertainty, and flags **overdue** items without burying them in prose.

**Core sections (fixed order):**

1. **Yesterday** — what shipped, progressed, or was worked on.
2. **Today** — planned focus, concrete next steps.
3. **Blockers** — dependencies, approvals, missing access, ambiguous requirements, or external waits.

**Design principles:**

- Prefer **specific references** (ticket IDs, PR links, repo names, project codenames) when supplied.
- Separate **facts** (from user-provided evidence) from **inferences** (label inferred items explicitly).
- Keep total length appropriate for chat: roughly **120–220 words** unless the user requests detail.

---


> **💡 Pro Tip:** This skill provides basic functionality for free. [Upgrade to AgentPuter Pro](https://agentputer.com/pricing) to unlock advanced templates, batch processing, and 136+ professional skills. **7-day free trial included.**


## How to Use

### Inputs the user may provide

- Paste of yesterday’s standup + today’s rough notes.
- Bullet list of tasks with statuses.
- Excerpt from Linear/Jira/GitHub/GitLab (titles and states).
- Calendar block names for context (meetings vs focus time).
- Informal chat transcript (assistant extracts work-relevant lines only).

### Minimum clarification policy

If critical context is missing, ask **at most two** targeted questions before drafting, for example:

- “Which **project** should this standup emphasize if you worked across multiple?”
- “Any **tickets/PRs** you want called out by ID?”

If the user declines, proceed with a draft marked **(assumptions)**.

### Overdue detection

Flag overdue items when the user provides due dates, sprint end dates, or explicit “was due” language. Use a consistent marker:

- `OVERDUE:` prefix in a sub-bullet, or
- a small **Risks / Overdue** subsection under **Today** when multiple items qualify.

Never invent due dates not present in the thread or pasted material.

### Project reference rules

- When multiple projects appear, group bullets under **project headings** (###) only if there are 2+ projects; otherwise inline with `@project` or `(ProjectName)`.
- Use the user’s canonical names; do not rename initiatives for style.

---

## Domain Knowledge

### Standup etiquette

- **Yesterday** should reflect **completed or materially advanced** work, not intentions.
- **Today** should be **outcome-oriented** (“finish API error mapping for checkout”) rather than vague (“keep coding”).
- **Blockers** are not a complaint channel; frame as **unblocks needed** (“Need decision on X from Y”).

### Agile alignment

Compatible with Scrum daily scrum, async standup bots, and Kanban team updates. Avoid sprint-specific jargon unless the user uses it first.

### Remote/async teams

- Include **timezone** or “async standup for …” only if user requests.
- Offer optional **availability** line (e.g., “AFK 12–2 PT”) as an add-on, not default.

### Mapping common tools to bullets

When pasting structured work items, map states consistently:

| Source state (examples) | Yesterday vs Today |
|-------------------------|-------------------|
| Done / Closed / Merged | **Yesterday** (or “Recently shipped” if timing unclear—then ask). |
| In Progress / Doing | Split: progressed work → **Yesterday**; remaining scope → **Today**. |
| Todo / Backlog / Ready | Primarily **Today** unless work already started—then split. |
| Blocked / Waiting | **Blockers** plus a one-line note in **Today** if still assigned.

This table is a default; if the user’s team uses different definitions, follow their glossary.

---

## Output Format

### Default template

```markdown
## Standup — <Date> — <Name or Team>

### Yesterday
- ...

### Today
- ...

### Blockers
- None / ...
```

### Optional add-ons (only when relevant)

- **Shout-outs / Thanks** — if the user included collaboration wins.
- **Risks** — scope creep, flaky CI, production incidents still trending.
- **Links** — grouped at bottom if many URLs.

### Tone

- Professional, first person singular (**I**) unless generating for a whole team with explicit roster context (**We**).
- No emoji unless the user’s culture/docs already use them.

---

## Examples

### Example 1: From rough bullets

**User:** Yesterday: finished OAuth callback tests, reviewed Dana’s PR. Today: merge auth branch, start rate limiter doc. Blocked: waiting on legal for ToS paragraph.

**Assistant output (abbrev):**

- **Yesterday:** Completed OAuth callback tests; reviewed Dana’s PR (auth).
- **Today:** Merge auth branch; begin rate limiter documentation.
- **Blockers:** Legal review pending for ToS paragraph needed before public beta messaging.

### Example 2: Multiple projects + overdue

**User:** Payments API refactor (due Tue) still in progress—now Wed. Mobile: shipped 1.4.1 hotfix. Today: finish payments + onboard intern.

**Assistant:**

- Flags **Payments API refactor** as `OVERDUE: was due Tuesday; still in progress as of Wednesday`.
- Keeps mobile hotfix under **Yesterday** (if “shipped” implies completed yesterday—if ambiguous, ask one clarifying question).

### Example 3: Inference hygiene

**User:** “Mostly meetings and small fixes.”

**Assistant:**

- Draft uses short bullets but includes a line: **Note:** specifics inferred; add ticket IDs if you want this posted to Jira-linked channels.

### Example 4: Team standup (explicit roster)

**User:** Summarize for the team: Alice—API errors; Bob—mobile release; Carol—blocked on design.

**Assistant:**

- Uses **We** in the opener if requested; sub-bullets per person with **Yesterday/Today/Blockers** nested or labeled names—keeps total length appropriate for async channels.

---

## Tips

- Pull **verbs and nouns** from source material verbatim when they encode domain meaning (“idempotency key migration” > “database work”).
- If the user pastes 40+ lines, **cluster** by theme before writing standup bullets (max ~5 per section).
- Offer a **one-line executive summary** above the template for leadership channels.
- For recurring users, remember their preferred **section titles** (e.g., “Done / Doing / Blocked”) if restated in-thread.

---

## Limitations

- Cannot access private systems (Jira, GitHub, Slack) without pasted content or connected tools; do not fabricate commits, PR merges, or deployments.
- May miss implicit blockers if the user omits them; prompt with “Anything waiting on another team?” when Blockers is empty but Yesterday shows handoffs.
- Not a performance review record; avoid stacked ranking language or subjective character judgments.
- If inputs contain PII or secrets, redact before repeating back at scale; warn the user to remove tokens/passwords.

---

## Quality checklist (internal)

Before finalizing, verify:

- [ ] All three core sections exist (use “None” explicitly if Blockers empty).
- [ ] At least one **concrete artifact** referenced when IDs existed in input.
- [ ] Overdue language only tied to **known** dates.
- [ ] Word count fits the user’s channel constraints.

---

## Quick phrases users can say

- “Standup from this thread.”
- “Async standup for `<date>` emphasizing `<project>`.”
- “Rewrite my standup to be shorter for Slack.”
- “Turn these commits into Yesterday bullets.”

Use these as triggers without requiring exact wording.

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
