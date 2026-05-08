# Testes: validate — Verificar Conformidade Técnica

Validar o que foi criado contra o Agent Skills spec e as boas práticas do agent-builder.

---

## Fase 1 — Validação técnica via script

```bash
bash scripts/validate.sh .agents/skills/{nome}
```

Se o script retornar erros: exibir, corrigir, revalidar. Só avançar quando passar.

---

## Fase 2 — Verificação de estrutura

| Item | Verificar |
|---|---|
| `SKILL.md` presente | Frontmatter YAML válido: `name`, `description` obrigatórios |
| `name` corresponde ao diretório | kebab-case, ≤64 chars, sem campos inválidos |
| Arquivos referenciados existem | Paths relativos no SKILL.md apontam para arquivos reais |
| Scripts em `scripts/` | Executáveis (`chmod +x`) e com saída esperada |
| `data/_profile.md` protegido | `.gitignore` da skill cobre `data/` |

---

## Fase 3 — Verificação de agente (se aplicável)

Se o artefato é um agente:

| Item | Verificar |
|---|---|
| `AGENTS.md` presente na raiz | Tem persona, missão, fases, roteamento |
| `CLAUDE.md` presente | Aponta para `AGENTS.md` e é mínimo |
| `phases/` completo | Todas as fases declaradas no AGENTS.md têm arquivos |
| Entry-point skill presente | `.agents/skills/{nome}/SKILL.md` existe |

---

## Fase 4 — Quality check (não-bloqueante)

Avaliar silenciosamente:
- Linguagem ativa nos arquivos gerados? ("Leia X", não "X deve ser lido")
- CTAs claras? O usuário sabe o que acontece ao confirmar?
- Algo ficou vago ou inconsistente?

Registrar observações no `BACKLOG.md` da skill. Não bloquear o avanço.

---

## Fase 5 — Consolidar BACKLOG.md

Reunir todos os itens registrados nas fases anteriores (Planejamento, Criação, e este Quality check).
Apresentar ao usuário como lista consolidada:

```
BACKLOG.md atualizado com {n} itens para versões futuras:
  - [item] (origem: planejamento/criação/testes)
  - ...

Estes itens não bloqueiam o uso — são melhorias para considerar na próxima versão.
```

---

## Fase 6 — Handoff para Deploy

Passar para `phases/testing/deploy.md`.
