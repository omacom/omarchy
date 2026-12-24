# Ajustes Comuns

Estas são as pequenas alterações que as pessoas fazem com mais frequência ao aspeto do Omarchy. Para saber onde estão os ficheiros de configuração e como funcionam, consulte [ficheiros de configuração](44-dotfiles.md).

De vez em quando, uma atualização do sistema tem de repor uma configuração no seu estado original. Se isso acontecer, as suas alterações não se perdem, mas são colocadas num ficheiro `.bak.<timestamp>` ao lado do original.

Se estragar alguma coisa, pode repor uma configuração individual através de _Atualizar > Configuração_ no menu do Omarchy (`Super + Space`). Se _realmente_ estragar tudo, consulte [repor os valores predefinidos](44-dotfiles.md#resetting-to-the-defaults).

### Mostrar sempre todos os ícones da bandeja

Por predefinição, os ícones da bandeja, como o Dropbox, o 1Password ou o Steam, estão escondidos atrás da seta de expansão da bandeja na barra superior, que os revela quando passa o cursor sobre ela. Se quiser que estejam sempre visíveis, clique com o botão direito do rato na seta de expansão para abrir o gestor de ícones da bandeja e, em seguida, fixe os ícones que quer manter visíveis. Também pode ocultar os que nunca quer ver.

### Cantos das janelas arredondados

O design predefinido do Omarchy assenta em cantos retos, mas se quiser suavizá-lo um pouco, escolha _Aspeto > Janelas > Cantos das Janelas > Cantos Arredondados_ no menu do Omarchy, ou execute `omarchy hyprland corners rounded`. _Cantos do Tema_ repõe aquilo que o tema utilizar.

Para escolher o seu próprio raio, mantenha-se em _Cantos do Tema_ (`omarchy hyprland corners theme`), uma vez que Arredondados e Retos são carregados depois da sua configuração e a substituem. Em seguida, descomente a definição de arredondamento em `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Remover os espaçamentos entre janelas

Nos ecrãs de portátil, algumas pessoas preferem não desperdiçar nenhum pixel com espaçamentos entre janelas (ou até com uma barra superior, que pode ativar ou desativar com `Super + Shift + Space`). Desative todos os espaçamentos e contornos com _Aspeto > Janelas > Desativar Espaçamentos das Janelas_ no menu do Omarchy, ou com `Super + Shift + Backspace`. Ficam desativados até voltar a ativá-los.

### Tornar as coisas mais fáceis de ver

O Omarchy tem uma série de definições para quando o ecrã é difícil de ler ou está demasiado carregado:

- **Ampliar todo o ecrã.** `Super + Ctrl + Z` amplia a zona onde está o ponteiro, e a vista acompanha o ponteiro à medida que o move. Prima novamente para ampliar mais, e `Super + Ctrl + Alt + Z` para desfazer totalmente a ampliação.
- **Texto maior em todo o lado.** O painel do ecrã na barra superior tem uma definição de tamanho de texto que redimensiona o texto nos próprios menus e painéis do Omarchy, nas aplicações e nos terminais, sem aumentar tudo o resto. `omarchy display text size 16` faz isso a partir de um terminal, e `omarchy display text size reset` repõe o tamanho.
- **Tudo maior.** `Super + /` sobe um nível na escala do ecrã e `Super + Alt + /` desce um nível. Consulte [monitores](34-monitors.md).
- **Sem movimento.** _Aspeto > Desativar Animações_ no menu do Omarchy desativa as animações, o desfoque e as sombras.
- **Janelas sólidas.** _Aspeto > Janelas > Opacidade das Janelas > Janelas Opacas_ impede que qualquer coisa se veja por trás daquilo que está a ler.
- **Ditado em vez de escrever.** Mantenha premido `Right Alt` e fale. Consulte [ditado](15-text-extraction-dictation.md).

O Omarchy não inclui um leitor de ecrã, um teclado no ecrã nem teclas de aderência.
