# Janelas e áreas de trabalho

O Omarchy é uma área de trabalho em mosaico: as janelas se organizam sozinhas para preencher a tela em vez de se sobreporem, e você se move entre elas, e entre áreas de trabalho (áreas de trabalho virtuais), pelo teclado. Tudo no Omarchy acontece pelo teclado. _TUDO!_

Quando o sistema inicia pela primeira vez, você recebe uma área de trabalho vazia com a barra superior e o dock, e pode clicar em um aplicativo no dock ou no logotipo do Omarchy na barra superior. Mas o jeito rápido é apertar `Super + Space` para revelar o menu do Omarchy, e a partir daqui você pode fazer praticamente tudo.

![Uma área de trabalho vazia com a barra superior acima e o dock de aplicativos fixados abaixo](images/navigation-dock.webp)

Mas o menu do Omarchy nem sequer foi pensado para ser a principal forma de operar o sistema na maior parte do tempo. Você pode ser mais rápido que isso! Todos os aplicativos mais importantes estão vinculados diretamente a atalhos individuais. Você inicia o terminal com `Super + Return` e um navegador com `Super + Shift + Return`. Experimente fazer um depois do outro, e você verá a mágica do mosaico do Hyprland em ação:

![Um navegador e um terminal em mosaico lado a lado](images/navigation-browser-terminal.webp)

Depois, você pode apertar `Super + J` para empilhá-los um sobre o outro em vez de lado a lado:

![O navegador empilhado sobre o terminal](images/navigation-stacked.webp)

Aperte `Super + J` novamente para retorná-los às suas posições lado a lado. Depois experimente `Super + Shift + Arrow Right` enquanto estiver no navegador para trocar as janelas.

Agora experimente `Super + Shift + T` para iniciar o Monitor de Atividade. Ele aparecerá como uma janela flutuante, com uma barra de título para arrastá-la e botões para minimizá-la, maximizá-la, colocá-la em mosaico e fechá-la. Toda janela flutuante ganha uma, onde quer que esteja. Você pode colocá-la em mosaico usando o botão de mosaico dela ou `Super + T` (e aperte isso novamente para torná-la flutuante de novo, já que uma janela em mosaico não tem barra de título). Agora aperte `Super + Shift + F` para abrir o gerenciador de arquivos. Você terá uma configuração elegante de quatro janelas:

![Quatro janelas em mosaico: navegador, terminal, monitor de atividade e gerenciador de arquivos](images/navigation-fourway-tiling.webp)

### Como se mover

Estes são os atalhos que você usará o dia todo. A lista completa está em [atalhos de teclado](10-hotkeys.md), e `Super + K` a mostra na tela.

| Atalho | Função |
| --- | --- |
| `Super + Arrow` | Move o foco para a janela naquela direção. O cursor se move para o centro dela e, na borda de uma tela, o foco continua para o monitor daquele lado |
| `Super + Shift + Arrow` | Troca a janela pela que está naquela direção |
| `Super + 2` | Vai para a segunda área de trabalho |
| `Super + Shift + 2` | Move a janela em foco para a segunda área de trabalho (`Super + Shift + 1` a traz de volta) |
| `Super + Shift + Alt + 2` | Move a janela em foco para a segunda área de trabalho sem mudar para ela |
| `Super + W` ou `Super + Q` | Fecha a janela |
| `Ctrl + Alt + Delete` | Fecha todas as janelas |
| `Super + F` | Tela cheia |
| `Super + Alt + F` | Largura total, mantendo a barra superior |
| `Super + Ctrl + F` | Tela cheia dentro da janela (ótimo para o YouTube!) |

Se você mantiver `Super` pressionado e usar o mouse para clicar em uma janela, poderá reorganizar onde ela fica. Se você mantiver `Super` pressionado e usar o botão direito do mouse, poderá redimensionar a janela livremente.

### Mais de um monitor

Com mais de um monitor, cada monitor tem suas próprias áreas de trabalho de 1 a 10, e a barra superior de cada monitor mostra suas próprias áreas de trabalho e aquela que ele está exibindo.

- `Super + 2` vai para a segunda área de trabalho do monitor em que você está.
- `Super + Tab` percorre as áreas de trabalho do monitor em que você está.
- `Super + Shift + Ctrl + Arrows` move a janela em que você está para o monitor naquela direção, para a área de trabalho que ele está exibindo.
- `Super + Shift + Alt + Arrows` move a área de trabalho em que você está para o monitor naquela direção, onde ela assume o mesmo número se ele estiver livre.

Um monitor mantém suas áreas de trabalho quando você o desconecta: elas se juntam às de outra tela, numeradas depois das que ela já tem, e voltam aos seus números antigos quando o monitor retorna.

