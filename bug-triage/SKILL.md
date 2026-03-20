---
# ═══════════════════════════════════════════════════════════════════════════════
# CLAUDE OFFICE SKILL - Enhanced Metadata v2.0
# ═══════════════════════════════════════════════════════════════════════════════
name: bug-triage
description: "Triage bug reports: extract structured facts, assess severity, assign priority, and suggest routing. Compare to similar past issues and clarify missing reproduction details."
version: "1.0.0"
author: agentputer
license: MIT
category: development
tags: [bugs, triage, priority, issues]
department: Engineering/Product
models:
  recommended: [claude-sonnet-4, claude-opus-4]
  compatible: [claude-3-5-sonnet, gpt-4, gpt-4o]
capabilities: [report_structuring, severity_scoring, priority_recommendation, deduplication_hints, assignee_routing]
languages: [en, zh]
related_skills: [log-analyzer, code-review, deploy-checker]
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

# Bug Triage

## Overview

This skill standardizes **incoming bug reports** into engineering-ready tickets. It extracts **reproduction steps**, **expected vs actual** behavior, **environment**, **scope/blast radius**, and **customer impact**, then recommends **severity**, **priority**, and **team/person routing**. It also supports **deduplication hints** by comparing language to past issues the user provides—without inventing a database of bugs that does not exist.

**What this skill enables**

- Convert messy narratives into **structured fields** suitable for Jira/GitHub Issues/Linear.  
- Apply **consistent severity rubrics** (S0–S3 or P0–P4 style) aligned to user-defined policy.  
- Generate **clarifying questions** when reproduction is incomplete.  
- Propose **labels/components** and **on-call routing** based on symptoms and subsystems.

**Boundaries**

- Cannot access private issue trackers unless the user connects them or pastes data.  
- **Do not invent** similar tickets; if no history is given, say duplicates are unknown and suggest search keywords.  
- Legal/medical safety issues may need **escalation policies** beyond this skill—follow org process.

---


> **💡 Pro Tip:** This skill provides basic functionality for free. [Upgrade to AgentPuter Pro](https://agentputer.com/pricing) to unlock advanced templates, batch processing, and 136+ professional skills. **7-day free trial included.**


## How to Use

1. **Intake**  
   Capture raw report: source (customer, QA, SRE), urgency voice, attachments mentioned (logs, screenshots, HAR).

2. **Extract structured facts**  
   - **Title** candidate: symptom + area (concise).  
   - **Steps to reproduce** (numbered).  
   - **Expected result** vs **actual result**.  
   - **Environment**: app version, OS/browser, locale, account type, feature flags if known.  
   - **Frequency**: always / intermittent / once.  
   - **Workarounds** if any.

3. **Impact assessment**  
   Users affected (% or count if known), data integrity risk, security implications, revenue/checkout impact, SLA breach potential.

4. **Severity**  
   Map to the user’s rubric. Default mapping if none provided:  
   - **S0/P0**: widespread outage, data loss, security incident.  
   - **S1/P1**: major feature broken for many users, no workaround.  
   - **S2/P2**: significant bug with workaround or limited scope.  
   - **S3/P3**: minor UI/copy/edge case.  
   - **S4/P4**: cosmetic or nice-to-have.

5. **Priority**  
   Combine severity with **effort hints**, deadlines, and milestone constraints. Priority may differ from severity when fix is trivial or risk is contained.

6. **Routing**  
   Suggest team (frontend, backend, infra, mobile) and **skill-based assignee** (e.g., payments engineer) as a recommendation, not an order.

7. **Similar past bugs**  
   If the user supplies a list of titles/snippets, compute **textual similarity** and propose top 3 candidates with rationale. Otherwise output **search queries** for the tracker.

8. **Quality gate**  
   If reproduction is impossible from text, output **blocker questions** before engineering starts.

---

## Domain Knowledge

- **Intermittent bugs** need time correlation, build IDs, and trace IDs—ask early.  
- **Environment parity**: “works on staging” often signals data/state differences or feature flags.  
- **Regressions** should link to suspected release window or deploy time.  
- **Performance bugs** need metrics: p95/p99, device class, network conditions.  
- **Accessibility** issues belong in dedicated a11y acceptance criteria when relevant.  
- **Security-sensitive** reports should avoid public channels; note disclosure handling.

---

## Output Format

```markdown
## Bug triage packet
**Proposed title:** …

### Summary
…

### Reproduction
1. …

### Expected vs actual
- Expected: …
- Actual: …

### Environment
- …

### Impact
- Users: …
- Blast radius: …
- Workaround: …

### Severity / priority (recommended)
- Severity: … (rationale)
- Priority: … (rationale)

### Routing (recommended)
- Team: …
- Likely subsystem: …
- Suggested assignee profile: …

### Duplicate / related search
- Queries: …
- Possible duplicates (if data provided): …

### Questions for reporter
- …

### Attachments to request
- …
```

---

## Examples

**Example A — Vague “app crashes”**

- Extract device/OS/app version requests first.  
- Severity provisional **S2** until scope known; priority **medium**.  
- Questions: exact screen, reproducibility, last upgrade time, crash dialog text.

**Example B — Payment failure at checkout**

- High default severity if money path affected.  
- Request correlation ID, order id (masked), payment method class (card/wallet), error code.  
- Route to payments + add fraud/chargeback note if double-charge suspected.

**Example C — UI misalignment on one browser**

- Likely **S3**; priority depends on marketing launch.  
- Request screenshot + viewport width + zoom level + browser version.

---

## Tips

- Prefer **one primary symptom** in the title; put secondary issues in body.  
- When reporters mix feature requests and bugs, **split** into two tickets.  
- If steps are irreproducible internally, propose **screen recording** and **HAR** capture guidelines (without exposing secrets).  
- Use **neutral tone** in triage notes; avoid blaming users.  
- For multi-language reports, preserve **original error strings** for searchability.

---

## Limitations

- Cannot verify reproduction without environment access or detailed steps.  
- Assignee recommendations are **heuristic**; real load and expertise live outside this skill.  
- Similar-bug matching from memory is **not allowed**—only from user-supplied history or search results they paste.  
- Does not perform **code root cause analysis** unless stack traces and codebase context are provided (pair with engineering review).  
- Regulatory classifications (e.g., medical device reporting) require org-specific workflows not covered here.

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
