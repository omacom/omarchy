# Navegação

Tudo no Omarchy acontece pelo teclado — _TUDO!_ Quando o sistema inicia pela primeira vez, você literalmente não consegue fazer nada só com o mouse. Mas você pode apertar `Super + Space` para revelar o Menu do Omarchy e, a partir daí, pode fazer praticamente tudo.

Mas o menu do Omarchy nem sequer foi feito para ser a principal forma de operar o sistema na maior parte do tempo. Dá para ser mais rápido que isso! Todos os aplicativos mais importantes estão vinculados diretamente a atalhos individuais. Você abre o terminal com `Super + Return` e um navegador com `Super + Shift + Return`. Tente fazer um depois do outro e você verá a mágica do mosaico do Hyprland em ação:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Depois, você pode apertar `Super + J` para empilhá-las uma sobre a outra, em vez de lado a lado:

 ![navigation-stacked](images/navigation-stacked.webp)

Aperte `Super + J` de novo para devolvê-las às suas posições lado a lado. Depois, tente `Super + Shift + Arrow Right` enquanto estiver no navegador para trocar as janelas.

Agora tente `Super + Shift + T` para iniciar o monitor de Atividade. Isso aparecerá como uma janela flutuante, com uma barra de título para arrastá-la e botões para minimizá-la, maximizá-la, colocá-la em mosaico e fechá-la. Toda janela flutuante ganha uma, onde quer que esteja. Você pode colocá-la em mosaico usando o botão de mosaico dela ou `Super + T` (e apertar isso de novo para fazê-la flutuar de novo, já que uma janela em mosaico não tem barra de título). Agora aperte `Super + Shift + F` para abrir o gerenciador de arquivos. Você terá um belo arranjo em quatro partes:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Você navega até a janela que quer ativar com `Super + Arrow`. Isso mudará o foco e moverá o cursor para o centro do novo aplicativo. Na borda de uma tela, ele continua para o monitor daquele lado.

Se você apertar `Super + Shift + 2`, moverá o aplicativo atualmente em foco para a segunda área de trabalho. `Super + Shift + 1` o traz de volta. (E `Super + Shift + Alt + 2` moverá o aplicativo atualmente em foco para a segunda área de trabalho sem alternar para ela).

Com mais de um monitor, cada monitor tem suas próprias áreas de trabalho de 1 a 10. `Super + 2` vai para a segunda área de trabalho do monitor em que você está, e a barra superior de cada monitor mostra suas próprias áreas de trabalho e aquela que ele está exibindo. `Super + Tab` alterna entre as áreas de trabalho do monitor em que você está. `Super + Shift + Ctrl + Arrows` move a janela em que você está para o monitor naquela direção, para a área de trabalho que ele está exibindo, e `Super + Shift + Alt + Arrows` move a área de trabalho em que você está para o monitor naquela direção, onde ela assume o mesmo número, se ele estiver livre. Um monitor mantém suas áreas de trabalho quando você o desconecta: elas se juntam às de outra tela, numeradas depois das que ela já tem, e voltam aos seus números antigos quando o monitor retorna.

Se você segurar `Super` e usar o mouse para clicar em uma janela, poderá reorganizar onde ela fica. Se você segurar `Super` e usar o botão direito do mouse, poderá redimensionar a janela livremente.

Você fecha uma janela com `Super + W` ou `Super + Q` (e fecha todas as janelas com `Ctrl + Alt + Delete`).

Você também pode entrar em tela cheia com `Super + F` ou até mesmo apenas em largura total (mantendo a barra superior) com `Super + Alt + F` ou em tela cheia dentro de uma janela com `Super + Ctrl + F` (bom para o YouTube!).

### Dwindle vs layout de rolagem

O layout padrão do Omarchy se chama dwindle. Ele mantém todas as janelas que você abre em uma única área de trabalho visíveis o tempo todo, mesmo que tenha que encolhê-las.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Mas você também pode optar por transformar uma área de trabalho no layout de rolagem, em que as janelas são alinhadas lado a lado, além da borda visível da tela. Ou você pode torná-la flutuante, em que as janelas se sobrepõem livremente e você as posiciona por conta própria.

Apertar `Super + L` torna uma única área de trabalho flutuante, apertar de novo a torna de rolagem, e um terceiro toque a devolve ao dwindle. `Super + Alt + L` percorre os layouts no sentido contrário. Uma janela que flutua de qualquer forma — uma que você destacou com `Super + T`, ou um aplicativo que sempre abre flutuante — continua flutuante quando a área de trabalho volta ao mosaico. A barra superior marca a área de trabalho em que você está com o layout dela: um quadrado para o dwindle, um triângulo para o flutuante e um círculo para o de rolagem. Clicar nessa marca também alterna o layout, assim como a tecla de exibição em laptops que têm uma.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

A escolha é por área de trabalho, e ela permanece. Assim, você pode manter a área de trabalho 1 no dwindle para navegar e a área de trabalho 2 no de rolagem para programar, e elas voltarão desse jeito após uma reinicialização.

