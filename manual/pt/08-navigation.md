# Janelas e Áreas de Trabalho

O Omarchy é um ambiente de trabalho em mosaico: as janelas organizam-se sozinhas para preencher o ecrã em vez de se sobreporem, e moves-te entre elas, e entre áreas de trabalho (ambientes de trabalho virtuais), a partir do teclado. Tudo no Omarchy acontece através do teclado. _TUDO!_

A forma mais rápida de aprenderes é deixares a Omi mostrar-te: escolhe _Aprender > Visita com a Omi_ no menu do Omarchy, ou clica na notificação que recebes numa instalação nova. Ela abre algumas aplicações, move-as de um lado para o outro e depois faz-te experimentar as teclas de atalho tu mesmo. Demora uns minutos, liga o som se estiver sem som e termina com `Super + D`.

Quando o sistema arranca pela primeira vez, tens uma área de trabalho vazia com a barra superior e a dock, e podes clicar numa aplicação na dock ou no logótipo do Omarchy na barra superior. Mas a forma rápida é carregares em `Super + Space` para abrir o menu do Omarchy, e a partir daqui podes fazer praticamente tudo.

![Uma área de trabalho vazia com a barra superior em cima e a dock de aplicações fixadas em baixo](images/navigation-dock.webp)

Mas o menu do Omarchy nem sequer foi pensado para ser a forma principal de operar o sistema na maior parte do tempo. Consegues ser mais rápido do que isso! Todas as aplicações mais importantes estão ligadas diretamente a teclas de atalho individuais. Arrancas o terminal com `Super + Return` e um browser com `Super + Shift + Return`. Experimenta fazer um a seguir ao outro e vais ver a magia do mosaico do Hyprland em ação:

![Um browser e um terminal em mosaico lado a lado](images/navigation-browser-terminal.webp)

Depois, podes carregar em `Super + J` para as empilhares uma em cima da outra em vez de ficarem lado a lado:

![O browser empilhado em cima do terminal](images/navigation-stacked.webp)

Carrega outra vez em `Super + J` para as voltares a pôr lado a lado. Depois experimenta `Super + Shift + Arrow Right` enquanto estás no browser para trocares as janelas.

Agora experimenta `Super + Shift + T` para arrancares o Activity Monitor. Vai aparecer como uma janela flutuante, com uma barra de título por onde a podes arrastar e botões para a minimizar, maximizar, pôr em mosaico e fechar. Todas as janelas flutuantes têm uma, estejam onde estiverem. Podes pô-la em mosaico com o seu botão de mosaico ou com `Super + T` (e carrega outra vez para a voltares a pôr flutuante, porque uma janela em mosaico não tem barra de título). Agora carrega em `Super + Shift + F` para abrires o gestor de ficheiros. Vais ficar com uma bela disposição em quatro:

![Quatro janelas em mosaico: browser, terminal, monitor de atividade e gestor de ficheiros](images/navigation-fourway-tiling.webp)

### Como te moveres

Estas são as teclas de atalho que vais usar o dia todo. A lista completa está em [teclas de atalho](10-hotkeys.md), e `Super + K` mostra-a no ecrã.

| Tecla de atalho | Função |
| --- | --- |
| `Super + Arrow` | Move o foco para a janela nessa direção. O cursor move-se para o centro dela e, no limite de um ecrã, o foco continua para o monitor desse lado |
| `Super + Shift + Arrow` | Troca a janela com a que está nessa direção |
| `Super + 2` | Vai para a segunda área de trabalho |
| `Super + Shift + 2` | Move a janela com o foco para a segunda área de trabalho (`Super + Shift + 1` volta a trazê-la) |
| `Super + Shift + Alt + 2` | Move a janela com o foco para a segunda área de trabalho sem mudares para ela |
| `Super + W` ou `Super + Q` | Fecha a janela |
| `Ctrl + Alt + Delete` | Fecha todas as janelas |
| `Super + F` | Ecrã inteiro |
| `Super + Alt + F` | Largura total, a manter a barra superior |
| `Super + Ctrl + F` | Ecrã inteiro dentro da janela (ótimo para o YouTube!) |

Se mantiveres `Super` carregado e usares o rato para clicares numa janela, podes mudar o sítio onde ela fica. Se mantiveres `Super` carregado e usares o botão direito do rato, podes redimensionar a janela livremente.

### Mais do que um monitor

Com mais do que um monitor, cada monitor tem as suas próprias áreas de trabalho 1 a 10, e a barra superior de cada monitor mostra as suas próprias áreas de trabalho e aquela que está a mostrar.

- `Super + 2` vai para a segunda área de trabalho do monitor em que estás.
- `Super + Tab` percorre as áreas de trabalho do monitor em que estás.
- `Super + Shift + Ctrl + Arrows` move a janela em que estás para o monitor nessa direção, para a área de trabalho que ele está a mostrar.
- `Super + Shift + Alt + Arrows` move a área de trabalho em que estás para o monitor nessa direção, onde ela assume o mesmo número se estiver livre.

