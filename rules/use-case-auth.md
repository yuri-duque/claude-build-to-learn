---
# rules/ — Regras modulares por tópico com path-scoping opcional
#
# USE-CASES:
#
# 1. REGRAS POR DOMÍNIO — cada domínio do projeto tem suas próprias convenções
#    Ex: regras de auth só carregam quando Claude edita arquivos de autenticação
#
# 2. REDUZIR CONTEXT BLOAT — evitar carregar todas as regras em toda sessão
#    O path-scoping garante que só regras relevantes ao arquivo atual são carregadas
#
# 3. MANTER CLAUDE.md LIMPO — CLAUDE.md fica enxuto; detalhes vão para rules/
#    Ex: CLAUDE.md referencia as pastas, rules/ contém as especificações
#
# 4. COMPARTILHAR REGRAS ENTRE PROJETOS — via symlink ou import
#    Ex: ln -s ~/.claude/rules/security.md .claude/rules/security.md
#
# 5. REGRAS PARA REVISÃO DE CÓDIGO — checklist que Claude segue ao revisar
#    Ex: regras de segurança que devem ser verificadas em todo PR
#
# ARQUIVO DE EXEMPLO: regras de autenticação e autorização
paths:
  - "src/domain/account/**"
  - "src/commons/hooks/use-principal*"
  - "src/commons/hooks/use-validate-role*"
  - "src/server/route-adapters/**"
---

# Regras: Autenticação e Autorização

## FlowToken
- O token de autenticação é chamado `FlowToken` — nunca `Bearer`, `JWT` ou `token`
- Sempre validado via `authenticated.auth-strategy.ts`
- Nunca logue o FlowToken, mesmo em desenvolvimento

## Estratégias de Rota
- Rotas autenticadas usam `authenticated.auth-strategy.ts`
- Rotas públicas usam `anonymous.auth-strategy.ts`
- NUNCA crie rota pública para endpoints que retornam dados de usuário

## Validação de Role
- Use o hook `use-validate-role` para verificar permissões no frontend
- Roles disponíveis estão em `src/commons/constants/roles.ts`
- Nunca hardcode strings de role — sempre use as constantes

## Claims
- Claims de usuário vêm do `claims-client`
- Cache de claims: 5 minutos (não altere sem aprovação do time)
- Em caso de claims inválidas, redirecione para `/account/sign-in`

## Auditoria
- Toda ação administrativa DEVE gerar log de auditoria
- Usar o client de audit log em `src/infra/` (não console.log)
- Campos obrigatórios: userId, tenantId, action, timestamp, metadata
