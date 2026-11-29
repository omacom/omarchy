# Navegação

Tudo no Omarchy acontece pelo teclado — _TUDO!_ Quando o sistema inicia pela primeira vez, você literalmente não consegue fazer nada só com o mouse. Mas você pode pressionar `Super + Space` para revelar o Menu Omarchy e, a partir daqui, você pode fazer praticamente tudo.

Mas o menu Omarchy nem sequer foi pensado para ser a principal forma de operar o sistema na maior parte do tempo. Podemos ser mais rápidos do que isso! Todos os aplicativos mais importantes estão vinculados diretamente a teclas de atalho individuais. Você inicia o terminal com `Super + Return` e um navegador com `Super + Shift + Return`. Experimente fazer um depois do outro, e você verá a mágica do tiling do Hyprland em ação:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Você pode então pressionar `Super + J` para empilhá-las uma sobre a outra, em vez de lado a lado:

 ![navigation-stacked](images/navigation-stacked.webp)

Pressione `Super + J` novamente para retorná-las às suas posições lado a lado. Depois experimente `Super + Shift + Arrow Right` enquanto estiver no navegador para trocar as janelas.

Agora experimente `Super + Shift + T` para iniciar o monitor de Atividade. Ele aparecerá como uma janela flutuante, com uma barra de título para arrastá-la e botões para minimizá-la, maximizá-la, colocá-la em mosaico e fechá-la. Toda janela flutuante ganha uma, onde quer que esteja. Você pode colocá-la em mosaico usando o botão de mosaico dela ou `Super + T` (e pressione isso novamente para torná-la flutuante outra vez, já que uma janela em mosaico não tem barra de título). Agora pressione `Super + Shift + F` para abrir o gerenciador de arquivos. Você terá uma bela configuração em quatro vias:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Você navega entre a janela que deseja ativar com `Super + Arrow`. Isso mudará o foco e moverá o cursor para o centro do novo aplicativo. Na borda de uma tela, ele continua para o monitor daquele lado.

Se você pressionar `Super + Shift + 2`, moverá o aplicativo atualmente em foco para a segunda área de trabalho. `Super + Shift + 1` o move de volta. (E `Super + Shift + Alt + 2` moverá o aplicativo atualmente em foco para a segunda área de trabalho sem mudar para ela).

Com mais de um monitor, cada monitor tem suas próprias áreas de trabalho de 1 a 10. `Super + 2` vai para a segunda área de trabalho do monitor em que você está, e a barra superior de cada monitor mostra suas próprias áreas de trabalho e aquela que ele está exibindo. `Super + Tab` percorre as áreas de trabalho do monitor em que você está. `Super + Shift + Ctrl + Arrows` move a janela em que você está para o monitor naquela direção, para a área de trabalho que ele está exibindo, e `Super + Shift + Alt + Arrows` move a área de trabalho em que você está para o monitor naquela direção, onde ela assume o mesmo número se ele estiver livre. Um monitor mantém suas áreas de trabalho quando você o desconecta: elas se juntam às de outra tela, numeradas depois daquelas que ela já tem, e voltam aos seus números antigos quando o monitor retorna.

Se você segurar `Super` e usar o mouse para clicar em uma janela, poderá reorganizar onde ela fica. Se você segurar `Super` e usar o botão direito do mouse, poderá redimensionar livremente a janela.

Você fecha uma janela com `Super + W` ou `Super + Q` (e fecha todas as janelas com `Ctrl + Alt + Delete`).

Você também pode entrar em tela cheia com `Super + F` ou até mesmo apenas em largura total (mantendo a barra superior) com `Super + Alt + F` ou em tela cheia dentro de uma janela com `Super + Ctrl + F` (ótimo para o YouTube!).

### Layout dwindle vs. rolagem

O layout padrão do Omarchy é chamado de dwindle. Ele mantém todas as janelas que você abre em uma única área de trabalho visíveis o tempo todo, mesmo que precise encolhê-las.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Mas você também pode optar por transformar uma área de trabalho no layout de rolagem, onde as janelas são alinhadas lado a lado, além da borda visível da tela. Ou você pode torná-la flutuante, onde as janelas se sobrepõem livremente e você as posiciona por conta própria.

Pressionar `Super + L` torna uma única área de trabalho flutuante, pressionar novamente a torna de rolagem, e uma terceira pressão a retorna ao dwindle. `Super + Alt + L` percorre os layouts no outro sentido. Uma janela que flutua de qualquer forma — uma que você destacou com `Super + T`, ou um aplicativo que sempre abre flutuante — continua flutuando quando a área de trabalho volta ao mosaico. A barra superior marca a área de trabalho em que você está com seu layout: um quadrado para dwindle, um triângulo para flutuante e um círculo para rolagem. Clicar nessa marca também percorre o layout, assim como a tecla de exibição em laptops que têm uma.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

A escolha é por área de trabalho, e ela permanece. Assim, você pode manter a área de trabalho 1 em dwindle para navegação e a área de trabalho 2 em rolagem para código, e elas voltarão assim após uma reinicialização.