Se você quiser usar o layout de rolagem como padrão, pode definir isso em `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Áreas de trabalho flutuantes

Uma área de trabalho flutuante funciona como uma área de trabalho tradicional: as janelas se sobrepõem, e você as move e dimensiona por conta própria. Cada janela ganha uma barra de título nas cores do seu tema, com botões para minimizar, maximizar, colocar em mosaico e fechar. `Super + M` também minimiza a janela em foco. Uma janela minimizada espera no dock; clique no aplicativo dela para trazê-la de volta. Clique em uma janela para trazê-la para a frente. Redimensione-a a partir de qualquer borda ou canto. Clique duas vezes em uma barra de título para maximizar a janela mantendo a barra superior à vista, e de novo para recuperar o tamanho antigo dela. O Chrome e outros navegadores baseados no Chromium, o Disks e o Document Viewer pulam a barra de título e usam seu próprio cabeçalho; `Super + Alt + F` os maximiza, e `Super + M` os minimiza.

Toda área de trabalho tem um dock, com seus aplicativos fixados, tudo o que está em execução e uma grade de todos os aplicativos atrás do botão de aplicativos, que `Super + Alt + Space` e _Aplicativos_ no menu do Omarchy também abrem. Clique com o botão direito em um aplicativo na grade, ou aperte `Delete`, para desinstalá-lo. Clique em um aplicativo para abri-lo, ou para trazer a janela dele para a frente; clique de novo para alternar entre as janelas dele. O Files só traz de volta uma janela da área de trabalho em que você está e, caso contrário, abre uma nova, e o Terminal e o Agent sempre iniciam outra, embora uma janela minimizada volte primeiro. Clicar com o botão do meio abre uma nova janela. Arraste um ícone pelo dock para movê-lo; arrastar um aplicativo em execução para entre os outros o mantém ali. Clique com o botão direito para manter um aplicativo no dock, retirá-lo de lá ou encerrá-lo. O dock permanece visível enquanto uma área de trabalho está vazia e, assim que a área de trabalho tem uma janela, ele se oculta até o ponteiro alcançar a borda dele. Uma janela em tela cheia o oculta por completo. Arraste o botão de aplicativos em direção a outra borda da tela para mover o dock para lá. Clique nele com o botão direito para _Posição_, para escolher uma borda, _Layout_, para definir o layout padrão como _Aparência > Layout da Área de Trabalho_ faz, e _Visibilidade_, para manter o dock sempre visível, fazer o primeiro aplicativo ocultá-lo, ou mantê-lo sempre oculto. `omarchy dock visibility always` define isso a partir de um terminal. A posição também está em _Aparência > Dock > Posição do Dock_, e `omarchy dock position left` a define a partir de um terminal. Os aplicativos que você mantém no dock ficam esmaecidos enquanto não estão em execução. Para restringir o dock às áreas de trabalho flutuantes, use _Aparência > Dock > Dock Apenas em Flutuantes_ ou `omarchy dock tiling off`.

Áreas de trabalho novas, e qualquer uma à qual você não tenha dado um layout próprio com `Super + L`, usam o layout padrão. Alterar o padrão redefine para ele toda área de trabalho sem janelas, enquanto uma com janelas mantém o layout que tem. Uma janela minimizada no dock ainda conta como uma janela na área de trabalho que ela deixou. Escolha-o em _Aparência > Layout da Área de Trabalho_: Tiling, Floating ou Scrolling. `omarchy hyprland workspace layout default scrolling` define isso a partir de um terminal.

### Agrupando janelas

As janelas podem ser agrupadas usando `Super + G`. Depois que você entra em um grupo, toda janela que iniciar enquanto ele estiver ativo pertencerá ao grupo. Você pode se mover entre essas janelas agrupadas usando `Super + Ctrl + Arrow Left/Right` ou `Super + Alt + 1/2/3/4` para ir diretamente às janelas agrupadas em ordem.

Você pode mover uma janela para fora do agrupamento com `Super + Alt + G` ou desmontar o grupo inteiro apertando `Super + G` de novo. Por fim, você pode mover janelas de fora do grupo para dentro dele com `Super + Alt + Arrows`.

### Destacando janelas

Você pode retirar uma janela da sua alocação de área de trabalho com `Super + O`. Isso a fixará como uma janela flutuante que acompanha você em qualquer área de trabalho para a qual você vá. Ótimo para players de vídeo e coisas do tipo.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Área de trabalho scratchpad

Existe uma área de trabalho scratchpad especial, de tamanho completo, que se sobrepõe à área de trabalho em que você está no momento. Você acessa o que está nela usando `Super + S`, e coloca janelas lá usando `Super + Alt + S`.

Ela funciona bem para controles ou um terminal com o qual você quer interagir rapidamente sem sair da área de trabalho atual.

### Console Quake

Por fim, existe um console Quake de meia altura que desce sobre a área de trabalho em que você está no momento. Alterne-o com `Super + the key above Tab` (o acento grave nos layouts dos EUA), e coloque uma janela lá usando `Super + Shift + the key above Tab`.

Na primeira vez que ele abre, ele inicia seu agente padrão, ou pede que você escolha um, se você ainda não escolheu nenhum. Enquanto o console contém uma única janela, ele desce como um painel centralizado, em vez de ocupar toda a tela. Coloque um segundo aplicativo nele e ele volta à largura total, para que os dois tenham espaço para ficar lado a lado.

Para mover uma janela para fora do scratchpad ou do console, envie-a diretamente para outra área de trabalho com algo como `Super + Shift + 1`.

### Leva um tempo para se acostumar!

Leva um tempinho para se acostumar a navegar pela sua área de trabalho assim, mas, depois que você se acostumar, vai ser difícil voltar a uma experiência tradicional de área de trabalho guiada pelo mouse!
