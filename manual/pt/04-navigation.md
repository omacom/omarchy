# Navegação

Tudo no Omarchy acontece através do teclado — _TUDO!_ Quando o sistema arranca pela primeira vez, literalmente não consegue fazer nada só com o rato. Mas pode carregar em `Super + Space` para mostrar o Menu Omarchy e, a partir daqui, consegue fazer praticamente tudo.

Mas o menu Omarchy nem sequer foi pensado para ser a principal forma de operar o sistema na maior parte do tempo. Conseguimos ser mais rápidos do que isso! Todas as aplicações mais importantes estão associadas diretamente a teclas de atalho individuais. Abre o terminal com `Super + Return` e um navegador com `Super + Shift + Return`. Experimente fazer um a seguir ao outro, e verá a magia da disposição em mosaico do Hyprland em ação:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Pode depois carregar em `Super + J` para as empilhar umas sobre as outras, em vez de lado a lado:

 ![navigation-stacked](images/navigation-stacked.webp)

Carregue outra vez em `Super + J` para as devolver às posições lado a lado. Depois experimente `Super + Shift + Arrow Right` enquanto estiver no navegador para trocar as janelas.

Agora experimente `Super + Shift + T` para abrir o monitor de Atividade. Surgirá como uma janela flutuante, com uma barra de título para a arrastar e botões para a minimizar, maximizar, colocar em mosaico e fechar. Todas as janelas flutuantes têm uma, onde quer que estejam. Pode colocá-la em mosaico com o seu botão de mosaico ou com `Super + T` (e carregue nisso outra vez para a tornar flutuante novamente, uma vez que uma janela em mosaico não tem barra de título). Agora carregue em `Super + Shift + F` para abrir o gestor de ficheiros. Ficará com um arranjo de quatro janelas muito bem organizado:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Navega entre as janelas que pretende ativar com `Super + Arrow`. Isto mudará o foco e moverá o cursor para o centro da nova aplicação. No limite de um ecrã, continua para o monitor desse lado.

Se carregar em `Super + Shift + 2`, moverá a aplicação atualmente focada para o segundo espaço de trabalho. `Super + Shift + 1` move-a de volta. (E `Super + Shift + Alt + 2` moverá a aplicação atualmente focada para o segundo espaço de trabalho sem mudar para ele).

Com mais de um monitor, cada monitor tem os seus próprios espaços de trabalho de 1 a 10. `Super + 2` vai para o segundo espaço de trabalho do monitor em que estiver, e a barra superior de cada monitor mostra os seus próprios espaços de trabalho e aquele que está a apresentar. `Super + Tab` percorre ciclicamente os espaços de trabalho do monitor em que estiver. `Super + Shift + Ctrl + Arrows` move a janela em que estiver para o monitor nessa direção, para o espaço de trabalho que ele está a apresentar, e `Super + Shift + Alt + Arrows` move o espaço de trabalho em que estiver para o monitor nessa direção, onde assume o mesmo número, se estiver livre. Um monitor mantém os seus espaços de trabalho quando o desconecta: juntam-se aos de outro ecrã, numerados a seguir aos que esse já tem, e voltam aos números antigos quando o monitor regressa.

Se mantiver `Super` premido e utilizar o rato para clicar numa janela, poderá reorganizar onde ela fica. Se mantiver `Super` premido e utilizar o botão direito do rato, pode redimensionar livremente a janela.

Fecha uma janela com `Super + W` ou `Super + Q` (e fecha todas as janelas com `Ctrl + Alt + Delete`).

Também pode passar para ecrã inteiro com `Super + F`, ou até apenas para largura total (mantendo a barra superior) com `Super + Alt + F`, ou para ecrã inteiro dentro de uma janela com `Super + Ctrl + F` (ideal para o YouTube!).

### Dwindle vs. disposição scrolling

A disposição predefinida do Omarchy chama-se dwindle. Mantém todas as janelas abertas num único espaço de trabalho visíveis em permanência, mesmo que tenha de as encolher.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Mas também pode optar por transformar um espaço de trabalho na disposição scrolling, em que as janelas ficam alinhadas lado a lado, para lá do limite visível do ecrã. Ou pode torná-lo flutuante, em que as janelas se sobrepõem livremente e é o utilizador a posicioná-las.

Carregar em `Super + L` torna um único espaço de trabalho flutuante, carregar outra vez torna-o scrolling e uma terceira vez devolve-o a dwindle. `Super + Alt + L` percorre-os na direção oposta. Uma janela que já seja flutuante — uma que tenha destacado com `Super + T`, ou uma aplicação que abre sempre como flutuante — mantém-se flutuante quando o espaço de trabalho volta ao modo em mosaico. A barra superior assinala o espaço de trabalho em que estiver com a sua disposição: um quadrado para dwindle, um triângulo para flutuante e um círculo para scrolling. Clicar nessa marca também percorre ciclicamente a disposição, tal como a tecla de ecrã nos portáteis que a têm.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

A escolha é por espaço de trabalho e mantém-se. Assim, pode manter o espaço de trabalho 1 em dwindle para navegar e o espaço de trabalho 2 em scrolling para programar, e voltarão a estar assim depois de um reinício.

