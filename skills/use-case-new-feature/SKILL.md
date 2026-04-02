---
# Exemplo: skill para bootstrapping de nova feature
# Invocação: /new-feature FLWP-1234 "nome da feature"

name: new-feature
description: Cria branch, estrutura de arquivos e checklist para uma nova feature
context: fork
allowed-tools: Bash, Write, Read
---

Você vai preparar o ambiente para uma nova feature do Flow Portal.

Ticket Jira: $1
Nome da feature: $2

## Passos

### 1. Criar branch
```bash
git checkout main && git pull
git checkout -b feat/$1-$2
```

### 2. Verificar estrutura esperada

Identifique em qual domínio a feature se encaixa:
- `src/domain/account` — auth/sessão
- `src/domain/settings` — configurações admin
- `src/domain/user-preferences` — preferências do usuário
- etc.

### 3. Criar checklist no terminal

Imprima este checklist para o desenvolvedor:

```
✅ CHECKLIST: $2 ($1)

PRÉ-DESENVOLVIMENTO:
[ ] Feature toggle criado no Firebase
[ ] Toggle registrado na planilha: https://docs.google.com/spreadsheets/d/1uPaCoCsngpprQAqPbQsaJLN8RRoiewdszsOOQGcg_5E
[ ] Ticket de tech debt criado para remoção do toggle

DESENVOLVIMENTO:
[ ] Seguir estrutura: domain/<feature>/pages/<page>/backend + frontend
[ ] Usar flow-ds v2 (não Chakra UI)
[ ] Usar cores via Tailwind (não hex hardcoded)
[ ] BFF pattern para chamadas de API

ANTES DO PR:
[ ] yarn test:portal passou
[ ] yarn lint passou
[ ] Feature toggle protege o código novo
[ ] Testes cobrem os casos principais
```
