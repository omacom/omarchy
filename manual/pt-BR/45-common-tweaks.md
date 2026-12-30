# Ajustes comuns

Estes são os pequenos ajustes que as pessoas mais costumam fazer na aparência do Omarchy. Para saber onde ficam os arquivos de configuração e como eles funcionam, consulte [arquivos de configuração](44-dotfiles.md).

De vez em quando, uma atualização do sistema precisa restaurar uma configuração ao seu estado original. Se isso acontecer, suas alterações não serão perdidas, mas sim colocadas em um arquivo `.bak.<timestamp>` ao lado do original.

Se você estragar alguma coisa, poderá restaurar uma configuração individual em _Atualizar > Configuração_ no menu do Omarchy (`Super + Space`). Se você estragar _tudo mesmo_, consulte [restaurando os padrões](44-dotfiles.md#resetting-to-the-defaults).

### Mostrar sempre todos os ícones da bandeja

Por padrão, os ícones da bandeja, como Dropbox, 1Password ou Steam, ficam ocultos atrás da seta de expansão da bandeja na barra superior, que os mostra quando você passa o cursor sobre ela. Se você quiser que eles fiquem visíveis o tempo todo, clique com o botão direito na seta de expansão para abrir o gerenciador de ícones da bandeja e fixe os ícones que deseja manter visíveis. Você também pode ocultar aqueles que nunca quer ver.

### Cantos arredondados das janelas

O design padrão do Omarchy usa cantos quadrados, mas, se você quiser suavizar um pouco isso, escolha _Aparência > Janelas > Cantos > Arredondados_ no menu do Omarchy ou execute `omarchy hyprland corners rounded`. _Tema_ volta para o que o tema usar.

Para escolher seu próprio raio, mantenha _Tema_ (`omarchy hyprland corners theme`), pois Arredondados e Agudos são carregados depois da sua configuração e a substituem. Em seguida, descomente o arredondamento em `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Remover os espaçamentos entre janelas

Em telas de laptop, algumas pessoas preferem não desperdiçar nenhum pixel com espaçamentos entre janelas (ou mesmo com uma barra superior, que você pode desativar com `Super + Shift + Space`). Desative todos os espaçamentos e bordas em _Aparência > Janelas > Desativar espaçamentos_ no menu do Omarchy, ou com `Super + Shift + Backspace`. Eles permanecerão desativados até você ativá-los novamente.

### Facilitando a visualização

O Omarchy tem algumas configurações para quando a tela está difícil de ler ou poluída demais:

- **Ampliar a tela inteira.** `Super + Ctrl + Z` aproxima onde está o ponteiro, e a visualização acompanha o ponteiro conforme você o move. Pressione novamente para ampliar mais, e `Super + Ctrl + Alt + Z` para voltar completamente.
- **Texto maior em tudo.** O painel de exibição na barra superior tem uma configuração de tamanho do texto que ajusta a escala do texto nos próprios menus e painéis do Omarchy, nos aplicativos e nos terminais, sem aumentar todo o resto. `omarchy display text size 16` faz isso a partir de um terminal, e `omarchy display text size reset` volta ao tamanho anterior.
- **Tudo maior.** `Super + /` aumenta a escala da tela em etapas e `Super + Alt + /` diminui. Consulte [monitores](34-monitors.md).
- **Sem movimento.** _Aparência > Desativar animações_ no menu do Omarchy desativa animações, desfoque e sombras.
- **Janelas sólidas.** _Aparência > Janelas > Opacidade > Opaco_ impede que qualquer coisa apareça por trás do que você está lendo.
- **Ditado em vez de digitar.** Mantenha `Right Alt` pressionado e fale. Consulte [ditado](15-text-extraction-dictation.md).

O Omarchy não vem com leitor de tela, teclado na tela nem teclas de aderência.
