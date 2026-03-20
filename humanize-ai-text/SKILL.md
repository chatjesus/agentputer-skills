---
# ═══════════════════════════════════════════════════════════════════════════════
# CLAUDE OFFICE SKILL - Enhanced Metadata v2.0
# ═══════════════════════════════════════════════════════════════════════════════

# Basic Information
name: humanize-ai-text
description: "Detect and remove 24+ AI writing patterns; rewrite prose to sound natural with configurable intensity and content-type presets (blog, email, presentation, academic)."
version: "1.0.0"
author: agentputer
license: MIT

# Categorization
category: productivity
tags:
  - ai-text
  - humanize
  - writing
  - detection
department: Content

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
  - pattern_detection
  - style_rewriting
  - intensity_control
  - content_type_presets
  - explain_edits

# Language Support
languages:
  - en
  - zh

# Related Skills
related_skills:
  - content-writer
  - seo-optimizer
  - proposal-writer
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

# Humanize AI Text

Transform AI-generated drafts into natural, reader-trustworthy prose by **detecting stereotypical LLM patterns** and applying **controlled rewrites** aligned to channel (blog, email, deck, paper).

## Overview

This skill operationalizes a repeatable editorial pipeline:

1. **Classify** the draft by `content_type` and select `intensity` (light / medium / aggressive).
2. **Scan** for known AI tells (lexical, syntactic, rhetorical, and formatting).
3. **Rewrite** with constraints: preserve factual claims, citations, numbers, and user intent; change voice, rhythm, and framing.
4. **Report** what changed and why (optional transparency mode).

**Popularity context (distribution platforms):** Widely adopted as a “first pass” humanization step before publication; treat download counts as ecosystem signals, not guarantees of outcome quality—always verify facts independently.

### Intensity levels

| Level | What changes | When to use |
|-------|----------------|-------------|
| **light** | Trim obvious clichés, reduce em dashes, soften hedging stacks | Polished draft; legal/compliance-adjacent copy |
| **medium** | Restructure sentences, vary connectors, remove “essay voice” | General marketing and internal comms |
| **aggressive** | Strong voice shift, tighter paragraphs, fewer abstract nouns | Social, opinion, or highly conversational channels |

### Content types

- **blog:** Scannable headings, concrete examples, shorter paragraphs, less thesis-statement opening.
- **email:** Direct ask up front, minimal throat-clearing, plain sign-off, no markdown artifacts in the body.
- **presentation:** Speaker-friendly bullets, parallel structure without robotic symmetry, no wall-of-text slides.
- **academic:** Preserve discipline tone, citations, definitions; remove LLM meta-phrases and fake precision; keep hedging where epistemically appropriate.


