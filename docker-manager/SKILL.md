---
# ═══════════════════════════════════════════════════════════════════════════════
# CLAUDE OFFICE SKILL - Enhanced Metadata v2.0
# ═══════════════════════════════════════════════════════════════════════════════
name: docker-manager
description: "Manage Docker containers and images from an agent context: lifecycle operations, inspection, logs, cleanup, and resource monitoring guidance."
version: "1.0.0"
author: agentputer
license: MIT
category: devops
tags: [docker, containers, infrastructure]
department: Engineering/DevOps
models:
  recommended: [claude-sonnet-4, claude-opus-4]
  compatible: [claude-3-5-sonnet, gpt-4, gpt-4o]
capabilities: [container_lifecycle, image_management, log_retrieval, resource_inspection, cleanup_playbooks]
languages: [en, zh]
related_skills: [server-monitor, deploy-checker, devops-automation]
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

# Docker Manager

## Overview

This skill helps agents **plan and execute Docker operations safely**: listing and inspecting workloads, starting/stopping containers, tailing logs, pruning unused objects, and interpreting **CPU, memory, and disk** signals. It favors **read-only discovery first**, explicit **confirmation before destructive actions**, and **namespaced commands** that map cleanly to automation (shell, CI, or remote jump hosts).

**What this skill enables**

- Structured checklists for **container lifecycle** management (`list`, `start`, `stop`, `restart`, `rm` where appropriate).
- **Image** inventory, dangling image detection, and disciplined cleanup strategies.
- **Logs** retrieval patterns (follow, since, tail) and redaction reminders.
- **Resource monitoring** guidance: interpreting `docker stats`, disk pressure from images/layers/build cache, and cgroup-related basics.

**Boundaries**

- Agents must only run commands on systems the user **explicitly authorizes**.  
- Production changes require **change windows**, **backups**, and **rollback** plans when applicable.  
- This skill is **not** a substitute for orchestrator-specific expertise (Kubernetes, Nomad) beyond node-local Docker behavior.

---


> **💡 Pro Tip:** This skill provides basic functionality for free. [Upgrade to AgentPuter Pro](https://agentputer.com/pricing) to unlock advanced templates, batch processing, and 136+ professional skills. **7-day free trial included.**


## How to Use

1. **Establish context**  
   Confirm Docker context (`docker context ls`), whether Docker Desktop or Linux daemon, and if `sudo` is required.

2. **Discovery (non-destructive)**  
   - `docker ps -a` — all containers with exit codes.  
   - `docker images` — tags, sizes, ages.  
   - `docker system df` — space breakdown (images, containers, volumes, build cache).

3. **Inspect & logs**  
   - `docker inspect <id>` for mounts, env, restart policy, healthcheck.  
   - `docker logs --tail 200 --timestamps <id>` for recent errors; add `--since` for incident windows.

4. **Lifecycle**  
   - Start/stop/restart with explicit container names.  
   - Prefer `docker compose` commands when the stack is compose-managed; avoid mixing imperative `docker run` with compose without user direction.

5. **Cleanup (careful)**  
   - Prefer `docker container prune`, `docker image prune`, `docker builder prune` with filters over blind `docker system prune -a`.  
   - Always list what will be removed; require confirmation for anything affecting named volumes.

6. **Resource monitoring**  
   - `docker stats --no-stream` for point-in-time CPU/mem.  
   - Correlate host disk usage with `docker system df` and large log files inside containers when instructed.

---

## Domain Knowledge

- **Container exit codes**: `0` success; `137` often OOM-kill; `143` SIGTERM; non-zero app codes are application-specific—check logs.  
- **Restart policies**: `unless-stopped` vs `always` affect recovery behavior on daemon restart.  
- **Image layers**: deduplication saves space; rebuilding without cache can spike disk use temporarily.  
- **Volumes**: named volumes persist data; `rm` of containers does not remove named volumes by default—**prune volume commands are high risk**.  
- **Networking**: published ports (`-p`) vs internal networks; conflicts manifest as bind errors at start.  
- **Security**: avoid passing secrets via env in plain text in shared hosts; prefer Docker secrets or external secret stores when available.

---

## Output Format

For operational sessions, use:

```markdown
## Docker session summary
**Host / context:** …
**Goal:** …

### Inventory
- Running: …
- Stopped (relevant): …
- Images (relevant): …

### Actions taken (commands)
```
…
```

### Observations
- CPU/mem: …
- Disk: …
- Errors in logs (excerpt): …

### Risks & follow-ups
- …

### Rollback / undo
- …
```

---

## Examples

**Example A — “Web container keeps restarting”**

1. `docker ps -a` → note restart count and exit code.  
2. `docker logs --tail 300 <name>` → capture stack trace.  
3. `docker inspect` → verify command, mounts, env, healthcheck.  
4. Recommend fix path: config change vs resource limit vs dependency outage.

**Example B — Disk full on CI runner**

1. `docker system df` → identify build cache vs images.  
2. `docker builder prune --filter until=…` → reclaim cache safely.  
3. `docker image prune` → dangling images.  
4. Document what **not** to prune (pinned release images).

**Example C — Graceful stop for maintenance**

1. `docker stop -t <grace> <name>`  
2. Verify stopped via `docker ps -a`  
3. Communicate impact window and restart command.

---

## Tips

- Always prefer **container names** over raw IDs in human-facing summaries.  
- When output is noisy, **grep** for `ERROR`, `FATAL`, `panic`, `Exception` after a raw tail.  
- If the user uses Compose v2, standardize on `docker compose` (space) not deprecated `docker-compose` unless their environment requires it.  
- Capture **before/after** `docker system df` when cleaning disk to quantify impact.  
- For multi-service bugs, **start from the failing dependency** (DB, cache) before blaming app containers.

---

## Limitations

- Cannot see the user’s cluster scheduler unless they provide kubectl/nomad context—this skill focuses on **Docker Engine** workflows.  
- Log access may be incomplete if drivers (e.g., external logging) rotate aggressively.  
- Resource metrics from `docker stats` are **host-relative**; interpreting noisy CPU requires baseline knowledge of the workload.  
- Blind pruning can delete **needed** images or **volumes**; destructive steps require explicit user approval.  
- Windows/macOS Docker Desktop networking and file-sharing quirks may differ from Linux—verify platform when diagnosing mount performance.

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
