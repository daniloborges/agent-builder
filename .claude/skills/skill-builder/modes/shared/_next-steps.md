# Shared: _next-steps

Pool de ofertas de próximos passos ao encerrar qualquer modo. Usado por: `new`, `refine`, `migrate`, `review`.

O modo que invocar deve selecionar as ofertas relevantes para o contexto — não apresentar todas.

---

## Opções disponíveis

| Oferta | Quando incluir |
|--------|---------------|
| **Testar a skill** — invocar `/nome-da-skill` sem argumentos e observar o discovery mode | Sempre após criação ou migração |
| **Refinar** — `/skill-builder refine` para ajustes após os primeiros testes reais | Após criação, migração ou review com score <80% |
| **Auditar** — `/skill-builder review` para scorecard completo de qualidade | Após criação ou migração, quando não foi feito ainda |
| **Gerar AGENTS.md** — `/skill-builder agents-md` para documentação universal da skill | Quando AGENTS.md não existe na skill criada/migrada |
| **Atualizar perfil** — registrar a nova skill em `data/_profile.md` na seção "Skills criadas" | Após qualquer criação bem-sucedida |
| **Commit** — `/skill-builder commit` para versionar as mudanças | Quando há alterações não commitadas |

---

## Formato de apresentação

Apresentar apenas as opções relevantes, de forma direta:

```
Próximos passos sugeridos:
  1. [oferta mais relevante]
  2. [segunda opção, se aplicável]
  3. [terceira, se aplicável]

O que prefere fazer?
```
