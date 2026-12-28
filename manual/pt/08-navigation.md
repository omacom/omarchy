# Janelas e Áreas de Trabalho

O Omarchy é um ambiente de trabalho em mosaico: as janelas organizam-se sozinhas para preencherem o ecrã em vez de se sobreporem, e moves-te entre elas, e entre áreas de trabalho (ambientes de trabalho virtuais), a partir do teclado. Tudo no Omarchy acontece através do teclado. _TUDO!_

Quando o sistema arranca pela primeira vez, tens uma área de trabalho vazia com a barra superior e a dock, e podes clicar numa aplicação na dock ou no logótipo do Omarchy na barra superior. Mas a forma rápida é carregares em `Super + Space` para abrir o menu do Omarchy, e a partir daí podes fazer praticamente tudo.

![Uma área de trabalho vazia com a barra superior em cima e a dock de aplicações fixadas em baixo](images/navigation-dock.webp)

Mas o menu do Omarchy nem sequer foi pensado para ser a principal forma de operar o sistema na maior parte do tempo. Consegues ser ainda mais rápido! Todas as aplicações mais importantes estão associadas diretamente a atalhos individuais. Arrancas o terminal com `Super + Return` e um navegador com `Super + Shift + Return`. Experimenta fazer um a seguir ao outro, e vais ver a magia do mosaico do Hyprland em ação:

![Um navegador e um terminal em mosaico, lado a lado](images/navigation-browser-terminal.webp)

Depois podes carregar em `Super + J` para os empilhares um em cima do outro em vez de ficarem lado a lado:

![O navegador empilhado em cima do terminal](images/navigation-stacked.webp)

Carrega outra vez em `Super + J` para os voltares a pôr lado a lado. Depois experimenta `Super + Shift + Arrow Right` enquanto estás no navegador para trocar as janelas.

Experimenta agora `Super + Shift + T` para arrancar o Activity Monitor. Vai aparecer como uma janela flutuante, com uma barra de título pela qual a podes arrastar e botões para minimizar, maximizar, pôr em mosaico e fechá-la. Todas as janelas flutuantes têm uma, onde quer que estejam. Podes pô-la em mosaico com o botão de mosaico ou com `Super + T` (e carregar outra vez para a tornar flutuante de novo, já que uma janela em mosaico não tem barra de título). Carrega agora em `Super + Shift + F` para abrir o gestor de ficheiros. Vais ficar com uma configuração bem arrumada em quatro partes:

![Quatro janelas em mosaico: navegador, terminal, monitor de atividade e gestor de ficheiros](images/navigation-fourway-tiling.webp)

### Deslocar-se

Estes são os atalhos que vais usar o dia todo. A lista completa está em [atalhos](10-hotkeys.md), e `Super + K` mostra-a no ecrã.

| Atalho | Função |
| --- | --- |
| `Super + Arrow` | Mover o foco para a janela nessa direção. O cursor move-se para o centro dela e, no limite de um ecrã, o foco continua para o monitor desse lado |
| `Super + Shift + Arrow` | Trocar a janela com a que está nessa direção |
| `Super + 2` | Ir para a segunda área de trabalho |
| `Super + Shift + 2` | Mover a janela focada para a segunda área de trabalho (`Super + Shift + 1` volta a movê-la para trás) |
| `Super + Shift + Alt + 2` | Mover a janela focada para a segunda área de trabalho sem mudar para ela |
| `Super + W` ou `Super + Q` | Fechar a janela |
| `Ctrl + Alt + Delete` | Fechar todas as janelas |
| `Super + F` | Ecrã inteiro |
| `Super + Alt + F` | Largura total, a manter a barra superior |
| `Super + Ctrl + F` | Ecrã inteiro dentro da janela (ótimo para o YouTube!) |

Se mantiveres `Super` premido e usares o rato para clicar numa janela, vais conseguir reorganizar onde ela fica. Se mantiveres `Super` premido e usares o botão direito do rato, podes redimensionar a janela livremente.

### Mais do que um monitor

Com mais do que um monitor, cada monitor tem as suas próprias áreas de trabalho 1 a 10, e a barra superior de cada monitor mostra as suas áreas de trabalho e aquela que está a mostrar.

- `Super + 2` vai para a segunda área de trabalho do monitor em que estás.
- `Super + Tab` percorre ciclicamente as áreas de trabalho do monitor em que estás.
- `Super + Shift + Ctrl + Arrows` move a janela em que estás para o monitor nessa direção, para a área de trabalho que ele está a mostrar.
- `Super + Shift + Alt + Arrows` move a área de trabalho em que estás para o monitor nessa direção, onde ela fica com o mesmo número se estiver livre.

Um monitor mantém as suas áreas de trabalho quando o desligas: elas juntam-se às de outro ecrã, numeradas a seguir às que ele já tem, e voltam aos números antigos quando o monitor regressa.