Se quiser utilizar a disposição scrolling como predefinida, pode defini-lo em `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Espaços de trabalho flutuantes

Um espaço de trabalho flutuante funciona como um ambiente de trabalho tradicional: as janelas sobrepõem-se e é o utilizador a movê-las e a dimensioná-las. Cada janela recebe uma barra de título com as cores do seu tema, com botões para minimizar, maximizar, colocar em mosaico e fechar. `Super + M` também minimiza a janela focada. Uma janela minimizada aguarda na dock; clique na sua aplicação para a trazer de volta. Clique numa janela para a trazer para a frente. Redimensione-a a partir de qualquer extremidade ou canto. Clique duas vezes numa barra de título para maximizar a janela mantendo a barra superior visível, e outra vez para recuperar o tamanho antigo. O Chrome e outros navegadores baseados em Chromium, o Disks e o Document Viewer ignoram a barra de título e utilizam, em vez disso, o seu próprio cabeçalho; `Super + Alt + F` maximiza-os e `Super + M` minimiza-os.

Cada espaço de trabalho tem uma dock, com as suas aplicações fixadas, tudo o que está em execução e uma grelha com todas as aplicações atrás do botão de aplicações, que `Super + Alt + Space` e _Apps_ no menu Omarchy também abrem. Clique com o botão direito numa aplicação da grelha, ou carregue em `Delete`, para a desinstalar. Clique numa aplicação para a abrir, ou para trazer a sua janela para a frente; clique outra vez para percorrer as suas janelas. O Files só traz de volta uma janela do espaço de trabalho em que estiver e, caso contrário, abre uma nova, e o Terminal e o Agent iniciam sempre outra, embora uma janela minimizada volte primeiro. Um clique com o botão do meio abre uma nova janela. Arraste um ícone ao longo da dock para o mover; arrastar uma aplicação em execução para junto das outras mantém-na lá. Clique com o botão direito para manter uma aplicação na dock, retirá-la de lá ou fechá-la. A dock mantém-se visível enquanto um espaço de trabalho estiver vazio e, assim que o espaço de trabalho tiver uma janela, oculta-se até o ponteiro chegar à sua extremidade. Uma janela em ecrã inteiro oculta-a por completo. Arraste o botão de aplicações em direção a outra extremidade do ecrã para mover a dock para lá. Clique com o botão direito para _Posição_, para escolher uma extremidade, _Disposição_, para definir a disposição predefinida tal como _Aparência > Disposição do Espaço de Trabalho_ faz, e _Visibilidade_, para manter a dock sempre visível, fazer com que a primeira aplicação a oculte, ou mantê-la sempre oculta. `omarchy dock visibility always` define isso a partir de um terminal. Os ícones assentam numa prateleira vítrea que desfoca tudo o que estiver atrás deles; _Fundo > Limpar_ no mesmo menu deixa-os, em vez disso, sem fundo, tal como _Aparência > Dock > Fundo da Dock > Limpar Dock_ e `omarchy dock background none` fazem. A posição também está em _Aparência > Dock > Posição da Dock_, e `omarchy dock position left` define-a a partir de um terminal. As aplicações mantidas na dock ficam esbatidas enquanto não estiverem em execução. Para desligar a dock, utilize _Aparência > Dock > Visibilidade da Dock > Desativar Dock_ ou `omarchy dock visibility off`.

Os espaços de trabalho novos, e qualquer um a que não tenha atribuído uma disposição própria com `Super + L`, utilizam a disposição predefinida. Alterar a predefinição repõe nela todos os espaços de trabalho sem janelas, enquanto um espaço com janelas mantém a disposição que tiver. Uma janela minimizada para a dock continua a contar como uma janela no espaço de trabalho de onde saiu. Escolha-a em _Aparência > Disposição do Espaço de Trabalho_: Mosaico, Flutuante ou Scrolling. `omarchy hyprland workspace layout default scrolling` define-a a partir de um terminal.

### Agrupar janelas

As janelas podem ser agrupadas com `Super + G`. Assim que estiver num grupo, todas as janelas que abrir enquanto ele estiver ativo pertencerão ao grupo. Pode mover-se entre estas janelas agrupadas com `Super + Ctrl + Arrow Left/Right` ou `Super + Alt + 1/2/3/4` para ir diretamente para as janelas agrupadas por ordem.

Pode retirar uma janela do grupo com `Super + Alt + G` ou desmontar o grupo inteiro carregando outra vez em `Super + G`. Por fim, pode mover janelas exteriores ao grupo para dentro dele com `Super + Alt + Arrows`.

### Destacar janelas

Pode retirar uma janela do espaço de trabalho a que está atribuída com `Super + O`. Isso fixá-la-á como uma janela flutuante que o acompanha para qualquer espaço de trabalho para onde vá. Ótimo para leitores de vídeo e afins.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Espaço de trabalho scratchpad

Existe um espaço de trabalho scratchpad especial, em tamanho completo, que se sobrepõe ao espaço de trabalho em que estiver. Pode aceder ao que lá estiver utilizando `Super + S` e colocar janelas lá utilizando `Super + Alt + S`.

Funciona bem para controlos ou um terminal com que queira interagir rapidamente sem sair do espaço de trabalho atual.

### Consola Quake

Por fim, existe uma consola Quake de meia altura que desce sobre o espaço de trabalho em que estiver. Ative-a e desative-a com `Super + the key above Tab` (acento grave nos esquemas de teclado dos EUA) e coloque uma janela lá utilizando `Super + Shift + the key above Tab`.

Da primeira vez que abre, inicia o seu agente predefinido, ou pede-lhe que escolha um, caso ainda não tenha escolhido nenhum. Enquanto a consola tiver uma única janela, desce como um painel centrado, em vez de ocupar todo o ecrã. Coloque uma segunda aplicação nela e volta à largura total, para que as duas tenham espaço para ficar lado a lado.

Para retirar uma janela do scratchpad ou da consola, envie-a diretamente para outro espaço de trabalho com algo como `Super + Shift + 1`.

### É preciso algum tempo para habituar!

É preciso algum tempo para se habituar a navegar no ambiente de trabalho desta forma, mas, assim que o fizer, será difícil voltar a uma experiência tradicional de ambiente de trabalho controlada pelo rato!
