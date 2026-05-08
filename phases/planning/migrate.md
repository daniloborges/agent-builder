# Planejamento: migrate — Planejar Migração para Skill/Agente

Analisar uma gem Gemini (ou outro artefato) e planejar sua transformação em uma skill ou agente do Claude Code.
Ao final, gerar um `planning-summary.md` e passar para `phases/creation/scaffold.md`.

---

## Fase 0 — Obter a Gem + Verificar Ambiente

Executar em paralelo:

1. `phases/shared/_file-loader.md` com `{tipo}` = "gem" e `{caminho_padrão}` = `gem.md`
2. `phases/shared/_git-check.md` Escopo 1 — verificar repositório git

---

## Fase 0.5 — Feature Map + Meta-Sugestões

Executar em paralelo via subagents após carregar a gem:

1. `phases/shared/_feature-map.md` Fase A — extrair features e criar `_feature-map.md` no diretório alvo
2. `phases/shared/_meta-checks.md` — verificações de qualidade adaptadas à gem
3. `phases/shared/_automation-radar.md` — oportunidades de scripts e templates

Apresentar resultados consolidados. Confirmar: "Feature map criado com {n} features identificadas."

---

## Fase 1 — Análise da Gem

```
Análise: {Nome da Gem}

PTCF original:
  I. Persona:    [resumo]
  II. Tarefa:    [objetivos e funções]
  III. Contexto: [público, dados, restrições]
  IV. Formato:   [como apresenta outputs]
  V. Avançado:   [CoT, exemplos, tratamento de erros]

Modos detectados: [fluxos distintos]
Arquivos de conhecimento: [sim/não — quais]
Capacidades usadas: [pesquisa web, CoT, logs, etc.]
```

---

## Fase 2 — Mapa de Equivalências

| Elemento da gem | Equivalente na skill | Observação |
|---|---|---|
| Nome da gem | `name:` no frontmatter | |
| Papel/persona | Seção Persona no SKILL.md | |
| Objetivo primário | `description:` + comportamento central | |
| Sub-fluxos / funções | Modos separados (`phases/{modo}.md`) | |
| Base de conhecimento | Arquivos lidos em runtime | |
| Logs estruturados | Arquivos criados diretamente | |
| Output em bloco `text` | `Write` cria o arquivo real | |
| Perfil do usuário | `data/_profile.md` | |
| Modo Rápido via perfil | Verificação de `_profile.md` no início | |

---

## Fase 3 — Detecção skill vs. agente

Avaliar os sinais de complexidade (ver `AGENTS.md`). Gems com persona forte, múltiplos fluxos e ciclo de vida são candidatas a agente.

---

## Fase 4 — Evoluções Possíveis

Analisar o que a gem fazia limitada pelo Gemini e propor o que o Claude Code permite:

| Limitação Gemini | Evolução Claude Code |
|---|---|
| Gerava texto para copiar | `Write` cria o arquivo real |
| Permissão explícita para buscar | `WebSearch` integrado |
| Contexto via input manual | Lê CLAUDE.md, skills, estrutura do projeto |
| Perguntava preferências toda vez | `_profile.md` persiste entre sessões |
| Tudo em um único thread | Subagents em paralelo |

Apresentar evoluções aplicáveis a esta gem. Para cada uma: "Quer incluir?"

---

## Fase 5 — Decisão de Estrutura

Com base nos modos detectados e evoluções escolhidas:

- 1-2 fluxos simples → SKILL.md único
- 3+ fluxos ou módulos distintos → modular com `phases/` ou `modes/`
- Sinais de agente → estrutura completa de agente

Apresentar estrutura proposta e confirmar.

---

## Fase 6 — Tradução Seção por Seção

Para cada seção da gem, planejar a adaptação:

- **Persona** → seção de persona no SKILL.md (remover refs ao Gemini)
- **Tarefa** → modos e fases
- **Contexto** → `_shared.md` + leitura de arquivos do projeto
- **Formato** → instruções de output com `Write`
- **Avançado** → distribuir CoT e exemplos pelos modos relevantes

---

## Fase 7 — Verificação de Coerência

1. Todos os modos detectados estão cobertos?
2. O router faz sentido para todos os casos de uso?
3. Há comportamentos da gem sem equivalente — e isso é intencional?
4. Evoluções escolhidas não contradizem o objetivo original?

Apresentar conflitos antes de passar para Criação.

---

## Fase 8 — Confirmação e Handoff

Gerar `planning-summary.md` com tudo decidido e passar para `phases/creation/scaffold.md`.

---

## Quality check (silencioso, ao final)

Registrar no BACKLOG.md da skill: features identificadas mas fora do escopo imediato.
