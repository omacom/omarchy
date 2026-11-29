# Navegação

Tudo no Omarchy acontece pelo teclado — _TUDO!_ Quando o sistema inicia pela primeira vez, você literalmente não consegue fazer nada só com o mouse. Mas você pode pressionar `Super + Space` para revelar o Omarchy Menu e, a partir daí, pode fazer praticamente tudo.

Mas o menu do Omarchy nem sequer foi pensado para ser a principal forma de operar o sistema na maior parte do tempo. Dá para ser mais rápido que isso! Todos os aplicativos mais importantes estão vinculados diretamente a atalhos individuais. Você inicia o terminal com `Super + Return` e um navegador com `Super + Shift + Return`. Tente fazer um depois do outro e você verá a mágica do tiling do Hyprland em ação:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Depois, você pode pressionar `Super + J` para empilhá-los um sobre o outro, em vez de lado a lado:

 ![navigation-stacked](images/navigation-stacked.webp)

Pressione `Super + J` novamente para devolvê-los às posições lado a lado. Depois, tente `Super + Shift + Arrow Right` enquanto estiver no navegador para trocar as janelas de lugar.

Agora tente `Super + Shift + T` para iniciar o monitor de Activity. Ele aparecerá como uma janela flutuante, com uma barra de título para arrastá-la e botões para minimizar, maximizar e fechá-la. Toda janela flutuante ganha uma, onde quer que esteja. Você pode colocá-la em tiling usando `Super + T` (e pressionar novamente para torná-la flutuante de novo). Agora pressione `Super + Shift + F` para abrir o gerenciador de arquivos. Você terá uma bela disposição em quatro partes:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Você navega até a janela que quer ativar com `Super + Arrow`. Isso mudará o foco e moverá o cursor para o centro do novo aplicativo. Na borda de uma tela, ele continua para o monitor daquele lado.

Se você pressionar `Super + Shift + 2`, moverá o aplicativo atualmente em foco para o segundo workspace. `Super + Shift + 1` o traz de volta. (E `Super + Shift + Alt + 2` moverá o aplicativo atualmente em foco para o segundo workspace sem mudar para ele).

Com mais de um monitor, cada monitor tem seus próprios workspaces de 1 a 10. `Super + 2` vai para o segundo workspace do monitor em que você está, e a barra superior de cada monitor mostra seus próprios workspaces e aquele que está sendo exibido. `Super + Tab` alterna entre os workspaces do monitor em que você está. `Super + Shift + Ctrl + Arrows` move a janela em que você está para o monitor naquela direção, para o workspace que ele está exibindo, e `Super + Shift + Alt + Arrows` move o workspace em que você está para o monitor naquela direção, onde ele mantém o mesmo número se estiver livre. Um monitor mantém seus workspaces quando você o desconecta: eles se juntam aos de outra tela, numerados depois dos que ela já tem, e voltam aos números antigos quando o monitor retorna.

Se você segurar `Super` e usar o mouse para clicar em uma janela, poderá reorganizar onde ela fica. Se segurar `Super` e usar o botão direito do mouse, poderá redimensionar a janela livremente.

Você fecha uma janela com `Super + W` ou `Super + Q` (e fecha todas as janelas com `Ctrl + Alt + Delete`).

Você também pode entrar em tela cheia com `Super + F` ou até mesmo apenas em largura total (mantendo a barra superior) com `Super + Alt + F`, ou em tela cheia dentro de uma janela com `Super + Ctrl + F` (ótimo para o YouTube!).

### Layout dwindle vs. scrolling

O layout padrão do Omarchy se chama dwindle. Ele mantém todas as janelas que você abre em um único workspace visíveis o tempo todo, mesmo que precise encolhê-las.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Mas você também pode optar por transformar um workspace no layout scrolling, em que as janelas ficam alinhadas lado a lado, além da borda visível da tela. Ou pode torná-lo flutuante, em que as janelas se sobrepõem livremente e você as posiciona por conta própria.

Pressionar `Super + L` torna um único workspace flutuante, pressionar novamente o torna scrolling, e uma terceira vez o devolve ao dwindle. `Super + Alt + L` percorre os layouts no sentido contrário. Uma janela que já é flutuante de qualquer forma — uma que você destacou com `Super + T`, ou um aplicativo que sempre abre flutuante — continua flutuante quando o workspace volta ao tiling. A barra superior marca o workspace em que você está com o layout dele: um quadrado para dwindle, um triângulo para flutuante e um círculo para scrolling. Clicar nessa marca também alterna o layout, assim como a tecla de exibição em laptops que têm uma.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

A escolha é por workspace, e ela permanece. Assim, você pode manter o workspace 1 em dwindle para navegar e o workspace 2 em scrolling para programar, e eles voltarão assim depois de uma reinicialização.

