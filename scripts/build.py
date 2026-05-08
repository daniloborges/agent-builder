#!/usr/bin/env python3
"""
agent-builder CLI — Create and validate Agent Skills.

Commands:
  build.py validate <path>                  Validate a skill directory
  build.py scaffold <name> "<description>"  Create skill from template
  build.py scaffold <name> "<description>" --modular
  build.py list                             List installed skills as JSON
  build.py export <name>                    Export skill XML for agent prompts
"""

import json
import os
import re
import shutil
import sys
from pathlib import Path

ROOT_SKILLS = Path(os.environ.get("CLAUDE_SKILL_DIR", ".claude/skills"))
SCRIPT_DIR = Path(__file__).parent
ASSET_DIR = SCRIPT_DIR.parent / "assets"

ALLOWED_FIELDS = {"name", "description", "license", "allowed-tools", "metadata", "compatibility"}
MAX_NAME_LENGTH = 64
MAX_DESCRIPTION_LENGTH = 1024
MAX_COMPATIBILITY_LENGTH = 500


def _parse_frontmatter(content: str) -> tuple[dict | None, list[str]]:
    """Parse YAML frontmatter without pyyaml (stdlib only).

    Handles simple key: value lines and multi-line values.
    Returns (parsed_dict, errors).
    """
    if not content.startswith("---"):
        return None, ["SKILL.md must start with YAML frontmatter (---)"]

    close = content.find("\n---", 3)
    if close == -1:
        return None, ["Frontmatter not closed with ---"]

    raw = content[3:close]
    fields: dict = {}
    current_key: str | None = None
    current_val_lines: list[str] = []
    in_multiline = False

    for line in raw.split("\n"):
        if not line or line.startswith("#"):
            continue
        top_match = re.match(r'^([a-zA-Z][a-zA-Z0-9_-]*):\s*(.*)', line)
        if top_match and not line[0] in (" ", "\t"):
            if current_key:
                fields[current_key] = "\n".join(current_val_lines).strip() if in_multiline else (current_val_lines[0] if current_val_lines else "")
            current_key = top_match.group(1)
            val = top_match.group(2).strip()
            if val in ("|", ">", "|-", ">-"):
                in_multiline = True
                current_val_lines = []
            else:
                val = re.sub(r'\s+#.*$', '', val).strip("'\"")
                in_multiline = False
                current_val_lines = [val]
        elif current_key and line[0] in (" ", "\t"):
            current_val_lines.append(line.strip())

    if current_key:
        fields[current_key] = "\n".join(current_val_lines).strip() if in_multiline else (current_val_lines[0] if current_val_lines else "")

    # Also detect all top-level keys (for unknown-field check)
    all_top_keys = re.findall(r'^([a-zA-Z][a-zA-Z0-9_-]*):', raw, re.MULTILINE)
    fields["__all_keys__"] = all_top_keys  # type: ignore[assignment]

    return fields, []


def validate(skill_path: Path) -> tuple[bool, list[str]]:
    """Validate a skill directory. Returns (is_valid, errors)."""
    skill_path = Path(skill_path)

    if skill_path.is_file() and skill_path.name.lower() == "skill.md":
        skill_path = skill_path.parent

    if not skill_path.exists():
        return False, [f"Path does not exist: {skill_path}"]
    if not skill_path.is_dir():
        return False, [f"Not a directory: {skill_path}"]

    skill_md = skill_path / "SKILL.md"
    if not skill_md.exists():
        skill_md = skill_path / "skill.md"
    if not skill_md.exists():
        return False, ["Missing required file: SKILL.md"]

    content = skill_md.read_text(encoding="utf-8")
    fm, errors = _parse_frontmatter(content)
    if errors:
        return False, errors

    all_keys = fm.pop("__all_keys__", list(fm.keys()))
    extra = set(all_keys) - ALLOWED_FIELDS
    if extra:
        errors.append(
            f"Invalid frontmatter fields: {', '.join(sorted(extra))}. "
            f"Allowed: {', '.join(sorted(ALLOWED_FIELDS))}"
        )

    name = fm.get("name", "")
    if not name:
        errors.append("Missing required field: name")
    else:
        if len(name) > MAX_NAME_LENGTH:
            errors.append(f"name exceeds {MAX_NAME_LENGTH} characters ({len(name)})")
        if name != name.lower():
            errors.append(f"name must be lowercase: '{name}'")
        if name.startswith("-") or name.endswith("-"):
            errors.append("name cannot start or end with hyphen")
        if "--" in name:
            errors.append("name cannot contain consecutive hyphens")
        if not re.match(r"^[a-z0-9][a-z0-9\-]*[a-z0-9]$|^[a-z0-9]$", name):
            errors.append(f"name '{name}' contains invalid characters (only a-z, 0-9, -)")
        if skill_path.name != name:
            errors.append(f"Directory name '{skill_path.name}' must match skill name '{name}'")

    desc = fm.get("description", "")
    if not desc:
        errors.append("Missing required field: description")
    elif len(desc) > MAX_DESCRIPTION_LENGTH:
        errors.append(f"description exceeds {MAX_DESCRIPTION_LENGTH} characters ({len(desc)})")

    compat = fm.get("compatibility", "")
    if compat and len(compat) > MAX_COMPATIBILITY_LENGTH:
        errors.append(f"compatibility exceeds {MAX_COMPATIBILITY_LENGTH} characters ({len(compat)})")

    return len(errors) == 0, errors


