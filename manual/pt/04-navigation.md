# Navegação

Tudo no Omarchy acontece através do teclado — _TUDO!_ Quando o sistema arranca pela primeira vez, literalmente não consegues fazer nada só com o rato. Mas podes carregar em `Super + Space` para revelar o Menu Omarchy e, a partir daí, podes fazer praticamente tudo.

Mas nem sequer é suposto o menu Omarchy ser a forma principal de operar o sistema na maior parte do tempo. Conseguimos ser mais rápidos do que isso! Todas as aplicações mais importantes estão ligadas diretamente a teclas de atalho individuais. Arrancas o terminal com `Super + Return` e um browser com `Super + Shift + Return`. Experimenta fazer um a seguir ao outro e vais ver a magia do tiling do Hyprland em ação:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Depois, podes carregar em `Super + J` para as empilhar uma por cima da outra em vez de lado a lado:

 ![navigation-stacked](images/navigation-stacked.webp)

Carrega outra vez em `Super + J` para as voltares a pôr lado a lado. Depois experimenta `Super + Shift + Arrow Right` enquanto estás no browser para trocar as janelas.

Agora experimenta `Super + Shift + T` para abrir o monitor Activity. Esse vai aparecer como uma janela flutuante, com uma barra de título pela qual o podes arrastar e botões para minimizar, maximizar, colocar em mosaico e fechar. Todas as janelas flutuantes têm uma, onde quer que estejam. Podes colocá-la em mosaico usando o respetivo botão de mosaico ou `Super + T` (e carrega outra vez para a tornares flutuante outra vez, já que uma janela em mosaico não tem barra de título). Agora carrega em `Super + Shift + F` para abrir o gestor de ficheiros. Vais ficar com uma configuração a quatro bem arrumada:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Navegas entre as janelas para escolheres qual queres ativar com `Super + Arrow`. Isto muda o foco e move o cursor para o centro da nova aplicação. No limite de um ecrã, continua para o monitor desse lado.

Se carregares em `Super + Shift + 2`, moves a aplicação atualmente em foco para a segunda área de trabalho. `Super + Shift + 1` volta a movê-la. (E `Super + Shift + Alt + 2` move a aplicação atualmente em foco para a segunda área de trabalho sem mudar para ela).

Com mais do que um monitor, cada monitor tem as suas próprias áreas de trabalho de 1 a 10. `Super + 2` vai para a segunda área de trabalho do monitor onde estás, e a barra superior de cada monitor mostra as suas próprias áreas de trabalho e aquela que está a mostrar. `Super + Tab` percorre as áreas de trabalho do monitor onde estás. `Super + Shift + Ctrl + Arrows` move a janela onde estás para o monitor nessa direção, para a área de trabalho que ele está a mostrar, e `Super + Shift + Alt + Arrows` move a área de trabalho onde estás para o monitor nessa direção, onde ela assume o mesmo número se estiver livre. Um monitor mantém as suas áreas de trabalho quando o desligas: elas juntam-se às de outro ecrã, numeradas a seguir às que ele já tem, e voltam aos números antigos quando o monitor regressa.

Se mantiveres premido `Super` e usares o rato para clicar numa janela, vais conseguir reorganizar onde ela fica. Se mantiveres `Super` e usares o botão direito do rato, podes redimensionar a janela livremente.

Fechas uma janela com `Super + W` ou `Super + Q` (e fechas todas as janelas com `Ctrl + Alt + Delete`).

Também podes passar para ecrã inteiro com `Super + F`, ou apenas para a largura total (mantendo a barra superior) com `Super + Alt + F`, ou para ecrã inteiro dentro de uma janela com `Super + Ctrl + F` (ótimo para o YouTube!).

### Layout dwindle vs. scrolling

O layout predefinido do Omarchy chama-se dwindle. Mantém todas as janelas que abres numa única área de trabalho visíveis a todo o momento, mesmo que tenha de as encolher.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Mas também podes optar por transformar uma área de trabalho no layout scrolling, onde as janelas ficam alinhadas lado a lado, para lá do limite visível do ecrã. Ou podes torná-la flutuante, onde as janelas se sobrepõem livremente e és tu a colocá-las.

Carregar em `Super + L` torna uma única área de trabalho flutuante, carregar outra vez torna-a scrolling e uma terceira vez devolve-a a dwindle. `Super + Alt + L` percorre-os no sentido contrário. Uma janela que já é flutuante — uma que destacaste com `Super + T`, ou uma aplicação que abre sempre flutuante — continua flutuante quando a área de trabalho volta ao mosaico. A barra superior assinala a área de trabalho onde estás com o respetivo layout: um quadrado para dwindle, um triângulo para flutuante e um círculo para scrolling. Clicar nessa marca também percorre os layouts, e o mesmo acontece com a tecla de ecrã nos portáteis que a têm.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

A escolha é por área de trabalho e fica guardada. Por isso, podes manter a área de trabalho 1 em dwindle para navegar na web e a área de trabalho 2 em scrolling para código, e elas vão voltar assim depois de um reinício.

