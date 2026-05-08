# Modo: review — Auditoria por Scorecard

Avaliar um SKILL.md contra os critérios oficiais do Agent Skills spec e produzir um scorecard acionável.

---

## Fase 0 — Obter o SKILL.md

Carregar e executar `phases/shared/_file-loader.md` com:
- `{tipo}` = "SKILL.md"
- `{caminho_padrão}` = não aplicável (perguntar diretamente)

---

## Fase 1 — Avaliação

Executar em paralelo via subagents:

1. `phases/shared/_skill-analysis.md` — análise dimensional do SKILL.md
2. `phases/shared/_automation-radar.md` — detectar oportunidades de scripts e templates
3. `phases/shared/_git-check.md` — verificar repositório git e proteção do `.gitignore`

Aguardar os três. Erros do `_git-check.md` (especialmente `data/` sem gitignore) têm prioridade máxima — listar antes do scorecard.

Mapear os resultados para o scorecard abaixo — cada dimensão corresponde a um ou mais critérios numerados.

**Rubrica:** ✓ atende · ⚠ parcial/impreciso · ✗ ausente ou incorreto

### Bloco A — Frontmatter

| # | Critério | Status | Observação |
|---|----------|--------|------------|
| 1 | `name`: kebab-case, ≤64 chars, corresponde ao diretório | | |
| 2 | `description`: não vazia, ≤1024 chars, descreve o que faz **e quando usar** | | |
| 3 | Sem campos inválidos (`arguments`, `user-invocable`, etc.) | | |
| 4 | `allowed-tools` (se presente): ferramentas que a skill realmente usa | | |

### Bloco B — Estrutura

| # | Critério | Status | Observação |
|---|----------|--------|------------|
| 5 | SKILL.md ≤500 linhas; referências volumosas em `assets/` | | |
| 6 | Scripts reutilizáveis em `scripts/`; templates em `assets/` | | |

### Bloco C — Comportamento

| # | Critério | Status | Observação |
|---|----------|--------|------------|
| 7 | Comportamento de inicialização definido | | |
| 8 | Fluxo principal com passos claros e ordenados | | |
| 9 | Pontos de decisão explicitam a base da decisão | | |
| 10 | Formato de output especificado | | |
| 11 | Edge cases tratados | | |
| 12 | Usa `Write`/`Edit` para criar arquivos — não só gerar texto | | |
| 13 | Coerência interna (sem contradições) | | |
| 14 | Complexidade adequada; UX writing: voz ativa, CTAs claras | | |

### Bloco D — Modular (N/A se não usa `_profile.md`)

| # | Critério | Status | Observação |
|---|----------|--------|------------|
| 15 | Separação sistema/usuário: lógica em `_shared.md`, dados em `_profile.md` | | |

---

## Fase 2 — Scorecard Completo

Apresentar a avaliação completa:

```
=== Scorecard: {nome da skill} ===

📊 Resumo
  ✓ Atende:   {n} critérios (2 pts cada)
  ⚠ Parcial:  {n} critérios (1 pt cada)
  ✗ Problema: {n} critérios (0 pts)
  — N/A:      {n} critérios (excluídos do denominador)

  Pontuação: {2×✓ + 1×⚠} / {2 × critérios aplicáveis} pts
  Equivalente: {score}%
```

**Top 3 problemas para resolver primeiro** (por impacto no uso real):
1. [critério] — [justificativa + impacto concreto]
2. [critério] — [...]
3. [critério] — [...]

**Pontos fortes (não mexer):**
- [o que está bem]
- [...]

**Alerta:** Score <70% indica problemas significativos que podem causar comportamentos inesperados ou falhas de acionamento.

---

## Fase 3 — Oferecer Ação

Após apresentar o scorecard, usar `AskUserQuestion` para escolher o próximo passo:

```
Opções:
  A) Refinar agora — aplicar correções passo a passo com /agent-builder refine
  B) Ver checklist — gerar lista de melhorias para aplicar manualmente
  C) Rodar validador — executar validate_skill.sh para verificar o frontmatter
  D) Encerrar — scorecard completo, sem ação adicional
```

### Se escolher A — Refinar agora
Carregar e executar `phases/planning/refine.md` com o SKILL.md já em contexto. Não pedir o arquivo de novo.

### Se escolher B — Checklist de melhorias
Gerar checklist acionável baseado nos critérios reprovados:

```markdown
## Melhorias sugeridas para {nome}

### Alta prioridade
[ ] [critério X] — [o que corrigir e por quê]

### Média prioridade
[ ] [critério Y] — [o que corrigir e por quê]
```

### Se escolher C — Rodar validador
Carregar e executar `phases/shared/_validator.md` com o caminho da skill.

---

## Notas sobre uso em sequência

- **review → refine**: review identifica O QUE está errado (critérios objetivos); refine trabalha COMO melhorar (decisões iterativas com o usuário).
- **validate_skill.sh** cobre automaticamente apenas o Bloco A (frontmatter). Os blocos B-D exigem avaliação do Claude.
- Para skills com `_profile.md`, lembrar de verificar se `data/_profile.md` existe antes de avaliar o critério 15.
