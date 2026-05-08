---
name: {{NAME}}
description: {{DESCRIPTION}}
metadata:
  ab-version: "{{AB_VERSION}}"
---

# {{NAME}} — Router

## Pré-processamento

Antes de qualquer execução, carregar em ordem:
1. `modes/_shared.md` — lógica e regras universais (nunca dados do usuário)
2. `data/_profile.md` — preferências do usuário (nunca sobrescrever)
   - Se não existir: executar `bash scripts/onboarding.sh` para inicializar
3. `modes/{modo}.md` — instruções do modo ativo

## Discovery (sem argumentos)

Exibir menu:

```
{{NAME}} — modos disponíveis:

  /[modo1]  → [descrição do que faz]
  /[modo2]  → [descrição do que faz]

Próximo passo: escolha um modo ou descreva o que quer fazer.
```

Fallback: input não reconhecido → exibir o menu acima.

## Roteamento

| Argumento | Arquivo             | O que faz           |
|-----------|---------------------|---------------------|
| (vazio)   | discovery (inline)  | Exibe menu de ajuda |
| [modo1]   | `modes/[modo1].md`  | [descrição]         |
| [modo2]   | `modes/[modo2].md`  | [descrição]         |

## Regra de encerramento

Nunca terminar uma interação sem:
- Uma pergunta direta ao usuário, ou
- Uma indicação clara do próximo passo
