#!/bin/bash
# Verifica ambiente git e proteção do .gitignore para uma skill.
# Uso: bash scripts/check_git.sh <skill_path>
# Output: linhas KEY=value para o LLM interpretar e apresentar ao usuário.

SKILL_PATH="${1:-.}"

# --- Escopo 1: Repositório Git ---
if git -C "$SKILL_PATH" rev-parse --show-toplevel &>/dev/null; then
  echo "GIT_REPO=ok"
elif git --version &>/dev/null; then
  echo "GIT_REPO=missing_git_installed"
else
  echo "GIT_REPO=missing_git_not_installed"
fi

# --- Escopo 2: .gitignore ---
GITIGNORE="$SKILL_PATH/.gitignore"

if [ ! -f "$GITIGNORE" ]; then
  echo "GITIGNORE=missing"
  cat > "$GITIGNORE" << 'EOF'
# Dados do usuário — nunca commitar
data/

# Artefatos de release
dist/

# Feature maps de migração — temporários
_feature-map.md
EOF
  echo "GITIGNORE_ACTION=created"
  exit 0
fi

echo "GITIGNORE=exists"

if grep -qE "^data/?$" "$GITIGNORE"; then
  echo "DATA_PROTECTED=ok"
else
  echo "DATA_PROTECTED=missing"
  echo "data/" >> "$GITIGNORE"
  echo "DATA_PROTECTED_ACTION=added"
fi

if grep -qE "^dist/?$" "$GITIGNORE"; then
  echo "DIST_PROTECTED=ok"
else
  echo "DIST_PROTECTED=missing"
  echo "dist/" >> "$GITIGNORE"
  echo "DIST_PROTECTED_ACTION=added"
fi

if grep -q "^_feature-map\.md$" "$GITIGNORE"; then
  echo "FEATUREMAP_PROTECTED=ok"
else
  echo "FEATUREMAP_PROTECTED=missing"
  echo "_feature-map.md" >> "$GITIGNORE"
  echo "FEATUREMAP_PROTECTED_ACTION=added"
fi
