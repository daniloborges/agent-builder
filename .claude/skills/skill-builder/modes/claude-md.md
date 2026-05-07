# Modo: claude-md — Criar ou Melhorar CLAUDE.md / AGENTS.md

Guiar a criação ou melhoria de arquivos de configuração de projeto para Claude Code:
`CLAUDE.md` (instruções para o Claude no projeto) e `AGENTS.md` (instruções multi-agente).

---

## Fase 0 — Entender o Contexto

Verificar silenciosamente:
1. Existe `CLAUDE.md` no diretório atual? Se sim, ler.
2. Existe `AGENTS.md`? Se sim, ler.
3. Existe `package.json`, `pyproject.toml` ou `Cargo.toml`? Ler para entender a stack.

Com base nisso, determinar:
- **Criar do zero:** nenhum dos arquivos existe
- **Melhorar:** arquivo existe mas está incompleto ou desatualizado
- **Criar AGENTS.md:** CLAUDE.md existe, mas não há instruções multi-agente

Informar ao usuário o que foi encontrado e confirmar o objetivo.

---

## O que é CLAUDE.md

`CLAUDE.md` é lido automaticamente pelo Claude Code no início de cada sessão no projeto.
É o lugar onde você documenta:
- O que é o projeto e como funciona
- Comandos essenciais (build, test, lint)
- Convenções de código que o Claude deve seguir
- Arquivos críticos que o Claude deve conhecer
- O que o Claude NÃO deve fazer (restrições)

**Não é** um lugar para lógica de skill ou instruções de tarefa específica — isso vai em skills.

---

## Estrutura Recomendada de CLAUDE.md

```markdown
# {Nome do Projeto}

## O que é
[1-2 frases sobre o projeto]

## Comandos essenciais
[build, test, lint, dev server — os que o Claude vai precisar]

## Arquitetura
[estrutura de pastas e o que fica onde]

## Convenções
[estilo de código, padrões, decisões importantes]

## Restrições
[o que o Claude não deve fazer neste projeto]

## Contexto adicional
[qualquer coisa não óbvia que o Claude precisa saber]
```

---

## Fase 1 — Se Criando do Zero

### 1a. Entender o projeto
Se não leu nada útil nos arquivos, perguntar:

> "Em uma frase: o que este projeto faz?"

Depois:
- Stack e linguagem principal (se não detectada)
- Comandos de build/test (se não encontrados)
- Qualquer convenção não óbvia

### 1b. Gerar rascunho
Com as informações coletadas, gerar um CLAUDE.md completo e apresentar para revisão.

### 1c. Confirmar e criar
Após aprovação, criar o arquivo com `Write`.

---

## Fase 2 — Se Melhorando Existente

Analisar o CLAUDE.md atual contra a estrutura recomendada:

| Seção | Status | O que falta |
|-------|--------|-------------|
| O que é | ✓/⚠/✗ | |
| Comandos | ✓/⚠/✗ | |
| Arquitetura | ✓/⚠/✗ | |
| Convenções | ✓/⚠/✗ | |
| Restrições | ✓/⚠/✗ | |

Trabalhar uma seção por vez. Perguntar o que está faltando se a informação não está disponível no projeto.

Aplicar mudanças diretamente com `Edit` após confirmação.

---

## Fase 3 — AGENTS.md (se solicitado)

`AGENTS.md` é para ambientes multi-agente (Codex, OpenCode, etc.) e segue convenção similar.
O career-ops usa `@AGENTS.md` no CLAUDE.md como referência cruzada.

Se o usuário quer criar AGENTS.md:
1. Verificar se CLAUDE.md referencia `@AGENTS.md`
2. Criar AGENTS.md com as instruções específicas para agentes
3. Adicionar referência no CLAUDE.md se ainda não existe

---

## Fase 4 — Dicas Finais

Após criar/atualizar:

> "Algumas práticas recomendadas para manter o CLAUDE.md útil:
> - Atualize sempre que mudar comandos de build ou convenções importantes
> - Mantenha curto — Claude lê tudo a cada sessão, então relevância > completude
> - Skills são para lógica de tarefa; CLAUDE.md é para contexto de projeto
> 
> Quer que eu adicione alguma skill instalada no projeto ao CLAUDE.md para que o Claude saiba que elas existem?"