### Layout dwindle vs. layout de rolagem

O layout padrão do Omarchy se chama dwindle. Ele mantém todas as janelas que você abre em uma única área de trabalho visíveis o tempo todo, mesmo que precise encolhê-las.

![O layout dwindle com três janelas compartilhando uma área de trabalho](images/navigation-dwindle-layout.webp)

Mas você também pode optar por transformar uma área de trabalho no layout de rolagem, onde as janelas ficam alinhadas lado a lado, além da borda visível da tela. Ou pode torná-la flutuante, onde as janelas se sobrepõem livremente e você as posiciona por conta própria.

![O layout de rolagem com duas janelas de altura total e um aviso de que o layout da área de trabalho está definido como rolagem](images/navigation-scrolling-layout.webp)

Apertar `Super + L` torna uma única área de trabalho flutuante, apertar novamente a torna de rolagem, e uma terceira vez a retorna ao dwindle. `Super + Alt + L` percorre os layouts no sentido contrário.

A barra superior marca a área de trabalho em que você está com o layout dela: um quadrado para dwindle, um triângulo para flutuante e um círculo para rolagem. Clicar nessa marca também alterna o layout, assim como a tecla de tela em laptops que têm uma.

A escolha é por área de trabalho, e ela permanece. Assim, você pode manter a área de trabalho 1 em dwindle para navegar e a área de trabalho 2 em rolagem para programar, e elas voltarão assim após uma reinicialização.

Uma janela que já é flutuante de qualquer forma (uma que você destacou com `Super + T`, ou um aplicativo que sempre abre flutuante) continua flutuante quando a área de trabalho volta ao mosaico.

### O layout padrão

Novas áreas de trabalho, e qualquer uma que você não tenha dado um layout próprio com `Super + L`, usam o layout padrão. Escolha-o em _Aparência > Layout da Área de Trabalho_: Em mosaico, Flutuante ou Rolagem. `omarchy hyprland workspace layout default scrolling` o define a partir de um terminal.

Alterar o padrão redefine para ele toda área de trabalho sem janelas, enquanto uma com janelas mantém o layout que tem. Uma janela minimizada para o dock ainda conta como uma janela na área de trabalho que ela deixou.

### Áreas de trabalho flutuantes

Uma área de trabalho flutuante funciona como uma área de trabalho tradicional: as janelas se sobrepõem, e você as move e dimensiona por conta própria. Cada janela ganha uma barra de título nas cores do seu tema, com botões para minimizar, maximizar, colocar em mosaico e fechar.

![Uma área de trabalho flutuante com janelas sobrepostas, cada uma com uma barra de título e botões de minimizar, maximizar, mosaico e fechar](images/navigation-floating-workspace.webp)

- Clique em uma janela para trazê-la para a frente.
- Redimensione-a a partir de qualquer borda ou canto.
- Clique duas vezes em uma barra de título para maximizar a janela mantendo a barra superior visível, e novamente para recuperar o tamanho antigo dela.
- `Super + M` também minimiza a janela em foco. Uma janela minimizada aguarda no dock; clique no aplicativo dela para trazê-la de volta.

O Chrome e outros navegadores baseados no Chromium ganham a mesma barra de título, porque o Omarchy os configura para usar a barra de título do sistema. Um navegador que você voltou para a própria moldura ignora a barra de título e usa o próprio cabeçalho em vez disso; `Super + Alt + F` o maximiza, e `Super + M` o minimiza.

### O dock

Toda área de trabalho tem um dock, com seus aplicativos fixados, tudo o que está em execução e um botão de aplicativos que abre uma grade de todos os aplicativos. `Super + Alt + Space` e _Aplicativos_ no menu do Omarchy também abrem essa grade. O dock permanece visível enquanto uma área de trabalho está vazia, e assim que a área de trabalho tem uma janela, ele se oculta até o ponteiro alcançar sua borda. Uma janela em tela cheia o oculta por completo.

![O dock exibido sobre duas janelas em mosaico, o gerenciador de arquivos e o Neovim](images/navigation-dock-windows.webp)

![A grade de aplicativos com um campo de busca e um ícone para cada aplicativo instalado](images/navigation-apps-grid.webp)

