# Shared: _skill-analysis

Análise dimensional de um SKILL.md existente. Usado por: `refine`, `review`.

O SKILL.md já deve estar carregado em contexto. A análise é feita silenciosamente — o resultado é apresentado conforme o formato solicitado pelo modo que invocar este shared.

---

## Dimensões de análise

| Dimensão | O que verificar |
|----------|----------------|
| **Frontmatter** | `name` em kebab-case ≤64 chars; `description` não vazia ≤1024 chars descrevendo o que faz E quando usar; sem campos inválidos (`arguments`, `user-invocable`, etc.) |
| **Router / modos** | Todos os modos têm triggers definidos? Há ambiguidade entre eles? |
| **Inicialização** | A skill sabe o que fazer nos primeiros segundos sem input do usuário? |
| **Fluxo principal** | Passos claros, ordenados e completos? Dependências entre passos respeitadas? |
| **Pontos de decisão** | O Claude sabe o que decidir e com base em quê? |
| **Output** | Formato especificado? Usa `Write`/`Edit` quando deveria criar arquivos? |
| **Edge cases** | Arquivo ausente, input inválido, estado inesperado — tratados? |
| **Coerência interna** | Contradições entre seções ou arquivos referenciados? |
| **Complexidade** | Adequada ao propósito? Instruções desnecessárias ou redundantes? |
| **UX writing** | Linguagem ativa? CTAs claras? Progressive disclosure? |
| **Modularidade** | Lógica duplicada que deveria estar em `shared/`? Passos que poderiam ser subagents? |

---

## Output desta análise

Retornar um mapa interno com:
- Lista de problemas encontrados, cada um com: dimensão afetada, severidade (alta/média/baixa), descrição
- Lista de pontos positivos (não tocar)

O modo que invocar este shared decide como apresentar o resultado (scorecard numérico no `review`, lista priorizada no `refine`).