Um monitor mantém as suas áreas de trabalho quando o desligas: juntam-se às de outro ecrã, numeradas a seguir às que ele já tem, e voltam aos números antigos quando o monitor regressa.

### Disposição dwindle vs. disposição scrolling

A disposição predefinida do Omarchy chama-se dwindle. Mantém todas as janelas que abres numa única área de trabalho sempre visíveis, mesmo que tenha de as encolher.

![A disposição dwindle com três janelas a partilharem uma área de trabalho](images/navigation-dwindle-layout.webp)

Mas também podes escolher transformar uma área de trabalho na disposição scrolling, em que as janelas ficam alinhadas lado a lado, para lá do limite visível do ecrã. Ou podes torná-la flutuante, em que as janelas se sobrepõem livremente e és tu a colocá-las.

![A disposição scrolling com duas janelas de altura total e um aviso de que a disposição da área de trabalho está definida para scrolling](images/navigation-scrolling-layout.webp)

Carregar em `Super + L` torna uma única área de trabalho flutuante, carregar outra vez torna-a scrolling e uma terceira vez volta a pô-la em dwindle. `Super + Alt + L` percorre-as no sentido contrário.

A barra superior marca a área de trabalho em que estás com a sua disposição: um quadrado para dwindle, um triângulo para flutuante e um círculo para scrolling. Clicar nessa marca também percorre as disposições, e a tecla de ecrã nos portáteis que a têm faz o mesmo.

A escolha é por área de trabalho e fica guardada. Por isso podes manter a área de trabalho 1 em dwindle para navegares e a área de trabalho 2 em scrolling para programares, e vão voltar assim depois de um reinício.

Uma janela que já é flutuante de qualquer forma (uma que destacaste com `Super + T`, ou uma aplicação que abre sempre flutuante) continua flutuante quando a área de trabalho volta ao mosaico.

### A disposição predefinida

As áreas de trabalho novas, e todas aquelas a que não deste uma disposição própria com `Super + L`, usam a disposição predefinida. Escolhe-a em _Aspeto > Disposição da Área de Trabalho_: Em mosaico, Flutuante ou Scrolling. `omarchy hyprland workspace layout default scrolling` define-a a partir de um terminal.

Alterar a predefinição repõe nela todas as áreas de trabalho sem janelas, enquanto uma com janelas mantém a disposição que tem. Uma janela minimizada para a dock continua a contar como uma janela na área de trabalho que deixou.

### Áreas de trabalho flutuantes

Uma área de trabalho flutuante funciona como um ambiente de trabalho tradicional: as janelas sobrepõem-se e és tu a movê-las e a dimensioná-las. Cada janela recebe uma barra de título com as cores do teu tema, com botões para minimizar, maximizar, pôr em mosaico e fechar.

![Uma área de trabalho flutuante com janelas sobrepostas, cada uma com uma barra de título e botões para minimizar, maximizar, pôr em mosaico e fechar](images/navigation-floating-workspace.webp)

- Clica numa janela para a trazeres para a frente.
- Redimensiona-a a partir de qualquer extremidade ou canto.
- Faz duplo clique numa barra de título para maximizares a janela mantendo a barra superior visível, e outra vez para recuperares o tamanho antigo.
- `Super + M` também minimiza a janela com o foco. Uma janela minimizada fica à espera na dock; clica na sua aplicação para a trazeres de volta.

O Chrome e outros browsers baseados no Chromium recebem a mesma barra de título, porque o Omarchy os define para usarem a barra de título do sistema. Um browser que voltaste a pôr com a sua própria moldura ignora a barra de título e usa antes o seu próprio cabeçalho; `Super + Alt + F` maximiza-o e `Super + M` minimiza-o.

### A dock

Cada área de trabalho tem uma dock, com as tuas aplicações fixadas, tudo o que está a correr e um botão de aplicações que abre uma grelha com todas as aplicações. `Super + Alt + Space` e _Aplicações_ no menu do Omarchy também abrem essa grelha. A dock fica visível enquanto uma área de trabalho está vazia e, assim que a área de trabalho tem uma janela, esconde-se até o ponteiro chegar à sua extremidade. Uma janela em ecrã inteiro esconde-a por completo.

![A dock mostrada sobre duas janelas em mosaico, o gestor de ficheiros e o Neovim](images/navigation-dock-windows.webp)

![A grelha de aplicações com um campo de pesquisa e um ícone para cada aplicação instalada](images/navigation-apps-grid.webp)

| Faz isto | Para |
| --- | --- |
| Clica numa aplicação | Abri-la, ou trazer a sua janela para a frente. Clica outra vez para percorreres as suas janelas |
| Clica com o botão do meio numa aplicação | Abrir uma nova janela |
| Clica com o botão direito numa aplicação | Mantê-la na dock, tirá-la de lá ou fechá-la |
| Arrasta um ícone ao longo da dock | Movê-lo. Arrastar uma aplicação em execução para junto das outras mantém-na lá |
| Arrasta o botão de aplicações para outra extremidade do ecrã | Mover a dock para lá |
| Clica com o botão direito no botão de aplicações | Definir _Posição_, _Disposição_, _Visibilidade_ e _Fundo_ |
| Clica com o botão direito numa aplicação na grelha, ou carrega em `Delete` | Desinstalá-la |

