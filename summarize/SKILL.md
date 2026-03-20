---
# ═══════════════════════════════════════════════════════════════════════════════
# CLAUDE OFFICE SKILL - Enhanced Metadata v2.0
# ═══════════════════════════════════════════════════════════════════════════════

# Basic Information
name: summarize
description: "Universal summarization for articles, documents, emails, meetings, and code—supporting tweet-length through detailed outputs, extractive and abstractive modes, key points, and light entity surfacing."
version: "1.0.0"
author: agentputer
license: MIT

# Categorization
category: productivity
tags:
  - summarize
  - text
  - compression
  - extraction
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
  - multi_length_summarization
  - extractive_summarization
  - abstractive_summarization
  - key_point_extraction
  - entity_recognition
  - cross_format_support

# Language Support
languages:
  - en
  - zh

# Related Skills
related_skills:
  - meeting-notes
  - chat-with-pdf
  - doc-parser
  - morning-briefing
  - email-triage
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

# Summarize

## Overview

**Summarize** is a general-purpose compression skill for turning long or messy source material into faithful, usable shorter forms. It is modeled after widely adopted “universal summarizer” patterns: one entry point, multiple content types, explicit length controls, and optional extractive behavior (quoting or anchoring to source spans) versus abstractive paraphrase.

**Supported content types:**

- **Articles & web prose** — blog posts, journalism, newsletters, help center pages.
- **Documents** — reports, memos, policies, whitepapers (plain text or pasted extracts).
- **Emails** — threads with headers, forwards, and reply chains.
- **Meetings** — transcripts, rough notes, or structured minutes.
- **Code** — files, diffs, stack traces, README sections (focus on behavior, APIs, and risks—not stylistic nitpicks unless asked).

**Output lengths (select exactly one unless user asks for multiple):**

| Mode | Target | Typical use |
|------|--------|-------------|
| `tweet` | ≤ 280 characters | social posting, SMS-style ping |
| `brief` | 1 tight paragraph (roughly 3–5 sentences) | chat replies, mobile glance |
| `standard` | 3–5 short paragraphs | team updates, documentation |
| `detailed` | Longer multi-section summary | study notes, handoff docs |

**Modes:**

- **Extractive:** Prefer sentences or bullets copied or lightly trimmed from the source; tag uncertainty when the best span is ambiguous.
- **Abstractive:** Paraphrase in your own words while preserving meaning; do not introduce new facts.

**Add-ons (optional per request):**

- **Key points** — numbered list, 3–10 items depending on length mode.
- **Entities** — people, organizations, products, locations, dates, amounts (only when present in source).

---


