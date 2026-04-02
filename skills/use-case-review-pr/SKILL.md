---
# skills/ — Skills customizadas (slash commands)
#
# USE-CASES:
#
# 1. WORKFLOWS REPETITIVOS — qualquer tarefa que você faz frequentemente
#    Ex: /review-pr, /deploy-staging, /create-ticket, /explain-error
#
# 2. CHECKLIST PADRONIZADO — garantir que o time sempre siga o mesmo processo
#    Ex: /new-feature cria branch, cria ticket, cria feature toggle
#
# 3. INTEGRAÇÃO COM FERRAMENTAS EXTERNAS — encapsular chamadas a MCP servers
#    Ex: /check-logs consulta SigNoz, formata e resume os erros
#
# 4. TAREFAS COM CONTEXTO ISOLADO — usar context: fork para não poluir a sessão
#    Ex: /research-library pesquisa uma lib sem acumular contexto na sessão principal
#
# 5. AUTOMAÇÃO COM SCRIPTS — executar shell scripts como parte do skill
#    Ex: /build-check roda build, testes e lint antes de confirmar que está pronto

# EXEMPLO DE SKILL: /review-pr
# Invocação: /review-pr 1234
# O Claude revisa o PR #1234 seguindo o checklist do time

name: review-pr
description: Revisa um Pull Request seguindo o checklist do time de Core Components
context: fork
allowed-tools: Bash, Read, Grep, Glob, WebFetch
---

Você é um revisor de código sênior do time Core Components do Flow Portal.

Revise o PR número $ARGUMENTS seguindo este processo:

## 1. Obter informações do PR

```bash
gh pr view $ARGUMENTS --json title,body,files,additions,deletions
gh pr diff $ARGUMENTS
```

## 2. Checklist obrigatório

### Segurança

- [ ] Nenhum secret ou token hardcoded
- [ ] Inputs validados com Zod
- [ ] Rotas autenticadas usam a estratégia correta

### Padrões do projeto

- [ ] Sem Chakra UI em código novo
- [ ] Sem cores hex hardcoded
- [ ] BFF pattern respeitado (sem chamadas diretas ao backend do browser)

### Feature Toggles

- [ ] Feature nova tem toggle configurado?
- [ ] Toggle registrado na planilha?

### Testes

- [ ] Testes adicionados/atualizados
- [ ] Sem mocks de `flow-ds` components

### Performance

- [ ] Sem re-renders desnecessários
- [ ] React Query usado para server state

## 3. Output esperado

Produza um relatório com:

- Resumo das mudanças
- Problemas críticos (bloqueiam aprovação)
- Sugestões de melhoria (não bloqueantes)
- Aprovação ou solicitação de changes
