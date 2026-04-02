---
# Exemplo: regra de observabilidade com path-scoping
# Só carrega quando Claude edita arquivos de infra de observabilidade
paths:
  - "src/infra/observability/**"
  - "src/infra/metrics-collector-client/**"
  - "apps/flow-platform-portal/instrumentation*"
---

# Regras: Observabilidade (OpenTelemetry)

## Traces
- Todo trace deve ter `service.name` e `tenant.id` como atributos obrigatórios
- Span names devem seguir o padrão: `<domínio>.<operação>` (ex: `auth.validate-token`)
- Nunca inclua dados PII em atributos de span (emails, CPFs, tokens)

## Métricas
- Contadores: sufixo `_total` (ex: `auth_failures_total`)
- Histogramas: sufixo `_duration_ms` (ex: `api_request_duration_ms`)
- Registre métricas via `metrics-collector-client`, nunca diretamente via OTEL SDK

## Logs Estruturados
- Sempre use o logger do projeto, nunca `console.log` em produção
- Campos obrigatórios: `level`, `message`, `timestamp`, `traceId`, `spanId`
- Nível de log padrão em produção: `warn` (não `debug` ou `info`)

## Instrumentação
- O arquivo `instrumentation.ts` é o entry point do OTEL — não modifique sem aprovação
- Novos spans devem ser criados com `tracer.startActiveSpan()`, não `startSpan()`
