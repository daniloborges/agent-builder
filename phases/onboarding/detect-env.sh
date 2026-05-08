#!/usr/bin/env sh
# Detecta o ambiente de execução para o agent-builder.
# Output: JSON com os campos detectados, ou "ready" se tudo ok.

OS="unknown"
SHELL_TYPE="unknown"
CAN_RUN_SCRIPTS="false"
LANG_PREF="en"

# Detectar OS
case "$(uname -s 2>/dev/null)" in
  Darwin) OS="macos" ;;
  Linux)  OS="linux" ;;
  MINGW*|MSYS*|CYGWIN*) OS="windows" ;;
  *) OS="unknown" ;;
esac

# Detectar shell
if [ -n "$ZSH_VERSION" ]; then
  SHELL_TYPE="zsh"
elif [ -n "$BASH_VERSION" ]; then
  SHELL_TYPE="bash"
elif [ -n "$PSModulePath" ]; then
  SHELL_TYPE="powershell"
else
  SHELL_TYPE="sh"
fi

# Verificar se scripts podem executar
if command -v bash >/dev/null 2>&1 || command -v sh >/dev/null 2>&1; then
  CAN_RUN_SCRIPTS="true"
fi

# Detectar idioma do sistema
if [ -n "$LANG" ]; then
  LANG_PREF=$(echo "$LANG" | cut -d_ -f1 | cut -d. -f1)
fi

printf '{"os":"%s","shell":"%s","can_run_scripts":%s,"lang":"%s"}\n' \
  "$OS" "$SHELL_TYPE" "$CAN_RUN_SCRIPTS" "$LANG_PREF"
