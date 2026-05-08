# Criação: scaffold — Criar Arquivos da Skill ou Agente

Executar o que foi decidido no Planejamento. Menor interação — reportar progresso, não pedir decisões.
Se surgir algo não planejado: pausar, registrar no BACKLOG.md, não improvisar.

---

## Fase 0 — Ler o planning-summary

Carregar `planning-summary.md` gerado pelo Planejamento. Se não existir, perguntar o caminho.
Confirmar internamente que todas as decisões necessárias estão presentes antes de criar qualquer arquivo.

---

## Fase 1 — Definir destino

Perguntar uma vez:
> "Onde quer instalar a skill? Caminho completo ou `.agents/skills/` deste projeto?"

---

## Fase 1.5 — Determinar ab-version

Ler a versão atual do agent-builder no `CHANGELOG.md` (campo de versão mais recente).
Substituir `{{AB_VERSION}}` nos templates por esse valor antes de gerar os arquivos.
Se não houver versão no CHANGELOG, usar `"1.0"` como padrão.

## Fase 2 — Criar estrutura via script

**Caminho skill:**

```bash
bash scripts/scaffold.sh "{nome}" "{descrição}"           # skill simples
bash scripts/scaffold.sh "{nome}" "{descrição}" --modular # skill com modes/
```

**Caminho agente:**

```bash
bash scripts/scaffold.sh "{nome}" "{descrição}" --agent   # estrutura completa de agente
```

Confirmar cada arquivo criado no chat.

---

## Fase 3 — Criar arquivos de modo

Executar em paralelo via subagents:

- Subagent A: criar `SKILL.md` personalizado com o conteúdo do planning-summary
- Subagent B: criar cada arquivo de modo (`modes/{modo}.md` ou `phases/{fase}/{modo}.md`)
- Subagent C: (se agente) criar `AGENTS.md` da nova skill via `phases/creation/agents-md.md`

Aguardar todos concluírem. Confirmar cada arquivo.

---

## Fase 4 — Feature map (se migração)

Se veio de `phases/planning/migrate.md`:
- Seguir `phases/shared/_feature-map.md` Fase B — marcar features implementadas
- Executar `phases/shared/_feature-map.md` Fase C — verificar pendências

Se houver features `⬜` pendentes: implementar ou marcar `⏭` com justificativa.

---

## Fase 5 — Handoff para Testes

Após todos os arquivos criados, passar para `phases/testing/validate.md` com o caminho da skill.
