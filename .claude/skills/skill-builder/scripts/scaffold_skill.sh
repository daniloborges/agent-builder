#!/usr/bin/env bash
# Scaffold a new skill directory from templates.
# Usage: bash scaffold_skill.sh <name> "<description>" [--modular]
#
# Creates .claude/skills/<name>/SKILL.md
# With --modular: also creates modes/_shared.md and modes/_profile.md
#
# Exit: 0 = success | 1 = error

set -euo pipefail

NAME="${1:-}"
DESCRIPTION="${2:-}"
MODULAR="${3:-}"

if [[ -z "$NAME" || -z "$DESCRIPTION" ]]; then
    echo "Usage: bash scaffold_skill.sh <name> \"<description>\" [--modular]" >&2
    echo "" >&2
    echo "  name          Skill name in kebab-case (e.g., commit-msg)" >&2
    echo "  description   What the skill does and when to use it" >&2
    echo "  --modular     Also create modes/ directory structure" >&2
    exit 1
fi

# Validate name format
if ! echo "$NAME" | grep -qE '^[a-z][a-z0-9\-]*[a-z0-9]$|^[a-z]$'; then
    echo "Error: name must be lowercase letters, digits, and hyphens only" >&2
    echo "       Cannot start or end with a hyphen. Cannot use consecutive hyphens." >&2
    echo "       Got: '$NAME'" >&2
    exit 1
fi

if [[ ${#NAME} -gt 64 ]]; then
    echo "Error: name exceeds 64 characters (${#NAME})" >&2
    exit 1
fi

SKILL_DIR=".claude/skills/$NAME"

if [[ -d "$SKILL_DIR" ]]; then
    echo "Error: skill '$NAME' already exists at $SKILL_DIR" >&2
    echo "       Use /skill-builder refine to improve an existing skill." >&2
    exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ASSET_DIR="$SCRIPT_DIR/../assets"

mkdir -p "$SKILL_DIR"

# Generate SKILL.md from template
if [[ "$MODULAR" == "--modular" ]]; then
    TEMPLATE="$ASSET_DIR/skill-modular.template.md"
else
    TEMPLATE="$ASSET_DIR/skill-basic.template.md"
fi

if [[ ! -f "$TEMPLATE" ]]; then
    echo "Error: template not found at $TEMPLATE" >&2
    exit 1
fi

sed "s/{{NAME}}/$NAME/g; s|{{DESCRIPTION}}|$DESCRIPTION|g" "$TEMPLATE" > "$SKILL_DIR/SKILL.md"

echo "Created: $SKILL_DIR/SKILL.md"

if [[ "$MODULAR" == "--modular" ]]; then
    mkdir -p "$SKILL_DIR/modes"
    mkdir -p "$SKILL_DIR/data"

    SHARED_TPL="$ASSET_DIR/_shared.template.md"
    PROFILE_TPL="$ASSET_DIR/_profile.template.md"

    if [[ -f "$SHARED_TPL" ]]; then
        sed "s/{{NAME}}/$NAME/g" "$SHARED_TPL" > "$SKILL_DIR/modes/_shared.md"
        echo "Created: $SKILL_DIR/modes/_shared.md"
    fi

    if [[ -f "$PROFILE_TPL" ]]; then
        sed "s/{{NAME}}/$NAME/g" "$PROFILE_TPL" > "$SKILL_DIR/data/_profile.md"
        echo "Created: $SKILL_DIR/data/_profile.md"
    fi

    echo ""
    echo "Modular skill scaffolded. Next steps:"
    echo "  1. Edit $SKILL_DIR/SKILL.md — add your router logic and modes"
    echo "  2. Create $SKILL_DIR/modes/{mode}.md for each mode"
    echo "  3. Edit $SKILL_DIR/modes/_shared.md — add universal rules"
    echo "  4. Edit $SKILL_DIR/data/_profile.md — user preferences (never overwrite)"
else
    echo ""
    echo "Skill scaffolded. Next steps:"
    echo "  1. Edit $SKILL_DIR/SKILL.md — replace placeholders with real instructions"
fi

echo ""
echo "Validate when ready:"
echo "  bash scripts/validate_skill.sh $SKILL_DIR"
