# Janelas e espaços de trabalho

Omarchy é um desktop em mosaico: as janelas se organizam para preencher a tela em vez de se sobreporem, e você se move entre elas, e entre espaços de trabalho (desktops virtuais), pelo teclado. Tudo no Omarchy acontece pelo teclado. _TUDO!_

A maneira mais rápida de aprender é deixar a Omi te mostrar: escolha _Aprender > Passeio com a Omi_ no menu do Omarchy, ou clique na notificação que você recebe em uma instalação nova. Ela abre alguns aplicativos, move eles de um lado para o outro, e depois faz você experimentar os atalhos de teclado por conta própria. Leva alguns minutos, liga seu som se ele estiver no mudo, e termina com `Super + D`.

Quando o sistema inicia pela primeira vez, você recebe um espaço de trabalho vazio com a barra superior e o dock, e pode clicar em um aplicativo no dock ou no logo do Omarchy na barra superior. Mas a maneira rápida é apertar `Super + Space` para revelar o menu do Omarchy, e a partir daqui você pode fazer praticamente tudo.

![Um espaço de trabalho vazio com a barra superior acima e o dock de aplicativos fixados abaixo](images/navigation-dock.webp)

Mas o menu do Omarchy nem sequer foi feito para ser a principal forma de operar o sistema na maior parte do tempo. Você pode ficar mais rápido do que isso! Todos os aplicativos mais importantes estão vinculados diretamente a atalhos de teclado individuais. Você inicia o terminal com `Super + Return` e um navegador com `Super + Shift + Return`. Experimente fazer um depois do outro, e você verá a mágica do mosaico do Hyprland em ação:

![Um navegador e um terminal em mosaico lado a lado](images/navigation-browser-terminal.webp)

Você pode então apertar `Super + J` para empilhar eles um sobre o outro em vez de lado a lado:

![O navegador empilhado sobre o terminal](images/navigation-stacked.webp)

Aperte `Super + J` novamente para retornar eles às suas posições lado a lado. Depois experimente `Super + Shift + Arrow Right` enquanto estiver no navegador para trocar as janelas.

Agora experimente `Super + Shift + T` para iniciar o Monitor de Atividade. Ele aparecerá como uma janela flutuante, com uma barra de título para arrastar e botões para minimizar, maximizar, colocar em mosaico e fechar. Toda janela flutuante ganha uma, onde quer que ela esteja. Você pode colocá-la em mosaico usando o botão de mosaico dela ou `Super + T` (e apertar isso novamente para torná-la flutuante de novo, já que uma janela em mosaico não tem barra de título). Agora aperte `Super + Shift + F` para abrir o gerenciador de arquivos. Você terá uma configuração elegante em quatro partes:

![Quatro janelas em mosaico: navegador, terminal, monitor de atividade e gerenciador de arquivos](images/navigation-fourway-tiling.webp)

### Movendo-se por aí

Estes são os atalhos de teclado que você usará o dia todo. A lista completa está em [atalhos de teclado](10-hotkeys.md), e `Super + K` mostra ela na tela.

| Atalho de teclado | Função |
| --- | --- |
| `Super + Arrow` | Move o foco para a janela naquela direção. O cursor se move para o centro dela, e na borda de uma tela, o foco continua para o monitor daquele lado |
| `Super + Shift + Arrow` | Troca a janela com a que está naquela direção |
| `Super + 2` | Vai para o segundo espaço de trabalho |
| `Super + Shift + 2` | Move a janela em foco para o segundo espaço de trabalho (`Super + Shift + 1` move ela de volta) |
| `Super + Shift + Alt + 2` | Move a janela em foco para o segundo espaço de trabalho sem alternar para ele |
| `Super + W` ou `Super + Q` | Fecha a janela |
| `Ctrl + Alt + Delete` | Fecha todas as janelas |
| `Super + F` | Tela cheia |
| `Super + Alt + F` | Largura total, mantendo a barra superior |
| `Super + Ctrl + F` | Tela cheia dentro da janela (bom para o YouTube!) |

Se você segurar `Super` e usar o mouse para clicar em uma janela, poderá reorganizar onde ela fica. Se você segurar `Super` e usar o botão direito do mouse, poderá redimensionar a janela livremente.

### Mais de um monitor

Com mais de um monitor, cada monitor tem seus próprios espaços de trabalho de 1 a 10, e a barra superior de cada monitor mostra seus próprios espaços de trabalho e aquele que ele está exibindo.

- `Super + 2` vai para o segundo espaço de trabalho do monitor em que você está.
- `Super + Tab` alterna entre os espaços de trabalho no monitor em que você está.
- `Super + Shift + Ctrl + Arrows` move a janela em que você está para o monitor naquela direção, para o espaço de trabalho que ele está exibindo.
- `Super + Shift + Alt + Arrows` move o espaço de trabalho em que você está para o monitor naquela direção, onde ele assume o mesmo número se estiver livre.

