# Modo: commit — Comitar Mudanças

Revisar o que mudou, propor mensagem de commit e verificar se a documentação precisa de ajuste antes de comitar.

---

## Fase 1 — Ler o que mudou

Executar silenciosamente:

```bash
git diff --stat HEAD 2>/dev/null || git status --short
git diff HEAD 2>/dev/null || git diff
```

Com base no output, sintetizar internamente:
- Quais arquivos foram modificados e o que mudou em cada um
- Se as mudanças são correções (patch), melhorias (minor) ou adições significativas (major)
- Se alguma mudança afeta comportamento visível ao usuário

---

## Fase 2 — Verificar documentação

Antes de comitar, verificar se algo precisa ser atualizado:

| O que mudou | Verificar |
|-------------|-----------|
| Novo modo adicionado | `README.md` lista o modo? `discovery.md` tem o menu atualizado? |
| Critério do review alterado | `README.md` menciona número de critérios? |
| Novo script criado | `README.md` seção Scripts está atualizada? |
| Comportamento do onboarding mudou | `assets/intro.md` ainda reflete corretamente? |
| Frontmatter do SKILL.md alterado | `AGENTS.md` campos válidos/inválidos está correto? |

Se houver desatualização, informar ao usuário:
> "Notei que [arquivo] pode precisar de ajuste: [o que está desatualizado]. Quer que eu atualize antes de comitar?"

Só prosseguir após a decisão do usuário.

---

## Fase 3 — Propor mensagem de commit

Com base no que foi lido, propor uma mensagem seguindo o padrão **Conventional Commits**:

```
<tipo>(<escopo>): <descrição curta>

[corpo opcional — o que mudou e por quê, se não for óbvio]
```

Tipos:
- `fix` — correção de bug ou comportamento errado
- `feat` — nova funcionalidade
- `docs` — atualização de documentação
- `refactor` — mudança sem alterar comportamento externo
- `chore` — manutenção, scripts, configuração

**Exemplo de proposta:**
> "Sugiro esta mensagem de commit:
> `fix(review): corrigir critério 3 — remover campos inválidos arguments/argument-hint`
>
> Quer usar essa mensagem, modificá-la ou prefere outra?"

Aguardar confirmação ou ajuste do usuário.

---

## Fase 4 — Executar commit

Com a mensagem aprovada:

```bash
bash scripts/commit.sh "<mensagem aprovada>"
```

Exibir o output ao usuário.
