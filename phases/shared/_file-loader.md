# Shared: _file-loader

Obter um arquivo de skill do usuário para análise. Usado por: `refine`, `review`, `migrate`.

O modo que invocar este shared deve informar:
- **{tipo}**: o que está sendo buscado (ex: "SKILL.md", "gem", "arquivo de skill")
- **{caminho_padrão}** (opcional): caminho a verificar silenciosamente antes de perguntar

---

## Fluxo

1. Se `{caminho_padrão}` foi fornecido, verificar se o arquivo existe.
   - Se existir: ler silenciosamente e confirmar ao usuário:
     > "Encontrei `{caminho_padrão}`. É esse o {tipo} que quer usar?"
   - Se não existir: pular para o passo 2.

2. Se nenhum arquivo foi localizado automaticamente, perguntar:
   > "Informe o caminho do {tipo} — ou cole o conteúdo diretamente aqui."

3. Se o usuário informar um caminho: ler com `Read`.
   Se colar o conteúdo: tratar como string em memória (sem arquivo em disco).

4. Confirmar internamente que o conteúdo foi carregado antes de prosseguir.
   Se o arquivo não existir no caminho informado: avisar e pedir novo caminho.
