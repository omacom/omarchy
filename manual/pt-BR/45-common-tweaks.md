# Ajustes comuns

Esses são os pequenos ajustes que as pessoas mais costumam fazer no Omarchy. Para saber onde os arquivos de configuração ficam e como eles funcionam, veja [arquivos de configuração](44-dotfiles.md).

Ocasionalmente, uma atualização do sistema precisa restaurar uma configuração à sua condição original. Se isso acontecer, suas alterações não são perdidas, mas colocadas em um arquivo `.bak.<timestamp>` ao lado do original.

Se você estragar alguma coisa, você pode restaurar uma configuração individual em _Update > Config_ no menu do Omarchy (`Super + Space`). Se você estragar tudo de verdade, veja [redefinindo para os padrões](44-dotfiles.md#resetting-to-the-defaults).

### Revelar todos os ícones da bandeja o tempo todo

Por padrão, ícones da bandeja, como Dropbox, 1Password ou Steam, ficam escondidos atrás da seta de expansão da bandeja na barra superior, que os revela quando você passa o cursor sobre ela. Se você quiser que eles fiquem expostos o tempo todo, clique com o botão direito na seta de expansão para abrir o gerenciador de ícones da bandeja e fixe os ícones que você quer manter visíveis. Você também pode ocultar aqueles que nunca quer ver.

### Cantos arredondados das janelas

O design padrão do Omarchy é de cantos retos, mas, se você gosta de suavizar um pouco isso, escolha _Appearance > Windows > Corners > Rounded_ no menu do Omarchy ou execute `omarchy hyprland corners rounded`. _Theme_ volta para o que o tema usa.

Para escolher seu próprio raio, fique no _Theme_ (`omarchy hyprland corners theme`), já que Rounded e Sharp são carregados depois da sua configuração e a substituem. Depois, descomente o arredondamento em `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Remover os espaços entre janelas

Em telas de laptop, algumas pessoas preferem não desperdiçar nenhum pixel com espaços entre janelas (ou mesmo com uma barra superior, que você pode desativar e ativar com `Super + Shift + Space`). Desative todos os espaços e bordas com _Appearance > Windows > Gaps Off_ no menu do Omarchy ou com `Super + Shift + Backspace`. Eles ficam desativados até você os ativar de novo.

### Tornando as coisas mais fáceis de ver

O Omarchy tem algumas configurações para quando a tela é difícil de ler ou está ocupada demais:

- **Ampliar a tela inteira.** `Super + Ctrl + Z` dá zoom onde o ponteiro está, e a visualização acompanha o ponteiro enquanto você o move. Pressione de novo para ampliar mais e `Super + Ctrl + Alt + Z` para voltar tudo.
- **Texto maior em todos os lugares.** O painel de exibição na barra superior tem uma configuração de tamanho de texto que dimensiona o texto nos próprios menus e painéis do Omarchy, nos aplicativos e nos terminais, sem deixar todo o resto maior. `omarchy display text size 16` faz isso a partir de um terminal, e `omarchy display text size reset` volta ao padrão.
- **Tudo maior.** `Super + /` aumenta a escala da exibição em etapas e `Super + Alt + /` a diminui em etapas. Veja [monitores](34-monitors.md).
- **Sem movimento.** _Appearance > Animations Off_ no menu do Omarchy desativa animações, desfoque e sombras.
- **Janelas sólidas.** _Appearance > Windows > Opacity > Opaque_ impede que qualquer coisa apareça atrás do que você está lendo.
- **Ditado em vez de digitação.** Segure `Right Alt` e fale. Veja [ditado](15-text-extraction-dictation.md).

O Omarchy não vem com leitor de tela, teclado na tela nem teclas de aderência.

### Idioma e região

O Omarchy fala 50 idiomas, o mesmo conjunto do omarchy.org, e o inglês é o padrão. Para trocar, abra o menu do Omarchy e vá para _Setup > Region > Language_ ou execute `omarchy language <code>` em um terminal (`omarchy language list` mostra os códigos). O menu, a área de trabalho e as próprias notificações do Omarchy mudam de idioma imediatamente, e todos os aplicativos que você abrir depois também acompanham. Aplicativos que já estavam abertos mudam quando você os reinicia.

![O menu do Omarchy alternando entre inglês, catalão, grego, polonês e cingalês](images/language-menu.webp)

Para manter o idioma, mas escrever datas, horários, números, dinheiro, unidades e tamanhos de papel do jeito que outra região faz (inglês com datas europeias e relógio de 24 horas, por exemplo), escolha uma região em _Setup > Region > Formats_, onde cada opção mostra um exemplo, ou execute `omarchy region formats <code>` (`omarchy region formats list` mostra os códigos). _Same as language_ volta aos formatos do próprio idioma. Como uma troca de idioma, isso se aplica aos aplicativos que você abrir depois.

O Omarchy vem em duas edições. A edição China tem os espelhos do Omarchy na China (os servidores de onde as atualizações são baixadas) e aplicativos que funcionam na China continental no lugar dos bloqueados, com seus atalhos de teclado. A edição global é todo o resto. O instalador escolhe a edição China a partir de um fuso horário da China continental.

Para trocar, escolha _China_ ou _Global_ em _Setup > Region > Edition_ ou execute `omarchy region set cn` ou `omarchy region set global`. Isso adiciona os aplicativos e atalhos da edição e atualiza o sistema a partir de seus espelhos imediatamente; ferramentas de desenvolvimento como npm, pip e Go acompanham depois da sua próxima reinicialização.
