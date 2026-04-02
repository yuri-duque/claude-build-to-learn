# CLAUDE.md — Instruções do projeto para o Claude

# USE-CASES:

1.  CONTEXTO DO TIME — quem somos, responsabilidades, domínios de ownership
    Evita que Claude tome decisões sem entender o contexto organizacional

2.  PADRÕES PROIBIDOS — o que NUNCA fazer neste projeto
    Ex: nunca usar Chakra UI, nunca hardcodar hex colors, nunca chamar APIs direto do browser

3.  CONVENÇÕES CRÍTICAS — decisões arquiteturais não óbvias pelo código
    Ex: toda feature nova precisa de feature toggle, testes devem usar DB real (não mock)

4.  IMPORTAR ARQUIVOS EXTERNOS — reaproveitar regras de outros locais
    Ex: @~/.claude/global-preferences.md para preferências pessoais

5.  REFERÊNCIAS RÁPIDAS — links para docs, planilhas, dashboards relevantes
    Ex: planilha de feature toggles, Grafana dashboard de latência

DICA: Mantenha abaixo de 200 linhas. Para regras extensas, use .claude/rules/

# Flow Portal — Core Components

## Contexto do Time

Time Core Components — responsável por:

- Componentes compartilhados entre domínios
- Autenticação e autorização
- Gerenciamento de usuários e perfis de acesso
- Logs de auditoria
- Observabilidade (OpenTelemetry)

Tech Lead: Yuri Duque

## Regras Absolutas

- NUNCA use Chakra UI em código novo — está depreciado
- NUNCA hardcode cores hex — use Tailwind classes ou design tokens
- NUNCA chame APIs de backend direto do browser — passe pelo BFF (`/api/*`)
- NUNCA commite `.env*` ou arquivos de secrets
- SEMPRE crie feature toggle antes de usar uma feature no código

## Convenções Não-Óbvias

### Feature Toggles

Toda feature nova exige:

1. Criar toggle no Firebase
2. Registrar na [planilha de toggles](https://docs.google.com/spreadsheets/d/1uPaCoCsngpprQAqPbQsaJLN8RRoiewdszsOOQGcg_5E)
3. Criar ticket de tech debt para remoção

### Testes

- Não mockar `flow-ds` components (padrão atual — testes antigos com mock são legados)
- Preferir queries semânticas: `getByRole`, `getByText` sobre `getByTestId`
- Testes de integração devem usar banco real, não mocks

### Cores

- Texto primário/títulos: `flow-indigo-800`
- Texto descritivo: `indigo-400` ou `indigo-600`
- Background: `app-background` (nunca `bg-white`)

## Importações Externas

<!-- Importar preferências pessoais do Yuri -->
<!-- @~/.claude_ciandt/CLAUDE.md -->
