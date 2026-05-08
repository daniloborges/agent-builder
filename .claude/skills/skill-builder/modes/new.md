# Modo: new — Criação Guiada de Skill

Guiar o usuário passo a passo na criação de uma nova skill do Claude Code.
Ao final, **criar os arquivos diretamente** no sistema — não apenas gerar texto.

---

## Fase 0 — Reconhecimento do Contexto

Antes de fazer qualquer pergunta, executar silenciosamente em paralelo:

1. `modes/shared/_git-check.md` Escopo 1 — verificar repositório git (orientar se ausente, nunca bloquear)
2. Verificar se existe `CLAUDE.md` no diretório atual → ler se existir
3. Listar skills já instaladas em `.claude/skills/` (se a pasta existir)
4. Verificar preferências em `data/_profile.md`

Com esse contexto em mãos, ajustar a abordagem:
- Se o projeto já tem convenções → sugerir seguir as mesmas
- Se já existe skill similar → mencionar antes de começar ("Notei que você já tem uma skill X que faz algo parecido — quer criar uma nova skill mesmo assim ou prefere refinar aquela?")

---

## Fase 1 — Verificação Inicial

Se o usuário já trouxe uma ideia com algum detalhe (rascunho, descrição, referência), carregar e executar em paralelo via subagents:

1. `modes/shared/_meta-checks.md` — verificar boas práticas no que foi descrito
2. `modes/shared/_automation-radar.md` — detectar oportunidades de scripts e templates

Apresentar os resultados consolidados e aguardar confirmação antes de prosseguir para as fases de design.

---

## Fase 2 — Ideia e Objetivo

Se `$modo` contém uma ideia (não é apenas "new"), agradecer e começar daí. Caso contrário, perguntar:

> "Qual é a ideia? Em uma frase: o que o Claude deve fazer quando essa skill for invocada?"

Ajudar a refinar a frase até que ela responda claramente: **quem usa**, **o que aciona**, **o que acontece**.

---

## Fase 2 — Nome e Trigger

Guiar para um nome em kebab-case (1-3 palavras). Explicar: este nome vira o comando `/nome-da-skill` que o usuário digita.

Critérios de um bom nome:
- Curto e memorável
- Não conflita com skills existentes (verificar `.claude/skills/`)
- Descreve a ação, não o domínio ("commit-msg" melhor que "git-helper")

Sugerir um nome com base na descrição e confirmar com o usuário.

---

## Fase 3 — Descrição

Guiar para uma linha que:
- Começa com verbo ("Avalia...", "Gera...", "Guia...")
- É específica o suficiente para diferenciação
- Aparece bem em uma lista de /help

Testar em voz alta: "Se você visse isso numa lista, saberia imediatamente o que faz?"

---

## Fase 4 — Argumentos e Modos

Perguntar: "A skill sempre faz a mesma coisa, ou terá sub-modos?"

**Se múltiplos modos:** listar cada modo, seu trigger e o que faz.
Verificar se algum modo compartilha contexto → sugerir `_shared.md`.

**Se modo único:** anotar e seguir.

**Se incerto:** perguntar alguns exemplos de como o usuário vai chamar a skill no dia a dia — isso clarifica naturalmente.

Verificar coerência: os modos têm escopos bem separados? Há sobreposição desnecessária?

---

## Fase 5 — Comportamento Central

Construir juntos, um aspecto por vez:

### 5a. Inicialização
O que acontece primeiro?
- Verificações de arquivo? (config, CV, perfil)
- Saudação ou menu?
- Carregamento silencioso de contexto?

### 5b. Fluxo principal
Quais são os passos, em ordem? Para cada passo: o que o Claude lê, decide e produz?

### 5c. Pontos de decisão
Onde o Claude precisa tomar decisões? Com base em quê? (input do usuário, conteúdo de arquivo, resultado de busca)

### 5d. Ferramentas e arquivos
- Quais arquivos a skill lê? Onde ficam?
- Quais arquivos a skill cria ou edita?
- Precisa de WebSearch? Bash? Subagents?

### 5e. Delegação para subagent
Se alguma parte é longa, paralela ou exploratória, sugerir uso de `Agent`.
Exemplo: "Quer que essa parte rode em background enquanto continuamos?"

**Verificação de coerência antes de cada síntese:** o novo elemento contradiz algo já definido?

---

## Fase 6 — Formato de Output

Perguntar sobre o output esperado:
- Terminal (texto, tabela markdown, bloco de código)?
- Arquivos criados — onde e em que formato?
- Templates a seguir?

Se a skill gera arquivos, definir o formato exato agora — isso vai direto nas instruções.

---

## Fase 7 — Complexidade e Estrutura de Arquivos

Avaliar com o usuário:

| Situação | Recomendação |
|----------|--------------|
| Skill simples, um modo | Um SKILL.md autocontido |
| 2-3 modos, lógica simples | SKILL.md com seções |
| 3+ modos ou contexto compartilhado grande | Estrutura modular com `modes/` |

Se modular: listar os arquivos que serão criados e o que vai em cada um.

---

## Fase 8 — Pesquisa de Referências

Usar `WebSearch` para buscar skills com propósito similar (GitHub, agentskills.io, repositórios públicos de Claude skills).
Apresentar até 3 exemplos relevantes encontrados com uma linha sobre o que cada um faz diferente.
Perguntar: "Quer adaptar algum padrão desses ou prefere construir do zero?"

Se não encontrar nada relevante, prosseguir sem mencionar a busca.

---

## Fase 9 — Confirmação Final

Antes de criar os arquivos, apresentar resumo estruturado:

```
Resumo da skill:
  Nome:        /nome-da-skill
  Descrição:   ...
  Modos:       new | refine | ... (ou: modo único)
  O que faz:   [2-3 frases]
  Lê:          [arquivos ou "nada"]
  Cria/edita:  [arquivos ou "nada"]
  Estrutura:   [SKILL.md único | modular com modes/]
```

Perguntar: "Isso está certo? Onde quer que eu instale — no projeto atual, em `~/.claude/skills/` (global), ou numa pasta nova?"

---

## Fase 10 — Criação dos Arquivos

Executar em paralelo via subagents:

- Subagent A: rodar scaffold e personalizar `SKILL.md` + `modes/_shared.md` + `assets/`
  ```bash
  bash scripts/scaffold_skill.sh {nome} "{descrição}"          # simples
  bash scripts/scaffold_skill.sh {nome} "{descrição}" --modular  # com modes/
  ```
- Subagent B: criar cada arquivo `modes/{modo}.md` com o conteúdo definido nas fases anteriores
- Subagent C: executar `modes/agents-md.md` para gerar `AGENTS.md` da nova skill

Confirmar no chat cada arquivo criado ao concluir.

---

## Fase 11 — Validação Obrigatória

Executar em paralelo:
- `modes/shared/_validator.md` com `{skill_path}` = `.claude/skills/{nome}`
- `modes/shared/_git-check.md` Escopo 2 — verificar e corrigir `.gitignore` da skill criada

---

## Fase 12 — Próximos Passos

Carregar `modes/shared/_next-steps.md` e apresentar as opções relevantes para criação nova.
