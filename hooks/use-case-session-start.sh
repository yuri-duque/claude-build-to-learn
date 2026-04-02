#!/bin/bash
# Hook SessionStart: injetar contexto útil ao iniciar sessão
#
# Configurado em settings.json:
#
# "hooks": {
#   "SessionStart": [{
#     "matcher": "",
#     "hooks": [{
#       "type": "command",
#       "command": ".claude/hooks/session-start.sh"
#     }]
#   }]
# }
#
# Stdout deste script é injetado como contexto para o Claude

BRANCH=$(git branch --show-current 2>/dev/null || echo "unknown")
LAST_COMMIT=$(git log -1 --format="%h %s" 2>/dev/null || echo "no commits")
MODIFIED_FILES=$(git diff --name-only 2>/dev/null | head -5)
STAGED_FILES=$(git diff --cached --name-only 2>/dev/null | head -5)

echo "=== CONTEXTO DA SESSÃO ==="
echo "Projeto: flow-portal | Time: Core Components"
echo "Branch atual: $BRANCH"
echo "Último commit: $LAST_COMMIT"

if [ -n "$MODIFIED_FILES" ]; then
  echo ""
  echo "Arquivos modificados (não staged):"
  echo "$MODIFIED_FILES" | sed 's/^/  - /'
fi

if [ -n "$STAGED_FILES" ]; then
  echo ""
  echo "Arquivos staged:"
  echo "$STAGED_FILES" | sed 's/^/  - /'
fi

echo ""
echo "Stack: Next.js 15 | React Query | flow-ds v2 | Tailwind"
echo "=========================="