Se quiser usar o layout scrolling como padrão, você pode definir isso em `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Workspaces flutuantes

Um workspace flutuante funciona como uma área de trabalho tradicional: as janelas se sobrepõem, e você as move e dimensiona por conta própria. Cada janela ganha uma barra de título nas cores do seu tema, com botões para minimizar, maximizar e fechar. `Super + M` também minimiza a janela em foco. Uma janela minimizada aguarda no dock; clique no aplicativo dela para trazê-la de volta. Clique em uma janela para trazê-la para a frente. Redimensione-a a partir de qualquer borda ou canto. Clique duas vezes em uma barra de título para maximizar a janela mantendo a barra superior à vista, e novamente para recuperar o tamanho antigo. Chrome e outros navegadores baseados em Chromium, Disks e Document Viewer pulam a barra de título e usam seu próprio cabeçalho; `Super + Alt + F` os maximiza, e `Super + M` os minimiza.

Todo workspace tem um dock, com seus aplicativos fixados, tudo o que está em execução e uma grade com todos os aplicativos atrás do botão de aplicativos, que `Super + Alt + Space` e _Apps_ no menu do Omarchy também abrem. Clique com o botão direito em um aplicativo na grade, ou pressione `Delete`, para desinstalá-lo. Clique em um aplicativo para abri-lo, ou para trazer sua janela para a frente; clique novamente para alternar entre suas janelas. Files só traz de volta uma janela do workspace em que você está e, caso contrário, abre uma nova, e Terminal e Agent sempre iniciam outra, embora uma janela minimizada volte primeiro. Clique com o botão do meio para abrir uma nova janela. Arraste um ícone ao longo do dock para movê-lo; arrastar um aplicativo em execução para entre os outros o mantém ali. Clique com o botão direito para manter um aplicativo no dock, removê-lo dali ou encerrá-lo. O dock permanece visível enquanto um workspace está vazio, e, assim que o workspace tem uma janela, ele se oculta até o ponteiro alcançar sua borda. Uma janela em tela cheia o oculta por completo. Arraste o botão de aplicativos em direção a outra borda da tela para mover o dock para lá. Clique nele com o botão direito para _Position_, para escolher uma borda, _Layout_, para definir o layout padrão como _Appearance > Workspace Layout_ faz, e _Visibility_, para manter o dock sempre visível, fazer o primeiro aplicativo ocultá-lo, ou mantê-lo sempre oculto. `omarchy dock visibility always` define isso a partir de um terminal. A posição também está em _Appearance > Dock > Dock Position_, e `omarchy dock position left` a define a partir de um terminal. Os aplicativos que você mantém no dock ficam esmaecidos enquanto não estão em execução. Para restringir o dock aos workspaces flutuantes, use _Appearance > Dock > Dock Only on Floating_ ou `omarchy dock tiling off`.

Novos workspaces, e qualquer um ao qual você não tenha atribuído um layout próprio com `Super + L`, usam o layout padrão. Alterar o padrão redefine para ele todo workspace sem janelas, enquanto um com janelas mantém o layout que tem. Uma janela minimizada para o dock ainda conta como uma janela no workspace que ela deixou. Escolha-o em _Appearance > Workspace Layout_: Tiling, Floating ou Scrolling. `omarchy hyprland workspace layout default scrolling` define isso a partir de um terminal.

### Agrupando janelas

As janelas podem ser agrupadas usando `Super + G`. Uma vez em um grupo, toda janela que você iniciar enquanto ele estiver ativo pertencerá ao grupo. Você pode se mover entre essas janelas agrupadas usando `Super + Ctrl + Arrow Left/Right` ou `Super + Alt + 1/2/3/4` para ir diretamente às janelas agrupadas em ordem.

Você pode mover uma janela para fora do agrupamento com `Super + Alt + G` ou desfazer o grupo inteiro pressionando `Super + G` novamente. Por fim, você pode mover janelas de fora do grupo para dentro dele com `Super + Alt + Arrows`.

### Destacando janelas

Você pode destacar uma janela de sua alocação no workspace com `Super + O`. Isso a fixará como uma janela flutuante que acompanha você em qualquer workspace para o qual você vá. Ótimo para players de vídeo e similares.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Workspace scratchpad

Existe um workspace scratchpad especial em tamanho total que se sobrepõe ao workspace em que você está no momento. Você acessa o que está nele usando `Super + S`, e coloca janelas lá usando `Super + Alt + S`.

Ele funciona bem para controles ou um terminal com o qual você quer interagir rapidamente sem sair do workspace atual.

### Console Quake

Por fim, existe um console Quake de meia altura que desce sobre o workspace em que você está no momento. Alterne-o com `Super + the key above Tab` (acento grave em layouts dos EUA) e coloque uma janela lá usando `Super + Shift + the key above Tab`.

Na primeira vez que ele abre, ele inicia seu agent padrão, ou pede que você escolha um se ainda não tiver escolhido nenhum. Enquanto o console contém uma única janela, ele desce como um painel centralizado, em vez de ocupar toda a largura da tela. Coloque um segundo aplicativo nele e ele volta à largura total, para que os dois tenham espaço para ficar lado a lado.

Para mover uma janela para fora do scratchpad ou do console, envie-a diretamente para outro workspace com algo como `Super + Shift + 1`.

### Leva um tempo para se acostumar!

Leva um tempinho para se acostumar a navegar pela sua área de trabalho assim, mas, uma vez que você se acostuma, será difícil voltar a uma experiência tradicional de área de trabalho guiada pelo mouse!
