# Janelas e Espaços de Trabalho

Omarchy é um ambiente de trabalho em mosaico: as janelas organizam-se para preencher o ecrã em vez de se sobreporem, e moves-te entre elas, e entre espaços de trabalho (áreas de trabalho virtuais), a partir do teclado. Tudo no Omarchy acontece através do teclado. _TUDO!_

Quando o sistema arranca pela primeira vez, tens um espaço de trabalho vazio com a barra superior e a dock, e podes clicar numa aplicação na dock ou no logótipo do Omarchy na barra superior. Mas a forma rápida é carregares em `Super + Space` para abrir o menu do Omarchy, e a partir daí consegues fazer praticamente tudo.

![Um espaço de trabalho vazio com a barra superior em cima e a dock de aplicações fixadas em baixo](images/navigation-dock.webp)

Mas o menu do Omarchy nem sequer foi pensado para ser a principal forma de operar o sistema na maior parte do tempo. Consegues ser ainda mais rápido do que isso! Todas as aplicações mais importantes estão associadas diretamente a teclas de atalho individuais. Arrancas o terminal com `Super + Return` e um browser com `Super + Shift + Return`. Experimenta fazer uma coisa a seguir à outra e vais ver a magia do mosaico do Hyprland em ação:

![Um browser e um terminal em mosaico lado a lado](images/navigation-browser-terminal.webp)

Depois podes carregar em `Super + J` para os empilhar um em cima do outro em vez de lado a lado:

![O browser empilhado em cima do terminal](images/navigation-stacked.webp)

Carrega outra vez em `Super + J` para os devolveres às posições lado a lado. Depois experimenta `Super + Shift + Arrow Right` enquanto estás no browser para trocares as janelas.

Agora experimenta `Super + Shift + T` para abrires o Monitor de Atividade. Esse vai aparecer como uma janela flutuante, com uma barra de título pela qual o podes arrastar e botões para minimizar, maximizar, colocar em mosaico e fechar. Todas as janelas flutuantes têm uma, onde quer que estejam. Podes colocá-la em mosaico com o botão de mosaico ou com `Super + T` (e carrega outra vez nessa combinação para a tornares flutuante outra vez, porque uma janela em mosaico não tem barra de título). Agora carrega em `Super + Shift + F` para abrires o gestor de ficheiros. Vais ficar com uma configuração cuidada em quatro partes:

![Quatro janelas em mosaico: browser, terminal, monitor de atividade e gestor de ficheiros](images/navigation-fourway-tiling.webp)

### Como te moveres

Estes são os atalhos de teclado que vais usar o dia todo. A lista completa está em [atalhos de teclado](10-hotkeys.md), e `Super + K` mostra-a no ecrã.

| Atalho de teclado | Função |
| --- | --- |
| `Super + Arrow` | Move o foco para a janela nessa direção. O cursor move-se para o centro dela e, no limite de um ecrã, o foco continua para o monitor desse lado |
| `Super + Shift + Arrow` | Troca a janela com a que está nessa direção |
| `Super + 2` | Vai para o segundo espaço de trabalho |
| `Super + Shift + 2` | Move a janela focada para o segundo espaço de trabalho (`Super + Shift + 1` move-a de volta) |
| `Super + Shift + Alt + 2` | Move a janela focada para o segundo espaço de trabalho sem mudares para ele |
| `Super + W` ou `Super + Q` | Fecha a janela |
| `Ctrl + Alt + Delete` | Fecha todas as janelas |
| `Super + F` | Ecrã inteiro |
| `Super + Alt + F` | Largura total, mantendo a barra superior |
| `Super + Ctrl + F` | Ecrã inteiro dentro da janela (ótimo para o YouTube!) |

Se mantiveres `Super` carregado e usares o rato para clicar numa janela, vais conseguir reorganizar onde ela fica. Se mantiveres `Super` carregado e usares o botão direito do rato, consegues redimensionar a janela livremente.

### Mais do que um monitor

Com mais do que um monitor, cada monitor tem os seus próprios espaços de trabalho de 1 a 10, e a barra superior de cada monitor mostra os seus próprios espaços de trabalho e aquele que está a mostrar.

- `Super + 2` vai para o segundo espaço de trabalho do monitor onde estás.
- `Super + Tab` percorre os espaços de trabalho do monitor onde estás.
- `Super + Shift + Ctrl + Arrows` move a janela onde estás para o monitor nessa direção, para o espaço de trabalho que ele está a mostrar.
- `Super + Shift + Alt + Arrows` move o espaço de trabalho onde estás para o monitor nessa direção, onde ele fica com o mesmo número se estiver livre.

