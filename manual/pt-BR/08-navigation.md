# Janelas e espaços de trabalho

O Omarchy é uma área de trabalho em mosaico: as janelas se organizam para preencher a tela em vez de se sobreporem, e você se move entre elas, e entre espaços de trabalho (áreas de trabalho virtuais), a partir do teclado. Tudo no Omarchy acontece pelo teclado. _TUDO!_

Quando o sistema inicia pela primeira vez, você recebe um espaço de trabalho vazio com a barra superior e o dock, e pode clicar em um aplicativo no dock ou no logotipo do Omarchy na barra superior. Mas o jeito rápido é pressionar `Super + Space` para revelar o menu do Omarchy, e a partir daqui você pode fazer praticamente tudo.

![Um espaço de trabalho vazio com a barra superior acima e o dock de aplicativos fixados abaixo](images/navigation-dock.webp)

Mas o menu do Omarchy nem sequer foi pensado para ser a principal forma de operar o sistema na maior parte do tempo. Dá para ser mais rápido que isso! Todos os aplicativos mais importantes estão vinculados diretamente a teclas de atalho individuais. Você inicia o terminal com `Super + Return` e um navegador com `Super + Shift + Return`. Experimente fazer um depois do outro, e você verá a mágica do mosaico do Hyprland em ação:

![Um navegador e um terminal em mosaico lado a lado](images/navigation-browser-terminal.webp)

Você pode então pressionar `Super + J` para empilhá-los um sobre o outro em vez de lado a lado:

![O navegador empilhado sobre o terminal](images/navigation-stacked.webp)

Pressione `Super + J` novamente para retorná-los às suas posições lado a lado. Depois experimente `Super + Shift + Arrow Right` enquanto estiver no navegador para trocar as janelas.

Agora experimente `Super + Shift + T` para iniciar o Monitor de Atividade. Ele aparecerá como uma janela flutuante, com uma barra de título para arrastá-la e botões para minimizar, maximizar, colocar em mosaico e fechá-la. Toda janela flutuante ganha uma, onde quer que esteja. Você pode colocá-la em mosaico usando seu botão de mosaico ou `Super + T` (e pressionar isso novamente para torná-la flutuante de novo, já que uma janela em mosaico não tem barra de título). Agora pressione `Super + Shift + F` para abrir o gerenciador de arquivos. Você terá uma configuração elegante de quatro vias:

![Quatro janelas em mosaico: navegador, terminal, monitor de atividade e gerenciador de arquivos](images/navigation-fourway-tiling.webp)

### Movendo-se por aí

Essas são as teclas de atalho que você usará o dia todo. A lista completa está em [teclas de atalho](10-hotkeys.md), e `Super + K` mostra ela na tela.

| Tecla de atalho | Função |
| --- | --- |
| `Super + Arrow` | Mover o foco para a janela naquela direção. O cursor se move para o centro dela, e na borda de uma tela, o foco continua para o monitor daquele lado |
| `Super + Shift + Arrow` | Trocar a janela com a que está naquela direção |
| `Super + 2` | Ir para o segundo espaço de trabalho |
| `Super + Shift + 2` | Mover a janela focada para o segundo espaço de trabalho (`Super + Shift + 1` move ela de volta) |
| `Super + Shift + Alt + 2` | Mover a janela focada para o segundo espaço de trabalho sem mudar para ele |
| `Super + W` ou `Super + Q` | Fechar a janela |
| `Ctrl + Alt + Delete` | Fechar todas as janelas |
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

Um monitor mantém seus espaços de trabalho quando você o desconecta: eles se juntam aos de outra tela, numerados depois dos que ela já tem, e voltam aos seus números antigos quando o monitor retorna.

### Layout dwindle vs. de rolagem

O layout padrão do Omarchy se chama dwindle. Ele mantém todas as janelas que você abre em um único espaço de trabalho visíveis o tempo todo, mesmo que tenha que encolhê-las.

![O layout dwindle com três janelas compartilhando um espaço de trabalho](images/navigation-dwindle-layout.webp)

Mas você também pode escolher transformar um espaço de trabalho no layout de rolagem, onde as janelas ficam alinhadas lado a lado, além da borda visível da tela. Ou você pode torná-lo flutuante, onde as janelas se sobrepõem livremente e você as posiciona por conta própria.

![O layout de rolagem com duas janelas de altura total e um aviso de que o layout do espaço de trabalho está definido como rolagem](images/navigation-scrolling-layout.webp)