Um monitor mantém seus espaços de trabalho quando você o desconecta: eles se juntam aos de outra tela, numerados depois daqueles que ela já tem, e voltam aos seus números antigos quando o monitor retorna.

### Layout dwindle vs. de rolagem

O layout padrão do Omarchy se chama dwindle. Ele mantém todas as janelas que você abre em um único espaço de trabalho visíveis o tempo todo, mesmo que tenha que encolher elas.

![O layout dwindle com três janelas compartilhando um espaço de trabalho](images/navigation-dwindle-layout.webp)

Mas você também pode optar por transformar um espaço de trabalho no layout de rolagem, onde as janelas ficam alinhadas lado a lado, além da borda visível da tela. Ou você pode torná-lo flutuante, onde as janelas se sobrepõem livremente e você as posiciona você mesmo.

![O layout de rolagem com duas janelas de altura total e um aviso de que o layout do espaço de trabalho está definido como rolagem](images/navigation-scrolling-layout.webp)

Apertar `Super + L` torna um único espaço de trabalho flutuante, apertar novamente torna ele de rolagem, e uma terceira vez retorna ele para dwindle. `Super + Alt + L` percorre eles no outro sentido.

A barra superior marca o espaço de trabalho em que você está com seu layout: um quadrado para dwindle, um triângulo para flutuante, e um círculo para rolagem. Clicar nessa marca também alterna o layout, e o mesmo acontece com a tecla de exibição em laptops que têm uma.

A escolha é por espaço de trabalho, e ela persiste. Então você pode manter o espaço de trabalho 1 em dwindle para navegar e o espaço de trabalho 2 em rolagem para código, e eles voltarão assim depois de uma reinicialização.

Uma janela que flutua de qualquer forma (uma que você retirou com `Super + T`, ou um aplicativo que sempre abre flutuante) continua flutuando quando o espaço de trabalho volta para o mosaico.

### O layout padrão

Espaços de trabalho novos, e qualquer um ao qual você não tenha dado um layout próprio com `Super + L`, usam o layout padrão. Escolha ele em _Aparência > Layout do Espaço de Trabalho_: Em mosaico, Flutuante, ou Rolagem. `omarchy hyprland workspace layout default scrolling` define ele a partir de um terminal.

Mudar o padrão redefine todos os espaços de trabalho sem janelas para ele, enquanto um com janelas mantém o layout que tem. Uma janela minimizada para o dock ainda conta como uma janela no espaço de trabalho que ela deixou.

### Espaços de trabalho flutuantes

Um espaço de trabalho flutuante funciona como um desktop tradicional: as janelas se sobrepõem, e você move e redimensiona elas você mesmo. Cada janela ganha uma barra de título nas cores do seu tema, com botões para minimizar, maximizar, colocar em mosaico e fechar.

![Um espaço de trabalho flutuante com janelas sobrepostas, cada uma com uma barra de título e botões para minimizar, maximizar, colocar em mosaico e fechar](images/navigation-floating-workspace.webp)

- Clique em uma janela para trazê-la para a frente.
- Redimensione ela a partir de qualquer borda ou canto.
- Clique duas vezes em uma barra de título para maximizar a janela mantendo a barra superior visível, e novamente para recuperar seu tamanho antigo.
- `Super + M` minimiza a janela em foco também. Uma janela minimizada espera no dock; clique no aplicativo dela para trazê-la de volta.

Chrome e outros navegadores baseados em Chromium ganham a mesma barra de título, porque o Omarchy define eles para usar a barra de título do sistema. Um navegador que você tenha alternado de volta para sua própria moldura ignora a barra de título e usa seu próprio cabeçalho; `Super + Alt + F` maximiza ele, e `Super + M` minimiza ele.

### O dock

Cada espaço de trabalho tem um dock, com seus aplicativos fixados, tudo o que está em execução, e um botão de aplicativos que abre uma grade de todos os aplicativos. `Super + Alt + Space` e _Aplicativos_ no menu do Omarchy também abrem essa grade. O dock fica oculto enquanto um espaço de trabalho está vazio, e assim que o espaço de trabalho tem uma janela ele se esconde até o ponteiro alcançar sua borda. Uma janela em tela cheia o esconde completamente.

![O dock exibido sobre duas janelas em mosaico, o gerenciador de arquivos e o Neovim](images/navigation-dock-windows.webp)

![A grade de aplicativos com um campo de pesquisa e um ícone para cada aplicativo instalado](images/navigation-apps-grid.webp)

| Faça isto | Para |
| --- | --- |
| Clique em um aplicativo | Abrir ele, ou trazer sua janela para a frente. Clique novamente para alternar entre suas janelas |
| Clique com o botão do meio em um aplicativo | Abrir uma nova janela |
| Clique com o botão direito em um aplicativo | Manter ele no dock, tirar ele de lá, ou sair dele |
| Arraste um ícone ao longo do dock | Mover ele. Arrastar um aplicativo em execução para entre os outros mantém ele lá |
| Arraste o botão de aplicativos em direção a outra borda da tela | Mover o dock para lá |
| Clique com o botão direito no botão de aplicativos | Definir _Posição_, _Layout_, _Visibilidade_, e _Plano de fundo_ |
| Clique com o botão direito em um aplicativo na grade, ou aperte `Delete` | Desinstalar ele |

