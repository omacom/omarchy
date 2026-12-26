# Ajustes comuns

Estas são as pequenas alterações que as pessoas fazem com mais frequência ao aspeto do Omarchy. Para saber onde estão os ficheiros de configuração e como funcionam, consulte [ficheiros de configuração](44-dotfiles.md).

De vez em quando, uma atualização do sistema tem de repor uma configuração no seu estado original. Se isso acontecer, as suas alterações não se perdem, mas ficam guardadas num ficheiro `.bak.<timestamp>` ao lado do original.

Se estragar alguma coisa, pode repor uma configuração individual através de _Update > Config_ no menu do Omarchy (`Super + Space`). Se _realmente_ estragar tudo, consulte [repor os valores predefinidos](44-dotfiles.md#resetting-to-the-defaults).

### Mostrar sempre todos os ícones da bandeja

Por omissão, os ícones da bandeja, como o Dropbox, o 1Password ou o Steam, estão escondidos atrás da seta de expansão da bandeja na barra superior, que os revela quando passa o cursor por cima dela. Se quiser mantê-los sempre visíveis, clique com o botão direito na seta de expansão para abrir o gestor de ícones da bandeja e, em seguida, fixe os ícones que quer manter visíveis. Também pode ocultar aqueles que nunca quer ver.

### Cantos das janelas arredondados

O design predefinido do Omarchy é de cantos quadrados, mas, se quiser suavizá-lo um pouco, escolha _Appearance > Windows > Corners > Rounded_ no menu do Omarchy ou execute `omarchy hyprland corners rounded`. _Theme_ volta àquilo que o tema utilizar.

Para escolher o seu próprio raio, mantenha-se em _Theme_ (`omarchy hyprland corners theme`), uma vez que Rounded e Sharp são carregados depois da sua configuração e a substituem. Em seguida, retire o comentário de rounding em `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Remover os espaços entre janelas

Nos ecrãs dos computadores portáteis, algumas pessoas preferem não desperdiçar nenhum pixel com espaços entre janelas (ou mesmo com uma barra superior, que pode desativar com `Super + Shift + Space`). Desative todos os espaços e contornos com _Appearance > Windows > Gaps Off_ no menu do Omarchy ou com `Super + Shift + Backspace`. Ficam desativados até os voltar a ativar.

### Tornar as coisas mais fáceis de ver

O Omarchy tem algumas definições para quando o ecrã é difícil de ler ou está demasiado ocupado:

- **Ampliar todo o ecrã.** `Super + Ctrl + Z` amplia a zona onde está o ponteiro e a vista segue o ponteiro à medida que o move. Prima-o novamente para ampliar mais e `Super + Ctrl + Alt + Z` para voltar a afastar tudo.
- **Texto maior em todo o lado.** O painel de visualização na barra superior tem uma definição de tamanho do texto que ajusta a escala do texto nos próprios menus e painéis do Omarchy, nas aplicações e nos terminais, sem aumentar tudo o resto. `omarchy display text size 16` faz isso a partir de um terminal e `omarchy display text size reset` repõe o tamanho.
- **Tudo maior.** `Super + /` aumenta a escala de visualização um nível e `Super + Alt + /` diminui-a um nível. Consulte [monitores](34-monitors.md).
- **Sem movimento.** _Appearance > Animations Off_ no menu do Omarchy desativa as animações, o desfoque e as sombras.
- **Janelas opacas.** _Appearance > Windows > Opacity > Opaque_ faz com que nada se veja através da janela, por trás daquilo que está a ler.
- **Ditado em vez de escrever.** Mantenha premido `Right Alt` e fale. Consulte [ditado](15-text-extraction-dictation.md).

O Omarchy não inclui um leitor de ecrã, um teclado no ecrã nem teclas de aderência.
