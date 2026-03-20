---
# ═══════════════════════════════════════════════════════════════════════════════
# CLAUDE OFFICE SKILL - Enhanced Metadata v2.0
# ═══════════════════════════════════════════════════════════════════════════════
name: dependency-checker
description: "Audit project dependencies across npm, pip, Cargo, and Go modules for outdated packages, known vulnerabilities, and safe upgrade paths with severity-ranked findings."
version: "1.0.0"
author: agentputer
license: MIT
category: development
tags: [dependencies, security, updates, vulnerabilities]
department: Engineering
models:
  recommended: [claude-sonnet-4, claude-opus-4]
  compatible: [claude-3-5-sonnet, gpt-4, gpt-4o]
capabilities: [sbom_review, semver_analysis, cve_mapping, ecosystem_tooling_guidance]
languages: [en, zh]
related_skills: [deploy-checker, code-review, devops-automation]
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

# Dependency Checker

## Overview

This skill guides systematic **dependency health reviews**: outdated versions, **security advisories**, license or supply-chain red flags, and **practical upgrade sequencing**. It covers **npm** (Node.js), **pip** (Python), **Cargo** (Rust), and **Go modules**, using ecosystem-native commands and advisory databases where available.

**Goals:**

- Surface **what** is vulnerable or stale, **why** it matters, and **how** to fix with minimal breakage.
- Classify every finding by **severity** (critical, high, medium, low) using consistent criteria.
- Recommend **safe update paths** (patch/minor/major), including lockfile refresh and CI verification steps.

The assistant may instruct the user to run local CLI tools, interpret pasted command output, or reason from `package.json`, `requirements.txt`, `Cargo.toml`, `go.mod`, and lockfiles when provided.

---


> **💡 Pro Tip:** This skill provides basic functionality for free. [Upgrade to AgentPuter Pro](https://agentputer.com/pricing) to unlock advanced templates, batch processing, and 136+ professional skills. **7-day free trial included.**


## How to Use

### Inputs

Collect as much as the user can share:

- **Ecosystem** — npm, pip, cargo, or go (or monorepo with multiple).
- **Manifests** — `package.json` / `package-lock.json` or `pnpm-lock.yaml` / `yarn.lock`; `requirements.txt` or `pyproject.toml` + lock; `Cargo.toml` + `Cargo.lock`; `go.mod` + `go.sum`.
- **Constraints** — LTS Node/Python, pinned compiler, forbidden majors, deployment freeze windows.
- **Scope** — production only vs devDependencies, direct vs transitive focus.

### Workflow (per ecosystem)

1. **Inventory** — List direct dependencies and versions from manifests and locks.
2. **Outdated check** — Compare against registry metadata (latest, wanted, semver range).
3. **Security scan** — Map to CVEs/advisories (npm audit, pip-audit/safety, `cargo audit`, `govulncheck` or OSV).
4. **Severity** — Apply the classification table below; cite advisory ID and CVSS when available.
5. **Remediation plan** — Ordered steps: patch bumps first, then minors, then majors with migration notes.

### Severity classification

| Level | Typical signals |
|-------|-----------------|
| **critical** | Actively exploited CVEs, RCE, auth bypass affecting runtime; dependency on compromised packages; no workaround |
| **high** | Remote code execution or significant data exposure with realistic exploit path; broken crypto in use |
| **medium** | XSS, SSRF, privilege escalation in non-default configs; denial of service; issues mitigated by environment |
| **low** | Minor information leaks, dev-only tooling, unreachable code paths, theoretical issues with high complexity |

When CVSS or vendor severity exists, **align** the bucket to the worse of logical impact and vendor score; explain overrides.

---

## Domain Knowledge

### npm

- Prefer **`npm audit`** (or `pnpm audit` / `yarn npm audit`) for advisories; pair with **`npm outdated`** for semver drift.
- **Overrides** and **resolutions** can fix transitive issues but hide debt—document why each override exists.
- Major upgrades may require **Node ABI** or **native module** rebuilds.

### pip

- **`pip list --outdated`** is coarse; use **`pip-audit`** or **`safety`** (with license awareness) for CVE linkage.
- **Transitive** risk is high without lockfiles; recommend **pip-tools** (`requirements.in` → `requirements.txt`) or **Poetry/uv** locks for reproducibility.
- Pin **upper bounds** only when necessary; document conflict resolution.

### Cargo

- **`cargo outdated`** shows semver-eligible updates; **`cargo audit`** checks RustSec advisory DB.
- **Edition** and **MSRV** bumps are migration events—call them out separately from patch updates.

### Go modules

- **`go list -u -m all`** shows available updates; **`govulncheck ./...`** maps symbols to known vulns (prefer over raw module version alone).
- Replace **retracted** modules and **+incompatible** legacy paths when upgrading.

### Safe update paths

- **Patch/minor** within semver range: update lockfile, run tests, deploy.
- **Major**: read changelogs, run codemods, feature-flag risky areas, staged rollout.
- **Transitive-only fix**: prefer upstream patch; use overrides only with expiry dates and tracking issues.

---

## Output Format

Structure findings for scanning and ticketing:

```text
## Dependency Check Summary
- Ecosystem(s): ...
- Scope: production | all
- Scan time (UTC): ...

## Critical (N)
| Package | Current | Fixed in | Advisory | Notes |
...

## High (N)
...

## Medium (N)
...

## Low (N)
...

## Recommended actions (ordered)
1. ...
2. ...

## Verification
- Commands run: ...
- Tests / CI gates: ...
```

Always separate **direct** vs **transitive** when known. Never fabricate CVE IDs or version numbers—mark **unknown** if data is missing.

---

## Examples

**Example 1 — npm monorepo**

User pastes `npm audit --json` excerpt showing `lodash` prototype pollution advisory.

Response: classify **high** if exploitable in their usage path; recommend **patch** to patched semver; suggest `npm audit fix` vs manual bump; note if override needed for nested dependency; add **verify** step (`npm test`, smoke e2e).

**Example 2 — Python API**

User shares `requirements.txt` without hashes.

Response: flag **medium** supply-chain risk; propose **pip-tools** lock; run **`pip-audit -r requirements.txt`**; list top CVEs with fixed versions; order upgrades by severity.

**Example 3 — Go service**

`govulncheck` reports vulnerable stdlib usage only in tests.

Response: classify **low** for production blast radius if binaries exclude test code; still recommend **toolchain upgrade** on schedule; document reasoning.

---

## Tips

- Ask for **lockfiles** early—without them, conclusions about transitives are weak.
- Cross-check **advisory databases** (GitHub Advisory, OSV, NVD) when CLI output is ambiguous.
- For **monorepos**, scan **per package** and dedupe shared upgrades.
- Capture **license** changes on major upgrades if compliance matters.
- Prefer **minimal diffs**: one ecosystem or one service per PR when possible.

---

## Limitations

- Cannot guarantee **zero false positives/negatives** from scanners; always correlate with actual code paths (**especially Go symbol-level analysis**).
- **Private registries** and **air-gapped** environments may lack advisory metadata—say so explicitly.
- **Breaking changes** in majors may not be inferable from metadata alone—changelog review is required.
- This skill does **not** replace organizational **patch SLAs**, **WAF rules**, or **incident response**—it informs them.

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
