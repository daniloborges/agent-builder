# Modo: export — Exportar Documentação da Skill

Exportar informações estruturadas sobre uma skill: changelog de alterações,
descrição de funcionalidade específica, ou raciocínio de design (CoT).

Todos os outputs são **criados como arquivos** (não apenas exibidos no chat).

---

## Roteamento interno

| Argumento após `export` | Sub-modo      |
|-------------------------|---------------|
| `changelog`             | Gerar/atualizar CHANGELOG.md |
| `feature`               | Exportar descrição de uma funcionalidade |
| `cot`                   | Exportar raciocínio de design da sessão atual |
| (vazio)                 | Exibir menu de sub-comandos |

---

## Discovery (sem sub-argumento)

```
/agent-builder export — Exportar documentação estruturada

  /agent-builder export changelog  → Gerar ou atualizar CHANGELOG.md da skill
  /agent-builder export feature    → Descrever uma funcionalidade em formato exportável
  /agent-builder export cot        → Exportar o raciocínio de design desta sessão
```

---

## Sub-modo: changelog

**Objetivo:** Criar ou atualizar o `CHANGELOG.md` da skill com um registro das alterações.

### Processo:

1. Verificar se `CHANGELOG.md` já existe no diretório da skill → ler se existir
2. Perguntar ao usuário:
   - Qual versão? (ex: `1.0`, `1.1`)
   - Data? (usar data atual se não informada)
   - Descrição das mudanças desta versão (1-3 frases ou bullet points)
3. Gerar entrada no formato:

```
## v{versão} — {data}

{descrição das mudanças}
```

4. Criar ou atualizar `CHANGELOG.md` com `Write`/`Edit`
5. Confirmar: "CHANGELOG.md atualizado com v{versão}."

---

## Sub-modo: feature

**Objetivo:** Descrever uma funcionalidade da skill em formato estruturado — útil para documentação, para replicar em outra skill, ou para compartilhar.

### Processo:

1. Perguntar: "Qual funcionalidade quer exportar?" (ex: "o mecanismo de perfil", "o fluxo de refinamento")
2. Ler os arquivos relevantes da skill (SKILL.md, o modo correspondente)
3. Gerar descrição estruturada:

```
Funcionalidade: {nome}
Skill de origem: {nome-da-skill} v{versão}
Data: {data}

Objetivo:
  {o que essa funcionalidade faz e por que existe}

Componentes:
  {arquivos, seções, lógica envolvida}

Como usar em outra skill:
  {instruções de adaptação — o que copiar, o que ajustar}

Dependências:
  {outros arquivos ou comportamentos que precisam existir}
```

4. Criar arquivo `export-feature-{nome}.md` no diretório da skill
5. Confirmar: "Arquivo criado: `export-feature-{nome}.md`"

---

## Sub-modo: cot

**Objetivo:** Exportar o raciocínio de design da sessão atual — decisões tomadas, alternativas descartadas, justificativas. Útil para entender "por que a skill foi feita assim" depois que a sessão fechar.

### Processo:

1. Com base na conversa atual, sintetizar:

```
Raciocínio de Design — {nome-da-skill} v{versão}
Sessão: {data}

Decisões tomadas:
  - {decisão}: {justificativa}
  - {decisão}: {justificativa}

Alternativas descartadas:
  - {alternativa}: {por que foi descartada}

Tensões identificadas:
  - {tensão}: {como foi resolvida}

Próximas iterações sugeridas:
  - {sugestão}
```

2. Criar arquivo `export-cot-{data}.md` no diretório da skill
3. Confirmar: "Arquivo criado: `export-cot-{data}.md`"

**Nota:** O CoT reflete o raciocínio da sessão atual. Se a sessão foi de migração, reflete as decisões da migração. Se foi de criação, reflete as escolhas de design.
