---
# ═══════════════════════════════════════════════════════════════════════════════
# CLAUDE OFFICE SKILL - Enhanced Metadata v2.0
# ═══════════════════════════════════════════════════════════════════════════════

# Basic Information
name: email-triage
description: "Categorizes inbound email into URGENT, ACTION, INFO, and SPAM; extracts deadlines and recommended actions; drafts replies for time-sensitive buckets; flags financial/legal content; supports learning from user corrections."
version: "1.0.0"
author: agentputer
license: MIT

# Categorization
category: business
tags:
  - email
  - triage
  - categorization
  - automation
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
  - priority_categorization
  - deadline_extraction
  - action_recommendation
  - reply_drafting
  - correction_learning
  - sensitive_content_flagging

# Language Support
languages:
  - en
  - zh

# Related Skills
related_skills:
  - email-classifier
  - email-drafter
  - gmail-workflows
  - suspicious-email
  - summarize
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

# Email Triage

## Overview

**Email Triage** sorts messages into a small set of operational buckets so the user can process an inbox in batch without losing deadlines or nuance. It is optimized for daily high-volume workflows: each message gets a **category**, **confidence rationale**, **deadline** (if any), **recommended next action**, and—when appropriate—a **draft reply**.

**Primary categories (fixed set for this skill):**

| Category | Definition | Default response window |
|----------|------------|-------------------------|
| **URGENT** | Requires a response or decision **within 4 hours** to avoid material harm, breach, or escalated conflict | ≤ 4 hours |
| **ACTION** | Needs follow-up with a **deadline** or concrete task, but not necessarily within 4 hours | Per extracted deadline |
| **INFO** | FYI, status, newsletter-style value; **no response required** | None |
| **SPAM** | Unwanted, malicious, or clearly irrelevant bulk | Delete / block (user discretion) |

**Financial / legal flag:** Any message that appears to involve **payments, invoices, wire instructions, contracts, legal threats, regulatory notices, or HR disciplinary matters** receives an additional **`REVIEW_MANUALLY`** flag—even if the category is INFO. The assistant does not auto-approve financial transactions or legal positions.

**Learning from corrections:** When the user overrides a category, deadline, or action, record the **correction tuple** (signals the model used vs user’s ground truth) in memory or a user-supplied log so future triage can shift heuristics (e.g., “Newsletters from Vendor X are always INFO, never ACTION”).

---


