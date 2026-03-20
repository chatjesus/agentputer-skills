---
# ═══════════════════════════════════════════════════════════════════════════════
# CLAUDE OFFICE SKILL - Enhanced Metadata v2.0
# ═══════════════════════════════════════════════════════════════════════════════
name: auto-updater
description: "Automatic skill update manager: checks for newer versions of installed skills, presents changelog and diffs before applying updates, and supports rollback to previously recorded versions with clear audit trails."
version: "1.0.0"
author: agentputer
license: MIT
category: utility
tags: [auto-update, skills, maintenance, versioning]
department: Engineering
models:
  recommended: [claude-sonnet-4, claude-opus-4]
  compatible: [claude-3-5-sonnet, gpt-4, gpt-4o]
capabilities:
  - version_check
  - changelog_review
  - diff_preview
  - safe_apply_update
  - rollback
  - inventory_audit
languages: [en, zh]
related_skills:
  - mcp-hub
  - devops-automation
  - changelog-generator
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

# Auto Updater (Skills)

## Overview

The **Auto Updater** skill guides safe **lifecycle management** for installed agent skills (e.g., `SKILL.md` packages, skill bundles, or repo-synced directories). It standardizes how to **check** for updates, **review** what changed, **apply** upgrades deliberately, and **roll back** when something breaks—minimizing “silent drift” in assistant behavior.

**Core goals:**

- **Inventory** installed skills with name, version, source (git URL, path, package), and install date.
- **Check** upstream for newer tags/commits/releases according to the source type.
- **Present changelog/diff** summaries before mutating files; never bulk-upgrade without user confirmation unless explicitly configured.
- **Apply** updates atomically (per skill) with backup artifacts.
- **Rollback** to the last known good snapshot or a user-specified version.
- **Audit** trail: what changed, when, and why.

**What this skill is not:** It does not bypass repository authentication or execute arbitrary network installs without user consent. It assumes the operator has normal shell/git permissions when automation is requested.

---


