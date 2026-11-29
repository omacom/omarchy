# Navegação

Tudo no Omarchy acontece através do teclado — _TUDO!_ Quando o sistema arranca pela primeira vez, literalmente não consegues fazer nada só com o rato. Mas podes premir `Super + Space` para revelar o Menu Omarchy e, a partir daqui, podes fazer praticamente tudo.

Mas o menu Omarchy nem sequer foi pensado para ser a principal forma de operar o sistema na maior parte do tempo. Conseguimos ser mais rápidos do que isso! Todas as aplicações mais importantes estão associadas diretamente a teclas de atalho individuais. Arrancas o terminal com `Super + Return` e um navegador com `Super + Shift + Return`. Experimenta fazer um a seguir ao outro e vais ver a magia do mosaico do Hyprland em ação:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Depois, podes premir `Super + J` para as empilhar uma por cima da outra em vez de lado a lado:

 ![navigation-stacked](images/navigation-stacked.webp)

Prime `Super + J` outra vez para as devolveres às suas posições lado a lado. Depois, experimenta `Super + Shift + Arrow Right` enquanto estás no navegador para trocares as janelas.

Experimenta agora `Super + Shift + T` para arrancar o Monitor de Atividade. Vai aparecer como uma janela flutuante, com uma barra de título por onde a podes arrastar e botões para a minimizar, maximizar, colocar em mosaico e fechar. Todas as janelas flutuantes têm uma, onde quer que estejam. Podes colocá-la em mosaico com o seu botão de mosaico ou com `Super + T` (e premir isso outra vez para a tornar flutuante de novo, já que uma janela em mosaico não tem barra de título). Agora prime `Super + Shift + F` para abrir o gestor de ficheiros. Vais ficar com uma configuração bem organizada com quatro janelas:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Navegas entre as janelas para escolhêres a que queres ativa com `Super + Arrow`. Isto vai mudar o foco e mover o cursor para o centro da nova aplicação. No limite de um ecrã, continua para o monitor desse lado.

Se premires `Super + Shift + 2`, vais mover a aplicação focada atual para o segundo espaço de trabalho. `Super + Shift + 1` traz-la de volta. (E `Super + Shift + Alt + 2` vai mover a aplicação focada atual para o segundo espaço de trabalho sem mudar para ele).

Com mais do que um monitor, cada monitor tem os seus próprios espaços de trabalho de 1 a 10. `Super + 2` vai para o segundo espaço de trabalho do monitor onde estás, e a barra superior de cada monitor mostra os seus próprios espaços de trabalho e aquele que está a mostrar. `Super + Tab` percorre ciclicamente os espaços de trabalho do monitor onde estás. `Super + Shift + Ctrl + Arrows` move a janela onde estás para o monitor nessa direção, para o espaço de trabalho que ele está a mostrar, e `Super + Shift + Alt + Arrows` move o espaço de trabalho onde estás para o monitor nessa direção, onde assume o mesmo número se estiver livre. Um monitor mantém os seus espaços de trabalho quando o desligas: juntam-se aos de outro ecrã, numerados a seguir aos que esse já tem, e voltam aos seus números antigos quando o monitor regressa.

Se mantiveres `Super` premido e usares o rato para clicar numa janela, vais conseguir reorganizar onde ela fica. Se mantiveres `Super` premido e usares o botão direito do rato, podes redimensionar a janela livremente.

Fechas uma janela com `Super + W` ou `Super + Q` (e fechas todas as janelas com `Ctrl + Alt + Delete`).

Também podes passar para ecrã inteiro com `Super + F`, ou só para a largura total (mantendo a barra superior) com `Super + Alt + F`, ou para ecrã inteiro dentro de uma janela com `Super + Ctrl + F` (ótimo para o YouTube!).

### Esquema dwindle vs. scrolling

O esquema predefinido do Omarchy chama-se dwindle. Mantém todas as janelas que abres num único espaço de trabalho sempre visíveis, mesmo que tenha de as encolher.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Mas também podes escolher transformar um espaço de trabalho no esquema scrolling, em que as janelas ficam alinhadas lado a lado, para lá do limite visível do ecrã. Ou podes torná-lo flutuante, em que as janelas se sobrepõem livremente e és tu a colocá-las.

Premir `Super + L` torna um único espaço de trabalho flutuante, premir outra vez torna-o scrolling, e uma terceira pressão faz regressar ao dwindle. `Super + Alt + L` percorre-os no sentido inverso. Uma janela que já é flutuante de qualquer forma — uma que tenhas destacado com `Super + T`, ou uma aplicação que abre sempre flutuante — continua flutuante quando o espaço de trabalho volta ao mosaico. A barra superior assinala o espaço de trabalho onde estás com o seu esquema: um quadrado para dwindle, um triângulo para flutuante e um círculo para scrolling. Clicar nessa marca também percorre ciclicamente o esquema, e o mesmo acontece com a tecla de ecrã nos portáteis que a têm.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

A escolha é feita por espaço de trabalho e mantém-se. Assim, podes manter o espaço de trabalho 1 em dwindle para navegar na Web e o espaço de trabalho 2 em scrolling para código, e eles vão voltar dessa forma depois de um reinício.

