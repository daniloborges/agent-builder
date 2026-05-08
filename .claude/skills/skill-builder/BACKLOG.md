# Backlog — skill-builder

Funcionalidades planejadas para versões futuras. Gerenciado pelo skill-builder.

---

## Pendente

### upgrade — Atualizar skills existentes contra nova versão do skill-builder
**Contexto:** ao evoluir o skill-builder (novas boas práticas, novos shared modules, novos checks),
poder rodar `/skill-builder upgrade` em uma skill existente para que ele:
1. Leia a versão atual da skill
2. Compare contra as configurações e padrões da versão atual do skill-builder
3. Identifique gaps (checks ausentes, shared modules não utilizados, scripts que deveriam existir)
4. Proponha as melhorias aplicáveis, uma a uma

**Por que importa:** hoje as melhorias do skill-builder não se propagam automaticamente para skills
já criadas. O upgrade mode fecha esse ciclo.

**Dependências:** requer que as skills tenham versionamento registrado para comparação de delta.

---

## Concluído

<!-- mover itens aqui quando implementados -->
