# Ajustes comuns

Essas são as pequenas mudanças que as pessoas mais costumam fazer no visual do Omarchy. Para saber onde ficam os arquivos de configuração e como eles funcionam, veja [arquivos de configuração](44-dotfiles.md).

Ocasionalmente, uma atualização do sistema precisa restaurar uma configuração ao seu estado original. Se isso acontecer, suas alterações não são perdidas, mas colocadas em um arquivo `.bak.<timestamp>` ao lado do original.

Se você estragar alguma coisa, pode restaurar uma configuração individual via _Update > Config_ no menu do Omarchy (`Super + Space`). Se você _realmente_ estragar tudo, veja [redefinindo para os padrões](44-dotfiles.md#resetting-to-the-defaults).

### Mostrar todos os ícones da bandeja o tempo todo

Por padrão, os ícones da bandeja, como Dropbox, 1Password ou Steam, ficam ocultos atrás da seta expansora da bandeja na barra superior, que os revela quando você passa o cursor sobre ela. Se quiser deixá-los expostos o tempo todo, clique com o botão direito na seta expansora para abrir o gerenciador de ícones da bandeja e fixe os ícones que deseja manter visíveis. Você também pode ocultar aqueles que nunca quer ver.

### Cantos de janela arredondados

O design padrão do Omarchy é de cantos quadrados, mas se você quiser suavizar um pouco isso, escolha _Appearance > Windows > Window Corners > Rounded Corners_ no menu do Omarchy, ou execute `omarchy hyprland corners rounded`. _Theme Corners_ volta para o que o tema usar.

Para escolher seu próprio raio, permaneça em _Theme Corners_ (`omarchy hyprland corners theme`), já que Rounded e Sharp são carregados depois da sua configuração e a sobrescrevem. Em seguida, descomente rounding em `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Remover espaços entre janelas

Em telas de laptop, algumas pessoas preferem não desperdiçar nenhum pixel com espaços entre janelas (ou até com uma barra superior, que você pode desativar com `Super + Shift + Space`). Desative todos os espaços e bordas com _Appearance > Windows > Window Gaps Off_ no menu do Omarchy, ou `Super + Shift + Backspace`. Eles permanecem desativados até você ativá-los novamente.

### Tornando as coisas mais fáceis de ver

O Omarchy tem algumas configurações para quando a tela está difícil de ler ou muito poluída:

- **Ampliar a tela inteira.** `Super + Ctrl + Z` amplia onde o ponteiro está, e a visualização segue o ponteiro conforme você se move. Pressione novamente para ampliar mais, e `Super + Ctrl + Alt + Z` para voltar tudo.
- **Texto maior em tudo.** O painel de exibição na barra superior tem uma configuração de tamanho de texto que dimensiona o texto nos próprios menus e painéis do Omarchy, nos aplicativos e nos terminais, sem deixar todo o resto maior. `omarchy display text size 16` faz isso a partir de um terminal, e `omarchy display text size reset` volta.
- **Tudo maior.** `Super + /` aumenta o dimensionamento da tela em etapas e `Super + Alt + /` diminui em etapas. Veja [monitores](34-monitors.md).
- **Sem movimento.** _Appearance > Animations Off_ no menu do Omarchy desativa animações, desfoque e sombras.
- **Janelas sólidas.** _Appearance > Windows > Window Opacity > Opaque Windows_ não deixa nada aparecer através do que você está lendo.
- **Ditado em vez de digitação.** Segure `Right Alt` e fale. Veja [ditado](15-text-extraction-dictation.md).

O Omarchy não vem com leitor de tela, teclado na tela ou teclas de aderência.
