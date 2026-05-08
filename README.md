# agent-builder

Agente conversacional para criar, refinar, auditar e publicar skills e agentes de IA.
Funciona em Claude Code, Gemini e modelos locais com suporte ao [Agent Skills spec](https://agentskills.io/specification).

## Uso

```bash
# A partir da pasta do projeto
/ab              # exibe menu
/ab new          # criar nova skill ou agente
/ab migrate      # converter gem Gemini ou outro artefato
/ab refine       # diagnosticar e melhorar skill existente
/ab review       # auditar qualidade com scorecard
/ab upgrade      # atualizar skill para padrões da versão atual
/ab test         # validar conformidade técnica
/ab deploy       # instalar skill ou agente
/ab agents-md    # criar ou melhorar AGENTS.md
/ab export       # exportar changelog, feature ou raciocínio de design
/ab commit       # registrar mudanças no git
/ab release      # publicar versão com tag git
/ab debug        # extrair raciocínio de outra instância
```

## Como usar

O agent-builder é um agente, não uma skill instalável globalmente. Use-o de dentro da pasta do projeto:

```bash
cd ~/tools/agent-builder
claude   # e então /ab <sub-comando>
```

Alias opcional no shell:

```bash
alias ab='cd ~/tools/agent-builder && claude'
```

## Estrutura

```
agent-builder/
├── AGENTS.md               ← identidade mestre do agente
├── CLAUDE.md               ← wrapper Claude Code
├── data/
│   └── _profile.md         ← preferências do usuário (nunca sobrescrito)
├── phases/
│   ├── shared/             ← módulos reutilizáveis entre fases
│   ├── onboarding/         ← detect-env.sh
│   ├── planning/           ← new, migrate, refine, review, upgrade
│   ├── creation/           ← scaffold, agents-md, export, commit-release
│   └── testing/            ← validate, debug, deploy
├── scripts/                ← scaffold.sh/.ps1, validate.sh/.ps1, commit.sh, release.sh
├── templates/              ← skill-basic, skill-modular, agent.template/
└── .agents/
    └── skills/
        └── ab/
            └── SKILL.md    ← entry point: /ab [sub-comando]
```

## Skills geradas

Toda skill criada pelo agent-builder recebe `metadata.ab-version` no frontmatter — rastreabilidade de qual versão gerou o artefato e base para o sub-comando `upgrade`.

```yaml
---
name: minha-skill
description: O que faz e quando usar.
metadata:
  ab-version: "2.0"
---
```

## Licença

MIT
