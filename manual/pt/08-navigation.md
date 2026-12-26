# Janelas e Áreas de Trabalho

O Omarchy é um ambiente de trabalho em mosaico: as janelas organizam-se para preencher o ecrã em vez de se sobreporem, e deslocas-te entre elas, e entre áreas de trabalho (ambientes de trabalho virtuais), a partir do teclado. Tudo no Omarchy acontece através do teclado. _TUDO!_

Quando o sistema arranca pela primeira vez, tens uma área de trabalho vazia com a barra superior e o dock, e podes clicar numa aplicação no dock ou no logótipo do Omarchy na barra superior. Mas a forma rápida é premires `Super + Space` para revelar o menu do Omarchy, e a partir daí consegues fazer praticamente tudo.

![Uma área de trabalho vazia, com a barra superior em cima e o dock de aplicações fixadas em baixo](images/navigation-dock.webp)

Mas o menu do Omarchy nem sequer foi pensado para ser a forma principal de operar o sistema na maior parte do tempo. Consegues ser ainda mais rápido do que isso! Todas as aplicações mais importantes estão associadas diretamente a teclas de atalho individuais. Arrancas o terminal com `Super + Return` e um navegador com `Super + Shift + Return`. Experimenta fazer uma coisa a seguir à outra e vais ver a magia do mosaico do Hyprland em ação:

![Um navegador e um terminal em mosaico, lado a lado](images/navigation-browser-terminal.webp)

Depois, podes premir `Super + J` para as empilhar uma por cima da outra, em vez de as pôr lado a lado:

![O navegador empilhado por cima do terminal](images/navigation-stacked.webp)

Volta a premir `Super + J` para as repor lado a lado. Depois, experimenta `Super + Shift + Arrow Right` enquanto estiveres no navegador para trocar as janelas.

Agora experimenta `Super + Shift + T` para arrancar o Activity Monitor. Vai surgir como uma janela flutuante, com uma barra de título para a arrastares e botões para minimizar, maximizar, pôr em mosaico e fechar. Todas as janelas flutuantes têm uma, onde quer que estejam. Podes pô-la em mosaico com o respetivo botão de mosaico ou com `Super + T` (e volta a premir a mesma combinação para a tornar flutuante outra vez, porque uma janela em mosaico não tem barra de título). Agora prime `Super + Shift + F` para abrir o gestor de ficheiros. Ficas com uma disposição bem arrumada em quatro partes:

![Quatro janelas em mosaico: navegador, terminal, monitor de atividade e gestor de ficheiros](images/navigation-fourway-tiling.webp)

### Como te deslocares

Estes são os atalhos que vais usar o dia todo. A lista completa está em [atalhos de teclado](10-hotkeys.md), e `Super + K` mostra-a no ecrã.

| Atalho | Função |
| --- | --- |
| `Super + Arrow` | Desloca o foco para a janela nessa direção. O cursor desloca-se para o centro dela e, na margem de um ecrã, o foco continua para o monitor desse lado |
| `Super + Shift + Arrow` | Troca a janela com a que estiver nessa direção |
| `Super + 2` | Vai para a segunda área de trabalho |
| `Super + Shift + 2` | Desloca a janela focada para a segunda área de trabalho (`Super + Shift + 1` trá-la de volta) |
| `Super + Shift + Alt + 2` | Desloca a janela focada para a segunda área de trabalho sem mudar para ela |
| `Super + W` ou `Super + Q` | Fecha a janela |
| `Ctrl + Alt + Delete` | Fecha todas as janelas |
| `Super + F` | Ecrã inteiro |
| `Super + Alt + F` | Largura total, a manter a barra superior |
| `Super + Ctrl + F` | Ecrã inteiro dentro da janela (ideal para o YouTube!) |

Se mantiveres `Super` premido e usares o rato para clicar numa janela, consegues alterar a posição onde ela fica. Se mantiveres `Super` premido e usares o botão direito do rato, consegues redimensionar a janela livremente.

### Mais do que um monitor

Com mais do que um monitor, cada monitor tem as suas próprias áreas de trabalho 1 a 10, e a barra superior de cada monitor mostra as suas áreas de trabalho e aquela que está visível.

- `Super + 2` vai para a segunda área de trabalho do monitor onde estás.
- `Super + Tab` percorre as áreas de trabalho do monitor onde estás.
- `Super + Shift + Ctrl + Arrows` desloca a janela onde estás para o monitor nessa direção, para a área de trabalho que esse monitor está a mostrar.
- `Super + Shift + Alt + Arrows` desloca a área de trabalho onde estás para o monitor nessa direção, onde ela assume o mesmo número, se estiver livre.

Um monitor mantém as suas áreas de trabalho quando o desligas: juntam-se às de outro ecrã, com números a seguir aos que esse ecrã já tem, e voltam aos números antigos quando o monitor regressa.

### Disposição dwindle vs. disposição scrolling

