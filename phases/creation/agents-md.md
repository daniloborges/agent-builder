# Modo: agents-md — Criar ou Melhorar AGENTS.md e arquivos de plataforma

Guiar a criação de documentação de agente seguindo o padrão unificado emergente da indústria:

- **`AGENTS.md`** — arquivo principal, agnóstico de plataforma, lido por Claude Code, Codex, Gemini, OpenCode, Qwen, Copilot, Kimi
- **`CLAUDE.md`** — opcional, somente para comportamentos específicos do Claude Code (ex: referências a skills, hooks, permissões)
- **`GEMINI.md`** — opcional, somente para o Gemini
- **`AGENTS.md` em subpastas** — para instruções específicas de módulos do projeto

O career-ops usa exatamente este padrão: AGENTS.md tem toda a lógica, CLAUDE.md só tem `@AGENTS.md`.

---

## Fase 0 — Reconhecimento do Contexto

Verificar silenciosamente:
1. Existe `AGENTS.md`? Ler se sim.
2. Existe `CLAUDE.md`? Ler se sim.
3. Existe `GEMINI.md` ou outro arquivo de plataforma? Ler se sim.
4. `package.json`, `pyproject.toml`, `Cargo.toml`, `go.mod`? Ler para detectar stack.
5. Estrutura de pastas de alto nível (não recursiva).

Determinar situação e informar o usuário:

| Situação encontrada | O que propor |
|---------------------|--------------|
| Nenhum arquivo existe | Criar AGENTS.md do zero |
| Só CLAUDE.md existe | Migrar conteúdo para AGENTS.md + simplificar CLAUDE.md |
| AGENTS.md existe mas incompleto | Melhorar AGENTS.md |
| AGENTS.md existe e está bom | Verificar se arquivos de plataforma estão corretos |

---

## O que é AGENTS.md

`AGENTS.md` é lido por qualquer agente de IA que siga o padrão aberto. É o lugar para:

- O que é o projeto e seu propósito
- Comandos essenciais (build, test, lint, dev)
- Arquitetura e estrutura de arquivos
- Convenções de código e padrões do projeto
- Contratos de dados críticos (o que nunca deve ser sobrescrito, o que pode ser atualizado)
- Regras de comportamento do agente específicas do domínio
- Restrições e comportamentos proibidos

**Não vai no AGENTS.md:**
- Configurações específicas de uma plataforma (hooks do Claude Code, permissões, etc.)
- Lógica de skill ou instrução de tarefa específica

---

## Estrutura Recomendada de AGENTS.md

```markdown
# {Nome do Projeto}

## Visão Geral
[O que é, para que serve, quem usa]

## Comandos Essenciais
[build, test, lint, dev — os que qualquer agente vai precisar]

## Arquitetura
[estrutura de pastas e o que fica onde]

## Contratos de Dados (se relevante)
[o que nunca deve ser sobrescrito, separação sistema/usuário]

## Convenções
[estilo de código, padrões, decisões importantes não óbvias]

## Comportamento do Agente
[regras específicas do domínio: quando perguntar, quando agir, o que nunca fazer]

## Contexto Adicional
[qualquer coisa não óbvia que o agente precisa saber]
```

---

## Estrutura dos Arquivos de Plataforma

### CLAUDE.md (mínimo recomendado)
```markdown
@AGENTS.md
<!-- Adicione aqui apenas o que é específico do Claude Code -->
```

Acrescentar ao CLAUDE.md apenas:
- Referências a skills instaladas (ex: `/career-ops`, `/agent-builder`)
- Configurações de hooks específicas
- Comportamentos do Claude Code que não se aplicam a outros agentes

### GEMINI.md (se o projeto usa Gemini)
```markdown
@AGENTS.md
<!-- Adicione aqui apenas o que é específico do Gemini -->
```

---

## Fase 1 — Criação do AGENTS.md (se não existe ou está incompleto)

### 1a. Coletar informações que não foram detectadas automaticamente

Se a stack foi detectada, confirmar rapidamente. Perguntar apenas o que está faltando:

> "Detectei que é um projeto {stack}. Só preciso de mais dois pontos:
> 1. Quais são os comandos de build/test que qualquer agente deve saber?
> 2. Há alguma regra de comportamento não óbvia — algo que um agente poderia fazer errado sem saber?"

### 1b. Gerar rascunho completo

Gerar o AGENTS.md baseado no que foi coletado. Apresentar para revisão antes de criar.

### 1c. Criar o arquivo

Criar com `Write` após aprovação.

---

## Fase 2 — Migração de CLAUDE.md para AGENTS.md (se CLAUDE.md existe)

Analisar o CLAUDE.md atual e classificar cada seção:

| Seção | Destino |
|-------|---------|
| Comandos, arquitetura, convenções | → AGENTS.md |
| Skills do Claude Code, hooks | → CLAUDE.md (manter) |
| Regras genéricas de comportamento | → AGENTS.md |
| Referências específicas do Claude | → CLAUDE.md (manter) |

Apresentar o plano de migração. Após confirmação:
1. Criar/atualizar AGENTS.md com o conteúdo universal
2. Substituir CLAUDE.md por versão mínima com `@AGENTS.md` + o que é específico do Claude

---

## Fase 3 — Verificação de Coerência entre Arquivos

Após criar/atualizar, verificar:

- CLAUDE.md começa com `@AGENTS.md`?
- AGENTS.md tem tudo que estava no CLAUDE.md (exceto específicos)?
- Há contradições entre AGENTS.md e arquivos de plataforma?
- Subpastas do projeto precisam de AGENTS.md próprio?

Apresentar qualquer inconsistência encontrada.

---

## Fase 4 — AGENTS.md em Subpastas (opcional)

Para projetos com módulos muito distintos (ex: `/backend` e `/frontend` com stacks diferentes):

> "Quer criar AGENTS.md específico para alguma subpasta? Agentes leem o mais próximo do arquivo em que estão trabalhando."

Se sim, guiar a criação focada nas especificidades daquele módulo.

---

## Fase 5 — Próximos Passos

Após criar/atualizar:

> "Dicas para manter o AGENTS.md útil:
> - Atualize quando mudar comandos de build ou convenções importantes
> - Mantenha conciso — qualidade > quantidade, agentes leem tudo
> - Lógica de tarefa e instrução de skill ficam nas skills, não aqui
>
> Quer que eu adicione uma referência às suas skills instaladas no CLAUDE.md?"
