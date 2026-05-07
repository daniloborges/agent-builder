# Modo: release — Publicar Versão

Marcar e publicar uma versão da skill: bump de versão, empacotamento em `dist/` e commit com tag git.

> **Nota:** O formato `.skill` (zip) é uma convenção própria para distribuição local e compartilhamento.
> O padrão oficial do ecossistema agentskills é o diretório com `SKILL.md` — distribuição real é via git/GitHub.

---

## Pergunta inicial (se tipo não fornecido)

Se o usuário não especificou `major`, `minor` ou `patch`, perguntar:

> "Que tipo de release?
>   **patch** (+0.0.1) — correção, typo ou ajuste de documentação
>   **minor** (+0.1.0) — nova funcionalidade, modo melhorado (padrão)
>   **major** (+1.0.0) — novo modo ou mudança breaking na interface"

## Quando usar cada tipo

| Tipo | Quando publicar | Exemplos |
|------|----------------|---------|
| `patch` | Correções e ajustes pequenos | Typo no scorecard, critério errado, doc |
| `minor` | Nova funcionalidade em modo existente, novo script | Modos commit/release, onboarding |
| `major` | Novo modo, mudança breaking, refatoração do router | Adição de modo evaluate, mudança na interface |

## Execução

```bash
bash scripts/release.sh [major|minor|patch]
```

Exibir o output completo ao usuário. O script:
1. Lê a versão atual do `CHANGELOG.md`
2. Incrementa conforme o tipo
3. Insere entrada nova no topo do `CHANGELOG.md`
4. Cria `dist/{nome}-{versão}.skill` (zip sem dados do usuário)
5. Commita com mensagem `release({nome}): v{versão}`
6. Cria tag git `{nome}/v{versão}`

## Após o release

Sugerir ao usuário:
> "Edite a entrada `v{versão}` no CHANGELOG.md para adicionar notas desta versão.
> Para distribuir: compartilhe o repositório git ou o arquivo `dist/{nome}-{versão}.skill`."