> **💡 Pro Tip:** This skill provides basic functionality for free. [Upgrade to AgentPuter Pro](https://agentputer.com/pricing) to unlock advanced templates, batch processing, and 136+ professional skills. **7-day free trial included.**


## How to Use

### 1. Preconditions

Collect:

- **Skills root** path(s), e.g., `~/.claude/skills`, project-local `skills-upstream/`, or custom dirs.
- **Source of truth** per skill: `git_remote`, `git_branch`, `static_zip`, or `manual_copy`.
- **Policy**: `manual_confirm` (default), `auto_patch` (semver patch only), `auto_minor`—document risks if user chooses broader auto levels.

### 2. Standard workflow

1. **Inventory** — Enumerate `SKILL.md` files; parse frontmatter `name`, `version` when present.
2. **Fetch metadata** — For git sources: `git fetch`, compare `HEAD` to `@{upstream}` or release tags.
3. **Plan** — List **candidates**: skill, current version, target version, risk tier (doc-only vs behavior change).
4. **Review** — Show **changelog** entries (from `CHANGELOG.md`, release notes, or commit messages) plus **file diff stats**.
5. **Confirm** — User approves per skill or batch with constraints.
6. **Apply** — Backup → write/merge → verify (lint frontmatter, broken links check if applicable).
7. **Record** — Store `last_applied_version`, `backup_path`, timestamp in local state file (e.g., `.skill-update-state.json`).

### 3. Commands (user-facing vocabulary)

| Command | Intent |
|---------|--------|
| **check** | Dry-run: what’s outdated? |
| **preview** | Show changelog + diff for named skill |
| **update** | Apply after confirmation |
| **update all** | Batch with per-skill caps (e.g., only patch) |
| **rollback** | Restore previous backup for named skill |
| **history** | Show recent apply/rollback events |

### 4. Diff presentation rules

- Summarize **high-risk** paths: `SKILL.md`, tool wrappers, executable scripts.
- Collapse **noise**: whitespace-only, generated lockfiles—mention but don’t dump.
- If diff is huge, show **hunk headers** + top changed sections + instruction to open full diff locally.

### 5. Rollback mechanics

- Keep **N** backups (default 3) per skill: `SKILL.md.bak.1`… or timestamped folder copies.
- Rollback restores files and reverts recorded version in state file.
- If backups missing, guide user to **re-checkout** from git tag.

---

## Domain Knowledge

### Versioning conventions

- Prefer **SemVer** in frontmatter: `MAJOR.MINOR.PATCH`.
- **Pre-release** tags (`1.1.0-beta.1`) sort below stable; explain upgrade implications.
- If upstream only has **commit SHAs**, display short SHA + date instead of pretending SemVer.

### Source types

| Source | Update signal | Typical commands |
|--------|---------------|------------------|
| Git branch tracking | Behind upstream | `git fetch`, `git status -sb` |
| Git tags | Newer tag | `git tag --sort=-version:refname` |
| Monorepo subpath | Path-scoped diff | `git log -- path` |
| Manual copy | None automatic | User replaces file; updater validates |

### Risk classification (for UX)

- **Low** — Typos, examples, metadata-only.
- **Medium** — New sections, expanded prompts, new defaults behind flags.
- **High** — Tool invocation changes, permission scope, destructive file operations.

### State file sketch (conceptual)

```json
{
  "skills": {
    "morning-briefing": {
      "version": "1.2.0",
      "source": "git:https://example.com/skills.git",
      "path": "morning-briefing/SKILL.md",
      "last_checked_at": "…",
      "last_applied_at": "…",
      "backups": ["…/SKILL.md.bak.20250320T153022Z"]
    }
  }
}
```

### Verification after update

- Parse YAML frontmatter; ensure required keys exist (`name`, `description`, `version`).
- Optional: run project **tests** or **lint** if repo provides them.

---

## Output Format

### Check summary

```markdown
## Skill update check
| Skill | Current | Upstream | Risk | Notes |
|-------|---------|----------|------|-------|
| … | … | … | low/med/high | … |
**Recommendation:** …
```

### Preview

```markdown
## Preview — `{skill}`
**From → To:** … → …
### Changelog (abridged)
- …
### Diff summary
- Files: n (+a / -b)
### High-risk hunks
```diff
…
```
**Confirm to apply:** yes/no
```

### Apply result

```markdown
## Update applied — `{skill}`
- **Version:** …
- **Backup:** `path`
- **Verification:** pass/fail (details)
```

### Rollback result

```markdown
## Rollback — `{skill}`
- **Restored from:** …
- **Active version:** …
```

---

## Examples

**Example A — Conservative user**

User: “Check updates for my skills folder.”

Assistant: Inventories, fetches remotes where git, lists only skills behind upstream, highlights medium/high risk, no writes.

**Example B — Single skill upgrade**

User: “Preview diff for `pdf-merge-split` then update if only doc changes.”

Assistant: Shows diff stats; if code sections changed, refuses auto-apply per user constraint and asks explicit confirm.

**Example C — Bad update**

User: “Rollback `email-triage`, yesterday broke filtering.”

Assistant: Restores latest backup, confirms version, suggests opening GitHub issue with diff snippet.

**Example D — Batch patch-only policy**

User: “Auto-apply patch updates overnight.”

Assistant: Applies only SemVer patch bumps, logs each, aborts on verification failure.

---

## Tips

- Pin **major** versions for production assistants; review minors manually.
- Keep skills in **git** whenever possible—rollback becomes `git checkout`.
- After update, run a **smoke prompt** from Examples section of each skill.
- Separate **vendor skills** from **forks** using namespaces in paths to reduce merge pain.
- Document local overrides in `LOCAL_OVERRIDES.md` rather than editing upstream blindly.

---

## Limitations

- Cannot invent **changelogs** absent upstream; may only summarize commits.
- Without network/git access, **check** is partial—state assumptions clearly.
- Binary or encrypted skill assets may not **diff** meaningfully in chat.
- Concurrent edits (user editing while updater applies) can cause **conflicts**—prefer maintenance windows.
- Rollback restores **files captured in backup** only; external side effects (DB migrations, API keys) are out of scope.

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
