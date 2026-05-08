# skill-builder

Ferramenta de design para criar, refinar, auditar e publicar skills do Claude Code, seguindo o [Agent Skills spec](https://agentskills.io/specification).

## O que faz

| Modo | O que faz |
|------|-----------|
| `/new` | Cria uma nova skill do zero com fluxo guiado, gera todos os arquivos diretamente |
| `/refine` | Diagnostica e melhora um SKILL.md existente com diff interativo |
| `/review` | Audita a qualidade de uma skill com scorecard de 15 critérios |
| `/agents-md` | Gera AGENTS.md + CLAUDE.md com separação universal/plataforma-específico |
| `/migrate` | Converte gem do Gemini para skill Claude Code |
| `/export` | Exporta changelog, feature list ou chain-of-thought para documentação |
| `/debug` | Gera prompt estruturado para extrair raciocínio de outra instância |
| `/commit` | Revisa mudanças, propõe mensagem e commita no git |
| `/release` | Publica versão: bump semver, empacota `dist/.skill`, commit + tag git |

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

# Comitar mudanças (revisa, propõe mensagem, verifica docs antes)
/skill-builder commit

# Publicar nova versão
/skill-builder release minor
```

## Scripts

```bash
# Onboarding: inicializa data/_profile.md na primeira execução
bash .claude/skills/skill-builder/scripts/onboarding.sh

# Criar estrutura inicial de skill (usa templates em assets/)
bash .claude/skills/skill-builder/scripts/scaffold_skill.sh <name> "<description>"
bash .claude/skills/skill-builder/scripts/scaffold_skill.sh <name> "<description>" --modular

# Validar skill contra o spec Agent Skills
bash .claude/skills/skill-builder/scripts/validate_skill.sh .claude/skills/<name>

# Verificar completude de um feature map de migração
bash .claude/skills/skill-builder/scripts/check_feature_map.sh .claude/skills/<name>/_feature-map.md

# Verificar repo git e proteção do .gitignore (corrige automaticamente)
bash .claude/skills/skill-builder/scripts/check_git.sh .claude/skills/<name>

# Gerar prompt de debug de CoT pronto para copiar
bash .claude/skills/skill-builder/scripts/gen_cot_debug.sh "Por que X não foi feito?"

# Comitar mudanças da skill
bash .claude/skills/skill-builder/scripts/commit.sh ["mensagem opcional"]

# Publicar versão (major | minor | patch)
bash .claude/skills/skill-builder/scripts/release.sh minor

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
├── .gitignore                # Ignorar data/ e dist/
├── modes/
│   ├── _shared.md            # Regras universais (nunca dados do usuário)
│   └── {modo}.md             # Instruções de cada sub-modo
├── assets/
│   └── _profile.template.md  # Template do perfil do usuário
└── data/                     # Criado pelo onboarding.sh — não vai ao git
    └── _profile.md           # Preferências do usuário (nunca sobrescrever)
```

## Personalização

Na primeira execução, o skill-builder cria `data/_profile.md` automaticamente a partir do template.
Edite este arquivo para registrar suas preferências:

- **Sobre mim** — área de atuação e interesses (calibra exemplos e tom das respostas)
- **Skills criadas** — histórico das suas skills (quanto mais, mais conciso o skill-builder fica)
- **Preferências** — idioma, estilo de output
- **Observações** — qualquer preferência específica

O arquivo fica **fora do git** (via `.gitignore`) — é pessoal e nunca será sobrescrito por atualizações da skill.

## Validação

O script `scripts/validate_skill.sh` usa o [skills-ref](https://github.com/agentskills/agentskills/tree/main/skills-ref) se disponível, ou faz fallback para validação Python inline:

```bash
# Instalar skills-ref (opcional, para validação com a implementação de referência)
pip3 install /caminho/para/agentskills/skills-ref

# Validar
bash scripts/validate_skill.sh .claude/skills/minha-skill
# Saída: "Valid skill: ..." ou lista de erros
```

## Publicação de versões

O modo `/release` segue semver simplificado:

| Tipo | Quando usar |
|------|-------------|
| `patch` | Correção, typo, ajuste de documentação |
| `minor` | Nova funcionalidade, modo melhorado |
| `major` | Novo modo, breaking change na interface |

O release cria um arquivo `dist/{nome}-{versão}.skill` (zip para distribuição local)
e uma tag git `{nome}/v{versão}`. O formato `.skill` é uma convenção própria —
distribuição oficial é via git/GitHub.

## Licença

MIT