Pressionar `Super + L` torna um único espaço de trabalho flutuante, pressionar novamente o torna de rolagem, e uma terceira pressão retorna ele para dwindle. `Super + Alt + L` passa por eles na outra direção.

A barra superior marca o espaço de trabalho em que você está com seu layout: um quadrado para dwindle, um triângulo para flutuante e um círculo para rolagem. Clicar nessa marca também alterna o layout, assim como a tecla de exibição em laptops que têm uma.

A escolha é por espaço de trabalho, e ela permanece. Então você pode manter o espaço de trabalho 1 em dwindle para navegar e o espaço de trabalho 2 em rolagem para código, e eles voltarão assim depois de uma reinicialização.

Uma janela que flutua de qualquer forma (uma que você destacou com `Super + T`, ou um aplicativo que sempre abre flutuante) continua flutuando quando o espaço de trabalho volta para o mosaico.

### O layout padrão

Novos espaços de trabalho, e qualquer um que você não tenha dado um layout próprio com `Super + L`, usam o layout padrão. Escolha ele em _Aparência > Layout do Espaço de Trabalho_: Mosaico, Flutuante ou Rolagem. `omarchy hyprland workspace layout default scrolling` define ele a partir de um terminal.

Mudar o padrão redefine cada espaço de trabalho sem janelas para ele, enquanto um com janelas mantém o layout que tem. Uma janela minimizada para o dock ainda conta como uma janela no espaço de trabalho que ela deixou.

### Espaços de trabalho flutuantes

Um espaço de trabalho flutuante funciona como uma área de trabalho tradicional: as janelas se sobrepõem, e você as move e dimensiona por conta própria. Cada janela ganha uma barra de título nas cores do seu tema, com botões para minimizar, maximizar, colocar em mosaico e fechar.

![Um espaço de trabalho flutuante com janelas sobrepostas, cada uma com uma barra de título e botões de minimizar, maximizar, colocar em mosaico e fechar](images/navigation-floating-workspace.webp)

- Clique em uma janela para trazê-la para frente.
- Redimensione ela a partir de qualquer borda ou canto.
- Clique duas vezes em uma barra de título para maximizar a janela mantendo a barra superior à vista, e novamente para recuperar seu tamanho antigo.
- `Super + M` minimiza a janela focada também. Uma janela minimizada espera no dock; clique em seu aplicativo para trazê-la de volta.

O Chrome e outros navegadores baseados no Chromium ganham a mesma barra de título, porque o Omarchy os configura para usar a barra de título do sistema. Um navegador que você voltou para sua própria moldura ignora a barra de título e usa seu próprio cabeçalho em vez disso; `Super + Alt + F` maximiza ele, e `Super + M` minimiza ele.

### O dock

Todo espaço de trabalho tem um dock, com seus aplicativos fixados, tudo o que está em execução e um botão de aplicativos que abre uma grade de todos os aplicativos. `Super + Alt + Space` e _Apps_ no menu do Omarchy também abrem essa grade. O dock fica visível enquanto um espaço de trabalho está vazio, e uma vez que o espaço de trabalho tem uma janela, ele se esconde até o ponteiro alcançar sua borda. Uma janela em tela cheia o esconde completamente.

![O dock exibido sobre duas janelas em mosaico, o gerenciador de arquivos e o Neovim](images/navigation-dock-windows.webp)

![A grade de aplicativos com um campo de busca e um ícone para cada aplicativo instalado](images/navigation-apps-grid.webp)

| Faça isto | Para |
| --- | --- |
| Clique em um aplicativo | Abrir ele, ou trazer sua janela para frente. Clique novamente para alternar entre suas janelas |
| Clique do meio em um aplicativo | Abrir uma nova janela |
| Clique com o botão direito em um aplicativo | Mantê-lo no dock, tirá-lo, ou encerrá-lo |
| Arraste um ícone ao longo do dock | Movê-lo. Arrastar um aplicativo em execução entre os outros o mantém ali |
| Arraste o botão de aplicativos em direção a outra borda da tela | Mover o dock para lá |
| Clique com o botão direito no botão de aplicativos | Definir _Posição_, _Layout_, _Visibilidade_ e _Plano de Fundo_ |
| Clique com o botão direito em um aplicativo na grade, ou pressione `Delete` | Desinstalá-lo |

Alguns aplicativos respondem a um clique de forma diferente. O Files só traz de volta uma janela do espaço de trabalho em que você está e, caso contrário, abre uma nova. O Terminal e o Agent sempre iniciam outra janela, embora uma janela minimizada volte primeiro. Aplicativos que você mantém no dock ficam esmaecidos enquanto não estão em execução.

