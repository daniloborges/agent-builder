# skill-builder

Assistente interativo para criar, refinar e migrar skills do Claude Code seguindo o [Agent Skills spec](https://agentskills.io/specification).

**Específico do Claude Code** — não funciona em outras plataformas.

---

## O que é uma skill

Uma skill é um diretório contendo ao mínimo um `SKILL.md`. Quando o usuário digita `/{nome}`, o conteúdo do arquivo é injetado como instruções para o agente. Skills podem ser simples (um arquivo) ou modulares (com pasta `modes/`).

O `SKILL.md` deve ter frontmatter YAML com os campos:

| Campo          | Obrigatório | Restrições                                                               |
|----------------|-------------|--------------------------------------------------------------------------|
| `name`         | Sim         | Máx 64 chars. Apenas letras minúsculas, números e hífens. Deve corresponder ao nome do diretório. |
| `description`  | Sim         | Máx 1024 chars. Descreve o que faz e quando usar.                       |
| `license`      | Não         | Nome da licença ou referência ao arquivo de licença.                    |
| `compatibility`| Não         | Máx 500 chars. Requisitos de ambiente.                                   |
| `metadata`     | Não         | Mapa de chave-valor com metadados adicionais.                           |
| `allowed-tools`| Não         | String separada por espaços com ferramentas pré-aprovadas.              |

**Campos inválidos** (não usar, serão reportados como erro pelo validador):
`arguments`, `user-invocable`, `argument-hint`, `compatible-models`

---

## Estrutura deste projeto

```
.claude/skills/skill-builder/
├── SKILL.md                    # Router: roteamento de modos e pré-processamento
├── AGENTS.md                   # Este arquivo: contexto para qualquer agente
├── CHANGELOG.md                # Histórico de versões
├── README.md                   # Documentação humana
├── scripts/
│   ├── onboarding.sh           # Inicializa data/_profile.md na 1ª execução
│   ├── validate_skill.sh       # Valida skill directory contra o spec
│   ├── scaffold_skill.sh       # Cria estrutura inicial de skill a partir de templates
│   └── build.py                # CLI Python: validate, scaffold, list, export
├── data/
│   └── _profile.md             # Preferências do usuário (nunca sobrescrever)
├── assets/
│   ├── intro.md                    # Texto de apresentação exibido na 1ª execução
│   ├── skill-basic.template.md     # Template: skill simples
│   ├── skill-modular.template.md   # Template: skill modular (com modes/)
│   ├── _shared.template.md         # Template: _shared.md para skills modulares
│   └── _profile.template.md        # Copiado para data/_profile.md pelo onboarding.sh
└── modes/
    ├── _shared.md              # Boas práticas universais (lógica, nunca dados)
    ├── discovery.md            # Discovery mode detalhado
    ├── new.md                  # Criação guiada de skill
    ├── refine.md               # Refinamento interativo
    ├── review.md               # Scorecard de qualidade
    ├── agents-md.md            # Geração de AGENTS.md/CLAUDE.md
    ├── migrate.md              # Migração de gems do Gemini
    └── export.md               # Exportação de documentação
```

---

## Modos disponíveis

| Modo        | Trigger                     | O que faz                                           |
|-------------|-----------------------------|-----------------------------------------------------|
| discovery   | `/skill-builder`            | Menu interativo + lista skills instaladas           |
| new         | `/skill-builder new`        | Cria skill do zero com fluxo guiado                 |
| refine      | `/skill-builder refine`     | Diagnóstico + sugestão de diff + aplicação          |
| review      | `/skill-builder review`     | Scorecard de 15 critérios de qualidade              |
| agents-md   | `/skill-builder agents-md`  | Gera AGENTS.md + CLAUDE.md com separação clara      |
| migrate     | `/skill-builder migrate`    | Converte gem do Gemini para skill Claude Code       |
| export      | `/skill-builder export`     | Exporta changelog, features ou CoT                  |
| commit      | `/skill-builder commit`     | Commita mudanças da skill no git                    |
| release     | `/skill-builder release`    | Publica versão: bump, dist/.skill, commit + tag git |

---

## Scripts — referência rápida

```bash
# Commit: registra mudanças da skill no git
bash scripts/commit.sh ["mensagem opcional"]
# Output: "committed" | "no-changes" | "no-git"

# Release: bump de versão, empacota .skill, commita e taga
bash scripts/release.sh [major|minor|patch]
# Cria dist/{nome}-{versão}.skill e tag git {nome}/v{versão}

# Onboarding: inicializa data/_profile.md se ausente
# Output: "ready" (já configurado) | "onboarding" (primeira vez, exibir assets/intro.md)
bash scripts/onboarding.sh

# Scaffold: cria estrutura inicial de skill a partir de templates em assets/
bash scripts/scaffold_skill.sh <name> "<description>"
bash scripts/scaffold_skill.sh <name> "<description>" --modular

# Validate: verifica SKILL.md contra o spec Agent Skills
bash scripts/validate_skill.sh .claude/skills/<name>
# exit 0 = válida | exit 1 = erros (listados em stderr)

# CLI Python completa
python3 scripts/build.py validate .claude/skills/<name>
python3 scripts/build.py scaffold <name> "<description>"
python3 scripts/build.py list
python3 scripts/build.py export <name>
```

---

## Regras de comportamento

1. Na inicialização: executar `bash scripts/onboarding.sh`; se output for `"onboarding"`, exibir `assets/intro.md` e parar
2. Carregar `modes/_shared.md` antes de qualquer modo
3. Carregar `data/_profile.md` e aplicar personalização (ver seção abaixo)
4. **Nunca sobrescrever** `data/_profile.md`
5. Ao finalizar criação ou refinamento: executar `validate_skill.sh` e corrigir se houver erros
6. Nunca encerrar sem próximo passo claro ou pergunta direta ao usuário

---

## Como usar data/_profile.md

Carregar no início de cada sessão e aplicar:

- **"Sobre mim"** — calibrar exemplos, analogias e ênfases à área de atuação do usuário.
  Vazio: perguntar contexto na primeira criação de skill.
- **"Skills criadas"** — inferir nível de experiência:
  - vazio / nenhuma → iniciante: explicar conceitos, guiar com mais detalhe
  - 1–3 skills → em aprendizado: incluir contexto quando necessário
  - 4+ skills → avançado: ser conciso, pular básicos, sugerir composição entre skills existentes
- **"Preferências / Idioma"** — responder sempre nesse idioma
- **"Observações"** — honrar preferências específicas declaradas

---

## Diferença: skills individuais vs. skill-builder root

| Aspecto       | skill-builder (root)                     | `{skill}/SKILL.md` (individual)              |
|---------------|------------------------------------------|----------------------------------------------|
| Propósito     | Router global + ferramenta de design     | Executa tarefa específica                    |
| modes/        | Instruções dos modos do skill-builder    | Lógica interna da skill individual           |
| _shared.md    | Boas práticas de design de skills        | Regras universais para usar ESSA skill       |
| data/_profile.md | Preferências do usuário para skill-builder | data/_profile.md (se modular)           |
