# Changelog — skill-builder

## v1.0 — 2026-05-07

Versão inicial do skill-builder como skill do Claude Code.
Migrado e expandido a partir da gem "Mestre Criador de Gems" (Gemini, v4.1.0).

### Modos disponíveis

- **new** — Criação guiada passo a passo de uma nova skill. Lê o contexto do projeto automaticamente (CLAUDE.md, skills existentes), busca referências similares na web antes de começar, e cria os arquivos diretamente no sistema ao final.

- **refine** — Refinamento interativo de um SKILL.md existente. Apresenta sugestões com formato diff e aplica mudanças diretamente nos arquivos.

- **review** — Auditoria de qualidade com scorecard: clareza de responsabilidade, estrutura de modos, uso de ferramentas, coerência do frontmatter.

- **agents-md** — Criação de `AGENTS.md` (universal) e arquivos de plataforma (`CLAUDE.md`, `GEMINI.md`) seguindo a hierarquia de configuração multi-agente.

- **migrate** — Migração de gems do Gemini para skills Claude Code. Analisa a gem com mapa PTCF, identifica evoluções possíveis e cria toda a estrutura de arquivos.

- **export** — Exportação de documentação estruturada: `changelog` (registra versões), `feature` (descreve funcionalidade exportável), `cot` (captura raciocínio de design da sessão).

### Infraestrutura

- `_profile.md` criado automaticamente na primeira sessão — persiste preferências, idioma, nível e histórico de skills criadas entre sessões.
- `_shared.md` contém referência de formato, boas práticas e meta-sugestões proativas que se aplicam a todos os modos.
- Meta-sugestões proativas: durante criação/refinamento, a skill detecta automaticamente oportunidades (CoT, few-shot, modularização, perfil de usuário) e sugere sem implementar sem confirmação.
