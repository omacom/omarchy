# Navegação

Tudo no Omarchy acontece através do teclado — _TUDO!_ Quando o sistema arranca pela primeira vez, literalmente não consegues fazer nada só com o rato. Mas podes premir `Super + Space` para revelar o Menu Omarchy e, a partir daqui, podes fazer praticamente tudo.

Mas o menu Omarchy nem sequer foi pensado para ser a forma principal de operar o sistema na maior parte do tempo. Conseguimos ser mais rápidos do que isso! Todas as aplicações mais importantes estão associadas diretamente a atalhos individuais. Arrancas o terminal com `Super + Return` e um navegador com `Super + Shift + Return`. Experimenta fazer um a seguir ao outro e vais ver a magia do tiling do Hyprland em ação:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Depois podes premir `Super + J` para as empilhar uma em cima da outra em vez de lado a lado:

 ![navigation-stacked](images/navigation-stacked.webp)

Prime `Super + J` outra vez para as devolver às posições lado a lado. Depois experimenta `Super + Shift + Arrow Right` enquanto estiveres no navegador para trocar as janelas.

Experimenta agora `Super + Shift + T` para iniciar o monitor de atividade. Esse aparecerá como uma janela flutuante, com uma barra de título pela qual a podes arrastar e botões para minimizar, maximizar, colocar em mosaico e fechar. Todas as janelas flutuantes têm uma, onde quer que estejam. Podes colocá-la em mosaico usando o seu botão de mosaico ou `Super + T` (e premir isso outra vez para a tornar flutuante de novo, já que uma janela em mosaico não tem barra de título). Agora prime `Super + Shift + F` para abrir o gestor de ficheiros. Vais ficar com uma configuração impecável em quatro partes:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Navegas entre as janelas para escolher a que queres ativa com `Super + Arrow`. Isso muda o foco e move o cursor para o centro da nova aplicação. Na margem de um ecrã, continua para o monitor desse lado.

Se premires `Super + Shift + 2`, moves a aplicação atualmente focada para o segundo espaço de trabalho. `Super + Shift + 1` traz-la de volta. (E `Super + Shift + Alt + 2` move a aplicação atualmente focada para o segundo espaço de trabalho sem mudar para ele).

Com mais de um monitor, cada monitor tem os seus próprios espaços de trabalho de 1 a 10. `Super + 2` vai para o segundo espaço de trabalho do monitor onde estás, e a barra superior de cada monitor mostra os seus próprios espaços de trabalho e aquele que está a apresentar. `Super + Tab` percorre os espaços de trabalho do monitor onde estás. `Super + Shift + Ctrl + Arrows` move a janela onde estás para o monitor nessa direção, para o espaço de trabalho que ele está a apresentar, e `Super + Shift + Alt + Arrows` move o espaço de trabalho onde estás para o monitor nessa direção, onde assume o mesmo número se estiver livre. Um monitor mantém os seus espaços de trabalho quando o desligas: eles juntam-se aos de outro ecrã, numerados a seguir aos que ele já tem, e voltam aos seus números antigos quando o monitor regressa.

Se mantiveres `Super` premido e usares o rato para clicar numa janela, vais conseguir reorganizar onde ela fica. Se mantiveres `Super` premido e usares o botão direito do rato, podes redimensionar livremente a janela.

Fechas uma janela com `Super + W` ou `Super + Q` (e fechas todas as janelas com `Ctrl + Alt + Delete`).

Também podes passar a ecrã inteiro com `Super + F` ou até apenas a largura total (mantendo a barra superior) com `Super + Alt + F` ou a ecrã inteiro dentro de uma janela com `Super + Ctrl + F` (ótimo para o YouTube!).

### Dwindle vs. layout scrolling

O layout predefinido do Omarchy chama-se dwindle. Mantém todas as janelas que abres num único espaço de trabalho visíveis a todo o momento, mesmo que tenha de as encolher.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Mas também podes optar por transformar um espaço de trabalho no layout scrolling, onde as janelas ficam alinhadas lado a lado, para lá da margem visível do ecrã. Ou podes torná-lo flutuante, onde as janelas se sobrepõem livremente e és tu a colocá-las.

Premir `Super + L` torna um único espaço de trabalho flutuante, premir outra vez torna-o scrolling e uma terceira vez devolve-o a dwindle. `Super + Alt + L` percorre-os na direção contrária. Uma janela que já seja flutuante de qualquer forma — uma que tenhas destacado com `Super + T`, ou uma aplicação que abra sempre flutuante — mantém-se flutuante quando o espaço de trabalho volta ao tiling. A barra superior assinala o espaço de trabalho onde estás com o respetivo layout: um quadrado para dwindle, um triângulo para flutuante e um círculo para scrolling. Clicar nessa marca também percorre os layouts, tal como a tecla de ecrã nos portáteis que a têm.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

A escolha é por espaço de trabalho e mantém-se. Por isso podes manter o espaço de trabalho 1 em dwindle para navegar e o espaço de trabalho 2 em scrolling para código, e eles vão voltar dessa forma depois de um reinício.

