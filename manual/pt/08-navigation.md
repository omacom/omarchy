# Janelas e Áreas de Trabalho

O Omarchy é um ambiente de trabalho em mosaico: as janelas organizam-se para preencher o ecrã em vez de se sobreporem, e o utilizador desloca-se entre elas, e entre áreas de trabalho (áreas de trabalho virtuais), a partir do teclado. Tudo no Omarchy acontece através do teclado. _TUDO!_

Quando o sistema arranca pela primeira vez, obtém uma área de trabalho vazia com a barra superior e a dock, e pode clicar numa aplicação na dock ou no logótipo do Omarchy na barra superior. Mas a forma rápida é premir `Super + Space` para mostrar o menu Omarchy, e a partir daqui pode fazer praticamente tudo.

![Uma área de trabalho vazia com a barra superior em cima e a dock de aplicações fixadas em baixo](images/navigation-dock.webp)

Mas o menu Omarchy nem sequer foi pensado para ser a principal forma de operar o sistema na maior parte do tempo. Consegue ser ainda mais rápido do que isso! Todas as aplicações mais importantes estão associadas diretamente a teclas de atalho individuais. Inicia o terminal com `Super + Return` e um navegador com `Super + Shift + Return`. Experimente fazer uma coisa a seguir à outra e verá a magia do mosaico do Hyprland em ação:

![Um navegador e um terminal em mosaico lado a lado](images/navigation-browser-terminal.webp)

Pode depois premir `Super + J` para as empilhar uma em cima da outra em vez de ficarem lado a lado:

![O navegador empilhado em cima do terminal](images/navigation-stacked.webp)

Prima `Super + J` outra vez para as devolver às posições lado a lado. Depois experimente `Super + Shift + Arrow Right` enquanto está no navegador para trocar as janelas.

Agora experimente `Super + Shift + T` para iniciar o Activity Monitor. Esse aparecerá como uma janela flutuante, com uma barra de título para o arrastar e botões para minimizar, maximizar, colocar em mosaico e fechá-lo. Todas as janelas flutuantes têm uma, onde quer que estejam. Pode colocá-la em mosaico com o respetivo botão de mosaico ou com `Super + T` (e prima isso outra vez para a tornar flutuante outra vez, uma vez que uma janela em mosaico não tem barra de título). Agora prima `Super + Shift + F` para abrir o gestor de ficheiros. Ficará com uma configuração cuidada de quatro vias:

![Quatro janelas em mosaico: navegador, terminal, monitor de atividade e gestor de ficheiros](images/navigation-fourway-tiling.webp)

### Deslocar-se

Estas são as teclas de atalho que vai usar o dia todo. A lista completa está em [teclas de atalho](10-hotkeys.md), e `Super + K` mostra-a no ecrã.

| Tecla de atalho | Função |
| --- | --- |
| `Super + Arrow` | Mover o foco para a janela nessa direção. O cursor desloca-se para o centro da mesma e, no limite de um ecrã, o foco continua para o monitor desse lado |
| `Super + Shift + Arrow` | Trocar a janela com a que está nessa direção |
| `Super + 2` | Ir para a segunda área de trabalho |
| `Super + Shift + 2` | Mover a janela focada para a segunda área de trabalho (`Super + Shift + 1` devolve-a) |
| `Super + Shift + Alt + 2` | Mover a janela focada para a segunda área de trabalho sem mudar para a mesma |
| `Super + W` ou `Super + Q` | Fechar a janela |
| `Ctrl + Alt + Delete` | Fechar todas as janelas |
| `Super + F` | Ecrã inteiro |
| `Super + Alt + F` | Largura total, mantendo a barra superior |
| `Super + Ctrl + F` | Ecrã inteiro dentro da janela (bom para o YouTube!) |

Se mantiver `Super` premido e usar o rato para clicar numa janela, poderá reorganizar onde ela fica. Se mantiver `Super` premido e usar o botão direito do rato, pode redimensionar livremente a janela.

### Mais do que um monitor

Com mais do que um monitor, cada monitor tem as suas próprias áreas de trabalho 1 a 10, e a barra superior de cada monitor mostra as suas áreas de trabalho e aquela que está a apresentar.

- `Super + 2` vai para a segunda área de trabalho do monitor onde está.
- `Super + Tab` percorre ciclicamente as áreas de trabalho do monitor onde está.
- `Super + Shift + Ctrl + Arrows` move a janela onde está para o monitor nessa direção, para a área de trabalho que ele está a apresentar.
- `Super + Shift + Alt + Arrows` move a área de trabalho onde está para o monitor nessa direção, onde ela assume o mesmo número se estiver livre.

