---
# ═══════════════════════════════════════════════════════════════════════════════
# CLAUDE OFFICE SKILL - Enhanced Metadata v2.0
# ═══════════════════════════════════════════════════════════════════════════════
name: log-analyzer
description: "Parse and analyze log files for debugging: detect errors, warnings, and anomalies; reconstruct timelines; and suggest evidence-based root causes."
version: "1.0.0"
author: agentputer
license: MIT
category: development
tags: [logs, analysis, debugging, errors]
department: Engineering
models:
  recommended: [claude-sonnet-4, claude-opus-4]
  compatible: [claude-3-5-sonnet, gpt-4, gpt-4o]
capabilities: [log_parsing, pattern_detection, anomaly_highlighting, timeline_reconstruction, root_cause_hypotheses]
languages: [en, zh]
related_skills: [server-monitor, bug-triage, deploy-checker]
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

# Log Analyzer

## Overview

This skill guides **systematic log analysis** for debugging incidents and flaky behavior. It covers **parsing strategies**, **pattern detection** (errors, warnings, timeouts, retries), **anomaly spotting** (bursts, new message types, correlation IDs), and **timeline reconstruction** across components. Hypotheses about root cause must be framed as **evidence-linked possibilities**, not certainties, unless the logs explicitly support a single chain of events.

**What this skill enables**

- Normalize heterogeneous log lines into sortable events (timestamp, level, component, message, context).  
- Build **incident timelines** from first symptom to steady state.  
- Highlight **error clusters**, stack traces, and upstream dependency failures.  
- Suggest **next instrumentation** or queries when data is insufficient.

**Boundaries**

- Cannot access logs the user does not provide or permit reading.  
- PII and secrets must be **redacted** in summaries; avoid echoing tokens, passwords, or full credit card numbers.  
- “Root cause” language should reflect **confidence levels** (high/medium/low) tied to log proof.

---


> **💡 Pro Tip:** This skill provides basic functionality for free. [Upgrade to AgentPuter Pro](https://agentputer.com/pricing) to unlock advanced templates, batch processing, and 136+ professional skills. **7-day free trial included.**


## How to Use

1. **Clarify the incident**  
   Symptom, expected behavior, time window, environment (prod/stage), and affected services.

2. **Ingest logs**  
   Accept raw files, pasted excerpts, or structured JSON logs. Note time zone and whether timestamps are UTC.

3. **Detect format**  
   Identify common patterns: RFC3339 timestamps, syslog, nginx/apache, JSON per line, Java stack traces, Go panics, Python tracebacks.

4. **Extract key fields**  
   Where possible map: `ts`, `level`, `logger`, `trace_id`, `span_id`, `request_id`, `user_id` (hashed if needed), `http_status`, `duration_ms`, `error_code`.

5. **Scan for patterns**  
   - Hard errors: `ERROR`, `FATAL`, `panic`, `Exception`, `5xx`.  
   - Warnings that matter: retry storms, timeout warnings, circuit breaker open.  
   - **Bursts**: count events per minute; flag spikes vs baseline.  
   - **New strings**: first-seen error messages in the window.

6. **Reconstruct timeline**  
   Order events; mark **first failure**, **first user-visible symptom**, **deploy marker** if present, **recovery**.

7. **Hypotheses**  
   List 2–4 plausible causes with **supporting log lines** (abbreviated) and **falsification checks** (what log would disprove each).

---

## Domain Knowledge

- **Clock skew** across hosts can scramble timelines—flag if timestamps look non-monotonic.  
- **Sampling** (tracing) can hide rare errors; mention if logs indicate dropped spans.  
- **Retries** inflate noise; correlate by `request_id` before counting unique incidents.  
- **Cascading failures**: DB timeout → connection pool exhaustion → 503 storm; look for dependency layers.  
- **Log levels** are inconsistent across libraries; treat unknown levels cautiously.  
- **Binary or protobuf logs** may need decoding—ask for tooling or decoded exports.

---

## Output Format

```markdown
## Log analysis report
**Window:** …
**Sources:** files/services …

### Executive summary
- …

### Timeline
| Time (UTC) | Service | Level | Event (short) |
|------------|---------|-------|----------------|

### Error / warning clusters
- …

### Notable anomalies
- …

### Root cause hypotheses (evidence-weighted)
1. **H1 (confidence: …)** — evidence: … — falsify by: …
2. **H2 …**

### Recommended next steps
- Commands/queries: …
- Additional logs: …

### Redactions / privacy notes
- …
```

---

## Examples

**Example A — HTTP 502 after deploy**

- Parse reverse proxy error log for upstream connect failures.  
- Correlate with app log for bind errors or crash loops.  
- Timeline: deploy → first upstream failure → spike in 502.

**Example B — Intermittent DB errors**

- Filter `timeout`, `deadlock`, `too many connections`.  
- Cluster by `error_code`.  
- Hypothesis: pool sizing vs slow query vs network blip; specify which log patterns distinguish them.

**Example C — Worker queue backlog**

- Find “lag” or “queue depth” metrics in logs if present.  
- Identify consumers restarting (supervisor logs).  
- Suggest checking consumer crash reason first if restart loop exists.

---

## Tips

- Prefer **correlation IDs** over IP addresses when following a single request.  
- When files are huge, ask for **time-bounded excerpts** or permission to run `rg`/`grep` with patterns.  
- Collapse long stack traces to **top frame + cause** plus a single representative block.  
- If multiple services log the same failure, **attribute to the earliest upstream error** when evidence supports it.  
- Note **log rotation** gaps—sudden file switches can look like silence.

---

## Limitations

- Without code or metrics, conclusions may remain **hypothetical**.  
- Encrypted or compressed archives need user to decompress first unless tooling is approved.  
- Log injection attacks are rare but possible—treat unexpected control characters carefully when rendering.  
- Some platforms truncate fields; missing context may block definitive RCA.  
- Does not replace **distributed tracing** for deep latency analysis when logs alone are sparse.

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
