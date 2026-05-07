# Modo: refine — Refinamento Interativo de SKILL.md

Analisar um SKILL.md existente e guiar melhorias de forma interativa, uma por vez.

---

## Fase 0 — Obter o SKILL.md

Perguntar:

> "Cole o conteúdo do SKILL.md que quer refinar — ou informe o caminho do arquivo."

Se o usuário fornecer um caminho, ler o arquivo diretamente com `Read`.

---

## Fase 1 — Verificação de Coerência + Análise Silenciosa

### 1a. Meta-Sugestões Automáticas

Após ler o SKILL.md, verificar proativamente contra as seguintes regras e perguntar se detectado:

| Problema detectado | Meta-sugestão |
|-------------------|--------------|
| Sem regra de encerramento clara no fluxo principal | "Esta skill conversa com o usuário. Sugiro adicionar: 'nunca termine antes de perguntar o próximo passo ou confirmar a ação seguinte.'" |
| Tarefa complexa sem CoT explícito (especialmente em fluxos de decisão) | "Se o Claude precisa tomar decisões difíceis ou processar informação complexa, sugiro incluir chain-of-thought: 'Primeira explique o seu raciocínio, depois aja.'" |
| Exemplos específicos (few-shot) em cenários repetitivos não documentados | "Se este comportamento já foi resolvido antes na skill, sugiro adicionar 1-2 exemplos concretos para garantir consistência em casos similares." |
| Conhecimento de domínio hardcoded que pode mudar | "Este conhecimento específico da skill parece estático. Sugiro manter em um arquivo separado (`context.md` ou similar) para facilitar atualizações." |
| Fluxo principal com 5+ passos sequenciais | "Notei um fluxo longo e linear. Sugiro dividir em modos separados ou adicionar verificação de progressão para não travar o usuário." |
| Sem validação de arquivos antes de operações críticas | "Esta skill cria/edita/arquivos importantes. Sugiro adicionar validação no início: 'antes de fazer X, verificarei que o arquivo Y está presente e formatado corretamente.'" |
| Separação sistema/usuário não clara (em skills com _profile) | "Dados do usuário (_profile.md) estão misturados com regras universais. Sugiro separar: lógica imutável em `_shared.md` + dados pessoais em `_profile.md`." |

Após apresentar as meta-sugestões (se houver), perguntar:

> "Identifiquei {n} oportunidades. Aplicando as que você confirma, prosseguo para a análise detalhada."

### 1b. Análise Silenciosa (continua o padrão anterior)

Analisar o SKILL.md contra estes critérios antes de responder:

| Dimensão | O que verificar |
|----------|----------------|
| Frontmatter | name, description, arguments, hint presentes e corretos |
| Clareza do router | Todos os modos têm triggers definidos? Há ambiguidade? |
| Comportamento de inicialização | A skill sabe o que fazer nos primeiros segundos? |
| Fluxo principal | Os passos são claros, ordenados e completos? |
| Pontos de decisão | O Claude sabe o que decidir e com base em quê? |
| Output | Formato de saída está especificado? Usa `Write` quando deveria? |
| Edge cases | O que acontece se um arquivo não existe? Se o input é inválido? |
| Coerência interna | Há contradições entre seções? |
| Complexidade adequada | Simples demais para o propósito, ou complexa demais sem necessidade? |

---

## Fase 2 — Apresentar Diagnóstico

Apresentar as áreas identificadas, priorizadas por impacto:

```
Análise do SKILL.md: {nome}

Prioridade alta:
  1. [problema e por que importa]
  2. ...

Prioridade média:
  3. [problema e por que importa]
  ...

Pontos positivos:
  - [o que está bem — não mudar]
```

Perguntar: "Por onde quer começar?"

---

## Fase 3 — Trabalhar uma Sugestão por Vez

Para cada melhoria, apresentar no formato:

**O problema:**
[descrição clara de o que está errado ou incompleto]

**Impacto:**
[como isso afeta o comportamento do Claude quando a skill é invocada]

```diff
- linha original (ou ausente)
+ linha melhorada (ou adicionada)
```

**Comportamento antes:** [o que acontecia]
**Comportamento depois:** [o que passa a acontecer]

Perguntar: "Aplicar esta mudança e seguir para a próxima?"

**Verificação de coerência:** antes de sugerir cada mudança, verificar se ela cria conflito em outra parte do arquivo. Se sim, apresentar os dois pontos juntos.

---

## Fase 4 — Aplicar as Mudanças

Após confirmação do usuário para cada sugestão:

- Se o usuário forneceu caminho: editar o arquivo diretamente com `Edit`
- Se colou o conteúdo: manter versão atualizada acumulada na memória da conversa

Ao final de todas as sugestões discutidas, apresentar o SKILL.md completo atualizado em bloco de código `text`.

Perguntar: "Quer que eu salve o arquivo atualizado? Se sim, em qual caminho?"

---

## Fase 5 — Próximos Passos

Oferecer:
- "Quer fazer uma revisão final com `/skill-builder review`?"
- "Quer que eu atualize seu `_profile.md` com as lições aprendidas deste refinamento?"
