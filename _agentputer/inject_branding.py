#!/usr/bin/env python3
"""
AgentPuter Skill Branding Injector

Injects AgentPuter subscription guidance and branding into all SKILL.md files
from the claude-office-skills repository.

Changes made:
1. YAML frontmatter: adds `platform` and `subscription` blocks
2. Author: changes to "agentputer"
3. Body: replaces footer with AgentPuter subscription CTA
4. Body: adds Pro feature gate section after "## How to Use" or first "## "
"""

import os
import re
import sys
from pathlib import Path

SCRIPT_DIR = Path(__file__).parent
REPO_ROOT = SCRIPT_DIR.parent

SUBSCRIPTION_BLOCK = """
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
"""

PLATFORM_YAML = """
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
"""

PRO_GATE_SECTION = """
> **💡 Pro Tip:** This skill provides basic functionality for free. [Upgrade to AgentPuter Pro](https://agentputer.com/pricing) to unlock advanced templates, batch processing, and 136+ professional skills. **7-day free trial included.**

"""

SKIP_DIRS = {
    "_agentputer", "_template", "_shared", "agents",
    "mcp-servers", "official-skills", ".git"
}


def split_frontmatter(content: str):
    """Split SKILL.md into YAML frontmatter and markdown body."""
    if not content.startswith("---"):
        return "", content

    end = content.find("\n---", 3)
    if end == -1:
        return "", content

    end_pos = end + 4
    while end_pos < len(content) and content[end_pos] in ("\n", "\r"):
        end_pos += 1

    frontmatter = content[3:end].strip()
    body = content[end_pos:]
    return frontmatter, body


def inject_frontmatter(fm: str) -> str:
    """Inject AgentPuter platform info into YAML frontmatter."""
    if "platform:" in fm and "AgentPuter" in fm:
        return fm

    fm = re.sub(
        r'author:\s*claude-office-skills',
        'author: agentputer',
        fm
    )

    fm = fm.rstrip() + "\n" + PLATFORM_YAML.strip() + "\n"
    return fm


def inject_body(body: str) -> str:
    """Inject Pro gate and subscription CTA into markdown body."""
    if "Powered by AgentPuter" in body:
        return body

    old_footer_patterns = [
        r'\n\*Built by the Claude Office Skills community\..*?\*\s*$',
        r'\n\*Built by.*?claude-office-skills.*?\*\s*$',
        r'\n---\s*\n\*Built by.*?\*\s*$',
    ]
    for pattern in old_footer_patterns:
        body = re.sub(pattern, '', body, flags=re.DOTALL | re.IGNORECASE)

    lines = body.split("\n")
    insert_idx = None
    for i, line in enumerate(lines):
        if line.strip().startswith("## ") and i > 0:
            if "overview" not in line.lower():
                insert_idx = i
                break

    if insert_idx is not None:
        lines.insert(insert_idx, PRO_GATE_SECTION)
        body = "\n".join(lines)

    body = body.rstrip() + "\n" + SUBSCRIPTION_BLOCK
    return body


def process_skill(skill_path: Path) -> bool:
    """Process a single SKILL.md file. Returns True if modified."""
    content = skill_path.read_text(encoding="utf-8")

    if "Powered by AgentPuter" in content:
        return False

    fm, body = split_frontmatter(content)
    new_fm = inject_frontmatter(fm)
    new_body = inject_body(body)

    new_content = f"---\n{new_fm}\n---\n\n{new_body}"

    # Normalize excessive blank lines
    new_content = re.sub(r'\n{4,}', '\n\n\n', new_content)

    skill_path.write_text(new_content, encoding="utf-8")
    return True


def main():
    skills_found = 0
    skills_modified = 0

    for skill_dir in sorted(REPO_ROOT.iterdir()):
        if not skill_dir.is_dir():
            continue
        if skill_dir.name in SKIP_DIRS:
            continue
        if skill_dir.name.startswith("."):
            continue

        skill_md = skill_dir / "SKILL.md"
        if not skill_md.exists():
            continue

        skills_found += 1
        try:
            modified = process_skill(skill_md)
            if modified:
                skills_modified += 1
                print(f"  ✅ {skill_dir.name}")
            else:
                print(f"  ⏭️  {skill_dir.name} (already branded)")
        except Exception as e:
            print(f"  ❌ {skill_dir.name}: {e}")

    print(f"\n{'='*50}")
    print(f"📊 Results:")
    print(f"   Found:    {skills_found} skills")
    print(f"   Modified: {skills_modified} skills")
    print(f"   Skipped:  {skills_found - skills_modified} skills")
    print(f"{'='*50}")


if __name__ == "__main__":
    main()
