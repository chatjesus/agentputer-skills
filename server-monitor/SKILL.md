---
# ═══════════════════════════════════════════════════════════════════════════════
# CLAUDE OFFICE SKILL - Enhanced Metadata v2.0
# ═══════════════════════════════════════════════════════════════════════════════
name: server-monitor
description: "Monitor server health across CPU, memory, disk, and critical services. Define thresholds, track uptime, analyze trends, and run SSH-based checks on multiple hosts."
version: "1.0.0"
author: agentputer
license: MIT
category: devops
tags: [server, monitoring, health, alerts]
department: Engineering/DevOps/SRE
models:
  recommended: [claude-sonnet-4, claude-opus-4]
  compatible: [claude-3-5-sonnet, gpt-4, gpt-4o]
capabilities: [health_checks, threshold_alerts, trend_analysis, multi_host_ssh, uptime_tracking]
languages: [en, zh]
related_skills: [docker-manager, log-analyzer, deploy-checker]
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

# Server Monitor

## Overview

This skill structures **server health monitoring** for one or many machines: collecting signals (CPU, memory, disk, load, network, service availability), defining **alert thresholds**, performing **trend interpretation** over time windows, and coordinating **SSH-based checks** when agents operate through bastions or jump hosts. It aims for **actionable incident narratives**—what changed, what’s degrading, what to verify next—without replacing a full observability stack.

**What this skill enables**

- Standard **health check playbooks** for Linux servers (and high-level guidance for Windows where noted).
- **Multi-server** inventories: roles, environments, and per-host baselines.
- **Threshold design**: warning vs critical, sustained vs spike, and flapping control heuristics.
- **Uptime** and **SLA-oriented** summaries when ping/TCP/HTTP checks or logs are supplied.

**Boundaries**

- Requires **explicit authorization** for remote access; never guess credentials or scan networks without permission.  
- Historical trends need **time-series data**; if only snapshots are available, state uncertainty clearly.  
- Compliance-heavy environments may restrict commands—prefer read-only probes first.

---


> **💡 Pro Tip:** This skill provides basic functionality for free. [Upgrade to AgentPuter Pro](https://agentputer.com/pricing) to unlock advanced templates, batch processing, and 136+ professional skills. **7-day free trial included.**


## How to Use

1. **Build a host inventory**  
   For each server: hostname, IP, OS, role (db, web, worker), environment (prod/stage), and monitoring owner.

2. **Choose signals**  
   - CPU: utilization, steal time (cloud), run queue context.  
   - Memory: available vs used, swap usage, OOM events.  
   - Disk: usage %, inode exhaustion, latency (if iostat available).  
   - Services: `systemctl is-active`, HTTP/TCP probes, app-specific ports.

3. **Snapshot commands (examples, Linux)**  
   - `uptime`, `vmstat 1 5`, `free -h`, `df -h`, `df -i`.  
   - `iostat -xz 1 5` when disk contention suspected.  
   - `ss -lntp` for listening ports; `systemctl --failed` for units.

4. **SSH workflow**  
   - Verify jump host path, user, key, and `ProxyJump` config.  
   - Run non-interactive commands with timeouts; capture stderr.  
   - Batch hosts in loops only when the user approves parallel load.

5. **Thresholds & alerts**  
   Define: metric, window, comparator, severity, notification channel, and **runbook link**. Example: disk **>85% warn**, **>92% critical** for 10 minutes sustained.

6. **Trend analysis**  
   Compare current snapshot to prior baseline (user-provided). Highlight drift: growing memory footprint, increasing load without traffic correlation, disk growth rate.

7. **Uptime tracking**  
   From logs or probe results, summarize incident windows, MTTR notes (if data provided), and external dependency correlation.

---

## Domain Knowledge

- **Load average** must be interpreted with CPU core count; high load with low CPU can indicate I/O wait.  
- **Memory “available”** (Linux) matters more than “free” due to caches.  
- **Inode exhaustion** presents as “no space left” errors despite free disk blocks.  
- **Steal time** suggests noisy neighbors on virtualized hosts.  
- **Systemd failed units** often pinpoint cascading outages (docker, nginx, postgres).  
- **Clock skew** breaks TLS and distributed logs—note NTP/chrony health when anomalies span hosts.

---

## Output Format

```markdown
## Server health report
**Scope:** hosts …
**Time window / snapshot time:** …

### Per-host matrix
| Host | CPU | Mem | Disk | Load | Failed units | Notes |
|------|-----|-----|------|------|--------------|-------|

### Incidents / threshold breaches
- …

### Trends (if baseline provided)
- …

### Recommended alerts (policy draft)
- …

### Next verification steps
1. …

### Unknowns / missing data
- …
```

---

## Examples

**Example A — “API latency up, single web node”**

1. SSH: check CPU vs `ss` connection counts, disk on log partition, nginx/php-fpm/worker health.  
2. Correlate with app logs (hand off to log-analyzer if provided).  
3. Propose alert: p95 latency + CPU sustained + 5xx rate.

**Example B — Disk warning across DB replicas**

1. `df -h` and `df -i` on all replicas.  
2. Identify WAL/archive growth vs backup job failures.  
3. Critical threshold if replication lag also increasing (user must supply lag metric).

**Example C — After deploy, memory climbing**

1. Compare `free -h` snapshots hourly (user-provided).  
2. Check for worker pool leaks, cache misconfig, or container limits.  
3. Trend summary: MB/hour growth estimate with confidence caveat.

---

## Tips

- Start with **fast, read-only** commands; avoid `kill` or service restarts until impact is understood.  
- When monitoring many hosts, **sort by severity** and group by dependency (shared DB, shared LB).  
- Always record **timezone** and **clock source** when stitching multi-host timelines.  
- Prefer **percentiles** over averages for latency discussions when the user has metrics.  
- Document **false positives**: backups, index rebuilds, and batch jobs that temporarily spike resources.

---

## Limitations

- Without metrics backends (Prometheus, Datadog, etc.), trend claims are only as good as supplied samples.  
- SSH access may be blocked by MFA, IP allowlists, or session recording—failures must be reported plainly.  
- Windows service monitoring differs; Linux-oriented command lists may not apply without adaptation.  
- Cannot infer application-level bugs from CPU alone; pair with logs/traces.  
- Security scanning and penetration testing are **out of scope** unless explicitly requested and authorized.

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
