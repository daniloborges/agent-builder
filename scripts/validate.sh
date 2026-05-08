#!/usr/bin/env bash
# Validates a skill directory against the Agent Skills spec.
# Usage: bash validate_skill.sh <skill-path>
# Exit:  0 = valid | 1 = errors found
# Dependencies: skills-ref (preferred) or Python stdlib (fallback, no pyyaml needed)
# Install: pip3 install /path/to/agentskills/skills-ref --break-system-packages
#          or: uv tool install /path/to/agentskills/skills-ref

set -euo pipefail

SKILL_PATH="${1:-}"

if [[ -z "$SKILL_PATH" ]]; then
    echo "Usage: bash validate_skill.sh <skill-path>" >&2
    echo "       bash validate_skill.sh .claude/skills/my-skill" >&2
    exit 1
fi

# Prefer skills-ref if installed
if command -v skills-ref &>/dev/null; then
    skills-ref validate "$SKILL_PATH"
    exit $?
fi

# Fallback: inline Python validator (stdlib only, no pyyaml)
python3 - "$SKILL_PATH" <<'PYEOF'
import sys
import re
from pathlib import Path

skill_path = Path(sys.argv[1])

# Accept SKILL.md path directly
if skill_path.is_file() and skill_path.name.lower() == "skill.md":
    skill_path = skill_path.parent

errors = []

if not skill_path.exists():
    print(f"Validation failed for {skill_path}:", file=sys.stderr)
    print(f"  - Path does not exist: {skill_path}", file=sys.stderr)
    sys.exit(1)

if not skill_path.is_dir():
    print(f"Validation failed for {skill_path}:", file=sys.stderr)
    print(f"  - Not a directory: {skill_path}", file=sys.stderr)
    sys.exit(1)

skill_md = skill_path / "SKILL.md"
if not skill_md.exists():
    skill_md = skill_path / "skill.md"
if not skill_md.exists():
    print(f"Validation failed for {skill_path}:", file=sys.stderr)
    print("  - Missing required file: SKILL.md", file=sys.stderr)
    sys.exit(1)

content = skill_md.read_text(encoding="utf-8")

# --- Minimal frontmatter parser (no pyyaml dependency) ---
def parse_frontmatter(text):
    """Parse YAML frontmatter without pyyaml.

    Handles simple key: value lines and multi-line values (| or >).
    Returns (fields_dict, raw_block, errors_list).
    """
    if not text.startswith("---"):
        return {}, "", ["SKILL.md must start with YAML frontmatter (---)"]

    # Find closing ---
    close = text.find("\n---", 3)
    if close == -1:
        return {}, "", ["Frontmatter not closed with ---"]

    raw = text[3:close]
    fields = {}
    errors = []
    current_key = None
    current_val_lines = []
    in_multiline = False

    for line in raw.split("\n"):
        if not line or line.startswith("#"):
            continue

        # Top-level key: value (not indented)
        top_match = re.match(r'^([a-zA-Z][a-zA-Z0-9_-]*):\s*(.*)', line)
        if top_match and not line.startswith(" ") and not line.startswith("\t"):
            # Save previous key
            if current_key:
                if in_multiline:
                    fields[current_key] = "\n".join(current_val_lines).strip()
                elif current_val_lines:
                    fields[current_key] = current_val_lines[0]

            current_key = top_match.group(1)
            val = top_match.group(2).strip()

            if val in ("|", ">", "|-", ">-"):
                in_multiline = True
                current_val_lines = []
            else:
                # Strip inline comments and quotes
                val = re.sub(r'\s+#.*$', '', val)
                val = val.strip("'\"")
                in_multiline = False
                current_val_lines = [val]
        elif current_key and (line.startswith("  ") or line.startswith("\t")):
            # Continuation of previous value (multiline or nested mapping)
            current_val_lines.append(line.strip())
        # else: unknown line, skip

    # Save last key
    if current_key:
        if in_multiline:
            fields[current_key] = "\n".join(current_val_lines).strip()
        elif current_val_lines:
            fields[current_key] = current_val_lines[0]

    return fields, raw, errors

fm, raw_fm, parse_errors = parse_frontmatter(content)
errors.extend(parse_errors)

if not parse_errors:
    ALLOWED = {"name", "description", "license", "allowed-tools", "metadata", "compatibility"}
    # Detect unknown top-level fields
    all_keys = re.findall(r'^([a-zA-Z][a-zA-Z0-9_-]*):', raw_fm, re.MULTILINE)
    top_keys = [k for k in all_keys if k]
    extra = set(top_keys) - ALLOWED
    if extra:
        errors.append(
            f"Invalid frontmatter fields: {', '.join(sorted(extra))}. "
            f"Allowed: {', '.join(sorted(ALLOWED))}"
        )

    # Validate name
    name = fm.get("name", "")
    if not name:
        errors.append("Missing required field: name")
    else:
        if len(name) > 64:
            errors.append(f"name exceeds 64 characters ({len(name)})")
        if name != name.lower():
            errors.append(f"name must be lowercase: '{name}'")
        if name.startswith("-") or name.endswith("-"):
            errors.append("name cannot start or end with hyphen")
        if "--" in name:
            errors.append("name cannot contain consecutive hyphens")
        if not re.match(r'^[a-z0-9][a-z0-9\-]*[a-z0-9]$|^[a-z0-9]$', name):
            errors.append(f"name '{name}' contains invalid characters (only a-z, 0-9, -)")
        if skill_path.name != name:
            errors.append(
                f"Directory name '{skill_path.name}' must match skill name '{name}'"
            )

    # Validate description
    desc = fm.get("description", "")
    if not desc:
        errors.append("Missing required field: description")
    elif len(desc) > 1024:
        errors.append(f"description exceeds 1024 characters ({len(desc)})")

    # Validate compatibility
    compat = fm.get("compatibility", "")
    if compat and len(compat) > 500:
        errors.append(f"compatibility exceeds 500 characters ({len(compat)})")

if errors:
    print(f"Validation failed for {skill_path}:", file=sys.stderr)
    for e in errors:
        print(f"  - {e}", file=sys.stderr)
    sys.exit(1)
else:
    print(f"Valid skill: {skill_path}")
PYEOF