O menu do botão de aplicativos, _Aparência_ no menu do Omarchy e comandos em um terminal alteram todos as mesmas configurações:

| Configuração | O que ela faz | No menu do Omarchy | A partir de um terminal |
| --- | --- | --- | --- |
| _Posição_ | Escolhe a borda da tela onde o dock fica | _Aparência > Dock > Posição_ | `omarchy dock position left` |
| _Layout_ | Define [o layout padrão](#the-default-layout) | _Aparência > Layout do Espaço de Trabalho_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibilidade_ | Mantém o dock sempre ativado, faz o primeiro aplicativo escondê-lo, ou mantém ele sempre oculto | _Aparência > Dock > Visibilidade_ | `omarchy dock visibility always` |
| _Plano de Fundo_ | Mantém os ícones _Glassy_ ou _Clear_ sempre | _Aparência > Dock > Plano de Fundo_ | `omarchy dock background glassy` |

A menos que você defina um plano de fundo, os ícones ficam soltos em um espaço de trabalho vazio, e em uma prateleira vítrea que desfoca o que está atrás deles uma vez que o espaço de trabalho tem uma janela.

Para desligar o dock, use _Aparência > Dock > Visibilidade > Desativar_ ou `omarchy dock visibility off`.

### Ícones da área de trabalho

A área de trabalho vem vazia. _Aparência > Ícones da Área de Trabalho_ coloca ícones no lado esquerdo ou direito dela, para seu computador, pasta pessoal, documentos, disco, rede, navegador, terminal, configurações e lixeira. Clique duas vezes em um para abri-lo.

Para ter apenas alguns deles, nomeie os que você quer, em ordem:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Agrupando janelas

Um grupo é várias janelas compartilhando um único bloco de mosaico, como abas. Você agrupa janelas usando `Super + G`. Uma vez que você está em um grupo, toda janela que você iniciar enquanto ele estiver ativo pertencerá ao grupo. Você pode se mover entre essas janelas agrupadas usando `Super + Ctrl + Arrow Left/Right` ou `Super + Alt + 1/2/3/4` para ir diretamente às janelas agrupadas em ordem.

Você pode mover uma janela para fora do grupo com `Super + Alt + G` ou desmontar o grupo inteiro pressionando `Super + G` novamente. Por fim, você pode mover janelas de fora do grupo para dentro dele com `Super + Alt + Arrows`.

### Destacando janelas

Você pode destacar uma janela de sua alocação no espaço de trabalho com `Super + O`. Isso a fixará como uma janela flutuante que acompanha você em qualquer espaço de trabalho para onde você for. Ótimo para players de vídeo e coisas assim.

![O monitor de atividade destacado e flutuando acima de duas janelas em mosaico](images/navigation-popped-window.webp)

### Espaço de trabalho scratchpad

Há um espaço de trabalho scratchpad especial de tamanho total que se sobrepõe a qualquer espaço de trabalho em que você esteja no momento. Você acessa o que está nele usando `Super + S`, e coloca janelas lá usando `Super + Alt + S`.

Ele funciona bem para controles ou um terminal com o qual você quer interagir rapidamente sem sair do espaço de trabalho atual.

### Console Quake

Por fim, há um console Quake de meia altura que desce sobre qualquer espaço de trabalho em que você esteja no momento. Alterne ele com `Super + the key above Tab` (acento grave nos layouts dos EUA), e coloque uma janela lá usando `Super + Shift + the key above Tab`.

Na primeira vez que ele abre, ele inicia um terminal. Se você preferir ter seu [agente](32-ai.md) padrão lá, escolha ele em _Configuração > Teclado > Qconsole_. Máquinas instaladas antes de essa configuração existir continuam no agente até você mudá-la.

Enquanto o console contém uma única janela, ele desce como um painel centralizado em vez de ocupar toda a tela. Coloque um segundo aplicativo nele e ele volta à largura total, para que os dois tenham espaço para ficar lado a lado.

Para mover uma janela para fora do scratchpad ou do console, envie ela diretamente para outro espaço de trabalho com algo como `Super + Shift + 1`.

### Leva um tempo para se acostumar!

Leva um tempinho para se acostumar a navegar pela sua área de trabalho assim, mas uma vez que você se acostume, será difícil voltar a uma experiência de área de trabalho tradicional guiada pelo mouse!
