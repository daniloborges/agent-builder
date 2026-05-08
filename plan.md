# Plan — agent-builder: Agente com Fases UX

**Status:** pronto para execução  
**Data:** 2026-05-08

---

## Conceito central (alinhado)

Agente conversacional que acompanha o ciclo de design de skills. O usuário pode conhecer os comandos mas não precisa conhecer os detalhes técnicos internos. Portátil entre IAs (Claude, Gemini, modelos locais).

---

## As 4 fases (UX-driven) — ALINHADO

### 1. Onboarding
Entender o ambiente antes de qualquer trabalho. Silencioso quando possível.
- OS e shell disponível (bash/zsh/powershell)
- Se scripts nativos podem executar
- Idioma preferido
- Carregar/criar `data/_profile.md`

### 2. Planejamento
Tudo que é decidido antes de criar arquivos.
- Definir o que será criado, migrado, refinado ou analisado
- Gerar templates e scripts antecipados → reduz tokens na Criação
- Automation radar, meta-checks, feature-map
- **Quality check ao final** (silencioso): revisar tom ativo, UX writing, clareza
  - Resultado vai para backlog (não bloqueia) → material para planejar v+1
  - Não é impeditivo para evitar recursão

### 3. Criação
Menor interação — executa o que foi planejado.
- Criar arquivos via scripts/templates prontos
- Uso intenso de subagents (paralelo)
- Reportar progresso, não pedir novas decisões
- Se surgir algo não planejado: pausar, registrar no backlog, não improvisar
- **Quality check ao final** (silencioso): validar tom, coerência, UX writing
  - Resultado vai para backlog → v+1 (não recursivo)

### 4. Testes
Verificar conformidade técnica do que foi criado.
- YAML do SKILL.md válido contra o spec
- Estrutura de pastas e arquivos referenciados
- AGENTS.md presente e bem formado
- Scripts executáveis com saída esperada
- Checklist extensível (itens identificados durante a criação entram aqui)
- **Quality check ao final**: consolidar todos os itens de backlog das fases anteriores

> **Princípio dos checks:** sempre não-bloqueantes, sempre consolidados em backlog. Nunca impedem avançar. São a entrada para planejamento da próxima versão.

---

## Scripts — ALINHADO: nativos por OS

Scripts em bash/sh por padrão. Tradução para PowerShell quando necessário para Windows.
Sem dependência de Python, Node ou qualquer runtime adicional.

| Script               | Formato     | Observação                              |
|----------------------|-------------|-----------------------------------------|
| detect-env.sh        | sh          | Detecta OS, shell, capacidades          |
| scaffold.sh          | sh / .ps1   | Cria estrutura de skill                 |
| validate.sh          | sh / .ps1   | Valida skill contra spec                |
| build.py             | Python      | Mantém (já existe, quem usa sabe)       |

**Onboarding detecta o OS** e usa o script correto. Se nenhum shell disponível: fallback documentado com instruções manuais.

---

## Modos compactos e independentes — ALINHADO

Cada modo (.md) deve ser:
- Autocontido: não depende de lógica de outro modo
- Focado: faz uma coisa bem
- Encadeável: o agente pode chamar modo Y após modo X sem dependência cruzada

Exemplo correto:
```
planning/new.md       → coleta decisões, gera planning-summary
creation/scaffold.md  → lê planning-summary, cria arquivos
testing/validate.md   → valida o que foi criado
```

Exemplo a evitar:
```
new.md → tem lógica de geração (que deveria estar em scaffold.md)
migrate.md → tem lógica de validação (que deveria estar em validate.md)
```

---

## Skill vs. Agente — DETECÇÃO PROATIVA DE COMPLEXIDADE

A escolha do artefato **não é feita upfront** — emerge durante o Planejamento conforme o escopo é revelado. O agente mede a complexidade silenciosamente e, quando o limiar é atingido, interrompe naturalmente para guiar.

> **Meta-princípio:** o agent-builder é o exemplo vivo do que produz quando o resultado é "agente".
> A própria estrutura do agent-builder é o template de referência para agentes.

