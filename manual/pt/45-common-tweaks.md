# Ajustes comuns

Estas são as pequenas alterações que as pessoas mais fazem ao Omarchy. Para saber onde estão os ficheiros de configuração e como funcionam, consulte [ficheiros de configuração](44-dotfiles.md).

De vez em quando, uma atualização do sistema tem de repor um ficheiro de configuração no seu estado original. Se isso acontecer, as suas alterações não se perdem, mas são colocadas num ficheiro `.bak.<timestamp>` ao lado do original.

Se estragar alguma coisa, pode repor um ficheiro de configuração individual através de _Update > Config_ no menu do Omarchy (`Super + Space`). Se _realmente_ estragar tudo, consulte [repor os valores predefinidos](44-dotfiles.md#resetting-to-the-defaults).

### Mostrar sempre todos os ícones da área de notificação

Por predefinição, os ícones da área de notificação, como o Dropbox, o 1Password ou o Steam, estão escondidos atrás da seta de expansão da área de notificação na barra superior, que os revela quando passa o cursor sobre ela. Se quiser que estejam sempre visíveis, clique com o botão direito na seta de expansão para abrir o gestor de ícones da área de notificação e, em seguida, fixe os ícones que quer manter visíveis. Também pode ocultar aqueles que nunca quer ver.

### Cantos das janelas arredondados

O design predefinido do Omarchy é de cantos quadrados, mas se quiser suavizar um pouco esse aspeto, escolha _Appearance > Windows > Corners > Rounded_ no menu do Omarchy, ou execute `omarchy hyprland corners rounded`. _Theme_ volta ao que o tema utilizar.

Para escolher o seu próprio raio, mantenha _Theme_ (`omarchy hyprland corners theme`), uma vez que Rounded e Sharp são carregados depois do seu ficheiro de configuração e prevalecem sobre ele. Depois, retire o comentário da linha de rounding em `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Remover os espaços entre janelas

Nos ecrãs de portáteis, algumas pessoas preferem não desperdiçar píxeis com espaços entre janelas (ou até com uma barra superior, que pode ativar ou desativar com `Super + Shift + Space`). Desative todos os espaços e contornos com _Appearance > Windows > Gaps Off_ no menu do Omarchy, ou com `Super + Shift + Backspace`. Permanecem desativados até os voltar a ativar.

### Tornar as coisas mais fáceis de ver

O Omarchy tem algumas definições para quando o ecrã é difícil de ler ou está demasiado cheio:

- **Ampliar todo o ecrã.** `Super + Ctrl + Z` amplia onde o ponteiro está, e a vista segue o ponteiro à medida que se move. Prima-o novamente para ampliar mais, e `Super + Ctrl + Alt + Z` para voltar a reduzir tudo.
- **Texto maior em todo o lado.** O painel de ecrã na barra superior tem uma definição de tamanho do texto que escala o texto nos menus e painéis do próprio Omarchy, nas aplicações e nos terminais, sem aumentar tudo o resto. `omarchy display text size 16` faz isso a partir de um terminal, e `omarchy display text size reset` repõe o tamanho original.
- **Tudo maior.** `Super + /` aumenta a escala do ecrã passo a passo e `Super + Alt + /` diminui-a. Consulte [monitores](34-monitors.md).
- **Sem movimento.** _Appearance > Animations Off_ no menu do Omarchy desativa as animações, o desfoque e as sombras.
- **Janelas opacas.** _Appearance > Windows > Opacity > Opaque_ impede que qualquer coisa se veja através da janela, por trás daquilo que está a ler.
- **Ditado em vez de escrever.** Mantenha premido `Right Alt` e fale. Consulte [ditado](15-text-extraction-dictation.md).

O Omarchy não inclui um leitor de ecrã, um teclado no ecrã nem teclas de aderência.

### Idioma e região

O Omarchy fala 50 idiomas, o mesmo conjunto do omarchy.org, e o inglês é o predefinido. Para mudar, abra o menu do Omarchy e vá a _Setup > Region > Language_, ou execute `omarchy language <code>` num terminal (`omarchy language list` mostra os códigos). O menu, o ambiente de trabalho e as notificações do próprio Omarchy mudam de idioma imediatamente, e todas as aplicações que abrir a seguir também seguem essa mudança. As aplicações que já estavam abertas mudam quando as reiniciar.

![O menu do Omarchy a mudar entre inglês, catalão, grego, polaco e cingalês](images/language-menu.webp)

Para manter o idioma, mas escrever datas, horas, números, valores monetários, unidades e tamanhos de papel da forma de outra região (inglês com datas europeias e um relógio de 24 horas, por exemplo), escolha uma região em _Setup > Region > Formats_, onde cada opção mostra um exemplo, ou execute `omarchy region formats <code>` (`omarchy region formats list` mostra os códigos). _Same as language_ volta aos formatos do próprio idioma. Tal como uma mudança de idioma, aplica-se às aplicações que abrir a seguir.

O Omarchy tem duas edições. A edição China tem os mirrors da China do Omarchy (os servidores a partir dos quais as atualizações são descarregadas) e aplicações que funcionam na China continental em vez das bloqueadas, com os respetivos atalhos de teclado. A edição global é tudo o resto. O instalador escolhe a edição China a partir de um fuso horário da China continental.

Para mudar, escolha _China_ ou _Global_ em _Setup > Region > Edition_, ou execute `omarchy region set cn` ou `omarchy region set global`. Isso adiciona as aplicações e os atalhos de teclado da edição e atualiza imediatamente o sistema a partir dos seus mirrors; as ferramentas de desenvolvimento, como o npm, o pip e o Go, seguem após o próximo reinício.
