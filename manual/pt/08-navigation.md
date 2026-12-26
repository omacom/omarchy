# Janelas e Espaços de Trabalho

O Omarchy é um ambiente de trabalho em mosaico: as janelas organizam-se para preencher o ecrã em vez de se sobreporem, e o utilizador move-se entre elas, e entre espaços de trabalho (ambientes de trabalho virtuais), a partir do teclado. Tudo no Omarchy acontece através do teclado. _TUDO!_

Quando o sistema arranca pela primeira vez, obtém um espaço de trabalho vazio com a barra superior e a dock, e pode clicar numa aplicação na dock ou no logótipo do Omarchy na barra superior. Mas a forma rápida é premir `Super + Space` para mostrar o menu Omarchy, e a partir daqui pode fazer praticamente tudo.

![Um espaço de trabalho vazio com a barra superior acima e a dock de aplicações fixadas abaixo](images/navigation-dock.webp)

Mas o menu Omarchy nem sequer foi pensado para ser a principal forma de operar o sistema na maior parte do tempo. Pode ser ainda mais rápido do que isso! Todas as aplicações mais importantes estão associadas diretamente a atalhos de teclado individuais. Inicia o terminal com `Super + Return` e um navegador com `Super + Shift + Return`. Experimente fazer uma coisa a seguir à outra e vai ver a magia do mosaico do Hyprland em ação:

![Um navegador e um terminal em mosaico, lado a lado](images/navigation-browser-terminal.webp)

Pode depois premir `Super + J` para os empilhar um sobre o outro em vez de os colocar lado a lado:

![O navegador empilhado sobre o terminal](images/navigation-stacked.webp)

Prima `Super + J` outra vez para os devolver às posições lado a lado. Depois experimente `Super + Shift + Arrow Right` enquanto está no navegador para trocar as janelas.

Agora experimente `Super + Shift + T` para iniciar o Activity Monitor. Este vai aparecer como uma janela flutuante, com uma barra de título pela qual a pode arrastar e botões para a minimizar, maximizar, colocar em mosaico e fechar. Todas as janelas flutuantes têm uma, onde quer que estejam. Pode colocá-la em mosaico com o respetivo botão de mosaico ou com `Super + T` (e prima outra vez para a tornar flutuante de novo, uma vez que uma janela em mosaico não tem barra de título). Agora prima `Super + Shift + F` para abrir o gestor de ficheiros. Vai ficar com uma configuração cuidada de quatro vias:

![Quatro janelas em mosaico: navegador, terminal, monitor de atividade e gestor de ficheiros](images/navigation-fourway-tiling.webp)

### Como se mover

Estes são os atalhos de teclado que vai usar durante todo o dia. A lista completa está em [atalhos de teclado](10-hotkeys.md), e `Super + K` mostra-a no ecrã.

| Atalho | Função |
| --- | --- |
| `Super + Arrow` | Move o foco para a janela nessa direção. O cursor move-se para o centro dela, e no limite de um ecrã, o foco continua para o monitor desse lado |
| `Super + Shift + Arrow` | Troca a janela com a que está nessa direção |
| `Super + 2` | Vai para o segundo espaço de trabalho |
| `Super + Shift + 2` | Move a janela com foco para o segundo espaço de trabalho (`Super + Shift + 1` move-a de volta) |
| `Super + Shift + Alt + 2` | Move a janela com foco para o segundo espaço de trabalho sem mudar para ele |
| `Super + W` ou `Super + Q` | Fecha a janela |
| `Ctrl + Alt + Delete` | Fecha todas as janelas |
| `Super + F` | Ecrã inteiro |
| `Super + Alt + F` | Largura total, a manter a barra superior |
| `Super + Ctrl + F` | Ecrã inteiro dentro da janela (bom para o YouTube!) |

Se mantiver premida a tecla `Super` e usar o rato para clicar numa janela, vai poder reorganizar onde ela fica. Se mantiver premida a tecla `Super` e usar o botão direito do rato, pode redimensionar a janela livremente.

### Mais do que um monitor

Com mais do que um monitor, cada monitor tem os seus próprios espaços de trabalho 1 a 10, e a barra superior de cada monitor mostra os seus próprios espaços de trabalho e aquele que está a mostrar.

- `Super + 2` vai para o segundo espaço de trabalho do monitor em que está.
- `Super + Tab` percorre os espaços de trabalho do monitor em que está.
- `Super + Shift + Ctrl + Arrows` move a janela em que está para o monitor nessa direção, para o espaço de trabalho que esse monitor está a mostrar.
- `Super + Shift + Alt + Arrows` move o espaço de trabalho em que está para o monitor nessa direção, onde ele assume o mesmo número se este estiver livre.

Um monitor mantém os seus espaços de trabalho quando o desliga: eles juntam-se aos de outro ecrã, numerados a seguir aos que esse ecrã já tem, e voltam aos números antigos quando o monitor regressa.

