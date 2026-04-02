#!/bin/bash
# hooks/ — Scripts executados em eventos do ciclo de vida do Claude
#
# USE-CASES:
#
# 1. AUTO-FORMAT — rodar prettier/eslint automaticamente após editar arquivos
#    Ex: toda vez que Claude edita um .tsx, o arquivo é formatado
#
# 2. PROTEÇÃO DE ARQUIVOS — bloquear edição de arquivos críticos
#    Ex: impedir que Claude edite .env, secrets ou arquivos de CI
#
# 3. VALIDAÇÃO ANTES DO COMMIT — rodar testes/lint antes de commitar
#    Ex: PostToolUse(Bash) que valida se o git commit passou nos hooks
#
# 4. NOTIFICAÇÕES — alertar quando Claude termina uma tarefa longa
#    Ex: notificação macOS quando o build/teste terminar
#
# 5. INJETAR CONTEXTO — adicionar informação útil ao início de cada sessão
#    Ex: SessionStart injeta o nome da branch atual e tickets em andamento
#
# 6. AUDITORIA — logar todas as ações do Claude em um arquivo de log
#    Ex: registrar quais arquivos foram editados e quando
#
# EXEMPLO: Hook PostToolUse para auto-format após edição
# Configurado em settings.json:
#
# "hooks": {
#   "PostToolUse": [{
#     "matcher": "Edit|Write",
#     "hooks": [{
#       "type": "command",
#       "command": ".claude/hooks/post-edit-format.sh"
#     }]
#   }]
# }

# Arquivo editado vem como variável de ambiente
FILE_PATH="${CLAUDE_TOOL_INPUT_FILE_PATH:-}"

# Só processar arquivos TypeScript/TSX do projeto
if [[ "$FILE_PATH" != *.ts && "$FILE_PATH" != *.tsx ]]; then
  exit 0
fi

# Só processar arquivos dentro do app
if [[ "$FILE_PATH" != */apps/flow-platform-portal/* ]]; then
  exit 0
fi

# Rodar prettier no arquivo modificado
cd "$(git rev-parse --show-toplevel)" 2>/dev/null || exit 0

if command -v npx &>/dev/null; then
  npx prettier --write "$FILE_PATH" --log-level silent 2>/dev/null
fi

# Exit 0 = permitir a ação (não bloquear)
exit 0
