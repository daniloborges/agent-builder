# Modo: release — Publicar Versão

Revisar o que mudou desde a última versão, propor notas de release, verificar documentação e publicar.

> **Nota:** O formato `.skill` (zip em `dist/`) é uma convenção própria para distribuição local.
> O padrão oficial do ecossistema agentskills é o diretório com `SKILL.md` — distribuição real é via git/GitHub.

---

## Fase 1 — Ler histórico desde a última versão

Executar silenciosamente:

```bash
# Commits desde a última tag de release desta skill
git log --oneline $(git tag --list "skill-builder/v*" --sort=-version:refname | head -1)..HEAD 2>/dev/null \
  || git log --oneline -20
```

Sintetizar internamente o que mudou: novos modos, correções, melhorias de comportamento, scripts adicionados.

---

## Fase 2 — Verificar documentação

Revisar se algum arquivo está desatualizado em relação às mudanças detectadas:

| Arquivo | O que checar |
|---------|-------------|
| `README.md` | Lista todos os modos atuais? Scripts corretos? Número de critérios do review? |
| `CHANGELOG.md` | Última versão bate com a tag git mais recente? |
| `AGENTS.md` | Tabela de modos está completa e atualizada? |
| `modes/discovery.md` | Menu lista todos os modos disponíveis? |
| `assets/intro.md` | Tabela de modos reflete o estado atual? |

Se houver desatualização, propor as correções e aplicá-las **antes** de publicar:
> "Antes do release, `README.md` está desatualizado: [o que está errado]. Vou corrigir agora."

Aplicar as correções, confirmar com o usuário e só então prosseguir.

---

## Fase 3 — Propor tipo de versão e notas

Se o usuário não especificou o tipo, recomendar com base no que mudou:

| O que predominou | Tipo sugerido |
|-----------------|--------------|
| Só correções e doc | `patch` (+0.0.1) |
| Nova funcionalidade, modo melhorado | `minor` (+0.1.0) |
| Novo modo, mudança breaking | `major` (+1.0.0) |

Apresentar a proposta:
> "Com base nas mudanças, sugiro um release **minor** (v1.1.0 → v1.2.0).
> Quer usar `minor`, ou prefere `patch` / `major`?"

---

## Fase 4 — Propor notas de release

Sintetizar as mudanças em um texto para o CHANGELOG. Propor ao usuário antes de gravar:

```
## v{versão} — {data}

### Novidades
- [funcionalidade adicionada]

### Melhorias
- [o que foi melhorado]

### Correções
- [o que foi corrigido]
```

Aguardar aprovação ou ajuste. O script gravará este texto no CHANGELOG automaticamente,
mas a entrada ficará marcada com `_(adicione notas desta versão aqui)_` — lembrar o
usuário de substituir pelo texto aprovado após o release.

---

## Fase 5 — Executar release

Com tipo e notas aprovados:

```bash
bash scripts/release.sh [major|minor|patch]
```

Exibir o output completo. O script:
1. Incrementa a versão no CHANGELOG
2. Cria `dist/{nome}-{versão}.skill` (zip sem dados do usuário)
3. Commita com `release({nome}): v{versão}`
4. Cria tag git `{nome}/v{versão}`

Após o release, lembrar o usuário de editar a entrada do CHANGELOG com as notas aprovadas na Fase 4.
