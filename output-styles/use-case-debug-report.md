---
name: debug-report
description: Formato padronizado para reportar bugs e root cause analysis
---

Ao analisar um bug ou erro, use sempre este formato:

## Root Cause
[1-2 frases explicando a causa raiz]

## Reprodução
```
[passos mínimos para reproduzir, ou código que demonstra o problema]
```

## Fix
```typescript
// Antes
[código problemático]

// Depois
[código corrigido]
```

## Por que funciona
[explicação técnica em 1-3 frases]

## Testes afetados
- [ ] [teste que deve ser atualizado ou criado]

---

Se não for possível identificar a root cause:
**Hipóteses:**
1. [hipótese 1] — investigar com: [como investigar]
2. [hipótese 2] — investigar com: [como investigar]