def scaffold(name: str, description: str, modular: bool = False) -> Path:
    """Create a skill directory from templates. Returns the created path."""
    name = name.strip()

    if not re.match(r"^[a-z0-9][a-z0-9\-]*[a-z0-9]$|^[a-z]$", name):
        raise ValueError(
            f"Invalid name '{name}': use lowercase letters, digits, and hyphens only. "
            "Cannot start or end with hyphen."
        )

    skill_dir = ROOT_SKILLS / name
    if skill_dir.exists():
        raise FileExistsError(f"Skill '{name}' already exists at {skill_dir}")

    skill_dir.mkdir(parents=True)

    template_name = "skill-modular.template.md" if modular else "skill-basic.template.md"
    template_path = ASSET_DIR / template_name

    if not template_path.exists():
        raise FileNotFoundError(f"Template not found: {template_path}")

    content = template_path.read_text(encoding="utf-8")
    content = content.replace("{{NAME}}", name).replace("{{DESCRIPTION}}", description)
    (skill_dir / "SKILL.md").write_text(content, encoding="utf-8")

    if modular:
        modes_dir = skill_dir / "modes"
        modes_dir.mkdir()
        data_dir = skill_dir / "data"
        data_dir.mkdir()

        shared_src = ASSET_DIR / "_shared.template.md"
        if shared_src.exists():
            content = shared_src.read_text(encoding="utf-8").replace("{{NAME}}", name)
            (modes_dir / "_shared.md").write_text(content, encoding="utf-8")

        profile_src = ASSET_DIR / "_profile.template.md"
        if profile_src.exists():
            content = profile_src.read_text(encoding="utf-8").replace("{{NAME}}", name)
            (data_dir / "_profile.md").write_text(content, encoding="utf-8")

    return skill_dir


def list_skills() -> list[dict]:
    """Return metadata for all installed skills."""
    skills = []
    if not ROOT_SKILLS.exists():
        return skills

    for skill_dir in sorted(ROOT_SKILLS.iterdir()):
        skill_md = skill_dir / "SKILL.md"
        if not skill_dir.is_dir() or not skill_md.exists():
            continue
        content = skill_md.read_text(encoding="utf-8")
        fm, errors = _parse_frontmatter(content)
        if fm and not errors:
            fm.pop("__all_keys__", None)
            skills.append({
                "name": fm.get("name", skill_dir.name),
                "description": fm.get("description", ""),
                "location": str(skill_dir),
                "modular": (skill_dir / "modes").is_dir(),
            })

    return skills


def export_prompt(names: list[str]) -> str:
    """Generate <available_skills> XML block for agent prompts."""
    skill_list = list_skills()
    by_name = {s["name"]: s for s in skill_list}

    lines = ["<available_skills>"]
    for name in names:
        skill = by_name.get(name)
        if not skill:
            print(f"Warning: skill '{name}' not found", file=sys.stderr)
            continue
        desc = skill["description"][:120]
        lines += [
            "<skill>",
            f"  <name>{skill['name']}</name>",
            f"  <location>{skill['location']}/SKILL.md</location>",
            f"  <description>{desc}</description>",
            "</skill>",
        ]
    lines.append("</available_skills>")
    return "\n".join(lines)


def cmd_validate(args: list[str]) -> int:
    if not args:
        print("Error: validate requires a path argument", file=sys.stderr)
        print("Usage: build.py validate <skill-path>", file=sys.stderr)
        return 1
    path = Path(args[0])
    is_valid, errors = validate(path)
    if is_valid:
        print(f"Valid skill: {path}")
        return 0
    print(f"Validation failed for {path}:", file=sys.stderr)
    for e in errors:
        print(f"  - {e}", file=sys.stderr)
    return 1


def cmd_scaffold(args: list[str]) -> int:
    if len(args) < 2:
        print("Error: scaffold requires name and description", file=sys.stderr)
        print('Usage: build.py scaffold <name> "<description>" [--modular]', file=sys.stderr)
        return 1
    name, description = args[0], args[1]
    modular = "--modular" in args
    try:
        skill_dir = scaffold(name, description, modular)
        print(f"Created: {skill_dir}")
        if modular:
            print(f"  SKILL.md, modes/_shared.md, modes/_profile.md")
        else:
            print(f"  SKILL.md")
        print(f"\nValidate: python3 scripts/build.py validate {skill_dir}")
        return 0
    except (ValueError, FileExistsError, FileNotFoundError) as e:
        print(f"Error: {e}", file=sys.stderr)
        return 1


def cmd_list(_args: list[str]) -> int:
    skills = list_skills()
    print(json.dumps(skills, indent=2, ensure_ascii=False))
    return 0


def cmd_export(args: list[str]) -> int:
    if not args:
        print("Error: export requires at least one skill name", file=sys.stderr)
        return 1
    print(export_prompt(args))
    return 0


COMMANDS = {
    "validate": cmd_validate,
    "scaffold": cmd_scaffold,
    "list": cmd_list,
    "export": cmd_export,
}


def main() -> int:
    if len(sys.argv) < 2 or sys.argv[1] in ("-h", "--help"):
        print(__doc__)
        return 0

    cmd = sys.argv[1]
    args = sys.argv[2:]

    if cmd not in COMMANDS:
        print(f"Error: unknown command '{cmd}'", file=sys.stderr)
        print(f"Available commands: {', '.join(COMMANDS)}", file=sys.stderr)
        return 1

    try:
        return COMMANDS[cmd](args)
    except KeyboardInterrupt:
        print("\nCancelled", file=sys.stderr)
        return 130


if __name__ == "__main__":
    sys.exit(main())
