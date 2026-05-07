# Modo: commit — Comitar Mudanças

Registrar e comitar o estado atual da skill no git.

---

## Execução

Rodar o script passando a mensagem do usuário (se houver):

```bash
bash scripts/commit.sh ["mensagem opcional"]
```

Exibir o output diretamente ao usuário.

## Interpretação do output

| Prefixo | Ação |
|---------|------|
| `committed:` | Sucesso — informar a mensagem do commit |
| `no-changes:` | Nada a comitar — informar e encerrar |
| `no-git:` | Sem repositório git — informar e encerrar |

## Mensagem personalizada

Se o usuário forneceu texto após `commit` (`/skill-builder commit "minha mensagem"`),
passar como argumento ao script. Caso contrário, o script gera a mensagem automaticamente
baseado nos arquivos modificados e na versão atual do CHANGELOG.