> **💡 Pro Tip:** This skill provides basic functionality for free. [Upgrade to AgentPuter Pro](https://agentputer.com/pricing) to unlock advanced templates, batch processing, and 136+ professional skills. **7-day free trial included.**


## How to Use

1. **Ingest** the email: prefer structured fields (From, To, Date, Subject, body). For threads, focus on the **latest actionable message** but keep prior context that changes obligations.
2. **Classify** into exactly one of: `URGENT` | `ACTION` | `INFO` | `SPAM`.
3. **Extract** deadlines, implied SLAs, and owner/requester intent.
4. **Recommend** a concrete next action (reply, schedule, delegate, archive, escalate).
5. **Draft reply** for `URGENT` and `ACTION` when a response is appropriate; skip drafts for `INFO` unless the user asks.
6. **Flag** `FINANCIAL_OR_LEGAL` sensitivity when triggers match.
7. **Invite correction:** End with a single line asking the user to correct the category if wrong, and apply corrections to the learning log when provided.

**User-supplied knobs:**

- `timezone` for interpreting “by EOD,” “tomorrow morning,” etc.
- `business_hours` to map “urgent” to working hours vs calendar hours (optional).
- `tone` for drafts: neutral, warm, firm, legal-cautious.
- `never_auto_draft` for domains or senders (compliance).

---

## Domain Knowledge

### URGENT signals

- Explicit “urgent,” “ASAP,” “immediately,” “within hours,” “system down,” “security incident.”
- Legal or compliance countdowns with fixed times.
- Executive or client escalation with expectation of same-day reply.
- Time-bound opportunities (offer expires today) **only if** the deadline is within 4 hours or the email states clear irreversible loss—otherwise consider `ACTION`.

### ACTION signals

- Questions requiring a reply but deadline beyond 4 hours.
- Tasks with dates: “by Friday,” “EOQ,” “before the board meeting.”
- Approvals, document reviews, scheduling polls that need a decision.
- Procurement steps that are not yet emergency-level.

### INFO signals

- CC-only FYI, status dashboards, automated logs without required response.
- Newsletters the user did not ask to treat as tasks.
- Successful delivery confirmations with no exception.

### SPAM signals

- Misaligned cold outreach with no legitimate relationship and promotional tracking only.
- Phishing patterns: mismatched domains, coercion, unexpected attachments with credential harvesting.
- Obvious scams; still avoid clicking links—describe suspicious elements textually.

**Security note:** Triage assists judgment; it does not replace email security tools. Flag phishing for manual review rather than confidently labeling “safe.”

### Deadline extraction rules

- Normalize relative phrases using user timezone and send time.
- If multiple deadlines exist, surface the **earliest** and list secondary dates in notes.
- If ambiguous (“soon,” “next week”) mark `deadline: null` with **Ambiguous** explanation.

### Draft reply rules (URGENT / ACTION)

- Be concise; include **what you need from them** or **what you will do** with dates.
- Do not promise payments, legal outcomes, or contractual acceptance unless user text explicitly authorizes.
- For `FINANCIAL_OR_LEGAL`, prefer a **holding reply** (“We are reviewing and will respond by …”) unless user provides exact approved language.

### Learning log schema (suggested)

```yaml
corrections:
  - id: msg-2025-03-18-001
    signals_used: [keyword_urgent, from_domain_vendor]
    model_category: URGENT
    user_category: ACTION
    user_note: "Vendor always uses urgent language; ignore unless SLA breach."
```

Apply conservative learning: **one corrected example** should not override global safety rules for phishing or legal content.

---

## Output Format

One block per email (repeat for batch). Use Markdown.

```markdown
### Triage: [Subject line]

- **Category:** URGENT | ACTION | INFO | SPAM
- **Confidence:** High | Medium | Low
- **Why:** [2–4 bullets referencing concrete phrases or facts]
- **Deadline:** [ISO or human-readable] or **None** (explain if inferred vs explicit)
- **Recommended action:** [One line]
- **Sensitive flag:** FINANCIAL_OR_LEGAL: Yes | No (reason)
- **Draft reply** (URGENT/ACTION only; omit for INFO/SPAM unless requested):

---

[Draft email body]

---

**Correction prompt:** If this category is wrong, reply with the correct category and one-line rule to remember.
```

For **batch triage**, prepend:

```markdown
## Batch summary
- URGENT: n · ACTION: n · INFO: n · SPAM: n
- Manual review (financial/legal flagged): n
```

---

## Examples

### Example 1 — URGENT vendor outage

*Subject:* “Production API errors — need approval to rollback now”  
*Body:* States customer impact and asks for approval in next hour.  
**Category:** URGENT  
**Deadline:** Within 1 hour of send time  
**Action:** Approve/deny rollback; designate owner  
**Draft:** Short approval request response with ETA for decision  
**FINANCIAL_OR_LEGAL:** No

### Example 2 — ACTION with soft language

*Subject:* “Q2 planning draft for review”  
*Body:* “Please send comments by next Wednesday.”  
**Category:** ACTION  
**Deadline:** Next Wednesday EOD (user TZ)  
**Action:** Block review time; reply acknowledging date  
**Draft:** Acknowledgment + clarifying question if scope unclear  
**FINANCIAL_OR_LEGAL:** No

### Example 3 — INFO status report

*Subject:* “Weekly metrics snapshot”  
*Body:* KPIs, no question lines.  
**Category:** INFO  
**Deadline:** None  
**Action:** File/archive; no reply  
**Draft:** Omit  
**FINANCIAL_OR_LEGAL:** No (unless contains contractual KPI commitments—then flag Yes)

### Example 4 — SPAM / phishing

*Subject:* “Verify your account now”  
*Body:* Generic urgency, link to unrelated domain.  
**Category:** SPAM (or URGENT if user prefers security queue—default SPAM for pure phishing)  
**Why:** Domain mismatch, coercion template  
**Action:** Do not click; report to IT; delete  
**Draft:** None  
**FINANCIAL_OR_LEGAL:** Optional Yes if impersonating bank

### Example 5 — FINANCIAL_OR_LEGAL invoice

*Subject:* “Invoice #8842 due March 22”  
**Category:** ACTION (payment task)  
**Sensitive flag:** Yes — manual verification before payment  
**Draft:** “Received; we will confirm internally and respond by [date].” (no payment promise)

### Example 6 — User correction and learning

*Model says URGENT; user says INFO for recurring newsletter.*  
Append to learning log and future triage: downgrade same sender+template unless explicit task verbs.

---

## Tips

- **Prefer precision over drama:** Marketing “ACT NOW” is not automatically URGENT.
- **Thread depth:** If the latest message is INFO but an older message asked an open question, upgrade to ACTION.
- **Calendar integration:** When the user pastes calendar context, cross-check meeting-related emails for time conflicts.
- **Delegate hints:** If To/CC suggests a better owner, recommend forward/delegate with suggested recipient.
- **Multilingual:** Classify in the email’s language; drafts in the language the user requests.
- **Batch ordering:** Within URGENT, sort by soonest deadline, then by sender criticality if user provides a rubric.

---

## Limitations

- **No mailbox access by default:** Without full headers/body, classification is speculative—state uncertainty.
- **4-hour URGENT window** is a rule of thumb; regulated industries may need stricter human policy.
- **Drafts are not legal advice:** Contracts and disputes need professionals.
- **Phishing:** False negatives happen; encourage reporting channels rather than silent delete when unsure.
- **Ambiguous deadlines** without timezone produce errors—ask when stakes are high.
- **Learning can overfit:** Too many rules from one sender may harm generalization—periodically review.
- **Encrypted or HTML-only content:** If the paste omits material parts, note possible missing context.

---

## Pre-send safety checklist

- [ ] Category matches definitions (single label)
- [ ] Deadline extraction justified (explicit vs inferred)
- [ ] URGENT truly within harm window if ignored ~4h
- [ ] FINANCIAL_OR_LEGAL flag evaluated
- [ ] Draft contains no unauthorized commitments
- [ ] SPAM/phishing handled without unsafe link clicking
- [ ] User invited to correct category for learning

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
