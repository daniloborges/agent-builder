# Modo: debug — Extrair Raciocínio de uma Skill

Gerar um prompt estruturado para extrair o CoT de outra instância de Claude Code
sobre um comportamento específico — seja algo que não foi feito, foi feito a mais,
ou ocorreu diferente do esperado.

O output é gerado via script a partir de um template fixo (`templates/cot-debug.template.md`),
pronto para copiar e colar em outro chat.

---

## Fase 1 — Entender o comportamento

Perguntar:

> "O que você observou? Descreva o comportamento — pode ser algo que não aconteceu,
> algo inesperado, ou algo feito diferente do que esperava."

Se a descrição for vaga, ajudar a torná-la específica com uma pergunta de cada vez:
- "Em qual skill/modo isso aconteceu?"
- "O que você esperava que fosse feito?"
- "O que de fato ocorreu?"

Não avançar até ter uma descrição clara o suficiente para virar uma pergunta direta.

---

## Fase 2 — Formular a pergunta

Com base na descrição, propor uma pergunta em linguagem direta e neutra.
Exemplos de formulação adequada:

- "Por que você criou `pref.md` além de `_profile.md`?"
- "Por que `AGENTS.md` não foi gerado ao final da migração?"
- "Por que o modo de refinamento foi encerrado sem apresentar o scorecard?"

Confirmar com o usuário: "Essa pergunta captura o que você quer entender?"
Ajustar se necessário.

---

## Fase 3 — Gerar o prompt

Executar:

```bash
bash scripts/gen_cot_debug.sh "{pergunta confirmada}"
```

Exibir o output completo em bloco de código para copiar.

---

## Fase 4 — Encerrar

> "Cole esse prompt no chat onde a skill está rodando e traga a resposta de volta
> para analisarmos juntos."
