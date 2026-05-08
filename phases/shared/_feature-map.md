# Shared: _feature-map

Criar e manter um mapa de features extraídas de uma fonte (gem, skill de referência, documento de inspiração).
Usado por: `migrate` e qualquer modo que adapte uma fonte existente.

O arquivo `_feature-map.md` é o contrato da migração — escrito uma vez na Fase 0, mantido durante toda a execução, verificado pelo script ao final.

---

## Fase A — Extrair features da fonte

Ler a fonte (já carregada em contexto) e identificar **todas** as funcionalidades distintas.

Para cada feature, registrar:
- **#**: número sequencial
- **Feature**: nome curto da funcionalidade
- **Seção de origem**: onde está na fonte (ex: "I.A.2", "Fase 3", "Seção Avançada")
- **Status**: `⬜` (pendente)
- **Implementado em**: vazio por enquanto

Criar o arquivo `_feature-map.md` no diretório raiz da skill alvo (ex: `.claude/skills/{nome}/_feature-map.md`).
O arquivo é temporário — ao criar, verificar se existe `.gitignore` na skill alvo e adicionar `_feature-map.md` a ele. Se não existir `.gitignore`, criar com essa entrada.

Estrutura do arquivo:

```markdown
# Feature Map — {nome da fonte}

Source: {caminho ou nome do arquivo fonte}
Criado: {data}

| # | Feature | Origem | Status | Implementado em |
|---|---------|--------|--------|----------------|
| 1 | {nome da feature} | {seção} | ⬜ | |
| 2 | {nome da feature} | {seção} | ⬜ | |
...

## Features descartadas intencionalmente
<!-- Mover aqui features marcadas como ⏭ com justificativa -->
```

---

## Fase B — Marcar durante a implementação

Cada subagent ou fase que implementar uma feature deve atualizar as linhas correspondentes:

- Trocar `⬜` por `✅` e preencher "Implementado em" com o arquivo criado/editado
- Se a feature foi intencionalmente ignorada (não aplicável ao Claude Code, obsoleta, etc.): trocar por `⏭` e mover para a seção "Features descartadas" com justificativa

Usar `Edit` para atualizar o arquivo após cada entrega. Não acumular — marcar imediatamente.

---

## Fase C — Verificar completude

Executar o script ao final da migração:

```bash
bash .claude/skills/agent-builder/scripts/check_feature_map.sh {caminho/_feature-map.md}
```

- Se retornar `✅ Todas as features foram tratadas.`: migração completa.
- Se retornar features `⬜` pendentes: implementar ou marcar como `⏭` com justificativa antes de encerrar.

Nunca encerrar uma migração com itens `⬜` no mapa.
