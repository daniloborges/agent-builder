#!/usr/bin/env bash
# Fecha uma versão da skill: bump de versão, empacota .skill em dist/, commita e taga.
# Usage: bash scripts/release.sh [major|minor|patch]
#
# Convenção de bump:
#   major → X+1.0.0  novo modo ou mudança breaking na interface
#   minor → X.Y+1.0  nova funcionalidade, modo melhorado (padrão)
#   patch → X.Y.Z+1  correção, typo, ajuste de documentação

set -euo pipefail

SKILL_DIR="$(cd "$(dirname "$0")/.." && pwd)"
BUMP="${1:-minor}"

# Validar tipo
if [[ ! "$BUMP" =~ ^(major|minor|patch)$ ]]; then
    echo "Tipo inválido: '$BUMP'. Use: major | minor | patch" >&2
    exit 1
fi

SKILL_NAME=$(grep -m1 '^name:' "$SKILL_DIR/SKILL.md" | sed 's/name:[[:space:]]*//' | tr -d "\"'")
CHANGELOG="$SKILL_DIR/CHANGELOG.md"

# --- Ler versão atual ---
CURRENT=$(grep -m1 '^## v' "$CHANGELOG" 2>/dev/null \
    | grep -oE '[0-9]+\.[0-9]+(\.[0-9]+)?' || echo "0.0.0")

IFS='.' read -r MAJOR MINOR PATCH <<< "${CURRENT}.0"
PATCH="${PATCH:-0}"

case "$BUMP" in
    major) MAJOR=$((MAJOR + 1)); MINOR=0; PATCH=0 ;;
    minor) MINOR=$((MINOR + 1)); PATCH=0 ;;
    patch) PATCH=$((PATCH + 1)) ;;
esac

NEW_VERSION="$MAJOR.$MINOR.$PATCH"
DATE=$(date +%Y-%m-%d)

echo "=== Release: $SKILL_NAME ==="
echo "  $CURRENT → $NEW_VERSION ($BUMP)"
echo ""

# --- Atualizar CHANGELOG ---
NEW_ENTRY="## v$NEW_VERSION — $DATE

_(adicione notas desta versão aqui)_

"

TMP=$(mktemp)
if [[ -f "$CHANGELOG" ]]; then
    # Inserir nova entrada após a primeira linha (título)
    head -1 "$CHANGELOG" > "$TMP"
    echo "" >> "$TMP"
    printf '%s' "$NEW_ENTRY" >> "$TMP"
    tail -n +2 "$CHANGELOG" >> "$TMP"
else
    printf "# Changelog — %s\n\n%s" "$SKILL_NAME" "$NEW_ENTRY" > "$TMP"
fi
mv "$TMP" "$CHANGELOG"
echo "✓ CHANGELOG.md atualizado"

# --- Empacotar .skill ---
DIST_DIR="$SKILL_DIR/dist"
mkdir -p "$DIST_DIR"
ARCHIVE="$DIST_DIR/$SKILL_NAME-$NEW_VERSION.skill"

# Zip da skill excluindo: dados do usuário, artefatos gerados, temporários
(cd "$SKILL_DIR" && zip -r "$ARCHIVE" . \
    --exclude "dist/*" \
    --exclude "data/_profile.md" \
    --exclude ".DS_Store" \
    --exclude "*.bak" \
    --exclude "__pycache__/*" \
    > /dev/null)

SIZE=$(du -sh "$ARCHIVE" | cut -f1)
echo "✓ Pacote criado: dist/$SKILL_NAME-$NEW_VERSION.skill ($SIZE)"

# --- Commit e tag ---
GIT_ROOT=$(git -C "$SKILL_DIR" rev-parse --show-toplevel 2>/dev/null) || {
    echo ""
    echo "Sem repositório git — commit e tag ignorados."
    echo ""
    echo "=== Release $NEW_VERSION concluída ==="
    echo "  Pacote: dist/$SKILL_NAME-$NEW_VERSION.skill"
    exit 0
}

SKILL_REL=$(python3 -c "import os; print(os.path.relpath('$SKILL_DIR', '$GIT_ROOT'))")
COMMIT_MSG="release($SKILL_NAME): v$NEW_VERSION"

# No release, commitar tudo incluindo o .skill gerado
git -C "$GIT_ROOT" add -- "$SKILL_REL"

if ! git -C "$GIT_ROOT" diff --cached --quiet; then
    git -C "$GIT_ROOT" commit -m "$COMMIT_MSG"
    echo "✓ Commit: $COMMIT_MSG"
fi

# Tag leve com namespace da skill
TAG="$SKILL_NAME/v$NEW_VERSION"
if git -C "$GIT_ROOT" tag "$TAG" 2>/dev/null; then
    echo "✓ Tag: $TAG"
else
    echo "! Tag '$TAG' já existe — ignorada"
fi

echo ""
echo "=== Release $NEW_VERSION concluída ==="
echo "  Pacote:  dist/$SKILL_NAME-$NEW_VERSION.skill"
echo "  Tag git: $TAG"
