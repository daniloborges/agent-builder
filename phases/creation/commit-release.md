# Criação: commit e release

Dois sub-modos para registrar e publicar mudanças. Detectar pela intenção:
- "commitar", "salvar", "registrar mudanças" → **commit**
- "publicar", "versão", "release", "tag" → **release**

---

## Sub-modo: commit

Revisar o que mudou, verificar documentação e registrar no git.

### Fase 1 — Ler o que mudou

Executar silenciosamente:

```bash
git diff --stat HEAD 2>/dev/null || git status --short
git diff HEAD 2>/dev/null || git diff
```

Sintetizar internamente: quais arquivos mudaram, natureza das mudanças (fix/feat/refactor/docs), impacto visível ao usuário.

### Fase 2 — Verificar documentação

| O que mudou | Verificar |
|---|---|
| Novo modo adicionado | `README.md` lista o modo? Menu do AGENTS.md atualizado? |
| Critério do review alterado | Número de critérios em `README.md`? |
| Novo script criado | Seção Scripts em `README.md` atualizada? |
| Frontmatter do SKILL.md alterado | Tabela de campos em `AGENTS.md` correta? |

Se houver desatualização: informar e perguntar se atualiza antes de comitar.

### Fase 3 — Propor mensagem (Conventional Commits)

```
<tipo>(<escopo>): <descrição curta>

[corpo opcional]
```

Tipos: `fix` · `feat` · `docs` · `refactor` · `chore`

Apresentar proposta e aguardar confirmação.

### Fase 4 — Executar

```bash
bash scripts/commit.sh "<mensagem aprovada>"
```

---

## Sub-modo: release

Revisar histórico, propor versão, gerar notas e publicar.

### Fase 1 — Histórico desde a última versão

```bash
git log --oneline $(git tag --list "*/v*" --sort=-version:refname | head -1)..HEAD 2>/dev/null \
  || git log --oneline -20
```

Sintetizar: novos modos, correções, melhorias, scripts adicionados.

### Fase 2 — Verificar documentação

| Arquivo | O que checar |
|---|---|
| `README.md` | Modos atuais, scripts, número de critérios |
| `CHANGELOG.md` | Última versão bate com tag git mais recente? |
| `AGENTS.md` | Tabela de sub-comandos completa? |

Propor correções e aplicar **antes** de publicar.

### Fase 3 — Propor tipo de versão

| O que predominou | Tipo |
|---|---|
| Só correções e doc | `patch` |
| Nova funcionalidade, modo melhorado | `minor` |
| Novo modo, mudança breaking | `major` |

Apresentar proposta e aguardar confirmação.

### Fase 4 — Notas de release

```
## v{versão} — {data}

### Novidades
- [funcionalidade]

### Melhorias
- [melhoria]

### Correções
- [correção]
```

Apresentar e aguardar aprovação antes de gravar.

### Fase 5 — Executar

```bash
bash scripts/release.sh [major|minor|patch]
```
