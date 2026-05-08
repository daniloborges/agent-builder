# Changelog — agent-builder

## v2.0 — 2026-05-08

Redesenho completo: de skill do Claude Code para agente conversacional portátil.

### Novidades

- **Arquitetura de agente** — `AGENTS.md` como identidade mestre, `CLAUDE.md` como wrapper fino; funciona em Claude Code, Gemini e modelos locais.
- **4 fases UX** — Onboarding (detect-env), Planejamento, Criação e Testes, cada uma com responsabilidade clara e arquivos dedicados em `phases/`.
- **Portabilidade cross-model** — estrutura em `.agents/skills/ab/` seguindo o Agent Skills spec; `.claude/skills/ab` como symlink para compatibilidade com Claude Code.
- **Sub-comando `upgrade`** — detecta `metadata.ab-version` na skill, compara contra checklist de padrões atuais e guia a atualização gap a gap.
- **Sub-comando `test`** — validação técnica explícita: YAML do SKILL.md, estrutura de pastas, scripts executáveis.
- **Sub-comando `deploy`** — guia instalação com resumo de custo de contexto (Tier 1/2/3) antes de qualquer pergunta.
- **`metadata.ab-version`** — campo gerado automaticamente nos templates e preenchido durante scaffold com a versão atual do agent-builder.
- **Detecção proativa skill vs. agente** — baseada em sinais ponderados durante o Planejamento; não pergunta upfront.
- **Quality checks não-bloqueantes** — ao final de cada fase, resultado vai para BACKLOG.md sem impedir avanço.
- **Scripts nativos** — sh/bash + .ps1; sem dependência de Python ou Node.

### Melhorias

- Módulos compartilhados em `phases/shared/` (9 módulos reutilizáveis entre fases).
- `commit` e `release` unificados em `phases/creation/commit-release.md` com roteamento por intenção.
- Criação separada do Planejamento: `phases/planning/` decide, `phases/creation/scaffold.md` executa.
- Perfil do usuário em `data/_profile.md` na raiz do projeto (nunca sobrescrito).

### Breaking changes

- Renomeado de `skill-builder` / `/sb` para `agent-builder` / `/ab`.
- Estrutura de `modes/` substituída por `phases/` — arquivos antigos removidos.
- Scripts renomeados e reorganizados em `scripts/` (sem prefixo `scaffold_skill_`).

---

## v1.0 — 2026-05-07

Versão inicial do agent-builder como skill do Claude Code.
Migrado e expandido a partir da gem "Mestre Criador de Gems" (Gemini, v4.1.0).

### Modos disponíveis

- **new** — Criação guiada passo a passo de uma nova skill.
- **refine** — Refinamento interativo de um SKILL.md existente.
- **review** — Auditoria de qualidade com scorecard.
- **agents-md** — Criação de `AGENTS.md` e arquivos de plataforma.
- **migrate** — Migração de gems do Gemini para skills Claude Code.
- **export** — Exportação de documentação estruturada.
- **commit** — Registrar mudanças no git.
- **release** — Publicar versão com tag git.