Alguns aplicativos respondem a um clique de forma diferente. Files apenas traz de volta uma janela do espaço de trabalho em que você está e, caso contrário, abre uma nova. Terminal e Agent sempre iniciam outra janela, embora uma janela minimizada volte primeiro. Aplicativos que você mantém no dock ficam esmaecidos enquanto não estão em execução.

O menu do botão de aplicativos, _Aparência_ no menu do Omarchy, e comandos em um terminal alteram todos as mesmas configurações:

| Configuração | O que ela faz | No menu do Omarchy | A partir de um terminal |
| --- | --- | --- | --- |
| _Posição_ | Escolhe a borda da tela em que o dock fica | _Aparência > Dock > Posição_ | `omarchy dock position left` |
| _Layout_ | Define [o layout padrão](#the-default-layout) | _Aparência > Layout do Espaço de Trabalho_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibilidade_ | Mantém o dock sempre ativado, faz o primeiro aplicativo escondê-lo, ou mantém ele sempre oculto | _Aparência > Dock > Visibilidade_ | `omarchy dock visibility always` |
| _Plano de fundo_ | Mantém os ícones _Glassy_ ou _Clear_ sempre | _Aparência > Dock > Plano de fundo_ | `omarchy dock background glassy` |

A menos que você defina um plano de fundo, os ícones ficam nus em um espaço de trabalho vazio, e em uma prateleira vítrea que desfoca o que está atrás deles assim que o espaço de trabalho tem uma janela.

Para desligar o dock, use _Aparência > Dock > Visibilidade > Desativar_ ou `omarchy dock visibility off`. Ele então só aparece enquanto uma janela está minimizada, para que você possa recuperar essa janela, a menos que a barra tenha uma [lista de janelas ou barra de menus](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Ícones da área de trabalho

A área de trabalho é nua como vem. _Aparência > Ícones da Área de Trabalho_ coloca ícones no lado esquerdo ou direito dela, para seu computador, pasta pessoal, documentos, disco, rede, navegador, terminal, configurações e lixeira. Clique duas vezes em um para abrir ele.

Para ter apenas alguns deles, nomeie aqueles que você quer, em ordem:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Agrupando janelas

Um grupo é várias janelas compartilhando um único bloco, como abas. Você agrupa janelas usando `Super + G`. Assim que você está em um grupo, toda janela que você iniciar enquanto ele estiver ativo pertencerá ao grupo. Você pode se mover entre essas janelas agrupadas usando `Super + Ctrl + Arrow Left/Right` ou `Super + Alt + 1/2/3/4` para ir diretamente às janelas agrupadas em ordem.

Você pode mover uma janela para fora do agrupamento com `Super + Alt + G` ou desmontar o grupo inteiro apertando `Super + G` novamente. Finalmente, você pode mover janelas de fora do grupo para dentro dele com `Super + Alt + Arrows`.

### Retirando janelas

Você pode retirar uma janela de sua alocação no espaço de trabalho com `Super + O`. Isso a fixará como uma janela flutuante que segue você para qualquer espaço de trabalho que você vá. Ótimo para reprodutores de vídeo e coisas assim.

![O monitor de atividade retirado e flutuando acima de duas janelas em mosaico](images/navigation-popped-window.webp)

### Espaço de trabalho scratchpad

Há um espaço de trabalho scratchpad especial de tamanho total que se sobrepõe a qualquer espaço de trabalho em que você esteja no momento. Você acessa o que está nele usando `Super + S`, e coloca janelas lá usando `Super + Alt + S`.

Ele funciona bem para controles ou um terminal com o qual você quer interagir rapidamente sem sair do espaço de trabalho atual.

### Console Quake

Finalmente, há um console Quake de meia altura que desce sobre qualquer espaço de trabalho em que você esteja no momento. Alterne ele com `Super + the key above Tab` (acento grave em layouts dos EUA), e coloque uma janela lá usando `Super + Shift + the key above Tab`.

Na primeira vez que ele abre, ele inicia um terminal. Se você preferir ter seu [agent](32-ai.md) padrão lá, escolha ele em _Configuração > Teclado > Qconsole_. Máquinas instaladas antes de essa configuração existir permanecem no agent até você mudar.

Enquanto o console contém uma única janela, ele desce como um painel centralizado em vez de abranger a tela. Coloque um segundo aplicativo nele e ele volta à largura total, para que os dois tenham espaço para ficar lado a lado.

Para mover uma janela para fora do scratchpad ou do console, envie ela diretamente para outro espaço de trabalho com algo como `Super + Shift + 1`.

### Leva um tempo para se acostumar!

Leva um tempinho para se acostumar a navegar pelo seu desktop assim, mas assim que você se acostumar, vai ser difícil voltar para uma experiência de desktop tradicional guiada pelo mouse!
