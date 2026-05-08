# Testes: deploy — Instalar a Skill ou Agente

Guiar a instalação do artefato criado. O agente pergunta onde instalar — não decide sozinho.

---

## Fase 1 — Resumo de custo de contexto

Apresentar antes de qualquer pergunta:

```
Antes de instalar, vale entender o impacto no contexto:

  Tier 1 — Catálogo (sempre carregado na sessão): ~50-100 tokens por skill
  Tier 2 — Instruções (só quando a skill é ativada): até ~5.000 tokens
  Tier 3 — Recursos/scripts (sob demanda): variável

  Exemplo: 10 skills globais = ~500-1.000 tokens em toda sessão,
  mesmo que nenhuma seja usada naquele momento.

  Recomendação: instale globalmente só o que você usa com frequência.
  O resto, mantenha local por projeto.
```

---

## Fase 2 — Perguntar onde instalar

```
Onde você quer instalar?
  [1] Global (~/.agents/skills/) — disponível em qualquer projeto
  [2] Local (.agents/skills/ deste projeto) — só aqui
  [3] Não instalar agora
```

---

## Fase 3 — Executar instalação

### Skill simples

**Global:**
```bash
cp -r .agents/skills/{nome}/ ~/.agents/skills/
```

**Local (outro projeto):**
```bash
cp -r .agents/skills/{nome}/ /caminho/do/projeto/.agents/skills/
```

### Agente (projeto completo)

Para agentes, o projeto inteiro precisa estar em uma pasta fixa no seu ambiente.
A entry-point skill (`.agents/skills/ab/`) NÃO é instalada globalmente — o agente só funciona de dentro do projeto.

Guiar:
1. "Coloque a pasta do projeto em um local fixo no seu ambiente (ex: `~/tools/agent-builder/`)"
2. "Para usar, navegue até essa pasta e chame `/ab` de lá"
3. "Opcionalmente, crie um alias no seu shell: `alias ab='cd ~/tools/agent-builder && claude'`"

---

## Fase 4 — Confirmar instalação

Verificar que os arquivos chegaram no destino:

```bash
ls ~/.agents/skills/{nome}/SKILL.md   # global
# ou
ls /caminho/.agents/skills/{nome}/SKILL.md  # local
```

Confirmar ao usuário: "Skill `{nome}` instalada em `{destino}`. Pronto para usar com `/{nome}`."