### Dwindle vs esquema de deslocamento

O esquema predefinido do Omarchy chama-se dwindle. Mantém todas as janelas que abres numa única área de trabalho visíveis em permanência, mesmo que tenha de as encolher.

![O esquema dwindle com três janelas a partilharem uma área de trabalho](images/navigation-dwindle-layout.webp)

Mas também podes optar por transformar uma área de trabalho no esquema de deslocamento, em que as janelas ficam alinhadas lado a lado, para lá do limite visível do ecrã. Ou podes torná-la flutuante, em que as janelas se sobrepõem livremente e és tu que as colocas.

![O esquema de deslocamento com duas janelas de altura total e um aviso de que o esquema da área de trabalho está definido para deslocamento](images/navigation-scrolling-layout.webp)

Carregar em `Super + L` torna uma única área de trabalho flutuante, carregar outra vez torna-a de deslocamento, e uma terceira pressão faz com que volte a dwindle. `Super + Alt + L` percorre-os no sentido inverso.

A barra superior assinala a área de trabalho em que estás com o seu esquema: um quadrado para dwindle, um triângulo para flutuante e um círculo para deslocamento. Clicar nessa marca também percorre ciclicamente o esquema, e o mesmo acontece com a tecla de ecrã nos portáteis que têm uma.

A escolha é por área de trabalho, e mantém-se. Por isso podes manter a área de trabalho 1 em dwindle para navegar e a área de trabalho 2 em deslocamento para código, e elas vão voltar assim depois de um reinício.

Uma janela que já é flutuante de qualquer forma (uma que destacaste com `Super + T`, ou uma aplicação que abre sempre flutuante) continua flutuante quando a área de trabalho volta ao mosaico.

### O esquema predefinido

As áreas de trabalho novas, e todas aquelas a que não deste um esquema próprio com `Super + L`, usam o esquema predefinido. Escolhe-o em _Appearance > Workspace Layout_: Tiling, Floating, ou Scrolling. `omarchy hyprland workspace layout default scrolling` define-o a partir de um terminal.

Mudar a predefinição repõe nela todas as áreas de trabalho sem janelas, enquanto uma área com janelas mantém o esquema que tem. Uma janela minimizada para a dock continua a contar como uma janela na área de trabalho que deixou.

### Áreas de trabalho flutuantes

Uma área de trabalho flutuante funciona como um ambiente de trabalho tradicional: as janelas sobrepõem-se, e és tu que as moves e dimensionas. Cada janela recebe uma barra de título nas cores do teu tema, com botões para minimizar, maximizar, pôr em mosaico e fechar.

![Uma área de trabalho flutuante com janelas sobrepostas, cada uma com uma barra de título e botões para minimizar, maximizar, pôr em mosaico e fechar](images/navigation-floating-workspace.webp)

- Clica numa janela para a trazeres para a frente.
- Redimensiona-a a partir de qualquer limite ou canto.
- Faz duplo clique numa barra de título para maximizares a janela mantendo a barra superior visível, e outra vez para voltares ao tamanho antigo.
- `Super + M` também minimiza a janela focada. Uma janela minimizada fica à espera na dock; clica na sua aplicação para a trazeres de volta.

O Chrome e outros navegadores baseados em Chromium recebem a mesma barra de título, porque o Omarchy os configura para usarem a barra de título do sistema. Um navegador que voltaste a pôr com a moldura própria dispensa a barra de título e usa antes o seu próprio cabeçalho; `Super + Alt + F` maximiza-o, e `Super + M` minimiza-o.

### A dock

Todas as áreas de trabalho têm uma dock, com as tuas aplicações fixadas, tudo o que está em execução e um botão de aplicações que abre uma grelha de todas as aplicações. `Super + Alt + Space` e _Apps_ no menu do Omarchy também abrem essa grelha. A dock mantém-se visível enquanto uma área de trabalho está vazia e, assim que a área de trabalho tem uma janela, esconde-se até o ponteiro chegar ao seu limite. Uma janela de ecrã inteiro esconde-a por completo.

![A dock mostrada sobre duas janelas em mosaico, o gestor de ficheiros e o Neovim](images/navigation-dock-windows.webp)

![A grelha de aplicações com um campo de pesquisa e um ícone para cada aplicação instalada](images/navigation-apps-grid.webp)

