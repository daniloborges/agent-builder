# Modo: discovery — Menu de Ajuda e Discovery

Exibir um menu interativo mostrando sub-comandos disponíveis e skills instaladas.

---

## Para skill root (skill-builder)

Listar todos os modos globais + skills instaladas no projeto:

```
skill-builder — Assistente de Design de Skills Claude Code

Modos disponíveis:
  /new        → Criar skill do zero (fluxo guiado, passo a passo)
  /refine     → Melhorar SKILL.md existente (interativo, com diff)
  /review     → Auditoria por scorecard (15 critérios)
  /agents-md  → Criar AGENTS.md, CLAUDE.md, GEMINI.md
  /migrate    → Converter gem do Gemini para skill Claude Code
  /export     → Exportar changelog, feature ou CoT
  /commit     → Comitar mudanças no git
  /release    → Publicar versão (bump, dist/.skill, tag git)

Skills instaladas:
```

Após listar skills instaladas, perguntar ao usuário qual ação deseja tomar:

- "Deseja criar uma nova skill? Responda 'yes' para /new"
- "Deseja refinar algum SKILL.md existente? Responda com o nome da skill"
- "Quer ajuda com algum outro comando?"

---

## Para skills individuais (não-root)

Listar apenas os sub-modos disponíveis para aquela skill específica:

```
{nome-da-skill} — {descricao curta}

Sub-modos disponíveis:
  /{modo1}  → [descrição do modo1]
  /{mode2}  → [descrição do modo2]
```

---

## Fallback para input não reconhecido

Se o usuário digita texto que não corresponde a nenhum modo conhecido, tratar como ideia inicial e rodetar automaticamente para `/new`:

> "Não reconheci esse comando. Tratando como nova ideia de skill..."

---

## Implementação técnica

1. Detectar se é invocation root (`/skill-builder`) ou skill individual (nome da skill)
2. Listar skills instaladas no diretório `.claude/skills/{nome-da-skill}/` se for skill individual
3. Para skills modulares, listar apenas os modos definidos no `{modo}.md` existentes
4. Para skill-builder root, sempre listar os 6 modos globais
5. Processar input do usuário baseado no menu exibido (new, name de skill, ou string desconhecida)

---

## Meta-sugestões do discovery mode

- **Skills instaladas**: se houver skills com nome semelhante ao que o usuário acabou de criar, sugerir reutilização
- **Skills sem uso**: se `_profile.md` lista skills criadas mas nenhuma foi invocada recentemente, sugerir review ou delete
- **Modos subutilizados**: se uma skill tem modos instalados mas o usuário só usa um, sugerir que outros modos estão disponíveis