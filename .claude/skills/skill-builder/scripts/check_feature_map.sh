#!/bin/bash
# Verifica completude de um feature map de migração/inspiração.
# Uso: bash scripts/check_feature_map.sh <caminho/_feature-map.md>

MAP="${1:-_feature-map.md}"

if [ ! -f "$MAP" ]; then
  echo "ERRO: feature map não encontrado: $MAP"
  exit 1
fi

DONE=$(grep -c "| ✅ |" "$MAP" 2>/dev/null || true)
PENDING=$(grep -c "| ⬜ |" "$MAP" 2>/dev/null || true)
SKIPPED=$(grep -c "| ⏭ |" "$MAP" 2>/dev/null || true)
TOTAL=$((DONE + PENDING + SKIPPED))

echo "Feature Map: $MAP"
echo "  Total:    $TOTAL"
echo "  ✅ Feito: $DONE"
echo "  ⬜ Falta: $PENDING"
echo "  ⏭ Skip:  $SKIPPED"
echo ""

if [ "$PENDING" -eq 0 ]; then
  echo "✅ Todas as features foram tratadas."
  exit 0
else
  echo "⚠ $PENDING feature(s) pendente(s):"
  grep "| ⬜ |" "$MAP" | sed 's/^/  /'
  exit 1
fi