| Faz isto | Para |
| --- | --- |
| Clicar numa aplicação | Abri-la, ou trazer a sua janela para a frente. Clica outra vez para percorreres ciclicamente as suas janelas |
| Clicar com o botão do meio numa aplicação | Abrir uma nova janela |
| Clicar com o botão direito numa aplicação | Mantê-la na dock, tirá-la de lá ou fechá-la |
| Arrastar um ícone ao longo da dock | Movê-lo. Arrastar uma aplicação em execução para entre as outras mantém-na lá |
| Arrastar o botão de aplicações para outro limite do ecrã | Mover a dock para lá |
| Clicar com o botão direito no botão de aplicações | Definir _Position_, _Layout_, _Visibility_ e _Background_ |
| Clicar com o botão direito numa aplicação na grelha, ou carregar em `Delete` | Desinstalá-la |

Algumas aplicações respondem a um clique de maneira diferente. O Files só traz de volta uma janela da área de trabalho em que estás e, caso contrário, abre uma nova. O Terminal e o Agent arrancam sempre outra janela, embora uma janela minimizada volte primeiro. As aplicações que manténs na dock ficam esbatidas enquanto não estiverem em execução.

O menu do botão de aplicações, _Appearance_ no menu do Omarchy e comandos num terminal alteram todos as mesmas definições:

| Definição | O que faz | No menu do Omarchy | A partir de um terminal |
| --- | --- | --- | --- |
| _Position_ | Escolhe o limite do ecrã em que a dock fica | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Define [o esquema predefinido](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Mantém a dock sempre visível, faz com que a primeira aplicação a esconda, ou mantém-na sempre escondida | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Mantém os ícones _Glassy_ ou _Clear_ sempre | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

A não ser que definas um fundo, os ícones ficam nus numa área de trabalho vazia e sobre uma prateleira vítrea que desfoca o que estiver atrás deles quando a área de trabalho tem uma janela.

Para desligares a dock, usa _Appearance > Dock > Visibility > Disable_ ou `omarchy dock visibility off`. Depois só aparece enquanto uma janela estiver minimizada, para poderes recuperá-la, a não ser que a barra tenha uma [lista de janelas ou barra de menus](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Ícones do ambiente de trabalho

O ambiente de trabalho vem nu tal como está. _Appearance > Desktop Icons_ coloca ícones ao longo do lado esquerdo ou direito dele, para o teu computador, a pasta pessoal, os documentos, o disco, a rede, o navegador, o terminal, as definições e o lixo. Faz duplo clique num para o abrires.

Para teres só alguns deles, indica os que queres, por ordem:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Agrupar janelas

Um grupo são várias janelas a partilhar um mosaico, como separadores. Agrupas janelas com `Super + G`. Assim que estiveres num grupo, todas as janelas que arrancares enquanto ele estiver ativo vão pertencer ao grupo. Podes deslocar-te entre essas janelas agrupadas com `Super + Ctrl + Arrow Left/Right` ou `Super + Alt + 1/2/3/4` para ires diretamente para as janelas agrupadas por ordem.

Podes tirar uma janela do agrupamento com `Super + Alt + G` ou desfazer o grupo inteiro carregando outra vez em `Super + G`. Por fim, podes mover janelas que estão fora do grupo para dentro dele com `Super + Alt + Arrows`.

### Destacar janelas

Podes destacar uma janela da sua atribuição na área de trabalho com `Super + O`. Isso fixa-a como uma janela flutuante que te segue para qualquer área de trabalho para onde vás. Ótimo para leitores de vídeo e afins.

![O Activity Monitor destacado e a flutuar sobre duas janelas em mosaico](images/navigation-popped-window.webp)

### Área de trabalho scratchpad

Existe uma área de trabalho scratchpad especial, de tamanho total, que se sobrepõe à área de trabalho em que estás de momento. Acedes ao que está nela com `Super + S`, e colocas janelas lá com `Super + Alt + S`.

Funciona bem para controlos ou um terminal com que queres interagir rapidamente sem saíres da área de trabalho atual.

### Consola Quake

Por fim, existe uma consola Quake de meia altura que desce sobre a área de trabalho em que estás de momento. Ativa-a e desativa-a com `Super + the key above Tab` (acento grave nos esquemas US), e coloca uma janela lá com `Super + Shift + the key above Tab`.

Da primeira vez que abre, arranca um terminal. Se preferires ter lá o teu [agente](32-ai.md) predefinido, escolhe-o em _Setup > Keyboard > Qconsole_. As máquinas instaladas antes de esta definição existir continuam com o agente até a alterares.

Enquanto a consola tiver uma única janela, desce como um painel centrado em vez de ocupar todo o ecrã. Coloca uma segunda aplicação nela e ela volta à largura total, para as duas terem espaço para ficarem lado a lado.

Para tirares uma janela do scratchpad ou da consola, envia-a diretamente para outra área de trabalho com algo como `Super + Shift + 1`.

### Demora um pouco a habituar!

Demora um pouco até te habituares a navegar no teu ambiente de trabalho assim, mas assim que te habituares, vai ser difícil voltares a uma experiência de ambiente de trabalho tradicional orientada pelo rato!
