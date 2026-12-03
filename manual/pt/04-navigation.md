# Navegação

Tudo no Omarchy acontece através do teclado — _TUDO!_ Quando o sistema arranca pela primeira vez, literalmente não consegues fazer nada só com o rato. Mas podes carregar em `Super + Space` para revelar o Menu Omarchy e, a partir daí, podes fazer praticamente tudo.

Mas o menu Omarchy nem sequer foi pensado para ser a forma principal de operar o sistema na maior parte do tempo. Conseguimos ser mais rápidos do que isso! Todas as aplicações mais importantes estão associadas diretamente a teclas de atalho individuais. Arrancas o terminal com `Super + Return` e um navegador com `Super + Shift + Return`. Experimenta fazer um a seguir ao outro e vais ver a magia do tiling do Hyprland em ação:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Depois podes carregar em `Super + J` para as empilhar uma por cima da outra em vez de lado a lado:

 ![navigation-stacked](images/navigation-stacked.webp)

Carrega outra vez em `Super + J` para as voltares a colocar lado a lado. Depois experimenta `Super + Shift + Arrow Right` enquanto estás no navegador para trocar as janelas.

Agora experimenta `Super + Shift + T` para arrancar o monitor de atividade. Vai aparecer como uma janela flutuante, com uma barra de título pela qual a podes arrastar e botões para minimizar, maximizar, colocar em mosaico e fechar. Todas as janelas flutuantes têm uma, onde quer que estejam. Podes colocá-la em mosaico com o botão correspondente ou com `Super + T` (e carrega outra vez para a voltares a pôr flutuante, porque uma janela em mosaico não tem barra de título). Agora carrega em `Super + Shift + F` para abrir o gestor de ficheiros. Vais ficar com uma bela disposição em quatro partes:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Navegas entre as janelas com `Super + Arrow` para mudares para a janela que queres ativa. Isso muda o foco e move o cursor para o centro da nova aplicação. No limite de um ecrã, continua para o monitor desse lado.

Se carregares em `Super + Shift + 2`, moves a aplicação atualmente em foco para o segundo espaço de trabalho. `Super + Shift + 1` volta a trazê-la. (E `Super + Shift + Alt + 2` move a aplicação atualmente em foco para o segundo espaço de trabalho sem mudares para ele).

Com mais do que um monitor, cada monitor tem os seus próprios espaços de trabalho de 1 a 10. `Super + 2` vai para o segundo espaço de trabalho do monitor onde estás, e a barra superior de cada monitor mostra os seus próprios espaços de trabalho e aquele que está a mostrar. `Super + Tab` percorre os espaços de trabalho do monitor onde estás. `Super + Shift + Ctrl + Arrows` move a janela onde estás para o monitor nessa direção, para o espaço de trabalho que ele está a mostrar, e `Super + Shift + Alt + Arrows` move o espaço de trabalho onde estás para o monitor nessa direção, onde assume o mesmo número se estiver livre. Um monitor mantém os seus espaços de trabalho quando o desligas: juntam-se aos de outro ecrã, numerados a seguir aos que ele já tem, e voltam aos números antigos quando o monitor regressa.

Se mantiveres `Super` carregado e usares o rato para clicar numa janela, consegues mudar a posição onde ela está. Se mantiveres `Super` carregado e usares o botão direito do rato, podes redimensionar a janela livremente.

Fechas uma janela com `Super + W` ou `Super + Q` (e fechas todas as janelas com `Ctrl + Alt + Delete`).

Também podes ir para ecrã inteiro com `Super + F`, ou apenas para largura total (mantendo a barra superior) com `Super + Alt + F`, ou ecrã inteiro dentro de uma janela com `Super + Ctrl + F` (ótimo para o YouTube!).

### Esquema dwindle vs. esquema deslizante

O esquema predefinido do Omarchy chama-se dwindle. Mantém todas as janelas que abres num único espaço de trabalho visíveis em permanência, mesmo que tenha de as encolher.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Mas também podes optar por transformar um espaço de trabalho no esquema deslizante, onde as janelas ficam alinhadas lado a lado, para além do limite visível do ecrã. Ou podes torná-lo flutuante, onde as janelas se sobrepõem livremente e és tu a colocá-las.

Carregar em `Super + L` torna um único espaço de trabalho flutuante, carregar outra vez torna-o deslizante e uma terceira vez volta a pô-lo em dwindle. `Super + Alt + L` percorre-os na direção oposta. Uma janela que já é flutuante de qualquer forma — uma que destacaste com `Super + T`, ou uma aplicação que abre sempre flutuante — continua flutuante quando o espaço de trabalho volta ao esquema em mosaico. A barra superior assinala o espaço de trabalho onde estás com o seu esquema: um quadrado para dwindle, um triângulo para flutuante e um círculo para deslizante. Clicar nessa marca também percorre os esquemas, tal como a tecla do ecrã nos computadores portáteis que a têm.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

A escolha é por espaço de trabalho e mantém-se. Por isso podes manter o espaço de trabalho 1 em dwindle para navegar e o espaço de trabalho 2 em deslizante para programar, e eles vão voltar assim depois de um reinício.