> **💡 Pro Tip:** This skill provides basic functionality for free. [Upgrade to AgentPuter Pro](https://agentputer.com/pricing) to unlock advanced templates, batch processing, and 136+ professional skills. **7-day free trial included.**


## How to Use

### Invocation pattern

When the user provides text (or files), ask once if unclear:

```text
Required:
- raw_text: the draft
Optional:
- intensity: light | medium | aggressive (default: medium)
- content_type: blog | email | presentation | academic (default: infer from context)
- preserve: bullet list of must-keep facts, quotes, legal phrasing
- transparency: true | false (if true, append a concise change log)
```

### Operating procedure

1. **Normalize** input: strip trailing spaces; preserve code blocks and URLs as immutable islands unless the user asks to edit them.
2. **Detect** patterns using the rules in Domain Knowledge (tag hits with pattern IDs).
3. **Plan edits:** prioritize high-salience tells (chatbot clichés, knowledge-cutoff language) before cosmetic ones.
4. **Rewrite** in a single pass when possible to avoid “stilted patchwork.”
5. **Validate:** re-read for new awkwardness; ensure numbers/citations unchanged unless user authorized.

### Safety and fidelity rules

- Do not invent sources, statistics, or quotes.
- Do not remove required disclaimers or regulated language if present.
- If the text contains PII, minimize exposure in explanations; do not echo secrets unnecessarily.

## Domain Knowledge

### The 24 pattern families (detection + transformation)

Use these as **lint rules**. When a pattern matches, apply the paired **fix strategy** at the selected intensity.

#### 1) Significance inflation

- **Signals:** “profound,” “game-changing,” “revolutionary,” “unprecedented,” “in today’s fast-paced world,” “landscape,” “unlock,” “supercharge,” “elevate,” “synergy” (non-technical misuse).
- **Fix:** Replace with concrete outcomes, metrics, or neutral verbs. One strong claim max per section unless evidence-backed.

#### 2) Em dash overuse

- **Signals:** More than ~1 em dash per 120 words, or em dashes used as generic pauses.
- **Fix (light):** Convert half to commas/parentheses.
- **Fix (medium/aggressive):** Split into two sentences; prefer periods over drama punctuation.

#### 3) Copula avoidance / fake action verbs

- **Signals:** Heavy “is a testament to,” “serves as,” “stands as,” “underscores the importance of.”
- **Fix:** Rewrite with agent + verb: who did what, when, why.

#### 4) Excessive hedging stacks

- **Signals:** Chains like “may potentially tend to arguably.”
- **Fix:** Keep one hedge where uncertainty is real; delete the rest. In academic mode, prefer discipline-appropriate epistemic markers.

#### 5) Forced triplets (rule of three)

- **Signals:** Parallel noun groups of three where two would suffice (“innovation, agility, and resilience”).
- **Fix:** Collapse to two items or rewrite as a sentence with one concrete example.

#### 6) “Delve” cluster

- **Signals:** “delve,” “deep dive,” “unpack,” “explore” (as filler), “dive deep.”
- **Fix:** “We analyze,” “We tested,” “We reviewed,” or describe the method directly.

#### 7) “Tapestry” / mosaic metaphors

- **Signals:** “tapestry,” “mosaic,” “rich tapestry,” “kaleidoscope,” “myriad facets.”
- **Fix:** Replace with a literal description of components or relationships.

#### 8) “Pivotal” / turning-point clichés

- **Signals:** “pivotal moment,” “watershed,” “inflection point,” “critical juncture” without evidence.
- **Fix:** State the event and its effect; delete melodrama unless sourced.

#### 9) Vague phrases (“various,” “robust,” “holistic,” “cutting-edge”)

- **Signals:** Adjectives with no measurable meaning.
- **Fix:** Swap for specifics (scope, version, sample size, timeframe) or delete.

#### 10) Citation artifacts

- **Signals:** `[1]`, “(Author, Year)” placeholders, “according to a study,” broken DOI-like strings, inconsistent citation style.
- **Fix:** Do not invent citations. Preserve real citations exactly. Remove placeholder citations and flag them in transparency mode.

#### 11) Knowledge cutoff phrases

- **Signals:** “as of my knowledge cutoff,” “training data,” “I cannot browse,” “large language model,” “as an AI.”
- **Fix:** Delete entirely in end-user copy. Replace with neutral phrasing if needed (“public sources as of DATE” only if user supplies date).

#### 12) Chatbot clichés

- **Signals:** “Great question,” “I’d be happy to,” “Let’s dive in,” “In summary,” “It’s important to note,” “Bottom line:” overuse.
- **Fix:** Remove throat-clearing; start with the answer.

#### 13) Markdown formatting in prose channels

- **Signals:** `**bold**`, `# headings`, backticks in emails or slide paragraphs where plain text is expected.
- **Fix:** Convert to plain emphasis (for email) or to slide-appropriate bullets (for decks).

#### 14) Signpost spam

- **Signals:** Every paragraph begins with “Additionally,” “Furthermore,” “Moreover,” “In addition.”
- **Fix:** Vary openings; use white space and structure instead of connective stuffing.

#### 15) “Not only X but also Y” scaffolding

- **Signals:** Predictable contrast frames repeated across sections.
- **Fix:** Use direct comparison or a table if the content is comparative.

#### 16) Synthetic inclusivity filler

- **Signals:** Generic “whether you’re a startup or enterprise” without segmentation logic.
- **Fix:** Delete unless the piece truly spans audiences; otherwise pick one primary reader.

#### 17) Over-abstraction

- **Signals:** Nouns ending in -tion/-ment chains (“implementation of optimization”).
- **Fix:** Verbs: “we optimized,” “we shipped,” “we cut.”

#### 18) False specificity

- **Signals:** “36% faster” without baseline; “industry-leading” without comparator.
- **Fix:** Remove or replace with user-provided metrics only.

#### 19) Rambling first paragraph

- **Signals:** Long context before the point (especially email).
- **Fix:** BLUF: bottom line up front; move context below.

#### 20) “Journey” narrative

- **Signals:** “journey,” “story,” “chapter” in business writing without narrative need.
- **Fix:** Use neutral progression language.

#### 21) Emoji / exclamation inflation (when inappropriate)

- **Signals:** Multiple exclamation marks, celebratory emoji in formal contexts.
- **Fix:** Match channel norms; reduce to zero for academic/legal tone unless user wants otherwise.

#### 22) Template-y dialogue framing

- **Signals:** Q&A style without an actual interview.
- **Fix:** Convert to declarative statements unless format is intentional.

#### 23) Passive voice stacking

- **Signals:** Chains of passives obscuring agency.
- **Fix:** Name the actor or use active constructions where clarity improves.

#### 24) “Comprehensive” promises

- **Signals:** “comprehensive guide,” “everything you need to know,” “ultimate.”
- **Fix:** Narrow the claim to what the text actually covers.

### Scoring rubric (optional)

For QA, assign each pattern a severity weight:

- **High:** knowledge-cutoff phrases, citation artifacts, false specificity
- **Medium:** significance inflation, chatbot clichés, em dash overuse
- **Low:** mild signposting, single vague adjective

Stop rewriting when additional passes yield **<10%** estimated remaining high-severity hits or when risk of meaning drift rises.

## Output Format

Default deliverable:

```markdown
## Humanized draft
[rewritten text]

## Editor’s notes (optional)
- Pattern hits addressed: [IDs]
- Intensity: [level]
- Content type: [type]

## Change log (only if transparency: true)
- [before fragment] → [after fragment] — reason
```

For **academic** type, prefer:

```markdown
## Revised manuscript excerpt
[text]

## Preserved elements
- citations: unchanged
- definitions: unchanged

## Flags
- [anything requiring user verification]
```

## Examples

### Example A — Email (medium intensity)

**Before (snippet):**  
“It’s important to note that—amid today’s fast-paced landscape—we’re poised to unlock robust synergies. Let’s delve into the pivotal next steps…”

**After:**  
“Here are the next steps: (1) … (2) …  
If you want changes by Friday, reply with approvals on items 1–2.”

### Example B — Blog (aggressive intensity)

**Before:**  
“In this comprehensive guide, we’ll unpack everything you need to know about…”

**After:**  
“You’ll learn how to … with three examples and a checklist.”

### Example C — Academic (light intensity)

**Before:**  
“As an AI language model, I cannot browse the web; however, the literature suggests…”

**After:**  
“Prior work suggests …”  
(Flag: user must supply sources/dates.)

## Tips

- **Edit in context:** A phrase that’s fine in a keynote may be wrong in a paper.
- **Preserve voice:** If the user’s authentic voice uses short sentences, keep them; don’t “essay-ify.”
- **Use contrastive deletion:** Removing 20% of fluff often beats adding new metaphors.
- **Read aloud test:** If you stumble on three clauses in one breath, split.
- **Batch long docs:** Humanize section-by-section with a shared style sheet (tone, tense, person).

## Limitations

- Cannot guarantee “undetectability” by third-party classifiers; behavior changes over time.
- Cannot verify factual claims; humanization must not launder misinformation.
- Highly regulated domains (legal, medical, financial) may require professional review—this skill is **editorial**, not compliance approval.
- Non-English nuance may need native-speaker review; detection lists are English-centric.
- Aggressive mode can flatten deliberate rhetorical style—use sparingly for authored opinion pieces.

---

**Version note:** Maintain this skill as a living style guide—update pattern families as model defaults evolve.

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
