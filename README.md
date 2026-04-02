# .claude/ — Configurações do Claude Code

Referência rápida de todos os arquivos de configuração e seus use-cases.
Arquivos com extensão `.example` são exemplos documentados — renomeie e adapte para ativar.

## Índice de Arquivos

| Arquivo/Pasta | Use-cases documentados |
|---|---|
| `settings.json.example` | Permissões, hooks, model, env vars, sandbox, status line |
| `CLAUDE.md.example` | Contexto do time, regras absolutas, convenções não-óbvias, imports externos |
| `.mcp.json.example` | GitHub, Jira, SigNoz, MongoDB, filesystem externo, APIs internas |
| `keybindings.json.example` | Limpar histórico, alternar permissões, navegação, cancelar resposta |
| `rules/use-case-auth.md.example` | Regra path-scoped para auth/authorization — só carrega em arquivos de `domain/account/` |
| `rules/use-case-observability.md.example` | Regra path-scoped para OTEL — traces, métricas, logs estruturados |
| `skills/use-case-review-pr/SKILL.md.example` | `/review-pr` — checklist padronizado do time em subagente isolado |
| `skills/use-case-new-feature/SKILL.md.example` | `/new-feature` — bootstrap de feature com checklist de feature toggle |
| `agents/use-case-explorer/AGENT.md.example` | Agente read-only com Haiku para explorar o codebase |
| `agents/use-case-security-reviewer/AGENT.md.example` | Agente de segurança (OWASP) com Opus, sem permissão de edição |
| `hooks/use-case-post-edit-format.sh.example` | Auto-prettier após editar `.ts/.tsx` |
| `hooks/use-case-protect-secrets.sh.example` | Bloquear edição de `.env`, secrets (exit 2) |
| `hooks/use-case-session-start.sh.example` | Injetar branch, commits e arquivos modificados no início da sessão |
| `output-styles/use-case-concise.md.example` | Respostas diretas sem introduções/resumos |
| `output-styles/use-case-debug-report.md.example` | Formato padronizado de root cause analysis |
