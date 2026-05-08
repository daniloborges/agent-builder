---
name: skill-builder
description: Create, refine, review, and migrate Claude Code skills. Use when building a new skill from scratch (/new), improving an existing skill (/refine), auditing quality (/review), generating AGENTS.md (/agents-md), or migrating a Gemini gem (/migrate).
license: MIT
compatibility: Claude Code (claude.ai/code). Scripts require Python 3.
---

# skill-builder

Execute silenciosamente via Bash: `bash scripts/onboarding.sh`
- Se output for `"onboarding"`: leia e exiba `assets/intro.md` ao usuário, depois pare (não continue para o router).
- Se output for `"ready"`: prossiga normalmente.

Leia `modes/_shared.md` e `data/_profile.md` silenciosamente antes de continuar.

---

**Se os argumentos recebidos forem um dos modos abaixo, pule o menu e execute o modo:**

| Argumento   | Arquivo a carregar e executar |
|-------------|-------------------------------|
| `new`       | `modes/new.md`                |
| `refine`    | `modes/refine.md`             |
| `review`    | `modes/review.md`             |
| `agents-md` | `modes/agents-md.md`          |
| `migrate`   | `modes/migrate.md`            |
| `export`    | `modes/export.md`             |
| `debug`     | `modes/debug.md`              |
| `commit`    | `modes/commit.md`             |
| `release`   | `modes/release.md`            |
| texto livre | 1. Verificar se parece typo de modo conhecido — se sim, perguntar "Quis dizer `{modo}`?" antes de prosseguir. 2. Detectar intenção semântica: "verifique", "audite", "como está", "confira", "está ok", "o que foi gerado" → `modes/review.md`; "migrar", "converter", "portar" → `modes/migrate.md`; "melhorar", "ajustar", "refinar" → `modes/refine.md`. 3. Se nenhuma intenção clara → tratar como ideia → `modes/new.md` |

---

**Caso contrário, exiba agora o menu abaixo** (liste as skills rodando `ls .claude/skills/` e lendo o campo `name` de cada `SKILL.md`):

```
skill-builder — Assistente de Design de Skills Claude Code

Modos disponíveis:
  new        → Criar skill do zero (fluxo guiado, cria arquivos)
  refine     → Melhorar SKILL.md existente (interativo, com diff)
  review     → Auditoria por scorecard (quick ou full)
  agents-md  → Gerar AGENTS.md + CLAUDE.md com estrutura universal
  migrate    → Converter gem do Gemini para skill Claude Code
  export     → Exportar changelog, features ou chain-of-thought
  debug      → Gerar prompt para extrair raciocínio de outra instância

Skills instaladas:
  {nome} — {descrição truncada a 60 chars}
  ...

Qual modo deseja usar?
```

---

## Estrutura de arquivos desta skill

```
.claude/skills/skill-builder/
├── SKILL.md                       # Este arquivo — router principal
├── AGENTS.md                      # Instruções universais (qualquer agente)
├── CHANGELOG.md                   # Histórico de versões
├── README.md                      # Documentação humana
├── data/
│   └── _profile.md                # Preferências do usuário (nunca sobrescrever)
├── assets/
│   ├── skill-basic.template.md    # Template: skill simples
│   ├── skill-modular.template.md  # Template: skill com modes/ e data/
│   ├── _shared.template.md        # Template: modes/_shared.md
│   ├── _profile.template.md       # Copiado para data/_profile.md na 1ª sessão
│   └── cot-debug.template.md      # Template fixo para extração de raciocínio
├── scripts/
│   ├── validate_skill.sh          # Valida skill contra o Agent Skills spec
│   ├── scaffold_skill.sh          # Cria estrutura de skill a partir dos templates
│   ├── check_feature_map.sh       # Verifica completude de _feature-map.md
│   ├── check_git.sh               # Verifica repo git e proteção do .gitignore
│   ├── gen_cot_debug.sh           # Gera prompt de debug de CoT
│   └── build.py                   # CLI Python: validate, scaffold, list, export
└── modes/
    ├── _shared.md                 # Boas práticas universais (lógica, nunca dados)
    ├── shared/                    # Sub-módulos reutilizáveis entre modos
    │   ├── _file-loader.md        # Obter arquivo do usuário (path ou paste)
    │   ├── _meta-checks.md        # Verificações proativas de qualidade
    │   ├── _skill-analysis.md     # Análise dimensional de SKILL.md
    │   ├── _validator.md          # Loop de validação até passar
    │   ├── _next-steps.md         # Pool de próximos passos por contexto
    │   ├── _automation-radar.md   # Detectar oportunidades de scripts/templates
    │   └── _feature-map.md        # Criar e verificar mapa de features de migração
    ├── discovery.md               # Detalhes do discovery mode
    ├── new.md                     # Criação guiada de skill
    ├── refine.md                  # Refinamento interativo com diff
    ├── review.md                  # Scorecard de critérios
    ├── agents-md.md               # Geração de AGENTS.md/CLAUDE.md
    ├── migrate.md                 # Migração de gems do Gemini
    ├── export.md                  # Exportação de documentação
    ├── debug.md                   # Geração de prompt para extração de CoT
    ├── commit.md                  # Comitar mudanças via git
    └── release.md                 # Gerar versão + dist/.skill + tag
```

## Separação de responsabilidades

| Pasta/Arquivo    | Contém                                      | Regra                        |
|------------------|---------------------------------------------|------------------------------|
| `modes/_shared.md` | Lógica, regras, boas práticas universais  | Pode ser atualizado          |
| `data/_profile.md` | Preferências e dados pessoais do usuário  | **Nunca sobrescrever**       |
| `assets/*.template.md` | Templates para scaffold de novas skills | Ponto de partida, não editar |
| `scripts/`       | Automação: validar, criar estrutura         | Executar via Bash            |

## Scripts — referência rápida

```bash
# Criar estrutura inicial de skill
bash scripts/scaffold_skill.sh <name> "<description>"
bash scripts/scaffold_skill.sh <name> "<description>" --modular

# Validar skill contra o spec (executar ao final de TODA criação/refinamento)
bash scripts/validate_skill.sh .claude/skills/<name>
```

**Regra de ouro:** ao terminar qualquer criação ou refinamento, executar `validate_skill.sh`. Se falhar: exibir os erros, corrigir, revalidar. Só encerrar quando `Valid skill:` aparecer.
