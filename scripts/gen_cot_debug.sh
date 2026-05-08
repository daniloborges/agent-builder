#!/bin/bash
# Gera prompt de debug de CoT pronto para copiar em outro chat.
# Uso: bash scripts/gen_cot_debug.sh "sua pergunta aqui"

QUESTION="$1"
TEMPLATE_PATH="$(dirname "$0")/../assets/cot-debug.template.md"

if [ -z "$QUESTION" ]; then
  echo "Uso: bash scripts/gen_cot_debug.sh \"sua pergunta aqui\""
  exit 1
fi

if [ ! -f "$TEMPLATE_PATH" ]; then
  echo "ERRO: template não encontrado em $TEMPLATE_PATH"
  exit 1
fi

echo "$QUESTION"
echo ""
cat "$TEMPLATE_PATH"