Um monitor mantém os seus espaços de trabalho quando o desligas: eles juntam-se aos de outro ecrã, numerados a seguir aos que esse já tem, e voltam aos números antigos quando o monitor regressa.

### Esquema dwindle vs. esquema scrolling

O esquema predefinido do Omarchy chama-se dwindle. Mantém todas as janelas que abres num único espaço de trabalho sempre visíveis, mesmo que tenha de as encolher.

![O esquema dwindle com três janelas a partilharem um espaço de trabalho](images/navigation-dwindle-layout.webp)

Mas também podes escolher transformar um espaço de trabalho no esquema scrolling, em que as janelas ficam alinhadas lado a lado, para lá do limite visível do ecrã. Ou podes torná-lo flutuante, em que as janelas se sobrepõem livremente e és tu a colocá-las.

![O esquema scrolling com duas janelas de altura total e um aviso de que o esquema do espaço de trabalho está definido para scrolling](images/navigation-scrolling-layout.webp)

Carregar em `Super + L` torna um único espaço de trabalho flutuante, carregar outra vez torna-o scrolling, e uma terceira vez devolve-o a dwindle. `Super + Alt + L` percorre-os na direção oposta.

A barra superior assinala o espaço de trabalho onde estás com o seu esquema: um quadrado para dwindle, um triângulo para flutuante e um círculo para scrolling. Clicares nessa marca também percorre o esquema, e o mesmo acontece com a tecla de ecrã nos portáteis que a têm.

A escolha é por espaço de trabalho e mantém-se. Por isso podes manter o espaço de trabalho 1 em dwindle para navegares e o espaço de trabalho 2 em scrolling para código, e eles vão voltar dessa forma depois de um reinício.

Uma janela que já é flutuante (uma que destacaste com `Super + T`, ou uma aplicação que abre sempre como flutuante) continua flutuante quando o espaço de trabalho volta ao mosaico.

### O esquema predefinido

Os espaços de trabalho novos, e qualquer um a que não tenhas dado um esquema próprio com `Super + L`, usam o esquema predefinido. Escolhe-o em _Appearance > Workspace Layout_: Tiling, Floating, ou Scrolling. `omarchy hyprland workspace layout default scrolling` define-o a partir de um terminal.

Alterar a predefinição repõe todos os espaços de trabalho sem janelas para ela, enquanto um com janelas mantém o esquema que tem. Uma janela minimizada para a dock continua a contar como uma janela no espaço de trabalho que deixou.

### Espaços de trabalho flutuantes

Um espaço de trabalho flutuante funciona como um ambiente de trabalho tradicional: as janelas sobrepõem-se e és tu a movê-las e a dimensioná-las. Cada janela recebe uma barra de título nas cores do teu tema, com botões para minimizar, maximizar, colocar em mosaico e fechar.

![Um espaço de trabalho flutuante com janelas sobrepostas, cada uma com uma barra de título e botões para minimizar, maximizar, colocar em mosaico e fechar](images/navigation-floating-workspace.webp)

- Clica numa janela para a trazeres para a frente.
- Redimensiona-a a partir de qualquer extremidade ou canto.
- Faz duplo clique numa barra de título para maximizares a janela mantendo a barra superior visível, e outra vez para recuperares o tamanho antigo.
- `Super + M` também minimiza a janela focada. Uma janela minimizada fica à espera na dock; clica na sua aplicação para a trazeres de volta.

O Chrome e outros browsers baseados em Chromium recebem a mesma barra de título, porque o Omarchy os configura para usarem a barra de título do sistema. Um browser que tenhas voltado a pôr com a sua própria moldura ignora a barra de título e usa antes o seu próprio cabeçalho; `Super + Alt + F` maximiza-o e `Super + M` minimiza-o.

### A dock

Cada espaço de trabalho tem uma dock, com as tuas aplicações fixadas, tudo o que está em execução e um botão de aplicações que abre uma grelha com todas as aplicações. `Super + Alt + Space` e _Apps_ no menu do Omarchy também abrem essa grelha. A dock mantém-se visível enquanto um espaço de trabalho está vazio e, assim que o espaço de trabalho tem uma janela, ela esconde-se até o ponteiro chegar à sua extremidade. Uma janela em ecrã inteiro esconde-a por completo.

![A dock mostrada sobre duas janelas em mosaico, o gestor de ficheiros e o Neovim](images/navigation-dock-windows.webp)

![A grelha de aplicações com um campo de pesquisa e um ícone para cada aplicação instalada](images/navigation-apps-grid.webp)