A disposição predefinida do Omarchy chama-se dwindle. Mantém todas as janelas que abres numa única área de trabalho sempre visíveis, mesmo que tenha de as encolher.

![A disposição dwindle, com três janelas a partilharem uma área de trabalho](images/navigation-dwindle-layout.webp)

Mas também podes optar por transformar uma área de trabalho na disposição scrolling, onde as janelas ficam alinhadas lado a lado, para lá da margem visível do monitor. Ou podes torná-la flutuante, onde as janelas se sobrepõem livremente e és tu a colocá-las.

![A disposição scrolling, com duas janelas de altura total e um aviso a indicar que a disposição da área de trabalho está definida como scrolling](images/navigation-scrolling-layout.webp)

Premir `Super + L` torna uma única área de trabalho flutuante, premir outra vez torna-a scrolling, e uma terceira pressão repõe-na em dwindle. `Super + Alt + L` percorre as mesmas disposições no sentido inverso.

A barra superior assinala a área de trabalho onde estás com a respetiva disposição: um quadrado para dwindle, um triângulo para flutuante e um círculo para scrolling. Clicar nessa marca também percorre as disposições, e a tecla de ecrã dos computadores portáteis que a têm faz o mesmo.

A escolha é por área de trabalho e mantém-se. Assim, podes manter a área de trabalho 1 em dwindle para navegar na Web e a área de trabalho 2 em scrolling para escrever código, e elas voltam assim depois de um reinício.

Uma janela que já é flutuante de qualquer forma (uma que destacaste com `Super + T` ou uma aplicação que abre sempre como flutuante) continua flutuante quando a área de trabalho volta ao mosaico.

### A disposição predefinida

As áreas de trabalho novas, e qualquer uma a que não tenhas atribuído uma disposição própria com `Super + L`, usam a disposição predefinida. Escolhe-a em _Aparência > Disposição da Área de Trabalho_: Mosaico, Flutuante ou Scrolling. `omarchy hyprland workspace layout default scrolling` define-a a partir de um terminal.

Mudar a predefinição repõe nela todas as áreas de trabalho sem janelas, enquanto uma área com janelas mantém a disposição que tem. Uma janela minimizada para o dock continua a contar como uma janela na área de trabalho que deixou.

### Áreas de trabalho flutuantes

Uma área de trabalho flutuante funciona como um ambiente de trabalho tradicional: as janelas sobrepõem-se e és tu a deslocá-las e a definir o tamanho delas. Cada janela recebe uma barra de título com as cores do teu tema, com botões para minimizar, maximizar, pôr em mosaico e fechar.

![Uma área de trabalho flutuante, com janelas sobrepostas, cada uma com uma barra de título e botões para minimizar, maximizar, pôr em mosaico e fechar](images/navigation-floating-workspace.webp)

- Clica numa janela para a trazer para a frente.
- Redimensiona-a a partir de qualquer margem ou canto.
- Faz duplo clique numa barra de título para maximizar a janela sem esconder a barra superior, e outra vez para repor o tamanho antigo.
- `Super + M` também minimiza a janela focada. Uma janela minimizada fica à espera no dock; clica na respetiva aplicação para a trazer de volta.

O Chrome e outros navegadores baseados no Chromium recebem a mesma barra de título, porque o Omarchy os define para usar a barra de título do sistema. Um navegador que tenhas reposto na sua própria moldura ignora a barra de título e usa, em vez disso, o seu próprio cabeçalho; `Super + Alt + F` maximiza-o e `Super + M` minimiza-o.

### O dock

Cada área de trabalho tem um dock, com as tuas aplicações fixadas, tudo o que está em execução e um botão de aplicações que abre uma grelha com todas as aplicações. `Super + Alt + Space` e _Aplicações_ no menu do Omarchy também abrem essa grelha. O dock mantém-se visível enquanto uma área de trabalho estiver vazia e, assim que a área tiver uma janela, esconde-se até o ponteiro chegar à sua margem. Uma janela em ecrã inteiro esconde-o por completo.

![O dock sobre duas janelas em mosaico, o gestor de ficheiros e o Neovim](images/navigation-dock-windows.webp)

![A grelha de aplicações, com um campo de pesquisa e um ícone para cada aplicação instalada](images/navigation-apps-grid.webp)

| Faz isto | Para |
| --- | --- |
| Clica numa aplicação | Abre-a ou traz a respetiva janela para a frente. Volta a clicar para percorrer as janelas dela |
| Clica com o botão do meio numa aplicação | Abre uma janela nova |
| Clica com o botão direito numa aplicação | Mantém-na no dock, tira-a de lá ou fecha-a |
| Arrasta um ícone ao longo do dock | Desloca-o. Ao arrastares uma aplicação em execução para o meio das outras, ela fica aí |
| Arrasta o botão de aplicações em direção a outra margem do ecrã | Desloca o dock para aí |
| Clica com o botão direito no botão de aplicações | Define _Posição_, _Disposição_, _Visibilidade_ e _Fundo_ |
| Clica com o botão direito numa aplicação na grelha ou prime `Delete` | Desinstala-a |