### Quando detectar

Durante o Planejamento, após o escopo estar suficientemente claro (após listar capacidades, modos e comportamentos esperados). Não no início. Não como pergunta.

### Sinais de complexidade (medidos pelo agente)

| Sinal | Peso | Descrição |
|---|---|---|
| Nº de capacidades distintas ≥ 5 | baixo | Muitos modos não implica agente por si só |
| Diversidade de verbos | médio | Mix de criar + validar + analisar + operar (tipos diferentes) |
| Interações entre fases | alto | Output de A alimenta B alimenta C (orquestração) |
| Necessidade de persona | alto | Tom consistente, se apresentar, ter identidade |
| Ciclo de vida próprio | alto | Versionamento, deploy, upgrade, evolução |
| Estado persistente | médio | Precisa lembrar contexto entre sessões |
| Gera artefatos estruturados | médio | Templates, scripts, projetos completos |

**Limiar sugerido:** 2+ sinais de peso alto, ou 1 alto + 3 médios/baixos → sugerir agente.

### Comportamento quando limiar é atingido

O agente não pergunta — **afirma e explica**:

> "Pelo que você descreveu — [X capacidades, Y tipo de interação, Z] — isso está crescendo além do que uma skill gerencia bem. Faz mais sentido estruturar como um agente. Posso te mostrar o que muda e como ficaria. Quer continuar por esse caminho?"

O usuário pode recusar e seguir com skill mesmo assim. Não é um gate, é orientação.

### Implicação na Criação

- **Caminho skill** → SKILL.md (simples ou modular), deploy global direto
- **Caminho agente** → projeto completo (AGENTS.md, phases/, entry-point skills), guia de deploy

---

## Estrutura de arquivos — ALINHADO

### Modelo B — projeto isolado + deploy global

O agent-builder vive como **projeto próprio** (pasta dedicada no ambiente).
Usado de dentro do projeto. No dia a dia, usa-se as **skills geradas**, não o agent-builder.

- Sem overhead de contexto em outros projetos
- Skills geradas instaladas globalmente (`~/.claude/skills/`) após os testes via fase Deploy
- `.claude/skills/` dentro do projeto = área local de desenvolvimento/teste

### Entry point: `/sb` com sub-comandos

Um único `/sb` com sub-comandos: `/ab new`, `/ab migrate`, `/ab refine`, etc.
Menu compacto quando chamado sem argumentos.

### `data/_profile.md` na raiz do projeto

Caminho sempre relativo. Sem dependência de caminho absoluto.

### Estrutura de pastas

```
agent-builder/              ← projeto (pasta dedicada no seu ambiente)
├── AGENTS.md               ← identidade completa do agente (portátil entre IAs)
├── CLAUDE.md               ← wrapper Claude Code → aponta para AGENTS.md
├── data/
│   └── _profile.md         ← preferências do usuário (nunca sobrescrever)
├── phases/
│   ├── shared/             ← módulos reutilizáveis entre fases e modos
│   │   ├── _shared.md      ← boas práticas universais
│   │   ├── _automation-radar.md
│   │   ├── _meta-checks.md
│   │   ├── _skill-analysis.md
│   │   ├── _feature-map.md
│   │   ├── _file-loader.md
│   │   ├── _next-steps.md
│   │   └── _validator.md
│   ├── onboarding/
│   │   └── detect-env.sh   ← detecta OS, shell, capacidades
│   ├── planning/
│   │   ├── new.md
│   │   ├── migrate.md
│   │   ├── refine.md
│   │   └── review.md
│   ├── creation/
│   │   ├── scaffold.md
│   │   ├── agents-md.md
│   │   ├── export.md
│   │   └── commit-release.md
│   └── testing/
│       ├── validate.md
│       ├── debug.md
│       └── deploy.md       ← guia de instalação local (skill ou agente)
├── scripts/
│   ├── scaffold.sh          ← cria estrutura de skill
│   ├── scaffold.ps1         ← versão Windows
│   ├── validate.sh          ← valida skill contra spec
│   └── validate.ps1
├── templates/
│   ├── skill-basic.template.md
│   ├── skill-modular.template.md
│   ├── _shared.template.md
│   └── agent.template/      ← estrutura de referência para agentes
└── .agents/
    └── skills/
        └── sb/
            └── SKILL.md     ← entry point único: /ab [sub-comando]
```