Um monitor mantém as suas áreas de trabalho quando o desconecta: elas juntam-se às de outro ecrã, numeradas a seguir às que ele já tem, e voltam aos números antigos quando o monitor regressa.

### Esquema dwindle vs. esquema de deslocamento

O esquema predefinido do Omarchy chama-se dwindle. Mantém todas as janelas que abre numa única área de trabalho sempre visíveis, mesmo que tenha de as encolher.

![O esquema dwindle com três janelas a partilhar uma área de trabalho](images/navigation-dwindle-layout.webp)

Mas também pode optar por transformar uma área de trabalho no esquema de deslocamento, em que as janelas ficam alinhadas lado a lado, para além do limite visível do ecrã. Ou pode torná-la flutuante, em que as janelas se sobrepõem livremente e é o utilizador que as coloca.

![O esquema de deslocamento com duas janelas de altura total e um aviso de que o esquema da área de trabalho está definido para deslocamento](images/navigation-scrolling-layout.webp)

Premir `Super + L` torna uma única área de trabalho flutuante, premir outra vez torna-a de deslocamento, e uma terceira pressão devolve-a a dwindle. `Super + Alt + L` percorre-os no sentido inverso.

A barra superior assinala a área de trabalho onde está com o respetivo esquema: um quadrado para dwindle, um triângulo para flutuante e um círculo para deslocamento. Clicar nessa marca também alterna ciclicamente o esquema, tal como a tecla de ecrã nos portáteis que têm uma.

A escolha é por área de trabalho e mantém-se. Assim, pode manter a área de trabalho 1 em dwindle para navegar e a área de trabalho 2 em deslocamento para código, e elas voltarão dessa forma após um reinício.

Uma janela que já flutua de qualquer forma (uma que retirou com `Super + T`, ou uma aplicação que abre sempre flutuante) continua flutuante quando a área de trabalho volta ao mosaico.

### O esquema predefinido

As novas áreas de trabalho, e qualquer uma a que não tenha dado um esquema próprio com `Super + L`, utilizam o esquema predefinido. Escolha-o em _Aspeto > Esquema da Área de Trabalho_: Em Mosaico, Flutuante ou Deslocamento. `omarchy hyprland workspace layout default scrolling` define-o a partir de um terminal.

Alterar a predefinição repõe nela todas as áreas de trabalho sem janelas, enquanto uma com janelas mantém o esquema que tem. Uma janela minimizada para a dock continua a contar como uma janela na área de trabalho que deixou.

### Áreas de trabalho flutuantes

Uma área de trabalho flutuante funciona como um ambiente de trabalho tradicional: as janelas sobrepõem-se e é o utilizador que as move e dimensiona. Cada janela recebe uma barra de título nas cores do seu tema, com botões para minimizar, maximizar, colocar em mosaico e fechar.

![Uma área de trabalho flutuante com janelas sobrepostas, cada uma com uma barra de título e botões para minimizar, maximizar, colocar em mosaico e fechar](images/navigation-floating-workspace.webp)

- Clique numa janela para a trazer para a frente.
- Redimensione-a a partir de qualquer borda ou canto.
- Clique duas vezes numa barra de título para maximizar a janela mantendo a barra superior visível, e outra vez para recuperar o tamanho antigo.
- `Super + M` também minimiza a janela focada. Uma janela minimizada aguarda na dock; clique na respetiva aplicação para a trazer de volta.

O Chrome e outros navegadores baseados no Chromium recebem a mesma barra de título, porque o Omarchy os define para usar a barra de título do sistema. Um navegador que tenha voltado à sua própria moldura ignora a barra de título e usa, em vez disso, o seu próprio cabeçalho; `Super + Alt + F` maximiza-o e `Super + M` minimiza-o.

### A dock

Cada área de trabalho tem uma dock, com as suas aplicações fixadas, tudo o que está em execução e um botão de aplicações que abre uma grelha de todas as aplicações. `Super + Alt + Space` e _Aplicações_ no menu Omarchy também abrem essa grelha. A dock mantém-se visível enquanto uma área de trabalho está vazia e, assim que a área de trabalho tem uma janela, esconde-se até o ponteiro atingir a sua extremidade. Uma janela em ecrã inteiro esconde-a por completo.

![A dock apresentada sobre duas janelas em mosaico, o gestor de ficheiros e o Neovim](images/navigation-dock-windows.webp)

![A grelha de aplicações com um campo de pesquisa e um ícone para cada aplicação instalada](images/navigation-apps-grid.webp)