### Layout dwindle vs. layout de deslocamento

O layout predefinido do Omarchy chama-se dwindle. Mantém todas as janelas que abre num único espaço de trabalho visíveis em todos os momentos, mesmo que tenha de as encolher.

![O layout dwindle com três janelas a partilhar um espaço de trabalho](images/navigation-dwindle-layout.webp)

Mas também pode optar por transformar um espaço de trabalho no layout de deslocamento, em que as janelas estão alinhadas lado a lado, para lá do limite visível do ecrã. Ou pode torná-lo flutuante, em que as janelas se sobrepõem livremente e é o utilizador a colocá-las.

![O layout de deslocamento com duas janelas de altura total e um aviso de que o layout do espaço de trabalho está definido para deslocamento](images/navigation-scrolling-layout.webp)

Premir `Super + L` torna um único espaço de trabalho flutuante, premir outra vez torna-o de deslocamento, e uma terceira pressão devolve-o a dwindle. `Super + Alt + L` percorre-os no sentido contrário.

A barra superior marca o espaço de trabalho em que está com o respetivo layout: um quadrado para dwindle, um triângulo para flutuante e um círculo para deslocamento. Clicar nessa marca também percorre o layout, e o mesmo acontece com a tecla de ecrã nos computadores portáteis que têm uma.

A escolha é por espaço de trabalho, e mantém-se. Por isso, pode manter o espaço de trabalho 1 em dwindle para navegar e o espaço de trabalho 2 em deslocamento para código, e eles vão voltar dessa forma depois de um reinício.

Uma janela que flutua de qualquer forma (uma que destacou com `Super + T`, ou uma aplicação que abre sempre flutuante) continua flutuante quando o espaço de trabalho volta ao mosaico.

### O layout predefinido

Os novos espaços de trabalho, e qualquer um a que não tenha dado um layout próprio com `Super + L`, usam o layout predefinido. Escolha-o em _Aspeto > Layout do Espaço de Trabalho_: Em mosaico, Flutuante ou Com deslocamento. `omarchy hyprland workspace layout default scrolling` define-o a partir de um terminal.

Alterar a predefinição repõe nela todos os espaços de trabalho sem janelas, enquanto um espaço de trabalho com janelas mantém o layout que tem. Uma janela minimizada para a dock continua a contar como uma janela no espaço de trabalho que deixou.

### Espaços de trabalho flutuantes

Um espaço de trabalho flutuante funciona como um ambiente de trabalho tradicional: as janelas sobrepõem-se, e é o utilizador a movê-las e a dimensioná-las. Cada janela recebe uma barra de título nas cores do seu tema, com botões para minimizar, maximizar, colocar em mosaico e fechar.

![Um espaço de trabalho flutuante com janelas sobrepostas, cada uma com uma barra de título e botões para minimizar, maximizar, colocar em mosaico e fechar](images/navigation-floating-workspace.webp)

- Clique numa janela para a trazer para a frente.
- Redimensione-a a partir de qualquer extremidade ou canto.
- Faça duplo clique numa barra de título para maximizar a janela ao mesmo tempo que mantém a barra superior visível, e outra vez para recuperar o tamanho antigo.
- `Super + M` também minimiza a janela com foco. Uma janela minimizada fica à espera na dock; clique na respetiva aplicação para a trazer de volta.

O Chrome e outros navegadores baseados em Chromium recebem a mesma barra de título, porque o Omarchy define-os para usarem a barra de título do sistema. Um navegador que tenha voltado à sua própria moldura ignora a barra de título e usa, em vez disso, o seu próprio cabeçalho; `Super + Alt + F` maximiza-o, e `Super + M` minimiza-o.

### A dock

Cada espaço de trabalho tem uma dock, com as suas aplicações fixadas, tudo o que está em execução e um botão de aplicações que abre uma grelha de todas as aplicações. `Super + Alt + Space` e _Apps_ no menu Omarchy também abrem essa grelha. A dock mantém-se visível enquanto um espaço de trabalho está vazio, e assim que o espaço de trabalho tem uma janela, ela esconde-se até o ponteiro chegar à sua extremidade. Uma janela em ecrã inteiro esconde-a por completo.

![A dock mostrada sobre duas janelas em mosaico, o gestor de ficheiros e o Neovim](images/navigation-dock-windows.webp)

![A grelha de aplicações com um campo de pesquisa e um ícone para cada aplicação instalada](images/navigation-apps-grid.webp)

| Faça isto | Para |
| --- | --- |
| Clique numa aplicação | Abri-la, ou trazer a respetiva janela para a frente. Clique outra vez para percorrer as suas janelas |
| Clique com o botão do meio numa aplicação | Abrir uma nova janela |
| Clique com o botão direito numa aplicação | Mantê-la na dock, retirá-la, ou sair dela |
| Arraste um ícone ao longo da dock | Movê-lo. Arrastar uma aplicação em execução para junto das outras mantém-na lá |
| Arraste o botão de aplicações na direção de outra extremidade do ecrã | Mover a dock para lá |
| Clique com o botão direito no botão de aplicações | Definir _Posição_, _Layout_, _Visibilidade_ e _Fundo_ |
| Clique com o botão direito numa aplicação na grelha, ou prima `Delete` | Desinstalá-la |

