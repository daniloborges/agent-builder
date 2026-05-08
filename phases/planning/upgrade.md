# Planejamento: upgrade — Atualizar Skill ou Agente

Analisar uma skill ou agente gerado pelo agent-builder e aplicar os padrões da versão atual.
Gatilho: evolução do agent-builder (novos módulos, novas boas práticas, novos checks).

Parente do `refine` — diferença: o gatilho é a versão do agent-builder, não o input do usuário.

---

## Fase 0 — Obter a skill ou agente

Carregar e executar `phases/shared/_file-loader.md` com:
- `{tipo}` = "skill ou agente"
- `{caminho_padrão}` = perguntar diretamente

---

## Fase 1 — Detectar versão base

Verificar se o `SKILL.md` tem `metadata.ab-version`:

```yaml
metadata:
  ab-version: "2.0"
```

| Situação | Interpretação |
|---|---|
| Campo presente | Comparar contra versão atual do agent-builder |
| Campo ausente | Skill criada antes do versionamento — tratar como v0 |

Informar ao usuário: "Esta skill foi criada com ab-version `{X}` (ou antes do versionamento). Versão atual: `{Y}`."

---

## Fase 2 — Comparar contra padrões atuais

Verificar silenciosamente cada item do checklist de padrões esperados:

| Padrão | Como verificar | Peso |
|---|---|---|
| `BACKLOG.md` presente na skill | Arquivo existe? | médio |
| Separação sistema/usuário | `_shared.md` (lógica) + `_profile.md` (dados) separados? | alto |
| Scripts em `scripts/` | Lógica bash não está inline no SKILL.md? | alto |
| Linguagem ativa | Sem "deve ser feito", "X é necessário"? | médio |
| `AGENTS.md` presente | Obrigatório se for agente | alto |
| `metadata.ab-version` registrado | Campo presente no frontmatter? | baixo |
| Módulos shared referenciados | Usa `phases/shared/` ou equivalente? | médio |
| Modos compactos e independentes | Cada modo faz uma coisa? Sem lógica cruzada? | médio |

Executar em paralelo via subagents:
1. `phases/shared/_skill-analysis.md` — análise dimensional
2. `phases/shared/_meta-checks.md` — verificações de qualidade

---

## Fase 3 — Apresentar gaps identificados

Combinar resultados e apresentar priorizados por impacto:

```
Upgrade: {nome da skill}
Base detectada: ab-version {X} → atual: {Y}

Gaps encontrados:

  Alta prioridade:
    1. [gap] — [por que importa]

  Média prioridade:
    2. [gap] — [por que importa]

  Baixa prioridade / cosmético:
    3. [gap] — [por que importa]

  Já atualizado:
    ✓ [padrão já aplicado]
```

Se não houver gaps: "Esta skill já segue os padrões da versão atual. Nenhuma atualização necessária."

---

## Fase 4 — Trabalhar um gap por vez

Para cada gap, apresentar no formato:

**O padrão atual:**
[o que o agent-builder espera agora]

**O que está diferente:**
[o que a skill faz ou não tem]

```diff
- [antes]
+ [depois]
```

**Impacto:** [o que melhora]

Perguntar: "Aplicar esta atualização e seguir para a próxima?"

Verificar coerência: a mudança cria conflito em outro lugar? Apresentar junto se sim.

---

## Fase 5 — Registrar ab-version

Ao final de todos os gaps aplicados, atualizar (ou adicionar) o campo no `SKILL.md`:

```yaml
metadata:
  ab-version: "{versão atual}"
```

Explicar: "Isso permite que upgrades futuros saibam o ponto de partida desta skill."

---

## Fase 6 — Handoff para Testes

Passar para `phases/testing/validate.md` com o caminho da skill atualizada.

---

## Quality check (silencioso, ao final)

Registrar no `BACKLOG.md` da skill itens identificados mas fora do escopo deste upgrade.
