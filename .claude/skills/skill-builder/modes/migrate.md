# Modo: migrate — Migrar Gem Gemini para Skill Claude Code

Analisar uma gem existente e guiar sua transformação em uma skill do Claude Code,
aproveitando as capabilities que o Claude Code oferece e que o Gemini não tinha.

---

## Fase 0 — Obter a Gem

Verificar silenciosamente se existe `gem.md` no diretório atual. Se existir, ler e confirmar:

> "Encontrei um arquivo `gem.md` aqui. É essa a gem que quer migrar?"

Se não existir, pedir:

> "Cole o conteúdo da sua gem abaixo (ou informe o caminho do arquivo)."

---

## Fase 0.5 — Meta-Sugestões Proativas na Migração

Ao analisar a gem, identificar oportunidades de melhoria para Claude Code em relação ao Gemini e perguntar proativamente:

### Análise da Gem e Detecção Automática

Após Fase 1 (Análise da Gem), apresentar:

**Potenciais problemas na gem original:**

| Problema detectado em {Nome da Gem} | Impacto que causa na skill resultante | Solução sugerida |
|-------------------------------------|---------------------------------------|------------------|
| Sem regra de encerramento no fluxo principal | Skill pode terminar conversação subitamente sem avisar o usuário | Adicionar: "Seja explicito sobre quando terminar e ofereça alternativas claras. Nunca termine sem indicar um próximo passo" |
| Tarefa muito complexa (múltiplas etapas longas) sem CoT explícito | O Claude pode executar passos de forma imprevisível, frustrando o usuário | Incluir chain-of-thought no início: "Antes de proceder passo X, explique o raciocínio e pergunte se continuar" |
| Exemplos específicos ausentes (few-shot) em pattern repetitivo | Comportamento inconsistente quando o mesmo scenario aparece novamente | Adicionar 2-3 exemplos concretos do formato de output esperado |
| Conhecimento de domínio hardcoded nas instruções | Dificuldade de atualizar quando o conhecimento muda | Mover para arquivo separado lido em runtime (ex: `context.md`) |
| Mais de 3 sub-fluxos/modos distintos sem separação | Acúmulo de instruções no router, difícil manutenção | Sugerir estrutura modular com pasta `modes/` e `_shared.md` para lógica comum |

Após apresentar a tabela, perguntar:

> "Identifiquei {n} melhorias potencialmente importantes para migrar ao Claude Code. Aplicando as que você confirmar, vou criar a skill com essas aprimorações."

---

## Fase 1 — Análise da Gem

Analisar a gem e produzir um mapa estruturado:

```
Análise da gem: {Nome da Gem}

PTCF original:
  I. Persona:    [resumo do papel e comportamentos]
  II. Tarefa:    [objetivos e funções identificadas]
  III. Contexto: [público, dados, restrições]
  IV. Formato:   [como a gem apresenta seus outputs]
  V. Avançado:   [CoT, exemplos, tratamento de erros]

Modos detectados: [listar fluxos distintos identificados]
Arquivos de conhecimento referenciados: [sim/não — quais]
Capacidades usadas: [pesquisa web, CoT explícito, logs estruturados, etc.]
```

---

## Fase 2 — Mapa de Equivalências

Apresentar como cada seção da gem mapeia para a skill:

| Elemento da gem | Equivalente na skill | Observação |
|----------------|---------------------|------------|
| Nome da gem | `name:` no frontmatter | |
| Papel/persona | Seção Persona no SKILL.md | |
| Objetivo primário | `description:` + comportamento central | |
| Sub-fluxos / funções | Modos separados (`modes/{modo}.md`) | |
| Base de conhecimento | Arquivos lidos em runtime | |
| Logs estruturados | Arquivos criados diretamente | |
| Output em bloco `text` | `Write` cria o arquivo real | |
| Perfil do usuário | `_profile.md` | |
| Modo Rápido via perfil | Verificação de `_profile.md` no início | |
| Formato Antes/Depois | Modo `refine` com diff | |

