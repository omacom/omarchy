# Navegação

Tudo no Omarchy acontece pelo teclado — _TUDO!_ Quando o sistema inicia pela primeira vez, você recebe um espaço de trabalho vazio com a barra superior e o dock, e pode clicar em um app no dock ou no logotipo do Omarchy na barra. Mas o jeito rápido é apertar `Super + Space` para revelar o Menu do Omarchy, e a partir daqui você pode fazer praticamente tudo.

Mas o menu do Omarchy nem sequer foi feito para ser a principal maneira de operar o sistema na maior parte do tempo. Dá para ser mais rápido do que isso! Todos os aplicativos mais importantes estão vinculados diretamente a teclas de atalho individuais. Você abre o terminal com `Super + Return` e um navegador com `Super + Shift + Return`. Experimente fazer um depois do outro, e você verá a mágica do tiling do Hyprland em ação:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Você pode então apertar `Super + J` para empilhá-los um sobre o outro em vez de lado a lado:

 ![navigation-stacked](images/navigation-stacked.webp)

Aperte `Super + J` de novo para retorná-los às suas posições lado a lado. Depois experimente `Super + Shift + Arrow Right` enquanto estiver no navegador para trocar as janelas.

Agora experimente `Super + Shift + T` para abrir o monitor Activity. Ele aparecerá como uma janela flutuante, com uma barra de título para arrastá-la e botões para minimizar, maximizar, colocar em tiling e fechá-la. Toda janela flutuante ganha uma, onde quer que esteja. Você pode colocá-la em tiling usando seu botão de tiling ou `Super + T` (e apertar isso de novo para torná-la flutuante outra vez, já que uma janela em tiling não tem barra de título). Agora aperte `Super + Shift + F` para abrir o gerenciador de arquivos. Você terá uma configuração bacana em quatro vias:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Você navega entre a janela que quer ativar com `Super + Arrow`. Isso alternará o foco e moverá o cursor para o centro do novo aplicativo. Na borda de uma tela, continua para o monitor daquele lado.

Se você apertar `Super + Shift + 2`, moverá o aplicativo com foco atual para o segundo espaço de trabalho. `Super + Shift + 1` o move de volta. (E `Super + Shift + Alt + 2` moverá o aplicativo com foco atual para o segundo espaço de trabalho sem alternar para ele).

Com mais de um monitor, cada monitor tem seus próprios espaços de trabalho de 1 a 10. `Super + 2` vai para o segundo espaço de trabalho do monitor em que você está, e a barra superior de cada monitor mostra seus próprios espaços de trabalho e aquele que está exibindo. `Super + Tab` percorre os espaços de trabalho do monitor em que você está. `Super + Shift + Ctrl + Arrows` move a janela em que você está para o monitor naquela direção, para o espaço de trabalho que ele está exibindo, e `Super + Shift + Alt + Arrows` move o espaço de trabalho em que você está para o monitor naquela direção, onde ele assume o mesmo número se estiver livre. Um monitor mantém seus espaços de trabalho quando você o desconecta: eles se juntam aos de outra tela, numerados depois dos que ela já tem, e voltam aos seus números antigos quando o monitor retorna.

Se você mantiver `Super` pressionado e usar o mouse para clicar em uma janela, poderá reorganizar onde ela fica. Se você mantiver `Super` pressionado e usar o botão direito do mouse, poderá redimensionar a janela livremente.

Você fecha uma janela com `Super + W` ou `Super + Q` (e fecha todas as janelas com `Ctrl + Alt + Delete`).

Você também pode entrar em tela cheia com `Super + F` ou até apenas em largura total (mantendo a barra superior) com `Super + Alt + F` ou em tela cheia dentro de uma janela com `Super + Ctrl + F` (bom para o YouTube!).

### Layout dwindle vs scrolling

O layout padrão do Omarchy se chama dwindle. Ele mantém todas as janelas que você abre em um único espaço de trabalho visíveis o tempo todo, mesmo que tenha que encolhê-las.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Mas você também pode escolher transformar um espaço de trabalho no layout scrolling, onde as janelas são alinhadas lado a lado, além da borda visível da tela. Ou você pode torná-lo flutuante, onde as janelas se sobrepõem livremente e você as posiciona por conta própria.

Apertar `Super + L` torna um único espaço de trabalho flutuante, apertar de novo o torna scrolling, e um terceiro toque o retorna para dwindle. `Super + Alt + L` passa por eles no outro sentido. Uma janela que flutua de qualquer forma — uma que você destacou com `Super + T`, ou um app que sempre abre flutuante — continua flutuando quando o espaço de trabalho volta para o tiling. A barra superior marca o espaço de trabalho em que você está com seu layout: um quadrado para dwindle, um triângulo para flutuante e um círculo para scrolling. Clicar nessa marca também alterna o layout, assim como a tecla de display em laptops que têm uma.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

A escolha é por espaço de trabalho, e ela permanece. Então você pode manter o espaço de trabalho 1 em dwindle para navegar e o espaço de trabalho 2 em scrolling para código, e eles voltarão assim após uma reinicialização.