Se quiseres usar o layout scrolling como predefinido, podes defini-lo em `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Áreas de trabalho flutuantes

Uma área de trabalho flutuante funciona como um ambiente de trabalho tradicional: as janelas sobrepõem-se e és tu a movê-las e a dimensioná-las. Cada janela recebe uma barra de título com as cores do teu tema, com botões para minimizar, maximizar, colocar em mosaico e fechar. `Super + M` também minimiza a janela em foco. Uma janela minimizada fica à espera na dock; clica na respetiva aplicação para a trazer de volta. Clica numa janela para a trazer para a frente. Redimensiona-a a partir de qualquer margem ou canto. Faz duplo clique numa barra de título para maximizar a janela mantendo a barra superior visível, e outra vez para recuperar o tamanho antigo. O Chrome e outros browsers baseados em Chromium, o Disks e o Document Viewer dispensam a barra de título e usam antes o seu próprio cabeçalho; `Super + Alt + F` maximiza-os e `Super + M` minimiza-os.

Todas as áreas de trabalho têm uma dock, com as tuas aplicações fixadas, tudo o que está a correr e uma grelha com todas as aplicações atrás do botão de aplicações, que `Super + Alt + Space` e _Apps_ no menu Omarchy também abrem. Clica com o botão direito numa aplicação da grelha, ou carrega em `Delete`, para a desinstalar. Clica numa aplicação para a abrir, ou para trazer a sua janela para a frente; clica outra vez para percorrer as suas janelas. O Files só traz de volta uma janela da área de trabalho onde estás e, caso contrário, abre uma nova, e o Terminal e o Agent iniciam sempre outra, embora uma janela minimizada volte primeiro. Um clique com o botão do meio abre uma nova janela. Arrasta um ícone ao longo da dock para o mover; arrastar uma aplicação em execução para entre as outras mantém-na lá. Clica com o botão direito para manter uma aplicação na dock, retirá-la de lá ou fechá-la. A dock mantém-se visível enquanto uma área de trabalho está vazia e, assim que a área de trabalho tem uma janela, esconde-se até o ponteiro chegar à sua margem. Uma janela em ecrã inteiro esconde-a por completo. Arrasta o botão de aplicações em direção a outra margem do ecrã para mover a dock para lá. Clica nele com o botão direito para _Position_, para escolher uma margem, _Layout_, para definir o layout predefinido tal como _Appearance > Workspace Layout_ faz, e _Visibility_, para manter a dock sempre visível, fazer com que a primeira aplicação a esconda ou mantê-la sempre escondida. `omarchy dock visibility always` define isso a partir de um terminal. A posição também está em _Appearance > Dock > Dock Position_, e `omarchy dock position left` define-a a partir de um terminal. As aplicações que manténs na dock ficam esbatidas enquanto não estão a correr. Para desligar a dock, usa _Appearance > Dock > Dock Visibility > Disable Dock_ ou `omarchy dock visibility off`.

As novas áreas de trabalho, e qualquer uma à qual não tenhas dado um layout próprio com `Super + L`, utilizam o layout predefinido. Alterar a predefinição repõe nela todas as áreas de trabalho sem janelas, enquanto uma que tenha janelas mantém o layout que tem. Uma janela minimizada para a dock continua a contar como uma janela na área de trabalho que deixou. Escolhe-o em _Appearance > Workspace Layout_: Tiling, Floating ou Scrolling. `omarchy hyprland workspace layout default scrolling` define-o a partir de um terminal.

### Agrupar janelas

As janelas podem ser agrupadas usando `Super + G`. Assim que estiveres num grupo, todas as janelas que iniciares enquanto ele estiver ativo vão pertencer ao grupo. Podes mover-te entre estas janelas agrupadas usando `Super + Ctrl + Arrow Left/Right` ou `Super + Alt + 1/2/3/4` para ires diretamente para as janelas agrupadas por ordem.

Podes mover uma janela para fora do grupo com `Super + Alt + G` ou desfazer o grupo inteiro carregando outra vez em `Super + G`. Por fim, podes mover janelas de fora do grupo para dentro dele com `Super + Alt + Arrows`.

### Destacar janelas

Podes destacar uma janela da sua atribuição de área de trabalho com `Super + O`. Isso vai fixá-la como uma janela flutuante que te segue para qualquer área de trabalho a que vás. Ótimo para leitores de vídeo e semelhantes.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Área de trabalho scratchpad

Existe uma área de trabalho scratchpad especial, de tamanho completo, que se sobrepõe à área de trabalho onde estiveres. Acedes ao que está nela usando `Super + S` e colocas janelas lá usando `Super + Alt + S`.

Funciona bem para controlos ou um terminal com os quais queiras interagir rapidamente sem sair da área de trabalho atual.

### Consola Quake

Por fim, existe uma consola Quake de meia altura que desce sobre a área de trabalho onde estiveres. Mostra-a e esconde-a com `Super + the key above Tab` (acento grave nos layouts dos EUA) e coloca uma janela lá usando `Super + Shift + the key above Tab`.

Da primeira vez que abre, inicia o teu agente predefinido, ou pede-te que escolhas um se ainda não tiveres escolhido nenhum. Enquanto a consola tiver uma única janela, desce como um painel centrado em vez de ocupar toda a largura do ecrã. Coloca lá uma segunda aplicação e ela volta à largura total, para as duas terem espaço para ficarem lado a lado.

Para mover uma janela para fora quer do scratchpad quer da consola, envia-a diretamente para outra área de trabalho com algo como `Super + Shift + 1`.

### É preciso habituar-se!

Demora um pouco até te habituares a navegar no teu ambiente de trabalho desta forma, mas, assim que te habituares, vai ser difícil voltar a uma experiência de ambiente de trabalho tradicional orientada pelo rato!
