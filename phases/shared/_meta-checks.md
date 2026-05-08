# Shared: _meta-checks

Verificações proativas de qualidade aplicadas a qualquer skill ou gem antes de criar, refinar ou migrar.
Usado por: `new`, `refine`, `migrate`.

O conteúdo a analisar já deve estar carregado em contexto ao invocar este shared.

---

## Verificações

Para cada item abaixo, verificar se o problema existe. Acumular os que falharem.

| # | Problema | Impacto | Sugestão |
|---|----------|---------|----------|
| 1 | Skill conversacional sem regra de encerramento ("nunca termine sem pergunta/próximo passo") | Conversa termina abruptamente, usuário fica perdido | Adicionar regra explícita de encerramento no fluxo principal |
| 2 | Tarefa cognitivamente complexa (3+ decisões encadeadas) sem CoT explícito | Claude pode agir de forma imprevisível em casos-limite | Incluir chain-of-thought: "explique o raciocínio antes de agir" |
| 3 | Padrão de output repetido em 3+ cenários sem exemplo concreto | Comportamento inconsistente entre invocações | Adicionar 1-2 exemplos few-shot do formato esperado |
| 4 | Conhecimento de domínio volumoso ou mutável hardcoded nas instruções | Difícil atualizar; prompt cresce sem controle | Mover para arquivo lido em runtime (`context.md`, `knowledge.md`) |
| 5 | 3+ fluxos distintos sem separação em modos | Manutenção difícil; instruções se misturam | Sugerir estrutura modular com `modes/` e `_shared.md` |
| 6 | Arquivos necessários não verificados no início | Falhas silenciosas ou comportamento incorreto | Adicionar verificação explícita com guia de erro claro |
| 7 | Dados do usuário misturados com lógica do sistema | Risco de sobrescrever preferências; dificulta atualizações | Separar: lógica em `_shared.md`, dados em `data/_profile.md` |
| 8 | Linguagem passiva nos fluxos de instrução | Claude interpreta como sugestão, não diretiva | Reescrever em voz ativa: "Leia X", "Verifique Y", "Pergunte Z" |
| 9 | CTA ambígua — consequência de confirmar não está clara | Usuário não sabe o que vai acontecer | Tornar explícito: "Se confirmar, farei X e depois Y" |
| 10 | Lógica idêntica duplicada em 2+ modos | Mudança futura exige editar múltiplos arquivos | Extrair para `phases/shared/` |
| 11 | Output recorrente com formato fixo sem template | Inconsistência entre gerações | Criar template em `assets/` |
| 12 | Ação repetitiva sem script | Usuário precisa executar manualmente toda vez | Criar script em `scripts/` |

---

## Apresentação

Após verificar todos os itens, apresentar apenas os que falharam:

```
Identifiquei {n} oportunidades antes de prosseguir:

  [{#}] {Problema} — {Sugestão em uma linha}
  ...

Aplicar as que você confirmar. Responda com os números ou "todos" / "nenhum".
```

Só prosseguir com o fluxo principal após essa confirmação.
Se nenhum problema for encontrado, prosseguir silenciosamente.