Se você deseja usar o layout de rolagem como padrão, pode definir isso em `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Áreas de trabalho flutuantes

Uma área de trabalho flutuante funciona como uma área de trabalho tradicional: as janelas se sobrepõem, e você as move e dimensiona por conta própria. Cada janela ganha uma barra de título nas cores do seu tema, com botões para minimizar, maximizar, colocar em mosaico e fechar. `Super + M` também minimiza a janela em foco. Uma janela minimizada aguarda no dock; clique no aplicativo dela para trazê-la de volta. Clique em uma janela para trazê-la para frente. Redimensione-a a partir de qualquer borda ou canto. Clique duas vezes em uma barra de título para maximizar a janela mantendo a barra superior visível, e novamente para recuperar seu tamanho antigo. Chrome e outros navegadores baseados em Chromium, Disks e Document Viewer pulam a barra de título e usam seu próprio cabeçalho; `Super + Alt + F` os maximiza, e `Super + M` os minimiza.

Toda área de trabalho tem um dock, com seus aplicativos fixados, tudo o que está em execução, e uma grade de todos os aplicativos atrás do botão de aplicativos, que `Super + Alt + Space` e _Aplicativos_ no menu Omarchy também abrem. Clique com o botão direito em um aplicativo na grade, ou pressione `Delete`, para desinstalá-lo. Clique em um aplicativo para abri-lo, ou para trazer sua janela para frente; clique novamente para percorrer suas janelas. Files só traz de volta uma janela da área de trabalho em que você está e, caso contrário, abre uma nova, e Terminal e Agent sempre iniciam outra, embora uma janela minimizada volte primeiro. Clique com o botão do meio para abrir uma nova janela. Arraste um ícone ao longo do dock para movê-lo; arrastar um aplicativo em execução entre os outros o mantém ali. Clique com o botão direito para manter um aplicativo no dock, retirá-lo dele ou encerrá-lo. O dock permanece visível enquanto uma área de trabalho está vazia, e, assim que a área de trabalho tem uma janela, ele se esconde até o ponteiro alcançar sua borda. Uma janela em tela cheia o esconde completamente. Arraste o botão de aplicativos em direção a outra borda da tela para mover o dock para lá. Clique com o botão direito nele para _Posição_, para escolher uma borda, _Layout_, para definir o layout padrão como _Aparência > Layout da Área de Trabalho_ faz, e _Visibilidade_, para manter o dock sempre ativado, fazer o primeiro aplicativo escondê-lo, ou mantê-lo sempre escondido. `omarchy dock visibility always` define isso a partir de um terminal. A posição também está em _Aparência > Dock > Posição do Dock_, e `omarchy dock position left` a define a partir de um terminal. Os aplicativos que você mantém no dock ficam esmaecidos enquanto não estão em execução. Para desligar o dock, use _Aparência > Dock > Visibilidade do Dock > Desativar Dock_ ou `omarchy dock visibility off`.

Novas áreas de trabalho, e qualquer uma às quais você não tenha dado um layout próprio com `Super + L`, usam o layout padrão. Mudar o padrão redefine para ele toda área de trabalho sem janelas, enquanto uma com janelas mantém o layout que tem. Uma janela minimizada para o dock ainda conta como uma janela na área de trabalho que ela deixou. Escolha-o em _Aparência > Layout da Área de Trabalho_: Mosaico, Flutuante ou Rolagem. `omarchy hyprland workspace layout default scrolling` define isso a partir de um terminal.

### Agrupando janelas

As janelas podem ser agrupadas usando `Super + G`. Uma vez que você esteja em um grupo, toda janela que você iniciar enquanto isso estiver ativo pertencerá ao grupo. Você pode se mover entre essas janelas agrupadas usando `Super + Ctrl + Arrow Left/Right` ou `Super + Alt + 1/2/3/4` para ir diretamente às janelas agrupadas em ordem.

Você pode mover uma janela para fora do agrupamento com `Super + Alt + G` ou desmontar o grupo inteiro pressionando `Super + G` novamente. Por fim, você pode mover janelas de fora do grupo para dentro dele com `Super + Alt + Arrows`.

### Desprendendo janelas

Você pode desprender uma janela da sua alocação de área de trabalho com `Super + O`. Isso a fixará como uma janela flutuante que acompanha você em qualquer área de trabalho para a qual você vá. Ótimo para reprodutores de vídeo e similares.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Área de trabalho scratchpad

Existe uma área de trabalho scratchpad especial de tamanho completo que se sobrepõe a qualquer área de trabalho em que você esteja no momento. Você acessa o que está nela usando `Super + S`, e você coloca janelas lá usando `Super + Alt + S`.

Ela funciona bem para controles ou um terminal com o qual você quer interagir rapidamente sem sair da área de trabalho atual.

### Console Quake

Por fim, há um console Quake de meia altura que desce sobre qualquer área de trabalho em que você esteja no momento. Alterne-o com `Super + a tecla acima de Tab` (acento grave em layouts dos EUA), e coloque uma janela lá usando `Super + Shift + a tecla acima de Tab`.

Na primeira vez que ele abre, ele inicia seu agente padrão, ou pede que você escolha um se ainda não tiver escolhido. Enquanto o console contém uma única janela, ele desce como um painel centralizado, em vez de abranger a tela toda. Coloque um segundo aplicativo nele e ele volta à largura total, para que os dois tenham espaço para ficar lado a lado.

Para mover uma janela para fora do scratchpad ou do console, envie-a diretamente para outra área de trabalho com algo como `Super + Shift + 1`.

### É preciso se acostumar!

Leva um tempo para se acostumar a navegar pela sua área de trabalho assim, mas, uma vez que você se acostume, será difícil voltar a uma experiência de área de trabalho tradicional guiada pelo mouse!