Se você quiser usar o layout scrolling como padrão, pode definir isso em `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Espaços de trabalho flutuantes

Um espaço de trabalho flutuante funciona como um desktop tradicional: as janelas se sobrepõem, e você as move e dimensiona por conta própria. Cada janela ganha uma barra de título nas cores do seu tema, com botões para minimizar, maximizar, colocar em tiling e fechar. `Super + M` também minimiza a janela com foco. Uma janela minimizada aguarda no dock; clique no seu app para trazê-la de volta. Clique em uma janela para trazê-la para frente. Redimensione-a a partir de qualquer borda ou canto. Dê um clique duplo em uma barra de título para maximizar a janela enquanto mantém a barra superior à vista, e de novo para recuperar seu tamanho antigo. O Chrome e outros navegadores baseados no Chromium ganham a mesma barra de título, porque o Omarchy os configura para usar a barra de título do sistema. Um navegador que você voltou para seu próprio frame pula a barra de título e usa seu próprio cabeçalho em vez disso; `Super + Alt + F` o maximiza, e `Super + M` o minimiza.

Todo espaço de trabalho tem um dock, com seus apps fixados, tudo o que está em execução, e uma grade com todos os apps atrás do botão de apps, que `Super + Alt + Space` e _Apps_ no menu do Omarchy também abrem. Clique com o botão direito em um app na grade, ou aperte `Delete`, para desinstalá-lo. Clique em um app para abri-lo, ou para trazer sua janela para frente; clique de novo para percorrer suas janelas. O Files só traz de volta uma janela do espaço de trabalho em que você está e, caso contrário, abre uma nova, e o Terminal e o Agent sempre iniciam outra, embora uma janela minimizada volte primeiro. Um clique com o botão do meio abre uma nova janela. Arraste um ícone ao longo do dock para movê-lo; arrastar um app em execução para entre os outros o mantém ali. Clique com o botão direito para manter um app no dock, tirá-lo ou encerrá-lo. O dock permanece visível enquanto um espaço de trabalho está vazio, e uma vez que o espaço de trabalho tem uma janela ele se esconde até o ponteiro atingir sua borda. Uma janela em tela cheia o esconde completamente. Arraste o botão de apps em direção a outra borda da tela para mover o dock para lá. Clique com o botão direito nele para _Position_, para escolher uma borda, _Layout_, para definir o layout padrão como _Appearance > Workspace Layout_ faz, e _Visibility_, para manter o dock sempre ativado, fazer o primeiro app escondê-lo, ou mantê-lo sempre oculto. `omarchy dock visibility always` define isso a partir de um terminal. Os ícones ficam nus em um espaço de trabalho vazio, e em uma prateleira vítrea que desfoca o que estiver atrás deles uma vez que o espaço de trabalho tem uma janela; _Background_ no mesmo menu os mantém _Glassy_ ou _Clear_ sempre em vez disso, como _Appearance > Dock > Dock Background_ e `omarchy dock background glassy` fazem. A posição também está em _Appearance > Dock > Dock Position_, e `omarchy dock position left` a define a partir de um terminal. Apps que você mantém no dock ficam esmaecidos enquanto não estão em execução. Para desligar o dock, use _Appearance > Dock > Dock Visibility > Disable Dock_ ou `omarchy dock visibility off`.

Novos espaços de trabalho, e qualquer um ao qual você não tenha dado um layout próprio com `Super + L`, usam o layout padrão. Alterar o padrão redefine para ele todo espaço de trabalho sem janelas, enquanto um com janelas mantém o layout que tem. Uma janela minimizada para o dock ainda conta como uma janela no espaço de trabalho que deixou. Escolha-o em _Appearance > Workspace Layout_: Tiling, Floating ou Scrolling. `omarchy hyprland workspace layout default scrolling` define isso a partir de um terminal.

### Agrupando janelas

As janelas podem ser agrupadas usando `Super + G`. Uma vez que você está em um grupo, toda janela que iniciar enquanto ele estiver ativo pertencerá ao grupo. Você pode se mover entre essas janelas agrupadas usando `Super + Ctrl + Arrow Left/Right` ou `Super + Alt + 1/2/3/4` para ir diretamente às janelas agrupadas em ordem.

Você pode mover uma janela para fora do agrupamento com `Super + Alt + G` ou desmontar o grupo inteiro apertando `Super + G` de novo. Por fim, você pode mover janelas de fora do grupo para dentro dele com `Super + Alt + Arrows`.

### Destacando janelas

Você pode destacar uma janela de sua alocação de espaço de trabalho com `Super + O`. Isso a fixará como uma janela flutuante que acompanha você para qualquer espaço de trabalho a que você vá. Ótimo para players de vídeo e similares.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Espaço de trabalho scratchpad

Há um espaço de trabalho scratchpad especial em tamanho total que se sobrepõe ao espaço de trabalho em que você está no momento. Você acessa o que está nele usando `Super + S`, e coloca janelas lá usando `Super + Alt + S`.

Funciona bem para controles ou um terminal com os quais você quer interagir rapidamente sem sair do espaço de trabalho atual.

### Console Quake

Por fim, há um console Quake de meia altura que desce sobre o espaço de trabalho em que você está no momento. Alterne-o com `Super + the key above Tab` (grave em layouts dos EUA), e coloque uma janela lá usando `Super + Shift + the key above Tab`.

Na primeira vez em que ele abre, ele inicia seu agent padrão, ou pede que você escolha um se ainda não escolheu um. Enquanto o console contém uma única janela, ele desce como um painel centralizado em vez de ocupar toda a tela. Coloque um segundo app nele e ele volta para a largura total, para que os dois tenham espaço para ficar lado a lado.

Para mover uma janela para fora do scratchpad ou do console, envie-a diretamente para outro espaço de trabalho com algo como `Super + Shift + 1`.

### Leva um tempo para se acostumar!

Leva um pouco de tempo para se acostumar a navegar pelo seu desktop assim, mas uma vez que você se acostume, será difícil voltar para uma experiência de desktop tradicional dirigida pelo mouse!