Se quiseres usar o esquema deslizante como predefinido, podes defini-lo em `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Espaços de trabalho flutuantes

Um espaço de trabalho flutuante funciona como um ambiente de trabalho tradicional: as janelas sobrepõem-se e és tu a movê-las e a dimensioná-las. Cada janela recebe uma barra de título com as cores do teu tema, com botões para minimizar, maximizar, colocar em mosaico e fechar. `Super + M` também minimiza a janela em foco. Uma janela minimizada fica à espera na dock; clica na sua aplicação para a trazeres de volta. Clica numa janela para a trazeres para a frente. Redimensiona-a a partir de qualquer extremidade ou canto. Faz duplo clique numa barra de título para maximizares a janela mantendo a barra superior visível, e outra vez para recuperares o tamanho antigo. O Chrome e outros navegadores baseados no Chromium, o Disks e o Document Viewer dispensam a barra de título e usam antes o seu próprio cabeçalho; `Super + Alt + F` maximiza-os e `Super + M` minimiza-os.

Todos os espaços de trabalho têm uma dock, com as tuas aplicações fixadas, tudo o que está a correr e uma grelha com todas as aplicações atrás do botão de aplicações, que `Super + Alt + Space` e _Aplicações_ no menu Omarchy também abrem. Clica com o botão direito numa aplicação na grelha, ou carrega em `Delete`, para a desinstalares. Clica numa aplicação para a abrires, ou para trazeres a sua janela para a frente; clica outra vez para percorreres as suas janelas. O Files só traz de volta uma janela do espaço de trabalho onde estás e, caso contrário, abre uma nova, e o Terminal e o Agent iniciam sempre outra, embora uma janela minimizada volte primeiro. Um clique com o botão do meio abre uma nova janela. Arrasta um ícone ao longo da dock para o moveres; arrastar uma aplicação em execução para junto das outras mantém-na lá. Clica com o botão direito para manteres uma aplicação na dock, a retirares de lá ou a fechares. A dock mantém-se visível enquanto um espaço de trabalho estiver vazio e, assim que o espaço de trabalho tiver uma janela, esconde-se até o ponteiro chegar à sua extremidade. Uma janela em ecrã inteiro esconde-a por completo. Arrasta o botão de aplicações em direção a outra extremidade do ecrã para moveres a dock para lá. Clica nele com o botão direito para _Posição_, para escolheres uma extremidade, _Esquema_, para definires o esquema predefinido tal como _Aparência > Esquema do Espaço de Trabalho_ faz, e _Visibilidade_, para manteres a dock sempre visível, fazeres com que a primeira aplicação a esconda ou mantê-la sempre escondida. `omarchy dock visibility always` define isso a partir de um terminal. Os ícones ficam sozinhos num espaço de trabalho vazio e, numa prateleira com efeito de vidro que desfoca o que estiver atrás deles, assim que o espaço de trabalho tiver uma janela; _Fundo_, no mesmo menu, mantém-nos sempre _Vidrados_ ou _Transparentes_, tal como _Aparência > Dock > Fundo da Dock_ e `omarchy dock background glassy` fazem. A posição também está em _Aparência > Dock > Posição da Dock_, e `omarchy dock position left` define-a a partir de um terminal. As aplicações que manténs na dock ficam esbatidas enquanto não estiverem a correr. Para desligares a dock, usa _Aparência > Dock > Visibilidade da Dock > Desativar a Dock_ ou `omarchy dock visibility off`.

Os espaços de trabalho novos, e qualquer um a que não tenhas dado um esquema próprio com `Super + L`, usam o esquema predefinido. Alterar a predefinição repõe nela todos os espaços de trabalho sem janelas, enquanto um que tenha janelas mantém o esquema que tem. Uma janela minimizada para a dock continua a contar como uma janela no espaço de trabalho que deixou. Escolhe-o em _Aparência > Esquema do Espaço de Trabalho_: Em mosaico, Flutuante ou Deslizante. `omarchy hyprland workspace layout default scrolling` define-o a partir de um terminal.

### Agrupar janelas

As janelas podem ser agrupadas com `Super + G`. Assim que estiveres num grupo, todas as janelas que iniciares enquanto ele estiver ativo vão pertencer ao grupo. Podes mover-te entre estas janelas agrupadas com `Super + Ctrl + Arrow Left/Right` ou `Super + Alt + 1/2/3/4` para ires diretamente para as janelas agrupadas por ordem.

Podes mover uma janela para fora do grupo com `Super + Alt + G` ou desmontar o grupo inteiro carregando outra vez em `Super + G`. Por fim, podes mover janelas que estão fora do grupo para dentro dele com `Super + Alt + Arrows`.

### Destacar janelas

Podes destacar uma janela da sua atribuição de espaço de trabalho com `Super + O`. Isso fixa-a como uma janela flutuante que te segue para qualquer espaço de trabalho para onde vás. Ótimo para leitores de vídeo e afins.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Espaço de trabalho scratchpad

Existe um espaço de trabalho scratchpad especial, de tamanho total, que se sobrepõe ao espaço de trabalho onde estiveres. Acedes ao que está nele com `Super + S` e colocas lá janelas com `Super + Alt + S`.

Funciona bem para controlos ou um terminal com os quais queiras interagir rapidamente sem saíres do espaço de trabalho atual.

### Consola Quake

Por fim, existe uma consola Quake de meia altura que desce sobre o espaço de trabalho onde estiveres. Ativa-a e desativa-a com `Super + the key above Tab` (acento grave nos esquemas de teclado dos EUA) e coloca lá uma janela com `Super + Shift + the key above Tab`.

Da primeira vez que abre, inicia o teu agente predefinido, ou pede-te que escolhas um se ainda não tiveres escolhido nenhum. Enquanto a consola tiver uma única janela, desce como um painel centrado em vez de ocupar toda a largura do ecrã. Coloca lá uma segunda aplicação e ela volta à largura total, para as duas terem espaço para ficarem lado a lado.

Para moveres uma janela para fora do scratchpad ou da consola, envia-a diretamente para outro espaço de trabalho com algo como `Super + Shift + 1`.

### É preciso algum tempo para te habituares!

Demora um pouco até te habituares a navegar no teu ambiente de trabalho desta forma, mas, assim que o fizeres, vai ser difícil voltares a uma experiência tradicional de ambiente de trabalho baseada no rato!
