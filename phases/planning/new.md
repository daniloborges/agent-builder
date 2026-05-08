# Planejamento: new — Definir uma Nova Skill ou Agente

Coletar todas as decisões necessárias para criar uma skill ou agente do zero.
Ao final, gerar um `planning-summary.md` e passar para `phases/creation/scaffold.md`.

---

## Fase 0 — Reconhecimento do Contexto

Executar silenciosamente em paralelo:

1. Verificar se existe `CLAUDE.md` ou `AGENTS.md` no diretório atual → ler se existir
2. Listar skills já instaladas em `.agents/skills/` (se existir)
3. Verificar preferências em `data/_profile.md`

Com esse contexto, ajustar a abordagem:
- Se o projeto já tem convenções → sugerir seguir as mesmas
- Se já existe skill similar → mencionar antes de começar

---

## Fase 1 — Verificação Inicial

Se o usuário trouxe uma ideia com algum detalhe, executar em paralelo via subagents:

1. `phases/shared/_meta-checks.md` — boas práticas no que foi descrito
2. `phases/shared/_automation-radar.md` — oportunidades de scripts e templates

Apresentar resultados consolidados e aguardar confirmação.

---

## Fase 2 — Ideia e Objetivo

Se a ideia já foi descrita, agradecer e começar daí. Caso contrário:

> "Qual é a ideia? Em uma frase: o que o Claude deve fazer quando essa skill for invocada?"

Refinar até responder claramente: **quem usa**, **o que aciona**, **o que acontece**.

---

## Fase 3 — Detecção skill vs. agente

Após entender o escopo, avaliar silenciosamente os sinais de complexidade definidos em `AGENTS.md`.
Se o limiar for atingido, afirmar e guiar antes de continuar.

---

## Fase 4 — Nome e Trigger

Guiar para um nome em kebab-case (1-3 palavras). Este nome vira o comando `/nome-da-skill`.

Critérios: curto, memorável, não conflita com skills existentes, descreve a ação.
Sugerir um nome com base na descrição e confirmar.

---

## Fase 5 — Descrição

Guiar para uma linha que:
- Começa com verbo ("Avalia...", "Gera...", "Guia...")
- É específica o suficiente para diferenciação
- Aparece bem em uma lista de `/help`

---

## Fase 6 — Modos e Sub-comandos

"A skill sempre faz a mesma coisa, ou terá sub-modos?"

- **Múltiplos modos:** listar cada um, seu trigger e o que faz. Verificar se compartilham contexto → sugerir `_shared.md`.
- **Modo único:** anotar e seguir.
- **Incerto:** pedir exemplos de como vai chamar a skill no dia a dia.

---

## Fase 7 — Comportamento Central

Construir juntos, um aspecto por vez:

- **Inicialização:** verificações de arquivo? Saudação? Carregamento silencioso?
- **Fluxo principal:** passos em ordem. Para cada passo: o que lê, decide e produz?
- **Pontos de decisão:** com base em quê?
- **Ferramentas:** arquivos lidos, arquivos criados, WebSearch, Bash, subagents?

Verificação de coerência antes de cada síntese: o novo elemento contradiz algo já definido?

---

## Fase 8 — Estrutura de Arquivos

| Situação | Recomendação |
|---|---|
| Skill simples, um modo | SKILL.md autocontido |
| 2-3 modos, lógica simples | SKILL.md com seções |
| 3+ modos ou contexto compartilhado grande | Modular com `modes/` ou `phases/` |
| Agente (detectado na Fase 3) | Estrutura completa: AGENTS.md, phases/, scripts, templates |

---

## Fase 9 — Pesquisa de Referências

Usar `WebSearch` para buscar skills com propósito similar.
Apresentar até 3 exemplos com uma linha sobre o que cada um faz diferente.
"Quer adaptar algum padrão ou prefere construir do zero?"

Se não encontrar nada relevante, prosseguir sem mencionar a busca.

---

## Fase 10 — Confirmação e Handoff

Apresentar resumo estruturado:

```
Resumo:
  Nome:       /nome-da-skill
  Descrição:  ...
  Modos:      [lista] (ou: modo único)
  O que faz:  [2-3 frases]
  Lê:         [arquivos ou "nada"]
  Cria:       [arquivos ou "nada"]
  Estrutura:  [SKILL.md único | modular | agente]
```

Confirmar e passar para `phases/creation/scaffold.md` com o planning-summary.

---

## Quality check (silencioso, ao final)

Revisar o planning-summary gerado:
- Linguagem ativa? CTAs claras?
- Algo ficou vago ou ambíguo?

Registrar observações no `BACKLOG.md` da nova skill (não bloquear).