Se quiseres usar o esquema scrolling como predefinido, podes definir isso em `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Espaços de trabalho flutuantes

Um espaço de trabalho flutuante funciona como um ambiente de trabalho tradicional: as janelas sobrepõem-se e és tu a movê-las e a dimensioná-las. Cada janela recebe uma barra de título nas cores do teu tema, com botões para minimizar, maximizar, colocar em mosaico e fechar. `Super + M` também minimiza a janela focada. Uma janela minimizada fica à espera na dock; clica na sua aplicação para a trazeres de volta. Clica numa janela para a trazer para a frente. Redimensiona-a a partir de qualquer extremidade ou canto. Faz duplo clique numa barra de título para maximizar a janela mantendo a barra superior visível, e outra vez para recuperares o seu tamanho antigo. O Chrome e outros navegadores baseados no Chromium, o Disks e o Document Viewer ignoram a barra de título e usam antes o seu próprio cabeçalho; `Super + Alt + F` maximiza-os e `Super + M` minimiza-os.

Cada espaço de trabalho tem uma dock, com as tuas aplicações fixadas, tudo o que está em execução e uma grelha com todas as aplicações por trás do botão de aplicações, que `Super + Alt + Space` e _Apps_ no menu Omarchy também abrem. Clica com o botão direito numa aplicação da grelha, ou prime `Delete`, para a desinstalares. Clica numa aplicação para a abrires, ou para trazeres a sua janela para a frente; clica outra vez para percorreres ciclicamente as suas janelas. O Files só traz de volta uma janela do espaço de trabalho onde estás e, caso contrário, abre uma nova, e o Terminal e o Agent arrancam sempre outra, embora uma janela minimizada volte primeiro. Um clique com o botão do meio abre uma nova janela. Arrasta um ícone ao longo da dock para o moveres; arrastar uma aplicação em execução para o meio das outras mantém-na lá. Clica com o botão direito para manteres uma aplicação na dock, a retirares de lá ou a encerrares. A dock mantém-se visível enquanto um espaço de trabalho está vazio e, assim que o espaço de trabalho tem uma janela, esconde-se até o ponteiro chegar à sua extremidade. Uma janela em ecrã inteiro esconde-a por completo. Arrasta o botão de aplicações na direção de outra extremidade do ecrã para moveres a dock para lá. Clica nele com o botão direito para _Position_, para escolheres uma extremidade, _Layout_, para definires o esquema predefinido tal como faz _Appearance > Workspace Layout_, e _Visibility_, para manteres a dock sempre visível, fazeres com que a primeira aplicação a esconda, ou a manteres sempre escondida. `omarchy dock visibility always` define isso a partir de um terminal. A posição também está em _Appearance > Dock > Dock Position_, e `omarchy dock position left` define-a a partir de um terminal. As aplicações que manténs na dock ficam esbatidas enquanto não estiverem em execução. Para restringires a dock aos espaços de trabalho flutuantes, usa _Appearance > Dock > Dock Only on Floating_ ou `omarchy dock tiling off`.

Os novos espaços de trabalho, e qualquer um a que não tenhas dado um esquema próprio com `Super + L`, usam o esquema predefinido. Alterar a predefinição redefine para ela todos os espaços de trabalho sem janelas, enquanto um com janelas mantém o esquema que tem. Uma janela minimizada para a dock continua a contar como uma janela no espaço de trabalho de onde saiu. Escolhe-o em _Appearance > Workspace Layout_: Tiling, Floating ou Scrolling. `omarchy hyprland workspace layout default scrolling` define isso a partir de um terminal.

### Agrupar janelas

As janelas podem ser agrupadas com `Super + G`. Assim que estiveres num grupo, todas as janelas que arrancares enquanto ele estiver ativo vão pertencer ao grupo. Podes mover-te entre essas janelas agrupadas com `Super + Ctrl + Arrow Left/Right` ou `Super + Alt + 1/2/3/4` para ires diretamente para as janelas agrupadas por ordem.

Podes mover uma janela para fora do grupo com `Super + Alt + G` ou desmontar o grupo inteiro premindo `Super + G` outra vez. Por fim, podes mover janelas que estão fora do grupo para dentro dele com `Super + Alt + Arrows`.

### Extrair janelas

Podes extrair uma janela da sua atribuição ao espaço de trabalho com `Super + O`. Isso vai fixá-la como uma janela flutuante que te segue para qualquer espaço de trabalho a que vás. Ótimo para leitores de vídeo e afins.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Espaço de trabalho scratchpad

Existe um espaço de trabalho scratchpad especial, de tamanho total, que se sobrepõe ao espaço de trabalho onde estás no momento. Acedes ao que lá está com `Super + S` e colocas janelas lá com `Super + Alt + S`.

Funciona bem para controlos ou para um terminal com que queres interagir rapidamente sem saíres do espaço de trabalho atual.

### Consola Quake

Por fim, existe uma consola Quake de meia altura que desce sobre o espaço de trabalho onde estás no momento. Ativa-a e desativa-a com `Super + the key above Tab` (acento grave nos esquemas de teclado dos EUA) e coloca uma janela lá com `Super + Shift + the key above Tab`.

Da primeira vez que abre, arranca o teu agente predefinido ou pede-te que escolhas um se ainda não tiveres escolhido nenhum. Enquanto a consola tiver uma única janela, desce como um painel centrado em vez de ocupar todo o ecrã. Coloca uma segunda aplicação lá e ela volta à largura total, para as duas terem espaço para ficarem lado a lado.

Para moveres uma janela para fora do scratchpad ou da consola, envia-a diretamente para outro espaço de trabalho com algo como `Super + Shift + 1`.

### É preciso algum tempo para habituar!

Demora algum tempo a habituares-te a navegar no teu ambiente de trabalho desta forma, mas, assim que o fizeres, vai ser difícil voltar a uma experiência tradicional de ambiente de trabalho guiada pelo rato!
