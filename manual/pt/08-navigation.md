# Navegação

Tudo no Omarchy acontece através do teclado — _TUDO!_ Quando o sistema arranca pela primeira vez, tens um espaço de trabalho vazio com a barra superior e a dock, e podes clicar numa aplicação na dock ou no logótipo do Omarchy na barra. Mas a forma rápida é carregares em `Super + Space` para revelar o Menu Omarchy, e a partir daqui podes fazer praticamente tudo.

Mas o menu Omarchy nem sequer foi pensado para ser a principal forma de operar o sistema na maior parte do tempo. Conseguimos ser ainda mais rápidos do que isso! Todas as aplicações mais importantes estão associadas diretamente a teclas de atalho individuais. Arrancas o terminal com `Super + Return` e um navegador com `Super + Shift + Return`. Experimenta fazer um a seguir ao outro e vais ver a magia do tiling do Hyprland em ação:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Depois podes carregar em `Super + J` para as empilhar uma por cima da outra em vez de lado a lado:

 ![navigation-stacked](images/navigation-stacked.webp)

Carrega outra vez em `Super + J` para as devolveres às posições lado a lado. Depois experimenta `Super + Shift + Arrow Right` enquanto estás no navegador para trocar as janelas.

Agora experimenta `Super + Shift + T` para arrancar o monitor de Atividade. Vai aparecer como uma janela flutuante, com uma barra de título pela qual a podes arrastar e botões para minimizar, maximizar, colocar em mosaico e fechar. Todas as janelas flutuantes têm uma, onde quer que estejam. Podes colocá-la em mosaico com o respetivo botão de mosaico ou com `Super + T` (e carrega outra vez para a tornar flutuante de novo, já que uma janela em mosaico não tem barra de título). Agora carrega em `Super + Shift + F` para abrir o gestor de ficheiros. Ficas com uma disposição cuidada em quatro partes:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Navegas entre as janelas para escolher a ativa com `Super + Arrow`. Isto muda o foco e move o cursor para o centro da nova aplicação. No limite de um ecrã, continua para o monitor desse lado.

Se carregares em `Super + Shift + 2`, moves a aplicação atualmente focada para o segundo espaço de trabalho. `Super + Shift + 1` move-a de volta. (E `Super + Shift + Alt + 2` move a aplicação atualmente focada para o segundo espaço de trabalho sem mudar para ele).

Com mais do que um monitor, cada monitor tem os seus próprios espaços de trabalho de 1 a 10. `Super + 2` vai para o segundo espaço de trabalho do monitor onde estás, e a barra superior de cada monitor mostra os seus próprios espaços de trabalho e aquele que está a mostrar. `Super + Tab` percorre os espaços de trabalho do monitor onde estás. `Super + Shift + Ctrl + Arrows` move a janela onde estás para o monitor nessa direção, para o espaço de trabalho que ele está a mostrar, e `Super + Shift + Alt + Arrows` move o espaço de trabalho onde estás para o monitor nessa direção, onde fica com o mesmo número se estiver livre. Um monitor mantém os seus espaços de trabalho quando o desconectas: juntam-se aos de outro ecrã, numerados a seguir aos que ele já tem, e voltam aos números antigos quando o monitor regressa.

Se mantiveres `Super` premido e usares o rato para clicar numa janela, vais conseguir reorganizar onde ela fica. Se mantiveres `Super` premido e usares o botão direito do rato, podes redimensionar a janela livremente.

Fechas uma janela com `Super + W` ou `Super + Q` (e fechas todas as janelas com `Ctrl + Alt + Delete`).

Também podes ficar em ecrã inteiro com `Super + F` ou até apenas em largura total (mantendo a barra superior) com `Super + Alt + F` ou em ecrã inteiro dentro de uma janela com `Super + Ctrl + F` (ótimo para o YouTube!).

### Esquema dwindle vs. scrolling

O esquema predefinido do Omarchy chama-se dwindle. Mantém todas as janelas que abres num único espaço de trabalho visíveis em todos os momentos, mesmo que tenha de as encolher.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Mas também podes optar por transformar um espaço de trabalho no esquema scrolling, em que as janelas ficam alinhadas lado a lado, para lá do limite visível do ecrã. Ou podes torná-lo flutuante, em que as janelas se sobrepõem livremente e és tu a colocá-las.

Carregar em `Super + L` torna um único espaço de trabalho flutuante, carregar outra vez torna-o scrolling e um terceiro toque devolve-o a dwindle. `Super + Alt + L` percorre-os no sentido inverso. Uma janela que já é flutuante de qualquer forma — uma que tenhas destacado com `Super + T` ou uma aplicação que abre sempre flutuante — continua flutuante quando o espaço de trabalho volta ao mosaico. A barra superior assinala o espaço de trabalho onde estás com o seu esquema: um quadrado para dwindle, um triângulo para flutuante e um círculo para scrolling. Clicar nessa marca também percorre os esquemas, e o mesmo acontece com a tecla de ecrã nos portáteis que a têm.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

A escolha é por espaço de trabalho e mantém-se. Por isso podes manter o espaço de trabalho 1 em dwindle para navegar e o espaço de trabalho 2 em scrolling para código, e eles voltam assim depois de um reinício.

