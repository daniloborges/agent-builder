#!/usr/bin/env bash
# Commita mudanças da skill no repositório git.
# Usage: bash scripts/commit.sh ["mensagem opcional"]
# Executar a partir do diretório raiz da skill.
# Saída: "committed" | "no-changes" | "no-git"

set -euo pipefail

SKILL_DIR="$(cd "$(dirname "$0")/.." && pwd)"
MSG="${*:-}"

# Verificar git
GIT_ROOT=$(git -C "$SKILL_DIR" rev-parse --show-toplevel 2>/dev/null) || {
    echo "no-git: Repositório git não encontrado em $SKILL_DIR"
    exit 0
}

SKILL_NAME=$(grep -m1 '^name:' "$SKILL_DIR/SKILL.md" | sed 's/name:[[:space:]]*//' | tr -d "\"'")
SKILL_REL=$(python3 -c "import os; print(os.path.relpath('$SKILL_DIR', '$GIT_ROOT'))")

# Verificar mudanças
CHANGED=$(git -C "$GIT_ROOT" status --porcelain -- "$SKILL_REL")
if [[ -z "$CHANGED" ]]; then
    echo "no-changes: Nenhuma mudança em $SKILL_REL"
    exit 0
fi

# Mostrar arquivos
echo "Mudanças detectadas:"
git -C "$GIT_ROOT" status --short -- "$SKILL_REL"
echo ""

# Gerar mensagem automática se não fornecida
if [[ -z "$MSG" ]]; then
    COUNT=$(echo "$CHANGED" | wc -l | tr -d ' ')
    VERSION=$(grep -m1 '^## v' "$SKILL_DIR/CHANGELOG.md" 2>/dev/null \
        | grep -oE 'v[0-9]+\.[0-9]+(\.[0-9]+)?' || echo "")
    if [[ -n "$VERSION" ]]; then
        MSG="skill($SKILL_NAME): update $VERSION — ${COUNT} arquivo(s)"
    else
        MSG="skill($SKILL_NAME): update — ${COUNT} arquivo(s)"
    fi
fi

# Adicionar arquivos da skill (dist/ fica fora — é artefato de release)
git -C "$GIT_ROOT" add -- "$SKILL_REL"
git -C "$GIT_ROOT" restore --staged -- "$SKILL_REL/dist/" 2>/dev/null || true

if git -C "$GIT_ROOT" diff --cached --quiet; then
    echo "no-changes: Nada staged após exclusões."
    exit 0
fi

git -C "$GIT_ROOT" commit -m "$MSG"
echo ""
echo "committed: $MSG"