| Faça isto | Para |
| --- | --- |
| Clicar numa aplicação | Abri-la, ou trazer a respetiva janela para a frente. Clique outra vez para percorrer ciclicamente as respetivas janelas |
| Clicar com o botão do meio numa aplicação | Abrir uma nova janela |
| Clicar com o botão direito numa aplicação | Mantê-la na dock, retirá-la, ou encerrá-la |
| Arrastar um ícone ao longo da dock | Movê-lo. Arrastar uma aplicação em execução para entre as outras mantém-na aí |
| Arrastar o botão de aplicações em direção a outra extremidade do ecrã | Mover a dock para aí |
| Clicar com o botão direito no botão de aplicações | Definir _Posição_, _Esquema_, _Visibilidade_ e _Fundo_ |
| Clicar com o botão direito numa aplicação na grelha, ou premir `Delete` | Desinstalá-la |

Algumas aplicações respondem a um clique de forma diferente. O Files só traz de volta uma janela da área de trabalho onde está e, caso contrário, abre uma nova. O Terminal e o Agent iniciam sempre outra janela, embora uma janela minimizada volte primeiro. As aplicações que mantém na dock ficam esbatidas enquanto não estão em execução.

O menu do botão de aplicações, _Aspeto_ no menu Omarchy e comandos num terminal alteram todos as mesmas definições:

| Definição | O que faz | No menu Omarchy | A partir de um terminal |
| --- | --- | --- | --- |
| _Posição_ | Escolhe a extremidade do ecrã onde a dock fica | _Aspeto > Dock > Posição da Dock_ | `omarchy dock position left` |
| _Esquema_ | Define [o esquema predefinido](#the-default-layout) | _Aspeto > Esquema da Área de Trabalho_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibilidade_ | Mantém a dock sempre visível, faz a primeira aplicação escondê-la, ou mantém-na sempre oculta | _Aspeto > Dock > Visibilidade da Dock_ | `omarchy dock visibility always` |
| _Fundo_ | Mantém os ícones sempre _Glassy_ ou _Clear_ | _Aspeto > Dock > Fundo da Dock_ | `omarchy dock background glassy` |

A menos que defina um fundo, os ícones ficam isolados numa área de trabalho vazia, e numa prateleira vítrea que desfoca o que estiver atrás deles assim que a área de trabalho tem uma janela.

Para desligar a dock, use _Aspeto > Dock > Visibilidade da Dock > Desativar Dock_ ou `omarchy dock visibility off`.

### Agrupar janelas

Um grupo é várias janelas a partilhar um mosaico, como separadores. Agrupa janelas com `Super + G`. Assim que estiver num grupo, todas as janelas que iniciar enquanto esse estiver ativo pertencerão ao grupo. Pode deslocar-se entre estas janelas agrupadas com `Super + Ctrl + Arrow Left/Right` ou `Super + Alt + 1/2/3/4` para ir diretamente para as janelas agrupadas por ordem.

Pode mover uma janela para fora do agrupamento com `Super + Alt + G` ou desmontar todo o grupo premindo `Super + G` outra vez. Por fim, pode mover janelas fora do grupo para dentro dele com `Super + Alt + Arrows`.

### Retirar janelas

Pode retirar uma janela da sua atribuição de área de trabalho com `Super + O`. Isso fixá-la-á como uma janela flutuante que o segue para qualquer área de trabalho para onde vá. Ótimo para leitores de vídeo e afins.

![O monitor de atividade destacado e a flutuar sobre duas janelas em mosaico](images/navigation-popped-window.webp)

### Área de trabalho Scratchpad

Existe uma área de trabalho Scratchpad especial de tamanho total que se sobrepõe à área de trabalho onde está atualmente. Pode aceder ao que lá está com `Super + S` e pode colocar lá janelas com `Super + Alt + S`.

Funciona bem para controlos ou um terminal com que pretende interagir rapidamente sem sair da área de trabalho atual.

### Consola Quake

Por fim, existe uma consola Quake de meia altura que desce sobre a área de trabalho onde está atualmente. Alterne-a com `Super + a tecla acima de Tab` (tecla do acento grave em esquemas dos EUA), e coloque lá uma janela com `Super + Shift + a tecla acima de Tab`.

Da primeira vez que abre, inicia o seu [agente](32-ai.md) predefinido, ou pede-lhe que escolha um se ainda não escolheu nenhum. Enquanto a consola tiver uma única janela, desce como um painel centrado em vez de ocupar todo o ecrã. Coloque lá uma segunda aplicação e ela volta à largura total, para as duas terem espaço para ficar lado a lado.

Para mover uma janela para fora do Scratchpad ou da consola, envie-a diretamente para outra área de trabalho com algo como `Super + Shift + 1`.

### Leva algum tempo a habituar-se!

Demora um pouco a habituar-se a navegar no seu ambiente de trabalho desta forma, mas, assim que o fizer, será difícil voltar a uma experiência tradicional de ambiente de trabalho orientada pelo rato!