---

## Fase 3 — Identificar Evoluções Possíveis

Analisar o que a gem fazia limitada pelo Gemini e propor o que o Claude Code permite:

### Evoluções automáticas a considerar:

**Output → Criação direta de arquivos**
- Gem: gerava texto para o usuário copiar
- Skill: usa `Write` para criar o arquivo real no projeto

**Busca → WebSearch integrado**
- Gem: precisava de permissão explícita para buscar
- Skill: pode buscar skills similares, documentação, exemplos antes de criar

**Conhecimento estático → Leitura de contexto real**
- Gem: recebia contexto via input do usuário
- Skill: lê `CLAUDE.md`, skills existentes, estrutura do projeto automaticamente

**Perfil manual → `_profile.md` persistente**
- Gem: perguntava preferências toda vez
- Skill: lembra preferências entre sessões via arquivo

**Fluxos sequenciais → Subagents**
- Gem: tudo em um único thread
- Skill: partes independentes podem rodar em paralelo via `Agent`

Apresentar a lista de evoluções aplicáveis a esta gem específica. Perguntar para cada uma: "Quer incluir isso na versão Claude Code?"

---

## Fase 4 — Decisões de Estrutura

Baseado nos modos detectados e evoluções escolhidas, recomendar estrutura:

**Se a gem tinha 1-2 fluxos simples:** SKILL.md único
**Se a gem tinha 3+ fluxos ou módulos distintos:** estrutura modular com `modes/`

Apresentar a estrutura proposta de arquivos e confirmar com o usuário.

---

## Fase 5 — Tradução Seção por Seção

Para cada seção da gem, trabalhar a adaptação:

### Persona → Seção de persona no SKILL.md
Adaptar o papel, tom e comportamentos. Remover referências ao Gemini. Atualizar:
- "Gem" → "Skill"
- "Gems Conhecidas" → verificação de `_profile.md`
- Instruções de exportação de logs → criação direta de arquivos

### Tarefa → Comportamento central + modos
Cada função/ação da gem vira um modo ou uma fase dentro de um modo.
Verificar coerência: as fases têm dependências corretas?

### Contexto → `_shared.md` + leitura de arquivos do projeto
Dados estáticos do contexto viram arquivos lidos em runtime.
Restrições viram verificações explícitas no início da skill.

### Formato → Instruções de output
Blocos `text` de saída → instrução para usar `Write`.
Formato `diff` → manter, funciona igual.

### Seção Avançada → Distribuir pelos modos
CoT explícito → incluir nas instruções de cada modo onde é relevante.
Exemplos few-shot → manter nos modos onde são mais relevantes.

---

## Fase 6 — Verificação de Coerência

Antes de gerar a skill:
1. Todos os modos detectados estão cobertos?
2. O router faz sentido para todos os casos de uso?
3. Há comportamentos da gem que não têm equivalente — e isso é intencional?
4. As evoluções escolhidas não contradizem o objetivo original?

Apresentar qualquer conflito encontrado antes de prosseguir.

---

## Fase 7 — Criação dos Arquivos

Criar toda a estrutura no local escolhido pelo usuário:

1. Criar `SKILL.md` com frontmatter correto e router
2. Criar `modes/_shared.md` com referências e boas práticas
3. Criar `assets/_profile.template.md` baseado nas preferências que a gem gerenciava
4. Criar arquivo de cada modo identificado
5. Ler cada arquivo criado de volta para verificar integridade

Confirmar cada arquivo criado no chat.

---

## Fase 8 — Próximos Passos

Após a migração:

> "A skill está criada. Algumas sugestões para os primeiros testes:
> 
> 1. Invoque `/nome-da-skill` sem argumentos — o discovery mode deve aparecer
> 2. Teste cada modo com um caso real simples
> 3. Compare o comportamento com o que a gem original produzia
> 4. Use `/skill-builder refine` depois dos primeiros testes para ajustar
>
> Quer que eu adicione essa skill ao seu `_profile.md`?"
