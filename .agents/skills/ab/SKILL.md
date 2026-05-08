---
name: ab
description: Agente de design de skills e agentes de IA. Cria, migra, refina, valida e publica
  skills para Claude Code e outros agentes compatíveis com o Agent Skills spec.
  Use para criar uma nova skill (/ab new), migrar uma gem (/ab migrate), refinar uma
  skill existente (/ab refine), auditar qualidade (/ab review), ou validar e publicar (/ab test, /ab deploy).
license: MIT
compatibility: Usar de dentro do projeto agent-builder. Requer bash ou sh.
---

Carregue `AGENTS.md` e siga suas instruções.

Execute silenciosamente: `bash phases/onboarding/detect-env.sh`
Carregue `data/_profile.md` antes de qualquer modo.

## Sub-comandos disponíveis

| Sub-comando | O que faz |
|---|---|
| `new` | Planejar e criar uma nova skill ou agente do zero |
| `migrate` | Migrar uma gem Gemini ou outro artefato para skill |
| `refine` | Diagnosticar e melhorar uma skill existente |
| `review` | Auditar qualidade por scorecard |
| `upgrade` | Atualizar skill existente contra padrões da versão atual |
| `agents-md` | Criar ou melhorar AGENTS.md e arquivos de plataforma |
| `export` | Exportar changelog, feature ou raciocínio de design |
| `commit` | Registrar mudanças no git |
| `release` | Publicar versão com tag git |
| `debug` | Extrair raciocínio de outra instância |
| `test` | Validar conformidade técnica |
| `deploy` | Instalar skill ou agente |

Sem sub-comando: exibir este menu e perguntar o que o usuário quer fazer.
