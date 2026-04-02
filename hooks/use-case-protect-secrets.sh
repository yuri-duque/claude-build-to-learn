#!/bin/bash
# Hook PreToolUse: bloquear edição de arquivos sensíveis
#
# Configurado em settings.json:
#
# "hooks": {
#   "PreToolUse": [{
#     "matcher": "Edit|Write",
#     "hooks": [{
#       "type": "command",
#       "command": ".claude/hooks/protect-secrets.sh"
#     }]
#   }]
# }

FILE_PATH="${CLAUDE_TOOL_INPUT_FILE_PATH:-}"

# Lista de padrões protegidos
PROTECTED_PATTERNS=(
  ".env"
  ".env.local"
  ".env.production"
  "secrets"
  "credentials"
  ".pem"
  ".key"
)

for pattern in "${PROTECTED_PATTERNS[@]}"; do
  if [[ "$FILE_PATH" == *"$pattern"* ]]; then
    # Exit 2 = BLOQUEAR a ação
    # Stderr vira feedback para o Claude
    echo "BLOQUEADO: Arquivo '$FILE_PATH' está protegido. Não edite arquivos de secrets diretamente." >&2
    exit 2
  fi
done

# Exit 0 = permitir
exit 0