Algumas aplicações respondem a um clique de forma diferente. O Files só traz de volta uma janela da área de trabalho onde estás; caso contrário, abre uma nova. O Terminal e o Agent arrancam sempre outra janela, embora uma janela minimizada volte primeiro. As aplicações que manténs no dock ficam esbatidas enquanto não estiverem em execução.

O menu do botão de aplicações, _Aparência_ no menu do Omarchy e os comandos num terminal alteram todos as mesmas definições:

| Definição | O que faz | No menu do Omarchy | A partir de um terminal |
| --- | --- | --- | --- |
| _Posição_ | Escolhe a margem do ecrã onde o dock fica | _Aparência > Dock > Posição_ | `omarchy dock position left` |
| _Disposição_ | Define [a disposição predefinida](#the-default-layout) | _Aparência > Disposição da Área de Trabalho_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibilidade_ | Mantém o dock sempre visível, faz com que a primeira aplicação o esconda ou mantém-no sempre escondido | _Aparência > Dock > Visibilidade_ | `omarchy dock visibility always` |
| _Fundo_ | Mantém os ícones sempre _Vítreos_ ou _Transparentes_ | _Aparência > Dock > Fundo_ | `omarchy dock background glassy` |

Se não definires um fundo, os ícones ficam sozinhos numa área de trabalho vazia e, quando a área já tem uma janela, sobre uma prateleira vítrea que desfoca tudo o que estiver atrás deles.

Para desligar o dock, usa _Aparência > Dock > Visibilidade > Desativar_ ou `omarchy dock visibility off`.

### Ícones do ambiente de trabalho

O ambiente de trabalho vem vazio de origem. _Aparência > Ícones do Ambiente de Trabalho_ põe ícones no lado esquerdo ou direito, para o computador, a pasta pessoal, os documentos, o disco, a rede, o navegador, o terminal, as definições e o lixo. Faz duplo clique num deles para o abrir.

Para teres só alguns, indica os que queres, por ordem:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Agrupar janelas

Um grupo é um conjunto de várias janelas a partilhar um único mosaico, como separadores. Agrupas janelas com `Super + G`. Quando estiveres num grupo, todas as janelas que arrancares com esse grupo ativo passam a pertencer ao grupo. Podes deslocar-te entre essas janelas agrupadas com `Super + Ctrl + Arrow Left/Right` ou `Super + Alt + 1/2/3/4` para ires diretamente para as janelas agrupadas por ordem.

Podes retirar uma janela do grupo com `Super + Alt + G` ou desfazer o grupo inteiro ao premires `Super + G` outra vez. Por fim, podes deslocar janelas de fora do grupo para dentro dele com `Super + Alt + Arrows`.

### Destacar janelas

Podes destacar uma janela da respetiva atribuição à área de trabalho com `Super + O`. Isso fixa-a como uma janela flutuante que te acompanha em qualquer área de trabalho para onde vás. É ideal para leitores de vídeo e afins.

![O Activity Monitor destacado e a flutuar por cima de duas janelas em mosaico](images/navigation-popped-window.webp)

### Área de trabalho Scratchpad

Existe uma área de trabalho Scratchpad especial, de tamanho total, que se sobrepõe à área de trabalho onde estiveres no momento. Acedes ao que lá está com `Super + S` e colocas janelas lá com `Super + Alt + S`.

Funciona bem para controlos ou para um terminal com os quais queres interagir rapidamente sem sair da área de trabalho atual.

### Consola Quake

Por fim, há uma consola Quake de meia altura que desce sobre a área de trabalho onde estiveres no momento. Ativa-a e desativa-a com `Super + a tecla por cima de Tab` (acento grave nos esquemas dos EUA) e coloca uma janela lá com `Super + Shift + a tecla por cima de Tab`.

Na primeira vez que abre, arranca um terminal. Se preferires ter lá o teu [agente](32-ai.md) predefinido, escolhe-o em _Configuração > Teclado > Qconsole_. As máquinas instaladas antes de esta definição existir mantêm o agente até a alterares.

Enquanto a consola tiver uma única janela, desce como um painel centrado, em vez de ocupar todo o ecrã. Coloca lá uma segunda aplicação e ela volta à largura total, para as duas terem espaço para ficar lado a lado.

Para retirares uma janela do Scratchpad ou da consola, envia-a diretamente para outra área de trabalho com uma combinação como `Super + Shift + 1`.

### É preciso algum tempo para te habituares!

Leva algum tempo a habituares-te a navegar no ambiente de trabalho desta forma, mas, quando isso acontecer, vai ser difícil voltar a uma experiência tradicional de ambiente de trabalho controlado pelo rato!
