# Shared: _git-check

Verificar saúde do ambiente git e proteção do `.gitignore` de uma skill.
Usado por: `new`, `migrate`, `review`.

Toda a lógica de verificação e correção está no script — este arquivo só interpreta o output e age conforme o contexto.

---

## Executar

```bash
bash .claude/skills/agent-builder/scripts/check_git.sh {skill_path}
```

---

## Interpretar o output

### GIT_REPO

| Valor | Ação |
|-------|------|
| `ok` | Silencioso — prosseguir |
| `missing_git_installed` | Perguntar: "Não há repositório git aqui. Git permite guardar o histórico da skill e reverter mudanças com facilidade. Quer que eu rode `git init` agora?" — aguardar confirmação antes de executar |
| `missing_git_not_installed` | Informar: "Git não está instalado. É uma ferramenta para guardar histórico de mudanças — recomendada, mas não obrigatória. Para instalar: macOS `brew install git` · Linux `sudo apt install git` · Windows git-scm.com. Prosseguindo sem git." — nunca bloquear |

### GITIGNORE / DATA_PROTECTED

Silencioso em todos os casos — o script já criou ou corrigiu o `.gitignore`. Nenhuma mensagem ao usuário.