Algumas aplicações respondem a um clique de forma diferente. O Files só traz de volta uma janela do espaço de trabalho em que está e, caso contrário, abre uma nova. O Terminal e o Agent iniciam sempre outra janela, embora uma janela minimizada volte primeiro. As aplicações que mantém na dock ficam esbatidas enquanto não estão em execução.

O menu do botão de aplicações, _Aspeto_ no menu Omarchy e comandos num terminal alteram todos as mesmas definições:

| Definição | O que faz | No menu Omarchy | A partir de um terminal |
| --- | --- | --- | --- |
| _Posição_ | Escolhe a extremidade do ecrã em que a dock fica | _Aspeto > Dock > Posição_ | `omarchy dock position left` |
| _Layout_ | Define [o layout predefinido](#the-default-layout) | _Aspeto > Layout do Espaço de Trabalho_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibilidade_ | Mantém a dock sempre visível, faz com que a primeira aplicação a esconda, ou mantém-na sempre escondida | _Aspeto > Dock > Visibilidade_ | `omarchy dock visibility always` |
| _Fundo_ | Mantém os ícones _Glassy_ ou _Clear_ sempre | _Aspeto > Dock > Fundo_ | `omarchy dock background glassy` |

A menos que defina um fundo, os ícones ficam sozinhos num espaço de trabalho vazio, e numa prateleira vítrea que desfoca o que estiver atrás deles assim que o espaço de trabalho tem uma janela.

Para desligar a dock, use _Aspeto > Dock > Visibilidade > Disable_ ou `omarchy dock visibility off`.

### Ícones do ambiente de trabalho

O ambiente de trabalho vem vazio. _Aspeto > Ícones do Ambiente de Trabalho_ coloca ícones ao longo do lado esquerdo ou direito dele, para o seu computador, pasta pessoal, documentos, disco, rede, navegador, terminal, definições e lixo. Faça duplo clique num para o abrir.

Para ter apenas alguns deles, indique os que quer, por ordem:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Agrupar janelas

Um grupo é várias janelas a partilhar um mosaico, como separadores. Agrupa janelas com `Super + G`. Assim que estiver num grupo, todas as janelas que iniciar enquanto esse grupo estiver ativo vão pertencer ao grupo. Pode mover-se entre estas janelas agrupadas com `Super + Ctrl + Arrow Left/Right` ou `Super + Alt + 1/2/3/4` para ir diretamente para as janelas agrupadas por ordem.

Pode mover uma janela para fora do agrupamento com `Super + Alt + G` ou desmontar todo o grupo ao premir `Super + G` outra vez. Por fim, pode mover janelas de fora do grupo para dentro dele com `Super + Alt + Arrows`.

### Destacar janelas

Pode destacar uma janela da sua atribuição de espaço de trabalho com `Super + O`. Isso vai fixá-la como uma janela flutuante que o segue para qualquer espaço de trabalho a que vá. É ótimo para leitores de vídeo e afins.

![O monitor de atividade destacado e a flutuar sobre duas janelas em mosaico](images/navigation-popped-window.webp)

### Espaço de trabalho scratchpad

Existe um espaço de trabalho scratchpad especial, de tamanho total, que se sobrepõe a qualquer espaço de trabalho em que esteja no momento. Acede ao que está nele com `Super + S`, e coloca janelas lá com `Super + Alt + S`.

Funciona bem para controlos ou um terminal com que queira interagir rapidamente sem sair do espaço de trabalho atual.

### Consola Quake

Por fim, existe uma consola Quake de meia altura que desce sobre qualquer espaço de trabalho em que esteja no momento. Ative-a e desative-a com `Super + the key above Tab` (acento grave nos layouts dos EUA), e coloque uma janela lá com `Super + Shift + the key above Tab`.

Da primeira vez que abre, inicia o seu [agente](32-ai.md) predefinido, ou pede-lhe que escolha um se ainda não tiver escolhido nenhum. Enquanto a consola tiver uma única janela, desce como um painel centrado em vez de abranger o ecrã. Coloque uma segunda aplicação nela e ela volta à largura total, para as duas terem espaço para ficar lado a lado.

Para mover uma janela para fora do scratchpad ou da consola, envie-a diretamente para outro espaço de trabalho com algo como `Super + Shift + 1`.

### É preciso algum tempo para se habituar!

É preciso algum tempo para se habituar a navegar no seu ambiente de trabalho desta forma, mas assim que o fizer, vai ser difícil voltar a uma experiência tradicional de ambiente de trabalho orientada pelo rato!
