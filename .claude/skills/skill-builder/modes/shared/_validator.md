# Shared: _validator

Executar validação de skill e corrigir até passar. Usado por: `new`, `migrate`, `review`.

O modo que invocar deve fornecer `{skill_path}` — caminho para a pasta da skill (ex: `.claude/skills/minha-skill`).

---

## Fluxo

1. Executar o validador:

```bash
bash .claude/skills/skill-builder/scripts/validate_skill.sh {skill_path}
```

2. **Se passar** (`Valid skill:` no output):
   > "Skill validada com sucesso."
   Prosseguir para o próximo passo do modo que invocou.

3. **Se falhar** (erros listados):
   - Mostrar os erros ao usuário
   - Corrigir cada problema nos arquivos correspondentes usando `Edit`
   - Voltar ao passo 1
   - Repetir até passar

Nunca encerrar com erros de validação pendentes.

---

## Escopo do validador

O script cobre apenas frontmatter (Bloco A do scorecard). Problemas de comportamento, fluxo e UX writing não são detectados automaticamente — esses são cobertos por `_skill-analysis.md` e `_meta-checks.md`.
