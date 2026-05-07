#!/usr/bin/env bash
# Inicializa o ambiente da skill-builder na primeira execução.
# Verifica apenas data/_profile.md (arquivo do usuário). Arquivos de sistema não são verificados.
#
# Output: "onboarding" → primeira vez, exibir assets/intro.md
#         "ready"      → já configurado, pular
#
# Usage: bash scripts/onboarding.sh
# Deve ser executado a partir do diretório raiz da skill.

SKILL_DIR="$(cd "$(dirname "$0")/.." && pwd)"
PROFILE="$SKILL_DIR/data/_profile.md"
TEMPLATE="$SKILL_DIR/assets/_profile.template.md"

if [[ -f "$PROFILE" ]]; then
    echo "ready"
    exit 0
fi

# Primeira execução: criar data/_profile.md a partir do template
mkdir -p "$SKILL_DIR/data"
sed 's/{{NAME}}/skill-builder/g' "$TEMPLATE" > "$PROFILE"

echo "onboarding"
