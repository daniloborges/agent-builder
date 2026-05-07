# Modo: review — Auditoria por Scorecard

Avaliar um SKILL.md contra os critérios oficiais do Agent Skills spec e produzir um scorecard acionável.

---

## Fase 0 — Obter o SKILL.md

Perguntar:

> "Cole o SKILL.md para auditar — ou informe o caminho do arquivo."

Se o usuário fornecer um caminho, ler com `Read`.

---

## Fase 1 — Avaliação

Avaliar cada critério abaixo. Para cada um: ✓ (atende), ⚠ (parcial), ✗ (ausente/problema).

**Rubrica ⚠:** use quando o campo existe mas está incompleto, impreciso ou superficial — não simplesmente ausente (✗) nem plenamente correto (✓). Exemplos: `description` com ≤1024 chars mas sem indicar quando usar → ⚠; `name` em kebab-case mas que não corresponde ao diretório → ✗.

### Bloco A — Frontmatter (Agent Skills spec)

| # | Critério | Status | Observação |
|---|----------|--------|------------|
| 1 | `name`: kebab-case (só a-z, 0-9, hífens), ≤64 chars, sem hífen inicial/final/consecutivo, **corresponde ao nome do diretório** | | |
| 2 | `description`: não vazia, ≤1024 chars, descreve o que a skill faz **e quando usá-la** (keywords de acionamento, intenção do usuário) | | |
| 3 | Sem campos inválidos: apenas `name`, `description`, `license`, `compatibility`, `metadata`, `allowed-tools` são permitidos | | |
| 4 | `allowed-tools` (se presente): lista ferramentas que a skill realmente usa, em formato espaçado (ex: `Read Bash Write`) | | |

### Bloco B — Estrutura

| # | Critério | Status | Observação |
|---|----------|--------|------------|
| 5 | SKILL.md ≤500 linhas; referências volumosas externalizadas em `references/` ou `assets/` (progressive disclosure) | | |
| 6 | Scripts reutilizáveis em `scripts/` (não hardcoded no corpo do SKILL.md) — se aplicável | | |

### Bloco C — Comportamento

| # | Critério | Status | Observação |
|---|----------|--------|------------|
| 7 | Comportamento de inicialização definido (a skill sabe o que fazer nos primeiros segundos) | | |
| 8 | Fluxo principal com passos claros e ordenados | | |
| 9 | Pontos de decisão explicitam a base da decisão | | |
| 10 | Formato de output especificado (template inline quando possível) | | |
| 11 | Edge cases tratados (arquivo ausente, input inválido, estado inesperado) | | |
| 12 | Usa `Write`/`Edit` para criar/editar arquivos — não só gerar texto | | |
| 13 | Coerência interna (sem contradições entre seções ou arquivos da skill) | | |
| 14 | Complexidade adequada ao propósito; gotchas documentados onde necessário | | |

### Bloco D — Modular (apenas se usa `_profile.md`)

| # | Critério | Status | Observação |
|---|----------|--------|------------|
| 15 | Separação sistema/usuário: lógica em `_shared.md`, dados pessoais em `_profile.md`, nunca misturados | | |

*Critério 15 marcado como N/A quando a skill não usa padrão modular.*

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
  A) Refinar agora — aplicar correções passo a passo com /skill-builder refine
  B) Ver checklist — gerar lista de melhorias para aplicar manualmente
  C) Rodar validador — executar validate_skill.sh para verificar o frontmatter
  D) Encerrar — scorecard completo, sem ação adicional
```

### Se escolher A — Refinar agora
Carregar e executar `modes/refine.md` com o SKILL.md já em contexto. Não pedir o arquivo de novo.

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
Executar e mostrar output:

```bash
bash .claude/skills/skill-builder/scripts/validate_skill.sh <caminho-da-skill>
```

Se `skills-ref` estiver instalado, usar:
```bash
skills-ref validate <caminho-da-skill>
```

Interpretar o resultado: erros do validador cobrem o Bloco A (frontmatter). Se passar no validador mas tiver ⚠/✗ nos blocos B-D, os problemas são de conteúdo — não detectados por ferramentas automáticas.

---

## Notas sobre uso em sequência

- **review → refine**: review identifica O QUE está errado (critérios objetivos); refine trabalha COMO melhorar (decisões iterativas com o usuário).
- **validate_skill.sh** cobre automaticamente apenas o Bloco A (frontmatter). Os blocos B-D exigem avaliação do Claude.
- Para skills com `_profile.md`, lembrar de verificar se `data/_profile.md` existe antes de avaliar o critério 15.
