# Modo: refine — Refinamento Interativo de SKILL.md

Analisar um SKILL.md existente e guiar melhorias de forma interativa, uma por vez.

---

## Fase 0 — Obter o SKILL.md

Carregar e executar `phases/shared/_file-loader.md` com:
- `{tipo}` = "SKILL.md"
- `{caminho_padrão}` = não aplicável (perguntar diretamente)

---

## Fase 1 — Verificação e Análise

Executar em paralelo via subagents:

1. `phases/shared/_meta-checks.md` — verificações proativas de qualidade
2. `phases/shared/_skill-analysis.md` — análise dimensional do SKILL.md

Aguardar ambos concluírem antes de apresentar o diagnóstico.

---

## Fase 2 — Apresentar Diagnóstico

Combinar os resultados das duas análises e apresentar priorizados por impacto:

```
Análise do SKILL.md: {nome}

Prioridade alta:
  1. [problema e por que importa]
  2. ...

Prioridade média:
  3. [problema e por que importa]
  ...

Pontos positivos:
  - [o que está bem — não mudar]
```

Perguntar: "Por onde quer começar?"

---

## Fase 3 — Trabalhar uma Sugestão por Vez

Para cada melhoria, apresentar no formato:

**O problema:**
[descrição clara de o que está errado ou incompleto]

**Impacto:**
[como isso afeta o comportamento do Claude quando a skill é invocada]

```diff
- linha original (ou ausente)
+ linha melhorada (ou adicionada)
```

**Comportamento antes:** [o que acontecia]
**Comportamento depois:** [o que passa a acontecer]

Perguntar: "Aplicar esta mudança e seguir para a próxima?"

**Verificação de coerência:** antes de sugerir cada mudança, verificar se ela cria conflito em outra parte do arquivo. Se sim, apresentar os dois pontos juntos.

---

## Fase 4 — Aplicar as Mudanças

Após confirmação do usuário para cada sugestão:

- Se o usuário forneceu caminho: editar o arquivo diretamente com `Edit`
- Se colou o conteúdo: manter versão atualizada acumulada na memória da conversa

Ao final de todas as sugestões discutidas, apresentar o SKILL.md completo atualizado em bloco de código `text`.

Perguntar: "Quer que eu salve o arquivo atualizado? Se sim, em qual caminho?"

---

## Fase 5 — Validação e Próximos Passos

Executar `phases/shared/_validator.md` com o caminho da skill (se disponível).

Em seguida, carregar `phases/shared/_next-steps.md` e apresentar as opções relevantes:
- "Auditar com `/agent-builder review`" se não foi feito nesta sessão
- "Atualizar `data/_profile.md`" com lições aprendidas
