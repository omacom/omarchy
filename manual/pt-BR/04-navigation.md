# Navegação

Tudo no Omarchy acontece pelo teclado — _TUDO!_ Quando o sistema é iniciado pela primeira vez, você literalmente não consegue fazer nada só com o mouse. Mas você pode pressionar `Super + Space` para revelar o Menu do Omarchy e, a partir daí, pode fazer praticamente tudo.

Mas o menu do Omarchy nem sequer foi pensado para ser a principal forma de operar o sistema na maior parte do tempo. Dá para ser mais rápido que isso! Todos os aplicativos mais importantes estão ligados diretamente a teclas de atalho individuais. Você inicia o terminal com `Super + Return` e um navegador com `Super + Shift + Return`. Experimente fazer um depois do outro e você verá a mágica do empilhamento lado a lado do Hyprland em ação:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Você pode então pressionar `Super + J` para empilhá-los um sobre o outro, em vez de lado a lado:

 ![navigation-stacked](images/navigation-stacked.webp)

Pressione `Super + J` novamente para retorná-los às suas posições lado a lado. Depois experimente `Super + Shift + Arrow Right` enquanto estiver no navegador para trocar as janelas.

Agora experimente `Super + Shift + T` para iniciar o monitor Activity. Ele aparecerá como uma janela flutuante, com uma barra de título para arrastá-la e botões para minimizar, maximizar, colocar lado a lado e fechá-la. Toda janela flutuante ganha uma, onde quer que esteja. Você pode colocá-la lado a lado usando seu botão de colocar lado a lado ou `Super + T` (e pressionar isso novamente para torná-la flutuante de novo, já que uma janela lado a lado não tem barra de título). Agora pressione `Super + Shift + F` para abrir o gerenciador de arquivos. Você terá uma bela configuração de quatro janelas:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Você navega entre a janela que deseja ativar com `Super + Arrow`. Isso alternará o foco e moverá o cursor para o centro do novo aplicativo. Na borda de uma tela, ele continua para o monitor daquele lado.

Se você pressionar `Super + Shift + 2`, moverá o aplicativo atualmente em foco para o segundo espaço de trabalho. `Super + Shift + 1` o move de volta. (E `Super + Shift + Alt + 2` moverá o aplicativo atualmente em foco para o segundo espaço de trabalho sem alternar para ele).

Com mais de um monitor, cada monitor tem seus próprios espaços de trabalho de 1 a 10. `Super + 2` vai para o segundo espaço de trabalho do monitor em que você está, e a barra superior de cada monitor mostra seus próprios espaços de trabalho e aquele que está exibindo. `Super + Tab` percorre os espaços de trabalho no monitor em que você está. `Super + Shift + Ctrl + Arrows` move a janela em que você está para o monitor naquela direção, para o espaço de trabalho que ele está exibindo, e `Super + Shift + Alt + Arrows` move o espaço de trabalho em que você está para o monitor naquela direção, onde ele assume o mesmo número se estiver livre. Um monitor mantém seus espaços de trabalho quando você o desconecta: eles se juntam aos de outra tela, numerados depois daqueles que ela já tem, e voltam aos seus números antigos quando o monitor retorna.

Se você segurar `Super` e usar o mouse para clicar em uma janela, poderá reorganizar onde ela fica. Se você segurar `Super` e usar o botão direito do mouse, poderá redimensionar livremente a janela.

Você fecha uma janela com `Super + W` ou `Super + Q` (e fecha todas as janelas com `Ctrl + Alt + Delete`).

Você também pode entrar em tela cheia com `Super + F` ou até mesmo apenas em largura total (mantendo a barra superior) com `Super + Alt + F` ou em tela cheia dentro de uma janela com `Super + Ctrl + F` (ótimo para o YouTube!).

### Dwindle vs. layout de rolagem

O layout padrão do Omarchy é chamado de dwindle. Ele mantém todas as janelas que você abre em um único espaço de trabalho visíveis o tempo todo, mesmo que precise encolhê-las.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Mas você também pode optar por transformar um espaço de trabalho no layout de rolagem, onde as janelas são alinhadas lado a lado, além da borda visível da tela. Ou você pode torná-lo flutuante, onde as janelas se sobrepõem livremente e você as posiciona você mesmo.

Pressionar `Super + L` torna um único espaço de trabalho flutuante, pressionar novamente o torna de rolagem, e uma terceira pressão o retorna ao dwindle. `Super + Alt + L` percorre eles na direção oposta. Uma janela que flutua de qualquer forma — uma que você destacou com `Super + T`, ou um aplicativo que sempre abre flutuante — continua flutuante quando o espaço de trabalho volta ao modo lado a lado. A barra superior marca o espaço de trabalho em que você está com seu layout: um quadrado para dwindle, um triângulo para flutuante e um círculo para rolagem. Clicar nessa marca também alterna o layout, e o mesmo acontece com a tecla de exibição em laptops que têm uma.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

A escolha é por espaço de trabalho, e ela permanece. Assim, você pode manter o espaço de trabalho 1 em dwindle para navegar e o espaço de trabalho 2 em rolagem para programar, e eles voltarão dessa forma após uma reinicialização.

