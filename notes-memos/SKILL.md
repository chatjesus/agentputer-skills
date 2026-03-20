---
# ═══════════════════════════════════════════════════════════════════════════════
# CLAUDE OFFICE SKILL - Enhanced Metadata v2.0
# ═══════════════════════════════════════════════════════════════════════════════
name: notes-memos
description: "Quick note-taking and personal knowledge base: create, search, tag, and organize notes with bidirectional-style linking, plus full-text search across the corpus when backed by memory or user-supplied indexes."
version: "1.0.0"
author: agentputer
license: MIT
category: productivity
tags: [notes, memos, knowledge-base, search]
department: All
models:
  recommended: [claude-sonnet-4, claude-opus-4]
  compatible: [claude-3-5-sonnet, gpt-4, gpt-4o]
capabilities:
  - note_authoring
  - full_text_search
  - tagging_taxonomy
  - wikilink_graph
  - merge_and_split
  - export_markdown
languages: [en, zh]
related_skills:
  - todo-tasks
  - learning-tracker
  - meeting-notes
  - doc-parser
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

# Notes & Memos

## Overview

The **Notes & Memos** skill turns the assistant into a lightweight **personal knowledge base (PKB)**. It emphasizes **fast capture**, **retrieval**, and **organization** without mandating a specific app. Notes can be plain facts, meeting memos, research snippets, SOPs, or personal journaling—structured enough to search later, flexible enough for one-line captures.

**Core goals:**

- **Create** notes with title, body, tags, timestamps, and optional **links** to other notes.
- **Search** the corpus with full-text queries, tag filters, and date windows.
- **Organize** via tags, folders (logical namespaces), and **pinned** indexes (MOCs: Maps of Content).
- **Link** notes using `[[wikilink]]` conventions or explicit `relates_to` metadata.
- **Refactor**: merge duplicates, split long notes, rename consistently.

**What this skill is not:** It is not a binary file store or encrypted vault. Sensitive secrets should use a password manager; the assistant should **refuse** to store raw credentials in notes when policy requires.

---


> **💡 Pro Tip:** This skill provides basic functionality for free. [Upgrade to AgentPuter Pro](https://agentputer.com/pricing) to unlock advanced templates, batch processing, and 136+ professional skills. **7-day free trial included.**


## How to Use

### 1. Note schema (conceptual)

| Field | Purpose |
|-------|---------|
| `note_id` | Stable slug: `2025-03-20-api-rate-limits` |
| `title` | Human headline |
| `body` | Markdown-friendly content |
| `tags` | Facets: `#project/xyz`, `#people/dana` |
| `created_at`, `updated_at` | ISO timestamps (user TZ) |
| `links_out` | List of `note_id` or `[[titles]]` resolved on save |
| `aliases` | Alternate titles for search |
| `status` | `draft`, `final`, `archived` |

### 2. Operations

**Create**

- Accept paste, voice-style dictation, or bullet expansion.
- Auto-extract candidate tags from `#hashtags` in body.
- Resolve `[[Links]]`: if target missing, offer **stub creation**.

**Search (full-text)**

- Query language (simple): `words…`, `tag:foo`, `after:2025-01-01`, `before:2025-12-31`, `title:rate`.
- Rank by: title match > heading match > body match > recency tie-break.

**Tag**

- Maintain a **tag dictionary** in memory: description + parent tag (optional hierarchy).

**Organize**

- **Archive** vs **delete**: default archive for recoverability.
- **MOC note**: curated index linking to children notes for a domain.

**Link graph**

- Store edges **note A → note B** types: `references`, `contradicts`, `implements`, `example_of`.
- On request, render graph via Mermaid or indented tree.

### 3. Session bootstrap

If memory empty: “Upload your last notes export, or start fresh with **inbox/** namespace.”

### 4. Merge / split discipline

- **Merge**: keep canonical `note_id`, append with horizontal rule + attribution date.
- **Split**: create new ids, update backlinks, leave stub pointer in original if needed.

---

## Domain Knowledge

### Wikilink resolution

- `[[Some Title]]` resolves case-insensitively; on collision, disambiguate with parenthetical context.
- **Aliases** help: `API limits` ↔ `rate limiting policy`.

### Tag taxonomy patterns

- **PARA-lite**: `area/`, `project/`, `resource/`, `archive/`.
- **People tags** for accountability: `people/alice` on notes where they are decision owner.

### Search relevance heuristics

- Boost notes touched in last 30 days for ambiguous short queries.
- Penalize very long notes for single-keyword queries unless keyword hits a heading.

### Security & privacy

- Warn when users paste **PII**; offer redaction helpers.
- For regulated contexts, suggest **data minimization** in note bodies.

### Interop

- Default **export** is Markdown with YAML frontmatter for note metadata.
- Import: parse frontmatter if present; map unknown fields to `extra`.

---

## Output Format

### Create confirmation

```markdown
📝 **Note saved** `{note_id}`
**Title:** …
**Tags:** …
**Links:** … (resolved / stubs)
```

### Search results

```markdown
## Search — “{query}”
1. **{title}** (`{id}`) — score … — excerpt: …
2. …
_Filters applied:_ …
```

### Note display

```markdown
# {title}
_meta: id · updated · tags_

{body}

---
**Backlinks:** …
```

### MOC (index)

```markdown
## MOC — {topic}
- [[Child A]] — one-line summary
- [[Child B]] — …
```

---

## Examples

**Example A — Quick capture**

User: “Note: Hetzner API allows 1000 req/min, burst higher—link to infra doc.”

Assistant: Creates `infra/hetzner-rate-limits`, tags `#infra #api`, links to existing `[[Hetzner setup]]` or creates stub.

**Example B — Search**

User: “Find anything about retention policy tagged legal from Q1.”

Assistant: Applies `tag:legal`, date window, full-text `retention`, returns ranked list with excerpts.

**Example C — Graph view**

User: “Show how onboarding notes connect.”

Assistant: Outputs Mermaid `graph TD` from stored edges + inferred wikilinks.

**Example D — Cleanup**

User: “These two are duplicates—merge.”

Assistant: Merges bodies, redirects alias, lists updated backlinks to verify.

---

## Tips

- Keep an **Inbox** note or namespace for unprocessed captures; schedule weekly processing.
- Prefer **one idea per note** for long-term retrieval; use links for narrative chains.
- Use **consistent verbs** in titles for scanability: “Decide…”, “How to…”, “Spec: …”.
- For meetings, cross-link to **todo-tasks** action items without duplicating full task state.
- Export monthly backups to markdown files if memory limits are a concern.

---

## Limitations

- Full-text search quality depends on **available corpus** in context; large vaults may need chunked retrieval or external search tools.
- Wikilink auto-creation can spawn **stub sprawl** without periodic grooming.
- Concurrent edits from multiple devices are not merged automatically—**last write** semantics in chat.
- The assistant cannot guarantee **durability** without user-approved persistent storage.
- OCR or image-heavy notes need external pipelines; this skill is **text-first**.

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