Se quiseres usar o layout scrolling como predefinição, podes defini-lo em `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Espaços de trabalho flutuantes

Um espaço de trabalho flutuante funciona como um ambiente de trabalho tradicional: as janelas sobrepõem-se e és tu a movê-las e a dimensioná-las. Cada janela recebe uma barra de título com as cores do teu tema, com botões para minimizar, maximizar, colocar em mosaico e fechar. `Super + M` também minimiza a janela focada. Uma janela minimizada fica à espera na dock; clica na respetiva aplicação para a trazer de volta. Clica numa janela para a trazer para a frente. Redimensiona-a a partir de qualquer margem ou canto. Faz duplo clique numa barra de título para maximizar a janela mantendo a barra superior visível, e outra vez para recuperar o tamanho antigo. O Chrome e outros navegadores baseados em Chromium, o Disks e o Document Viewer dispensam a barra de título e usam o seu próprio cabeçalho; `Super + Alt + F` maximiza-os e `Super + M` minimiza-os.

Cada espaço de trabalho tem uma dock, com as tuas aplicações fixadas, tudo o que está a correr e uma grelha com todas as aplicações por trás do botão de aplicações, que `Super + Alt + Space` e _Apps_ no menu Omarchy também abrem. Clica com o botão direito numa aplicação na grelha, ou prime `Delete`, para a desinstalar. Clica numa aplicação para a abrir, ou para trazer a sua janela para a frente; clica outra vez para percorrer as suas janelas. O Files só traz de volta uma janela do espaço de trabalho onde estás e, caso contrário, abre uma nova, e o Terminal e o Agent iniciam sempre outra, embora uma janela minimizada volte primeiro. O clique com o botão do meio abre uma nova janela. Arrasta um ícone ao longo da dock para o mover; arrastar uma aplicação em execução para o meio das outras mantém-na lá. Clica com o botão direito para manter uma aplicação na dock, retirá-la de lá ou fechá-la. A dock mantém-se visível enquanto um espaço de trabalho estiver vazio e, assim que o espaço de trabalho tiver uma janela, esconde-se até o ponteiro chegar à sua margem. Uma janela em ecrã inteiro esconde-a por completo. Arrasta o botão de aplicações para outra margem do ecrã para mover a dock para lá. Clica nele com o botão direito para _Position_, para escolher uma margem, _Layout_, para definir o layout predefinido tal como _Appearance > Workspace Layout_ faz, e _Visibility_, para manter a dock sempre visível, fazer com que a primeira aplicação a esconda ou mantê-la sempre escondida. `omarchy dock visibility always` define isso a partir de um terminal. Os ícones ficam diretamente sobre o que estiver por trás deles; _Backdrop_ no mesmo menu coloca uma prateleira desfocada por baixo deles, tal como _Appearance > Dock > Dock Backdrop_ e `omarchy dock backdrop on` fazem. A posição também está em _Appearance > Dock > Dock Position_, e `omarchy dock position left` define-a a partir de um terminal. As aplicações que manténs na dock ficam esbatidas enquanto não estiverem a correr. Para desligar a dock, usa _Appearance > Dock > Dock Visibility > Disable Dock_ ou `omarchy dock visibility off`.

Os espaços de trabalho novos, e qualquer um a que não tenhas dado um layout próprio com `Super + L`, usam o layout predefinido. Alterar a predefinição repõe nela todos os espaços de trabalho sem janelas, enquanto um com janelas mantém o layout que tem. Uma janela minimizada para a dock continua a contar como uma janela no espaço de trabalho que deixou. Escolhe-o em _Appearance > Workspace Layout_: Tiling, Floating ou Scrolling. `omarchy hyprland workspace layout default scrolling` define-o a partir de um terminal.

### Agrupar janelas

As janelas podem ser agrupadas usando `Super + G`. Quando estiveres num grupo, todas as janelas que iniciares enquanto esse grupo estiver ativo pertencerão ao grupo. Podes mover-te entre essas janelas agrupadas usando `Super + Ctrl + Arrow Left/Right` ou `Super + Alt + 1/2/3/4` para ir diretamente para as janelas agrupadas por ordem.

Podes retirar uma janela do grupo com `Super + Alt + G` ou desfazer todo o grupo premindo `Super + G` outra vez. Por fim, podes mover janelas de fora do grupo para dentro dele com `Super + Alt + Arrows`.

### Destacar janelas

Podes destacar uma janela da atribuição do seu espaço de trabalho com `Super + O`. Isso fixa-a como uma janela flutuante que te acompanha para qualquer espaço de trabalho a que vás. Ótimo para leitores de vídeo e afins.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Espaço de trabalho scratchpad

Há um espaço de trabalho scratchpad especial, de tamanho completo, que se sobrepõe ao espaço de trabalho onde estás de momento. Acedes ao que está nele usando `Super + S` e colocas janelas lá usando `Super + Alt + S`.

Funciona bem para controlos ou para um terminal com que queres interagir rapidamente sem sair do espaço de trabalho atual.

### Consola Quake

Por fim, há uma consola Quake de meia altura que desce sobre o espaço de trabalho onde estás de momento. Alterna-a com `Super + the key above Tab` (grave nos layouts dos EUA) e coloca uma janela lá usando `Super + Shift + the key above Tab`.

A primeira vez que abre, inicia o teu agente predefinido, ou pede-te para escolheres um se ainda não tiveres escolhido nenhum. Enquanto a consola tiver uma única janela, desce como um painel centrado em vez de abranger todo o ecrã. Coloca uma segunda aplicação nela e ela volta à largura total, para as duas terem espaço para ficar lado a lado.

Para retirar uma janela do scratchpad ou da consola, envia-a diretamente para outro espaço de trabalho com algo como `Super + Shift + 1`.

### É preciso habituares-te!

Leva algum tempo até te habituares a navegar no teu ambiente de trabalho assim, mas quando conseguires, vai ser difícil voltar a uma experiência tradicional de ambiente de trabalho controlado pelo rato!
