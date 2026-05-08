# Modo: migrate — Migrar Gem Gemini para Skill Claude Code

Analisar uma gem existente e guiar sua transformação em uma skill do Claude Code,
aproveitando as capabilities que o Claude Code oferece e que o Gemini não tinha.

---

## Fase 0 — Obter a Gem + Verificar Ambiente

Executar em paralelo:

1. `modes/shared/_file-loader.md` com `{tipo}` = "gem" e `{caminho_padrão}` = `gem.md`
2. `modes/shared/_git-check.md` Escopo 1 — verificar repositório git (orientar se ausente, nunca bloquear)

---

## Fase 0.5 — Feature Map + Meta-Sugestões

Executar em paralelo via subagents após carregar a gem:

1. `modes/shared/_feature-map.md` Fase A — extrair todas as features da gem e criar `_feature-map.md` no diretório da skill alvo
2. `modes/shared/_meta-checks.md` — verificações de qualidade adaptadas à gem
3. `modes/shared/_automation-radar.md` — detectar oportunidades de scripts e templates

Aguardar os três. Confirmar ao usuário: "Feature map criado com {n} features identificadas." Apresentar os resultados de meta-checks e automation-radar consolidados.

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

Criar toda a estrutura no local escolhido pelo usuário. Executar em paralelo via subagents:

- Subagent A: criar `SKILL.md` + `modes/_shared.md` + `assets/_profile.template.md`
- Subagent B: criar cada arquivo de modo identificado (`modes/{modo}.md`)
- Subagent C: executar `modes/agents-md.md` para gerar `AGENTS.md` da nova skill

Aguardar os três concluírem. Após cada entrega, seguir `modes/shared/_feature-map.md` Fase B — marcar no `_feature-map.md` as features implementadas. Confirmar cada arquivo criado no chat.

Em seguida, executar em paralelo:
- `modes/shared/_validator.md` com o caminho da skill criada
- `modes/shared/_feature-map.md` Fase C — rodar `check_feature_map.sh` e exibir o resultado
- `modes/shared/_git-check.md` Escopo 2 — verificar e corrigir `.gitignore` da skill criada

Se o script retornar itens `⬜` pendentes: resolver antes de encerrar (implementar ou marcar `⏭` com justificativa).

---

## Fase 8 — Próximos Passos

Carregar `modes/shared/_next-steps.md` e apresentar as opções relevantes para migração:
- Testar a skill invocando `/nome-da-skill` sem argumentos
- Comparar comportamento com a gem original
- Refinar com `/skill-builder refine` após os primeiros testes
- Atualizar `data/_profile.md` com a nova skill