### Localização das skills — padrão cross-client

Segundo a spec do agentskills (`adding-skills-support.mdx`):

| Escopo  | Pasta primária (cross-client) | Pasta nativa Claude Code  |
|---------|-------------------------------|---------------------------|
| Projeto | `.agents/skills/`             | `.claude/skills/`         |
| Global  | `~/.agents/skills/`           | `~/.claude/skills/`       |

> "The `.agents/skills/` paths have emerged as a widely-adopted convention for cross-client skill sharing."  
> "Some implementations also scan `.claude/skills/` for pragmatic compatibility."

**Conclusão:** Claude Code varre **ambas** as pastas. Gemini e outros clientes compatíveis varrem `.agents/skills/`.

**Estratégia adotada:**
- Skills ficam em `.agents/skills/` (padrão cross-client)
- Deploy global: `~/.agents/skills/`
- Claude Code varre ambas as pastas — nenhuma configuração extra necessária

### Deploy — apenas local

O deploy instala a skill/agente **localmente** (no projeto atual ou no ambiente do usuário).
Não há deploy da entry-point `sb/` para global — o agent-builder é sempre usado de dentro do projeto.

```bash
# skill simples → instala localmente no projeto alvo
cp -r .agents/skills/nova-skill/ /caminho/do/projeto/.agents/skills/

# skill simples → instala globalmente (~/.agents/skills/)
cp -r .agents/skills/nova-skill/ ~/.agents/skills/

# agente → guia a colocar o projeto em pasta fixa no ambiente
# documentado em phases/testing/deploy.md
```

### Fase Deploy (após Testes)

**Fluxo:** o agente pergunta onde instalar — não detecta nem decide automaticamente.
*(versão futura pode sugerir com base no escopo de uso detectado)*

O agente apresenta um **mini-resumo de custo de contexto** antes da pergunta, para que a pessoa escolha de forma consciente:

```
Antes de instalar, vale entender o impacto no contexto:

  Tier 1 — Catálogo (sempre carregado): ~50-100 tokens por skill instalada
  Tier 2 — Instruções (só quando ativada): até ~5.000 tokens
  Tier 3 — Recursos/scripts (sob demanda): variável

  Exemplo: 10 skills globais = ~500-1.000 tokens consumidos em toda sessão,
  mesmo que você não use nenhuma delas naquele momento.

  Recomendação: instale globalmente só o que você usa com frequência.
  O resto, mantenha local por projeto.
```

Depois do resumo, perguntar:

```
Onde você quer instalar?
  [1] Global (~/.agents/skills/) — disponível em qualquer projeto
  [2] Local (.agents/skills/ deste projeto) — só aqui
  [3] Não instalar agora
```

Para agente (projeto completo): guiar a colocar o projeto em pasta fixa no ambiente.
A entry-point skill (`sb/`) **não é instalada globalmente** — o agente só funciona de dentro do projeto.
Detalhes em `phases/testing/deploy.md`.

---

## Questões abertas

*(nenhuma — todas as decisões foram tomadas)*

---

## Sequência de execução

1. Reorganizar estrutura de pastas (criar `phases/`, mover arquivos)
2. Reescrever `AGENTS.md` com persona completa + fases + roteamento
3. Simplificar `CLAUDE.md` para wrapper mínimo (aponta para AGENTS.md)
4. Migrar módulos shared → `phases/shared/`
5. Migrar e compactar modos → `phases/{fase}/{modo}.md`
6. Criar `phases/testing/deploy.md`
7. Converter/criar scripts sh + ps1
8. Criar/atualizar templates (incluindo `agent.template/`)
9. Atualizar `sb/SKILL.md` (entry point com sub-comandos)
10. Executar fase Testing na própria skill (dogfooding)
