# Shared: _automation-radar

Identificar oportunidades de automação e templates em uma skill ou gem sendo criada/migrada.
Usado por: `new`, `migrate`, `refine`, `review`.

**Auto-aplicação:** este radar vale também para o conteúdo que o skill-builder cria. Ao escrever um arquivo de modo ou shared, verificar: há lógica condicional bash que seria mais confiável como script? Há formato de output fixo que deveria ser template em `assets/`? Em caso positivo, criar o script/template e referenciar no markdown.

O conteúdo a analisar já deve estar em contexto.

---

## O que detectar

### Scripts (`scripts/`)
Candidatos a script são ações que o usuário executa repetidamente via terminal:

| Sinal no conteúdo | Script sugerido |
|-------------------|----------------|
| Sequência de comandos git sempre igual | `commit.sh` ou similar |
| Build/deploy com flags específicas do projeto | `build.sh`, `deploy.sh` |
| Validação ou lint com configuração local | `validate.sh` |
| Setup inicial que todo colaborador repete | `setup.sh` ou `onboarding.sh` |
| Geração de estrutura de arquivos | `scaffold_{entidade}.sh` |

### Templates (`assets/`)
Candidatos a template são outputs com estrutura fixa que variam só no conteúdo:

| Sinal no conteúdo | Template sugerido |
|-------------------|------------------|
| Skill gera sempre o mesmo tipo de documento | `{documento}.template.md` |
| Formato de output descrito inline no SKILL.md | Extrair para `assets/` e referenciar |
| Perfil de usuário ou configuração inicial | `_profile.template.md` |
| Email, relatório, PR description com estrutura fixa | `{tipo}.template.md` |

---

## Apresentação

Se detectar pelo menos uma oportunidade, apresentar após as meta-checks:

```
Identifiquei oportunidades de automação:

  Scripts:
    - {nome_sugerido}.sh — {o que automatiza}
    ...

  Templates:
    - {nome_sugerido}.template.md — {o que padroniza}
    ...

Criar esses arquivos agora junto com a skill?
```

Se nenhuma oportunidade for detectada, prosseguir silenciosamente.
