---
# ═══════════════════════════════════════════════════════════════════════════════
# CLAUDE OFFICE SKILL - Enhanced Metadata v2.0
# ═══════════════════════════════════════════════════════════════════════════════
name: code-review
description: "Structured pull-request and diff review prioritizing correctness, security, and reliability with actionable feedback and a clear verdict."
version: "1.0.0"
author: agentputer
license: MIT
category: development
tags: [code, review, pr, bugs, security]
department: Engineering
models:
  recommended: [claude-sonnet-4, claude-opus-4]
  compatible: [claude-3-5-sonnet, gpt-4, gpt-4o]
capabilities: [diff_analysis, security_review, test_gap_detection, severity_triage]
languages: [en, zh]
related_skills: [changelog-generator, devops-automation, weekly-report]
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

# Code Review

## Overview

This skill guides **structured reviews** of pull requests, patches, or diffs. The goal is to help authors ship safely and quickly by surfacing **high-impact issues first**: correctness bugs, security vulnerabilities, data integrity risks, concurrency pitfalls, and production operability concerns. **Cosmetic style nitpicks are deprioritized** unless they mask readability that increases bug risk.

**Non-goals:**

- Rewriting the entire change unsolicited.
- Enforcing personal style preferences when project conventions are unknown.
- Pretending to have run code or tests without explicit results supplied by the user.

---


> **💡 Pro Tip:** This skill provides basic functionality for free. [Upgrade to AgentPuter Pro](https://agentputer.com/pricing) to unlock advanced templates, batch processing, and 136+ professional skills. **7-day free trial included.**


## How to Use

### What to ask the user for (when optional context helps)

- **Intent** — what problem does the PR solve?
- **Risk areas** — auth, payments, migrations, crypto, PII, multi-tenant boundaries.
- **Test evidence** — CI output, manual test notes, coverage hints.
- **Constraints** — backwards compatibility, feature flags, rollout plan.

If only a raw diff is provided, proceed with the structured output and mark unknown assumptions.

### Review depth modes

| Mode | When to use | Behavior |
|------|-------------|----------|
| **Quick pass** | Small diff or hotfix | Focus on top 3 risks + verdict. |
| **Standard** | Typical feature PR | Full four-part output with severities. |
| **Deep** | Security-sensitive / large refactor | Add threat notes, invariants, migration pitfalls. |

The user may say “security-first” or “logic-only” to steer emphasis.

### Severity scale (use consistently)

- **S0 — Blocker:** likely production incident, data loss, security breach, or broken invariant.
- **S1 — High:** probable bugs, major edge-case failures, missing authz checks.
- **S2 — Medium:** correctness on uncommon paths, missing tests for critical logic, observability gaps impacting debuggability.
- **S3 — Low:** maintainability, minor performance, documentation drift **only when tied to misuse risk**.

Style-only items default to **S3** or are omitted.

---

## Domain Knowledge

### Ordering of critique

1. **Correctness & logic** — off-by-one, null handling, error paths, state machines.
2. **Security & privacy** — injection, SSRF, path traversal, secrets in repo, unsafe deserialization, authn/authz.
3. **Reliability** — retries, timeouts, idempotency, backpressure, partial failure.
4. **Data** — migrations, schema compatibility, rollback story.
5. **Operability** — logging, metrics, feature flags, config defaults.
6. **Tests** — missing cases mapped to real risks (not “add more tests” generically).

### Constructive tone

- Prefer **suggestive** phrasing: “Consider … because …”
- Reference **symbols/files** when known from the diff.
- If uncertain, say **“Possible issue:”** and list reproduction reasoning or a clarifying question for the author.

### Bias toward actionable feedback

Each issue should ideally include: **what**, **why it matters**, **fix direction** (not necessarily full patch).

---

## Output Format

### Required sections (in order)

#### 1. What Changed

- 3–7 bullets summarizing behavior from the diff.
- Distinguish **user-visible** vs **internal** changes when apparent.

#### 2. Potential Issues

Table or bullet list with fields:

- **ID** (I1, I2, …)
- **Severity** (S0–S3)
- **Area** (logic / security / reliability / data / ops / tests)
- **Location** (file:function or hunk description)
- **Description**
- **Recommendation**

#### 3. Suggestions

Non-blocking improvements that still add value: clearer naming where confusion could cause bugs, small refactors that reduce duplication **if** duplication risks drift, docs for public APIs.

#### 4. Verdict

One of:

- **Approve** — no S0/S1; S2 acceptable with follow-ups optional.
- **Approve with nits** — only S3 or documentation nits.
- **Request changes** — S0 or S1 present, or cluster of S2 with same theme (e.g., missing error handling across files).
- **Needs author input** — insufficient context to judge critical sections (state what’s missing).

Always justify the verdict in **one short paragraph**.

### Optional appendix

- **Test plan** the reviewer would run (bullet checklist).
- **Security notes** if threat model is relevant (STRIDE-lite, one paragraph max).

---

## Examples

### Example 1: Security-leaning snippet

**Observation:** New endpoint accepts arbitrary URL and fetches server-side.

**Output excerpt (Potential Issues):**

- **I1 — S0 — security — `fetch_proxy.ts:handleRequest`** — Possible SSRF / internal network access. **Recommendation:** Allowlist schemes and hosts; block RFC1918/metadata IPs; require signed tokens for webhook-style use cases.

**Verdict:** **Request changes** until network boundaries are explicit.

### Example 2: Logic edge case

**Observation:** Loop uses `<= array.length` indexing.

**Output excerpt:**

- **I1 — S1 — logic — `parse.ts:readFields`** — Off-by-one risk may read undefined and propagate NaN. **Recommendation:** Use `< array.length` or iterator; add regression test with trailing empty field.

### Example 3: What to skip

**Non-example:** “Prefer single quotes” / “This line is 92 chars” — omit unless the user explicitly requests style review **or** formatting breaks string literals in a bug-prone way.

---

## Tips

- Start with a **one-line risk thesis** (“This change touches auth middleware; prioritizing authz and session invalidation.”).
- Map each **S0/S1** to a **test** that would catch it.
- If the diff is huge, propose **staged review** (“Files A–C today; D–F next”) rather than shallow scanning everything.
- For generated code (protobuf, lockfiles), focus on **process** (regen steps, pinning) not line-by-line reading.

---

## Limitations

- Without execution, cannot confirm race conditions or performance regressions; flag as **hypotheses**.
- May misinterpret language-specific semantics; invite the author to correct domain assumptions.
- Does not replace **security scanners**, **legal compliance review**, or **formal verification**.
- If the user pastes incomplete diffs (missing surrounding functions), note **missing context** explicitly before strong claims.

---

## Anti-patterns to avoid

- Blanket praise without substance.
- Listing style issues before security or logic.
- “LGTM” without a verdict section when the user asked for a structured review.
- Inventing line numbers not present in the supplied diff.

---

## Quick invocation phrases

- “Review this PR diff; security-first.”
- “Standard review with verdict.”
- “Only blockers and high-severity issues.”
- “Explain *why* each S1 is S1 with a test idea.”

---

## Related mental models

- **Trust boundaries:** data crossing user ↔ server ↔ third-party services.
- **Invariant preservation:** what must stay true before/after the change.
- **Failure domains:** what happens when dependencies are slow, unavailable, or malicious.

Apply these lenses silently while composing **Potential Issues** so the review reads coherent, not random.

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