Algumas aplicações respondem a um clique de forma diferente. O Files só traz de volta uma janela da área de trabalho em que estás e, caso contrário, abre uma nova. O Terminal e o Agent arrancam sempre outra janela, embora uma janela minimizada volte primeiro. As aplicações que manténs na dock ficam esbatidas enquanto não estão a correr.

O menu do botão de aplicações, _Aspeto_ no menu do Omarchy e comandos num terminal alteram todos as mesmas definições:

| Definição | O que faz | No menu do Omarchy | A partir de um terminal |
| --- | --- | --- | --- |
| _Posição_ | Escolhe a extremidade do ecrã onde a dock fica | _Aspeto > Dock > Posição_ | `omarchy dock position left` |
| _Disposição_ | Define [a disposição predefinida](#the-default-layout) | _Aspeto > Disposição da Área de Trabalho_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibilidade_ | Mantém a dock sempre visível, faz a primeira aplicação escondê-la ou mantém-na sempre escondida | _Aspeto > Dock > Visibilidade_ | `omarchy dock visibility always` |
| _Fundo_ | Mantém os ícones sempre _Glassy_ ou _Clear_ | _Aspeto > Dock > Fundo_ | `omarchy dock background glassy` |

A não ser que definas um fundo, os ícones ficam sozinhos numa área de trabalho vazia e, numa prateleira vidrada que desfoca o que está atrás deles, assim que a área de trabalho tem uma janela.

Para desligares a dock, usa _Aspeto > Dock > Visibilidade > Desativar_ ou `omarchy dock visibility off`. Depois só aparece enquanto uma janela está minimizada, para poderes recuperar essa janela, a não ser que a barra tenha uma [lista de janelas ou barra de menus](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Ícones do ambiente de trabalho

O ambiente de trabalho vem vazio. _Aspeto > Ícones do Ambiente de Trabalho_ coloca ícones no lado esquerdo ou direito dele, para o teu computador, pasta pessoal, documentos, disco, rede, browser, terminal, definições e lixo. Faz duplo clique num para o abrires.

Para teres apenas alguns deles, indica os que queres, por ordem:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Agrupar janelas

Um grupo é várias janelas a partilharem um único mosaico, como separadores. Agrupas janelas com `Super + G`. Assim que estás num grupo, todas as janelas que arrancares enquanto ele está ativo vão pertencer ao grupo. Podes mover-te entre estas janelas agrupadas com `Super + Ctrl + Arrow Left/Right` ou `Super + Alt + 1/2/3/4` para ires diretamente para as janelas agrupadas por ordem.

Podes mover uma janela para fora do grupo com `Super + Alt + G` ou desmontar o grupo inteiro carregando outra vez em `Super + G`. Por fim, podes mover janelas de fora do grupo para dentro dele com `Super + Alt + Arrows`.

### Destacar janelas

Podes destacar uma janela da sua atribuição à área de trabalho com `Super + O`. Isso vai fixá-la como uma janela flutuante que te segue para qualquer área de trabalho para onde vás. Ótimo para leitores de vídeo e coisas do género.

![O monitor de atividade destacado e a flutuar sobre duas janelas em mosaico](images/navigation-popped-window.webp)

### Área de trabalho scratchpad

Há uma área de trabalho scratchpad especial de tamanho total que se sobrepõe à área de trabalho em que estás. Acedes ao que está nela com `Super + S` e colocas janelas lá com `Super + Alt + S`.

Funciona bem para controlos ou um terminal com que queres interagir rapidamente sem saíres da área de trabalho atual.

### Consola Quake

Por fim, há uma consola Quake de meia altura que desce sobre a área de trabalho em que estás. Alterna-a com `Super + the key above Tab` (acento grave nos layouts dos EUA) e coloca uma janela lá com `Super + Shift + the key above Tab`.

Da primeira vez que abre, arranca um terminal. Se preferires ter lá o teu [agente](32-ai.md) predefinido, escolhe-o em _Configuração > Teclado > Qconsole_. Os computadores instalados antes de esta definição existir mantêm o agente até a alterares.

Enquanto a consola tem uma única janela, desce como um painel centrado em vez de ocupar todo o ecrã. Coloca uma segunda aplicação nela e volta à largura total, para as duas terem espaço para ficarem lado a lado.

Para moveres uma janela para fora do scratchpad ou da consola, envia-a diretamente para outra área de trabalho com algo como `Super + Shift + 1`.

### Leva algum tempo a habituares-te!

Leva algum tempo a habituares-te a navegares pelo teu ambiente de trabalho desta forma, mas assim que o fizeres, vai ser difícil voltares a uma experiência tradicional de ambiente de trabalho guiada pelo rato!