| Fazes isto | Para |
| --- | --- |
| Clicar numa aplicação | Abri-la, ou trazer a sua janela para a frente. Clica outra vez para percorreres as suas janelas |
| Clicar com o botão do meio numa aplicação | Abrir uma nova janela |
| Clicar com o botão direito numa aplicação | Mantê-la na dock, retirá-la de lá, ou terminá-la |
| Arrastar um ícone ao longo da dock | Movê-lo. Arrastar uma aplicação em execução para junto das outras mantém-na lá |
| Arrastar o botão de aplicações em direção a outra extremidade do ecrã | Mover a dock para lá |
| Clicar com o botão direito no botão de aplicações | Definir _Position_, _Layout_, _Visibility_ e _Background_ |
| Clicar com o botão direito numa aplicação na grelha, ou carregar em `Delete` | Desinstalá-la |

Algumas aplicações respondem a um clique de forma diferente. O Files só traz de volta uma janela do espaço de trabalho onde estás e, caso contrário, abre uma nova. O Terminal e o Agent abrem sempre outra janela, embora uma janela minimizada volte primeiro. As aplicações que manténs na dock ficam esbatidas enquanto não estão em execução.

O menu do botão de aplicações, _Appearance_ no menu do Omarchy e os comandos num terminal alteram todos as mesmas definições:

| Definição | O que faz | No menu do Omarchy | A partir de um terminal |
| --- | --- | --- | --- |
| _Position_ | Escolhe a extremidade do ecrã onde a dock fica | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Define [o esquema predefinido](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Mantém a dock sempre visível, faz com que a primeira aplicação a esconda, ou mantém-na sempre escondida | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Mantém os ícones sempre _Glassy_ ou _Clear_ | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

A menos que definas um fundo, os ícones ficam sozinhos num espaço de trabalho vazio e, numa prateleira com efeito de vidro que desfoca o que está atrás deles, assim que o espaço de trabalho tem uma janela.

Para desligares a dock, usa _Appearance > Dock > Visibility > Disable_ ou `omarchy dock visibility off`.

### Agrupar janelas

Um grupo é várias janelas a partilharem um único mosaico, como separadores. Agrupas janelas com `Super + G`. Assim que estiveres num grupo, todas as janelas que abrires enquanto esse estiver ativo vão pertencer ao grupo. Podes mover-te entre essas janelas agrupadas com `Super + Ctrl + Arrow Left/Right` ou `Super + Alt + 1/2/3/4` para ires diretamente para as janelas agrupadas por ordem.

Podes mover uma janela para fora do grupo com `Super + Alt + G` ou desmontar o grupo inteiro carregando outra vez em `Super + G`. Por fim, podes mover janelas que estão fora do grupo para dentro dele com `Super + Alt + Arrows`.

### Destacar janelas

Podes destacar uma janela da sua atribuição de espaço de trabalho com `Super + O`. Isso vai fixá-la como uma janela flutuante que te segue para qualquer espaço de trabalho para onde vás. Ótimo para leitores de vídeo e afins.

![O monitor de atividade destacado e a flutuar sobre duas janelas em mosaico](images/navigation-popped-window.webp)

### Espaço de trabalho scratchpad

Existe um espaço de trabalho scratchpad especial, de tamanho completo, que se sobrepõe ao espaço de trabalho onde estás no momento. Acedes ao que está nele com `Super + S` e colocas janelas lá com `Super + Alt + S`.

Funciona bem para controlos ou um terminal com os quais queres interagir rapidamente sem saíres do espaço de trabalho atual.

### Consola Quake

Por fim, existe uma consola Quake de meia altura que desce sobre o espaço de trabalho onde estás no momento. Alterna-a com `Super + the key above Tab` (grave nos esquemas dos EUA) e coloca uma janela lá com `Super + Shift + the key above Tab`.

Da primeira vez que abre, ela arranca o teu [agent](32-ai.md) predefinido, ou pede-te que escolhas um se ainda não tiveres escolhido nenhum. Enquanto a consola tiver uma única janela, ela desce como um painel centrado em vez de ocupar todo o ecrã. Coloca uma segunda aplicação nela e ela volta à largura total, para as duas terem espaço para ficarem lado a lado.

Para moveres uma janela para fora do scratchpad ou da consola, envia-a diretamente para outro espaço de trabalho com algo como `Super + Shift + 1`.

### Demora um pouco a habituar!

Demora um pouco a habituares-te a navegar no teu ambiente de trabalho desta forma, mas assim que o fizeres, vai ser difícil voltares a uma experiência de ambiente de trabalho tradicional orientada pelo rato!