Se você desejar usar o layout de rolagem como padrão, pode defini-lo em `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Espaços de trabalho flutuantes

Um espaço de trabalho flutuante funciona como uma área de trabalho tradicional: as janelas se sobrepõem, e você as move e dimensiona você mesmo. Cada janela ganha uma barra de título nas cores do seu tema, com botões para minimizar, maximizar, colocar lado a lado e fechar. `Super + M` também minimiza a janela em foco. Uma janela minimizada aguarda no dock; clique em seu aplicativo para trazê-la de volta. Clique em uma janela para trazê-la para a frente. Redimensione-a a partir de qualquer borda ou canto. Clique duas vezes em uma barra de título para maximizar a janela mantendo a barra superior à vista, e novamente para recuperar seu tamanho antigo. Chrome e outros navegadores baseados em Chromium, Disks e Document Viewer ignoram a barra de título e usam seu próprio cabeçalho; `Super + Alt + F` os maximiza, e `Super + M` os minimiza.

Todo espaço de trabalho tem um dock, com seus aplicativos fixados, tudo o que está em execução e uma grade de todos os aplicativos atrás do botão de aplicativos, que `Super + Alt + Space` e _Aplicativos_ no menu do Omarchy também abrem. Clique com o botão direito em um aplicativo na grade, ou pressione `Delete`, para desinstalá-lo. Clique em um aplicativo para abri-lo, ou para trazer sua janela para a frente; clique novamente para percorrer suas janelas. Files apenas traz de volta uma janela do espaço de trabalho em que você está e, caso contrário, abre uma nova, e Terminal e Agent sempre iniciam outra, embora uma janela minimizada volte primeiro. Clicar com o botão do meio abre uma nova janela. Arraste um ícone ao longo do dock para movê-lo; arrastar um aplicativo em execução para o meio dos outros o mantém ali. Clique com o botão direito para manter um aplicativo no dock, retirá-lo ou encerrá-lo. O dock permanece visível enquanto um espaço de trabalho está vazio, e, assim que o espaço de trabalho tem uma janela, ele se oculta até que o ponteiro alcance sua borda. Uma janela em tela cheia o oculta por completo. Arraste o botão de aplicativos em direção a outra borda da tela para mover o dock para lá. Clique com o botão direito nele para _Posição_, para escolher uma borda, _Layout_, para definir o layout padrão como _Aparência > Layout do Espaço de Trabalho_ faz, e _Visibilidade_, para manter o dock sempre visível, fazer o primeiro aplicativo ocultá-lo ou mantê-lo sempre oculto. `omarchy dock visibility always` define isso a partir de um terminal. Os ícones ficam sobre uma prateleira vítrea que desfoca o que estiver atrás deles; _Plano de Fundo > Transparente_ no mesmo menu os deixa descobertos, em vez disso, como _Aparência > Dock > Plano de Fundo do Dock > Dock Transparente_ e `omarchy dock background none` fazem. A posição também está em _Aparência > Dock > Posição do Dock_, e `omarchy dock position left` a define a partir de um terminal. Os aplicativos que você mantém no dock ficam esmaecidos enquanto não estão em execução. Para desligar o dock, use _Aparência > Dock > Visibilidade do Dock > Desativar Dock_ ou `omarchy dock visibility off`.

Novos espaços de trabalho, e qualquer um ao qual você não tenha dado um layout próprio com `Super + L`, usam o layout padrão. Alterar o padrão redefine para ele todos os espaços de trabalho sem janelas, enquanto um que tenha janelas mantém o layout que possui. Uma janela minimizada para o dock ainda conta como uma janela no espaço de trabalho que deixou. Escolha-o em _Aparência > Layout do Espaço de Trabalho_: Lado a Lado, Flutuante ou Rolagem. `omarchy hyprland workspace layout default scrolling` define isso a partir de um terminal.

### Agrupamento de janelas

As janelas podem ser agrupadas usando `Super + G`. Assim que você estiver em um grupo, toda janela que iniciar enquanto ele estiver ativo pertencerá ao grupo. Você pode se mover entre essas janelas agrupadas usando `Super + Ctrl + Arrow Left/Right` ou `Super + Alt + 1/2/3/4` para ir diretamente às janelas agrupadas em ordem.

Você pode mover uma janela para fora do agrupamento com `Super + Alt + G` ou desmontar o grupo inteiro pressionando `Super + G` novamente. Por fim, você pode mover janelas de fora do grupo para dentro dele com `Super + Alt + Arrows`.

### Destacando janelas

Você pode destacar uma janela de sua alocação no espaço de trabalho com `Super + O`. Isso a fixará como uma janela flutuante que acompanha você em qualquer espaço de trabalho para o qual você vá. Ótimo para players de vídeo e similares.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Espaço de trabalho scratchpad

Há um espaço de trabalho scratchpad especial de tamanho completo que se sobrepõe ao espaço de trabalho em que você está no momento. Você acessa o que está nele usando `Super + S`, e coloca janelas lá usando `Super + Alt + S`.

Ele funciona bem para controles ou um terminal com o qual você deseja interagir rapidamente sem sair do espaço de trabalho atual.

### Console Quake

Por fim, há um console Quake de meia altura que desce sobre o espaço de trabalho em que você está no momento. Alterne-o com `Super + the key above Tab` (acento grave em layouts dos EUA), e coloque uma janela lá usando `Super + Shift + the key above Tab`.

Na primeira vez que ele abre, ele inicia seu agente padrão, ou pede que você escolha um se ainda não escolheu nenhum. Enquanto o console contém uma única janela, ele desce como um painel centralizado, em vez de abranger a tela inteira. Coloque um segundo aplicativo nele e ele volta à largura total, para que os dois tenham espaço para ficar lado a lado.

Para mover uma janela para fora do scratchpad ou do console, envie-a diretamente para outro espaço de trabalho com algo como `Super + Shift + 1`.

### Leva algum tempo para se acostumar!

Leva um pouco de tempo para se acostumar a navegar na sua área de trabalho assim, mas, assim que você se acostumar, será difícil voltar a uma experiência tradicional de área de trabalho controlada pelo mouse!
