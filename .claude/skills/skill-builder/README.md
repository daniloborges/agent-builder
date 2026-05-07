# skill-builder

Ferramenta de design para criar, refinar e migrar skills do Claude Code, seguindo o [Agent Skills spec](https://agentskills.io/specification).

## O que faz

- **`/new`** — Cria uma nova skill do zero com fluxo guiado (10 fases), gera todos os arquivos diretamente
- **`/refine`** — Diagnostica e melhora um SKILL.md existente com diff interativo
- **`/review`** — Audita a qualidade de uma skill com scorecard de 14 critérios
- **`/agents-md`** — Gera AGENTS.md + CLAUDE.md com separação universal/plataforma-específico
- **`/migrate`** — Converte gem do Gemini para skill Claude Code
- **`/export`** — Exporta changelog, feature list ou chain-of-thought para documentação

## Instalação

Esta skill é instalada como subdiretório de `.claude/skills/`:

```
.claude/skills/skill-builder/
```

Para instalar globalmente (disponível em todos os projetos):

```
~/.claude/skills/skill-builder/
```

## Uso básico

```bash
# Descobrir o que a skill faz
/skill-builder

# Criar nova skill
/skill-builder new

# Refinar skill existente
/skill-builder refine .claude/skills/minha-skill

# Auditar qualidade
/skill-builder review .claude/skills/minha-skill

# Gerar AGENTS.md/CLAUDE.md
/skill-builder agents-md
```

## Scripts

```bash
# Criar estrutura inicial de skill (usa templates em assets/)
bash .claude/skills/skill-builder/scripts/scaffold_skill.sh <name> "<description>"
bash .claude/skills/skill-builder/scripts/scaffold_skill.sh <name> "<description>" --modular

# Validar skill contra o spec Agent Skills
bash .claude/skills/skill-builder/scripts/validate_skill.sh .claude/skills/<name>

# CLI Python completa
python3 .claude/skills/skill-builder/scripts/build.py --help
```

## Estrutura de uma skill válida

```
minha-skill/
├── SKILL.md          # Obrigatório: frontmatter YAML + instruções
├── scripts/          # Opcional: scripts executáveis
├── references/       # Opcional: documentação de referência
└── assets/           # Opcional: templates, recursos
```

**Frontmatter obrigatório em `SKILL.md`:**

```yaml
---
name: minha-skill         # kebab-case, deve corresponder ao nome do diretório
description: O que faz e quando usar. Seja específico — este campo decide quando a skill ativa.
---
```

**Campos válidos opcionais:** `license`, `compatibility`, `metadata`, `allowed-tools`

## Estrutura modular (para skills com múltiplos modos)

Use quando a skill tem 3+ modos distintos:

```
minha-skill/
├── SKILL.md                  # Router + discovery mode
└── modes/
    ├── _shared.md            # Regras universais (nunca dados do usuário)
    └── {modo}.md             # Instruções de cada sub-modo
data/
└── _profile.md               # Preferências do usuário (nunca sobrescrever)
```

## Personalização

Edite `data/_profile.md` para salvar suas preferências:
- Idioma preferido
- Nível de experiência com Claude Code
- Estilo de output desejado
- Skills já criadas (evita duplicação)

O skill-builder lê este arquivo no início de cada sessão para adaptar a abordagem sem precisar perguntar de novo.

## Validação

O script `scripts/validate_skill.sh` usa o [skills-ref](https://github.com/agentskills/agentskills/tree/main/skills-ref) se disponível, ou faz fallback para validação Python inline:

```bash
# Instalar skills-ref (opcional, para validação completa)
pip install skills-ref

# Validar
bash scripts/validate_skill.sh .claude/skills/minha-skill
# Saída: "Valid skill: ..." ou lista de erros
```

## Licença

MIT