| Faça isto | Para |
| --- | --- |
| Clique em um aplicativo | Abri-lo, ou trazer sua janela para a frente. Clique novamente para percorrer suas janelas |
| Clique com o botão do meio em um aplicativo | Abrir uma nova janela |
| Clique com o botão direito em um aplicativo | Mantê-lo no dock, removê-lo dele ou encerrá-lo |
| Arraste um ícone ao longo do dock | Movê-lo. Arrastar um aplicativo em execução para entre os outros o mantém ali |
| Arraste o botão de aplicativos em direção a outra borda da tela | Mover o dock para lá |
| Clique com o botão direito no botão de aplicativos | Definir _Posição_, _Layout_, _Visibilidade_ e _Plano de fundo_ |
| Clique com o botão direito em um aplicativo na grade, ou aperte `Delete` | Desinstalá-lo |

Alguns aplicativos respondem a um clique de forma diferente. O Files só traz de volta uma janela da área de trabalho em que você está e, caso contrário, abre uma nova. O Terminal e o Agent sempre iniciam outra janela, embora uma janela minimizada volte primeiro. Os aplicativos que você mantém no dock ficam esmaecidos enquanto não estão em execução.

O menu do botão de aplicativos, _Aparência_ no menu do Omarchy e comandos em um terminal alteram todos as mesmas configurações:

| Configuração | O que ela faz | No menu do Omarchy | A partir de um terminal |
| --- | --- | --- | --- |
| _Posição_ | Escolhe a borda da tela em que o dock fica | _Aparência > Dock > Posição do Dock_ | `omarchy dock position left` |
| _Layout_ | Define [o layout padrão](#the-default-layout) | _Aparência > Layout da Área de Trabalho_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibilidade_ | Mantém o dock sempre visível, faz o primeiro aplicativo ocultá-lo ou o mantém sempre oculto | _Aparência > Dock > Visibilidade do Dock_ | `omarchy dock visibility always` |
| _Plano de fundo_ | Mantém os ícones sempre _Glassy_ ou _Clear_ | _Aparência > Dock > Plano de fundo do Dock_ | `omarchy dock background glassy` |

A menos que você defina um plano de fundo, os ícones ficam nus em uma área de trabalho vazia, e em uma prateleira vítrea que desfoca o que estiver atrás deles assim que a área de trabalho tem uma janela.

Para desligar o dock, use _Aparência > Dock > Visibilidade do Dock > Desativar Dock_ ou `omarchy dock visibility off`.

### Agrupando janelas

Um grupo é várias janelas compartilhando um único bloco, como abas. Você agrupa janelas usando `Super + G`. Uma vez em um grupo, toda janela que você iniciar enquanto ele estiver ativo pertencerá ao grupo. Você pode se mover entre essas janelas agrupadas usando `Super + Ctrl + Arrow Left/Right` ou `Super + Alt + 1/2/3/4` para ir diretamente às janelas agrupadas em ordem.

Você pode mover uma janela para fora do grupo com `Super + Alt + G` ou desmontar o grupo inteiro apertando `Super + G` novamente. Por fim, você pode mover janelas de fora do grupo para dentro dele com `Super + Alt + Arrows`.

### Destacando janelas

Você pode destacar uma janela da alocação de sua área de trabalho com `Super + O`. Isso a fixará como uma janela flutuante que acompanha você em qualquer área de trabalho para a qual você vá. Ótimo para players de vídeo e afins.

![O monitor de atividade destacado e flutuando acima de duas janelas em mosaico](images/navigation-popped-window.webp)

### Área de trabalho scratchpad

Há uma área de trabalho scratchpad especial de tamanho total que se sobrepõe a qualquer área de trabalho em que você esteja no momento. Você acessa o que está nela usando `Super + S`, e coloca janelas lá usando `Super + Alt + S`.

Ela funciona bem para controles ou um terminal com o qual você quer interagir rapidamente sem sair da área de trabalho atual.

### Console Quake

Por fim, há um console Quake de meia altura que desce sobre qualquer área de trabalho em que você esteja no momento. Alterne-o com `Super + the key above Tab` (acento grave em layouts dos EUA) e coloque uma janela lá usando `Super + Shift + the key above Tab`.

Na primeira vez que ele abre, ele inicia seu [agente](32-ai.md) padrão, ou pede que você escolha um se ainda não tiver escolhido nenhum. Enquanto o console contém uma única janela, ele desce como um painel centralizado em vez de abranger a tela inteira. Coloque um segundo aplicativo nele e ele volta à largura total, para que os dois tenham espaço para ficarem lado a lado.

Para mover uma janela para fora do scratchpad ou do console, envie-a diretamente para outra área de trabalho com algo como `Super + Shift + 1`.

### Leva um tempo para se acostumar!

Leva um tempinho para se acostumar a navegar pela sua área de trabalho assim, mas, uma vez que você se acostuma, será difícil voltar a uma experiência tradicional de área de trabalho guiada pelo mouse!
