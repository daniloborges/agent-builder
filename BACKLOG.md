# Backlog — agent-builder

Funcionalidades planejadas para versões futuras. Gerenciado pelo agent-builder.

---

## Pendente

### ~~upgrade~~ — CONCLUÍDO → `phases/planning/upgrade.md`

### upgrade — Atualizar skills/agentes gerados contra nova versão do agent-builder
**Contexto:** ao evoluir o agent-builder (novas boas práticas, novos templates, novos checks),
poder rodar `/ab upgrade` em uma skill ou agente existente para que ele:
1. Leia a versão atual da skill/agente
2. Compare contra os padrões da versão atual do agent-builder
3. Identifique gaps (módulos novos não usados, checks ausentes, padrões desatualizados)
4. Proponha e aplique as melhorias — orquestrando Planejamento → Criação → Testes internamente

**Localização na nova arquitetura:** `phases/planning/upgrade.md`
Parente de `refine.md` — diferença: gatilho é a versão do agent-builder, não input do usuário.

**Por que importa:** melhorias do agent-builder não se propagam automaticamente para artefatos
já criados. O upgrade fecha esse ciclo.

**Pré-requisito (registrar como dependência):** skills e agentes gerados precisam registrar
a versão do agent-builder com que foram criados (ex: campo `metadata.ab-version` no SKILL.md
ou campo equivalente no AGENTS.md). Sem baseline, não há delta para comparar.

### backlog-por-skill — Rastrear evoluções planejadas por skill/agente gerado
**Contexto:** ao criar ou migrar uma skill/agente, itens fora do escopo imediato são
identificados mas hoje se perdem. Os quality checks já estão planejados para capturá-los —
falta o destino e o fluxo de consumo.

**Localização na nova arquitetura:**
- Captura: quality checks ao final de cada fase (já planejado) → grava em `BACKLOG.md` da skill gerada
- Armazenamento: `BACKLOG.md` dentro de cada skill/agente gerado (o agent-builder já usa esse padrão)
- Consulta/triagem: novo modo `phases/planning/backlog.md`
- Acionamento: roteia para `refine`, `upgrade` ou `new` conforme o item

**O que criar:**
1. `phases/planning/backlog.md` — consulta, priorização e roteamento de itens
2. `templates/backlog-item.template.md` — formato padronizado (título, contexto, fase de origem, prioridade)
3. Ajuste nos quality checks de cada fase para gravar no `BACKLOG.md` da skill com o template

**Referência:** o próprio `BACKLOG.md` do agent-builder é o template de fato — extrair dele.

**Por que importa:** fecha o ciclo de melhoria contínua. A responsabilidade de evoluir
uma skill fica no agent-builder, não perdida em memória externa.

### NOVAS De review
  ---                                                                                                        
  [1] Critério do automation radar está incompleto
  _automation-radar.md define candidatos a script como "ações que o usuário executa via terminal". Não cobre 
  operações que o Claude executa via Bash repetidamente — que também se beneficiam de scripts pelo custo de 
  tokens e pela confiabilidade de execução. Contradiz o princípio do _shared.md ("scripts sempre preferíveis 
  a lógica inline").                                                                                        
                                                                                                             
  Sugestão: adicionar uma segunda categoria no radar — "operações que o Claude executa via Bash com lógica de
   2+ passos em modos recorrentes".                                                                          
   
  ---                                                                                                        
  [2] refine.md não inclui o automation radar na Fase 1
  O arquivo diz para executar _meta-checks.md e _skill-analysis.md em paralelo. O _automation-radar.md lista 
  refine como um de seus casos de uso, mas não está no fluxo — causou a omissão nessa sessão.               
                                                                                                             
  Sugestão: incluir _automation-radar.md como terceira análise paralela na Fase 1 do refine.md.
                                                                                                             
  ---             
  [3] Argumento de custo de tokens não está documentado como critério de design                              
  O raciocínio "script economiza tokens em execuções futuras" é valioso mas não está em nenhum lugar da
  skill. Fica implícito no princípio de "scripts preferíveis a lógica inline" sem explicar o porquê — o que
  enfraquece a aplicação do critério.                                                                        
                                     
  Sugestão: adicionar uma linha explicativa em _shared.md ou no radar: "Scripts são preferíveis a lógica     
  inline não só por manutenção, mas porque eliminam o custo de recompor a lógica a cada execução via Bash."  
   
  ---  
---

## Concluído

<!-- mover itens aqui quando implementados -->