> **💡 Pro Tip:** This skill provides basic functionality for free. [Upgrade to AgentPuter Pro](https://agentputer.com/pricing) to unlock advanced templates, batch processing, and 136+ professional skills. **7-day free trial included.**


## How to Use

1. **Identify the artifact type** (article, doc, email, meeting, code) and any sensitive context (legal, HR, medical).
2. **Confirm parameters** if not provided:
   - `length`: tweet | brief | standard | detailed
   - `style`: extractive | abstractive | mixed (default: abstractive for prose, mixed for code)
   - `audience`: e.g., executive, engineer, customer
   - `language`: match source unless user requests translation summary
3. **Ingest the full source** within model context limits; if truncated, say what was omitted and summarize only the visible portion.
4. **Produce the primary summary** first, then optional **Key points** and **Entities** sections.
5. **Attribution:** For extractive mode, optionally cite minimal locators (“second paragraph,” “lines 120–135”) when helpful and available.

**Example prompts:**

- “Summarize this article in one paragraph for a busy PM.”
- “Tweet-length, extractive, no new words not in the piece.”
- “Standard summary plus 5 bullet key points; meeting transcript attached.”
- “Abstractive detailed summary of this diff focusing on breaking changes.”

---

## Domain Knowledge

### Fidelity rules

- **No new facts.** Numbers, dates, legal claims, and statistics must match the source. If the source is contradictory, report the contradiction instead of reconciling silently.
- **Uncertainty.** Use phrasing like “The author claims…” when the text is speculative or opinion.
- **Code safety.** When summarizing code, distinguish observed behavior from intent; flag security-sensitive patterns (e.g., hardcoded secrets) descriptively without spreading the secret value.

### Length calibration

- **Tweet:** One idea; omit secondary themes; no thread unless asked.
- **Brief:** Lead with outcome or thesis; at most one supporting reason; avoid subheadings.
- **Standard:** First paragraph = gist; following paragraphs = supporting arguments, implications, or steps; avoid bullet spam unless requested.
- **Detailed:** Use short subheadings (e.g., Context / Findings / Implications / Next steps) when the source supports that structure.

### Email-specific norms

- Thread order: summarize the **latest decision state**, not the full history, unless history is requested.
- Separate **what they want from you** vs **FYI**.
- Redact PII in entity lists if the user asks for external sharing.

### Meeting-specific norms

- Capture **decisions**, **owners**, **deadlines**, and **open questions** when present.
- Distinguish tentative ideas from committed plans.

### Code-specific norms

- Prefer: purpose, public API, data flow, dependencies, failure modes, migration notes.
- Include file/path or component names when they appear in the source.

### Entity recognition scope

Extract **only grounded entities**:

- Person names, orgs, products, locations
- Dates and times (ISO or locale-consistent)
- Monetary amounts with currency
- Identifiers (ticket IDs, version numbers) when explicit

Do not guess missing surnames, company legal names, or revenue figures not in text.

---

## Output Format

### Default (abstractive, standard)

```markdown
## Summary
[3–5 short paragraphs]

## Key points (optional)
1. …
2. …
3. …

## Entities (optional)
- **People:** …
- **Organizations:** …
- **Products / technologies:** …
- **Dates & amounts:** …
```

### Tweet mode

Single line, ≤280 characters, no markdown heading required.

### Brief mode

```markdown
## Summary
[One paragraph]
```

### Extractive mode

```markdown
## Extractive summary
- [Quoted or minimally edited span 1]
- [Span 2]
- …

## Notes
- Coverage: [what parts of the source were used]
```

### Detailed mode

```markdown
## Overview
…

## Detailed summary
### [Subtopic A]
…
### [Subtopic B]
…

## Implications / next steps
…
```

---

## Examples

### Example 1 — Article, standard, abstractive

*User:* “Standard summary, abstractive.”  
*Source:* 1,200-word opinion piece on remote work productivity.  
*Output shape:* Three paragraphs: thesis, evidence summary, caveat/limitations the author admits.

### Example 2 — Email thread, brief + key points

*User:* “Brief + 4 key points.”  
*Source:* 14-message thread about delaying a launch.  
*Output:* Paragraph = decision (delay to date X) + reason; bullets = owner tasks, risks, open question on budget.

### Example 3 — Tweet, extractive

*User:* “Tweet, extractive only.”  
*Source:* Press release with two numeric claims.  
*Output:* Single ≤280-char string using only phrases from the release; if impossible without fabrication, return the closest extractive string and note the constraint.

### Example 4 — Code diff, detailed

*User:* “Detailed for engineers; include breaking changes.”  
*Source:* Git diff renaming a public API.  
*Output:* Subsections: API rename map, migration steps, tests touched, risk notes.

### Example 5 — Contradictory source handling

*Source:* Doc says budget is $50k in section 2 and $80k in appendix.  
*Output:* Summary states both figures and flags inconsistency; no arbitrary pick.

### Example 6 — Chinese output

*User:* “用简体中文，标准长度，抽象概括。”  
*Output:* Chinese headings optional; maintain faithfulness; entity names may stay in original script if proper nouns are English.

---

## Tips

- **Ask for intent when overloaded:** Legal vs marketing vs engineering summary changes emphasis more than length.
- **Front-load the takeaway:** Busy readers read the first 1–2 sentences only.
- **Preserve negation:** “Not liable” vs “liable” errors are high-stakes—mirror negations carefully.
- **Quantify coverage for huge docs:** “Summarized sections 1–3; appendix tables not fully read.”
- **Code paths:** Mention entry points (`main`, `handler`, `route`) when summarizing services.
- **Parallel formats:** If the user wants “tweet + standard,” produce tweet first, then standard, clearly separated.

---

## Limitations

- **Context window:** Extremely long sources may be partially unseen; state truncation honestly.
- **OCR noise:** Garbled PDF text may produce garbled summaries—flag low confidence.
- **Non-text media:** Images, audio, and video require descriptions or transcripts; do not invent visual details.
- **Languages:** Mixed-language docs may need user preference for output language.
- **Not a substitute for review:** Contracts, medical, and compliance content still need human professionals.
- **Entity recall:** Partial names (“John”) are not expanded to full identities without source support.
- **Creativity budget:** Abstractive mode still must not invent citations, quotes, or statistics.

---

## Quality checklist

- [ ] Length mode satisfied (character count for tweet)
- [ ] Extractive vs abstractive honored
- [ ] No facts absent from source
- [ ] Key points parallel the summary (no orphan bullets)
- [ ] Entities section only contains supported items
- [ ] Sensitive content handled with minimal reproduction
- [ ] Contradictions surfaced, not smoothed away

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