Se quiseres usar o esquema scrolling como predefinição, podes defini-lo em `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Espaços de trabalho flutuantes

Um espaço de trabalho flutuante funciona como um ambiente de trabalho tradicional: as janelas sobrepõem-se e és tu a movê-las e a dimensioná-las. Cada janela recebe uma barra de título com as cores do teu tema, com botões para minimizar, maximizar, colocar em mosaico e fechar. `Super + M` também minimiza a janela focada. Uma janela minimizada fica à espera na dock; clica na sua aplicação para a trazer de volta. Clica numa janela para a trazer para a frente. Redimensiona-a a partir de qualquer extremidade ou canto. Faz duplo clique numa barra de título para maximizar a janela mantendo a barra superior visível, e outra vez para recuperar o tamanho antigo. O Chrome e outros navegadores baseados em Chromium recebem a mesma barra de título, porque o Omarchy os define para usarem a barra de título do sistema. Um navegador que tenhas voltado a pôr com a sua própria moldura ignora a barra de título e usa antes o seu próprio cabeçalho; `Super + Alt + F` maximiza-o e `Super + M` minimiza-o.

Todos os espaços de trabalho têm uma dock, com as tuas aplicações fixadas, tudo o que está em execução e uma grelha com todas as aplicações por trás do botão de aplicações, que `Super + Alt + Space` e _Apps_ no menu Omarchy também abrem. Clica com o botão direito numa aplicação na grelha, ou carrega em `Delete`, para a desinstalar. Clica numa aplicação para a abrir ou para trazer a sua janela para a frente; clica outra vez para percorrer as suas janelas. O Files só traz de volta uma janela do espaço de trabalho onde estás e, caso contrário, abre uma nova, e o Terminal e o Agent arrancam sempre outra, embora uma janela minimizada volte primeiro. O clique do meio abre uma nova janela. Arrasta um ícone ao longo da dock para o mover; arrastar uma aplicação em execução para junto das outras mantém-na lá. Clica com o botão direito para manter uma aplicação na dock, tirá-la de lá ou fechá-la. A dock mantém-se visível enquanto um espaço de trabalho está vazio e, assim que o espaço de trabalho tem uma janela, esconde-se até o ponteiro chegar à sua extremidade. Uma janela em ecrã inteiro esconde-a por completo. Arrasta o botão de aplicações em direção a outra extremidade do ecrã para mover a dock para lá. Clica nele com o botão direito para _Position_, para escolher uma extremidade, _Layout_, para definir o esquema predefinido como faz _Appearance > Workspace Layout_, e _Visibility_, para manter a dock sempre visível, fazer com que a primeira aplicação a esconda ou mantê-la sempre escondida. `omarchy dock visibility always` define isso a partir de um terminal. Os ícones ficam sem fundo num espaço de trabalho vazio e, assim que o espaço de trabalho tem uma janela, sobre uma prateleira vítrea que desfoca tudo o que está atrás deles; _Background_ no mesmo menu mantém-nos antes sempre _Glassy_ ou _Clear_, como fazem _Appearance > Dock > Dock Background_ e `omarchy dock background glassy`. A posição também está em _Appearance > Dock > Dock Position_, e `omarchy dock position left` define-a a partir de um terminal. As aplicações que manténs na dock ficam esbatidas enquanto não estão em execução. Para desligar a dock, usa _Appearance > Dock > Dock Visibility > Disable Dock_ ou `omarchy dock visibility off`.

Os novos espaços de trabalho, e qualquer um a que não tenhas dado um esquema próprio com `Super + L`, usam o esquema predefinido. Alterar a predefinição repõe nela todos os espaços de trabalho sem janelas, enquanto um com janelas mantém o esquema que tem. Uma janela minimizada para a dock continua a contar como uma janela no espaço de trabalho que deixou. Escolhe-o em _Appearance > Workspace Layout_: Tiling, Floating ou Scrolling. `omarchy hyprland workspace layout default scrolling` define-o a partir de um terminal.

### Agrupar janelas

As janelas podem ser agrupadas com `Super + G`. Assim que estiveres num grupo, todas as janelas que arrancares enquanto ele estiver ativo vão pertencer ao grupo. Podes mover-te entre estas janelas agrupadas com `Super + Ctrl + Arrow Left/Right` ou `Super + Alt + 1/2/3/4` para ires diretamente para as janelas agrupadas por ordem.

Podes mover uma janela para fora do agrupamento com `Super + Alt + G` ou desfazer o grupo inteiro carregando outra vez em `Super + G`. Por fim, podes mover janelas de fora do grupo para dentro dele com `Super + Alt + Arrows`.

### Destacar janelas

Podes destacar uma janela da sua atribuição ao espaço de trabalho com `Super + O`. Isso vai fixá-la como uma janela flutuante que te segue para qualquer espaço de trabalho para onde vás. Ótimo para leitores de vídeo e afins.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Espaço de trabalho scratchpad

Existe um espaço de trabalho scratchpad especial, de tamanho completo, que se sobrepõe ao espaço de trabalho onde estás no momento. Acedes ao que está nele com `Super + S` e colocas janelas lá com `Super + Alt + S`.

Funciona bem para controlos ou um terminal com os quais queiras interagir rapidamente sem sair do espaço de trabalho atual.

### Consola Quake

Por fim, existe uma consola Quake de meia altura que desce sobre o espaço de trabalho onde estás no momento. Alterna-a com `Super + the key above Tab` (grave nos layouts dos EUA) e coloca uma janela lá com `Super + Shift + the key above Tab`.

Na primeira vez que abre, arranca o teu agente predefinido ou pede-te para escolheres um, se ainda não tiveres escolhido nenhum. Enquanto a consola tiver uma única janela, desce como um painel centrado em vez de abranger todo o ecrã. Coloca uma segunda aplicação nela e ela volta à largura total, para as duas terem espaço para ficar lado a lado.

Para mover uma janela para fora do scratchpad ou da consola, envia-a diretamente para outro espaço de trabalho com algo como `Super + Shift + 1`.

### É preciso habituares-te!

Demora um pouco a habituares-te a navegar no teu ambiente de trabalho assim, mas, assim que te habituares, vai ser difícil voltar a uma experiência de ambiente de trabalho tradicional, controlada pelo rato!
