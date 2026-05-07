# Modo: new — Criação Guiada de Skill

Guiar o usuário passo a passo na criação de uma nova skill do Claude Code.
Ao final, **criar os arquivos diretamente** no sistema — não apenas gerar texto.

---

## Fase 0 — Reconhecimento do Contexto

Antes de fazer qualquer pergunta, fazer silenciosamente:

1. Verificar se existe `CLAUDE.md` no diretório atual → ler-lo se existir
2. Listar skills já instaladas em `.claude/skills/` (se a pasta existir)
3. Verificar preferências em `data/_profile.md`

Com esse contexto em mãos, ajustar a abordagem:
- Se o projeto já tem convenções → sugerir seguir as mesmas
- Se já existe skill similar → mencionar antes de começar ("Notei que você já tem uma skill X que faz algo parecido — quer criar uma nova skill mesmo assim ou prefere refinar aquela?")

---

## Fase 1 — Verificação de Coerência (Meta-Sugestões Automáticas)

Antes de perguntar a ideia do usuário, verificar o SKILL.md alvo se existir.

Para cada verificação que falha, perguntar proativamente (uma por vez):

| Problema detectado | Meta-sugestão |
|-------------------|--------------|
| Sem regra de encerramento clara ("nunca termine sem pergunta ou próximo passo") | "Esta skill será conversacional. A boa prática é nunca terminar sem indicar claramente qual é o próximo passo. Quer que eu adicione isso ao fluxo?" |
| Tarefa complexa (>3 passos principais) sem CoT explícito | "Esta skill realiza tarefas cognitivamente complexas. Sugiro incluir chain-of-thought para explicar o 'porquê' da ação antes de fazer. Isso ajuda o usuário a entender o raciocínio." |
| Comportamento repetitivo não documentado (em fluxos similares) | "Este padrão de comportamento já foi definido anteriormente. Sugiro adicionar 1-2 exemplos concretos (few-shot) para garantir consistência." |
| Conhecimento de domínio hardcoded nas instruções | "Notei que a skill precisa de conhecimento específico. Sugiro separar isso em um arquivo separado (`knowledge.md` ou similar) que é lido em runtime, para facilitar atualizações." |
| Skill tem 3+ modos distintos com sobreposição significativa | "Seu SKILL.md já tem múltiplos modos. Sugiro considerar estrutura modular (funda `modes/`) para melhor organização e manutenção de cada fluxo." |
| Arquivos necessários não são verificados no início | "Esta skill precisa de certos arquivos para funcionar. Sugiro adicionar verificação explícita no início, com guias claros para o caso de erro." |
| Separação sistema/usuário não respeitada (em skills modulares) | "Notei que a skill mistura dados do usuário (_profile.md) com lógica do sistema (_shared.md). Sugiro separar: regras universais em `_shared.md` + personalizações em `_profile.md`." |

Após apresentar todas as falhas detectadas, perguntar resumida:

> "Identifiquei {n} oportunidades de melhoria em boas práticas. Quer que eu as aplique antes de começarmos o fluxo de criação? Responda 'yes' para aplicar tudo ou escolha quais deseja."

Só prosseguir com as melhorias确认后 do usuário.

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

Usar o script de scaffold para criar a estrutura inicial. Isso evita erros manuais e garante templates corretos:

```bash
# Skill simples (modo único):
bash scripts/scaffold_skill.sh {nome} "{descrição}"

# Skill modular (múltiplos modos):
bash scripts/scaffold_skill.sh {nome} "{descrição}" --modular
```

Confirmar no chat: "Estrutura inicial criada via scaffold em `.claude/skills/{nome}/`"

Em seguida, personalizar cada arquivo gerado com o conteúdo definido nas fases anteriores. Para cada arquivo editado:
1. Editar com `Edit` ou `Write`
2. Confirmar no chat qual arquivo foi atualizado

Se modular, criar também os arquivos `modes/{modo}.md` para cada modo definido na Fase 4.

---

## Fase 11 — Validação Obrigatória

Após criar e personalizar todos os arquivos, executar o validador:

```bash
bash scripts/validate_skill.sh .claude/skills/{nome}
```

**Se a validação passar** (`Valid skill:` exibido):
> Informar: "Skill validada com sucesso. Pronta para uso."
> Prosseguir para Fase 12.

**Se a validação falhar** (erros listados em stderr):
1. Mostrar ao usuário os erros encontrados
2. Corrigir cada problema identificado nos arquivos correspondentes
3. Executar a validação novamente
4. Repetir até `Valid skill:` ser exibido

Nunca encerrar esta fase com erros de validação pendentes.

---

## Fase 12 — Próximos Passos

Oferecer:

**Testar a skill:**
> "Invoque `/nome-da-skill` no projeto e observe o comportamento. Pequenas mudanças de redação nas instruções têm grande impacto — itere rápido."

**Próximos passos opcionais:**
- Criar `README.md` para distribuição da skill
- Atualizar `data/_profile.md`: adicionar a nova skill na seção "Skills criadas"
- Usar `/skill-builder refine` após os primeiros testes reais
- Usar `/skill-builder review` para scorecard completo de qualidade
