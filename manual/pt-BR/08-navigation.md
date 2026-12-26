# Janelas e espaços de trabalho

Omarchy é uma área de trabalho em mosaico: as janelas se organizam para preencher a tela em vez de se sobreporem, e você se move entre elas, e entre espaços de trabalho (áreas de trabalho virtuais), pelo teclado. Tudo no Omarchy acontece pelo teclado. _TUDO!_

Quando o sistema inicia pela primeira vez, você recebe um espaço de trabalho vazio com a barra superior e a dock, e pode clicar em um app na dock ou no logotipo do Omarchy na barra superior. Mas o jeito rápido é apertar `Super + Space` para abrir o menu do Omarchy, e a partir daqui você pode fazer praticamente tudo.

![Um espaço de trabalho vazio com a barra superior acima e a dock de apps fixados abaixo](images/navigation-dock.webp)

Mas o menu do Omarchy nem mesmo foi pensado para ser a principal forma de operar o sistema na maior parte do tempo. Você pode ser mais rápido do que isso! Todos os apps mais importantes estão ligados diretamente a teclas de atalho individuais. Você inicia o terminal com `Super + Return` e um navegador com `Super + Shift + Return`. Experimente fazer um depois do outro, e você verá a mágica da organização em mosaico do Hyprland em ação:

![Um navegador e um terminal em mosaico lado a lado](images/navigation-browser-terminal.webp)

Você pode então apertar `Super + J` para empilhá-los um sobre o outro em vez de lado a lado:

![O navegador empilhado sobre o terminal](images/navigation-stacked.webp)

Aperte `Super + J` de novo para retorná-los às suas posições lado a lado. Depois experimente `Super + Shift + Arrow Right` enquanto estiver no navegador para trocar as janelas.

Agora experimente `Super + Shift + T` para iniciar o Activity Monitor. Ele aparecerá como uma janela flutuante, com uma barra de título para arrastá-lo e botões para minimizá-lo, maximizá-lo, colocá-lo em mosaico e fechá-lo. Toda janela flutuante recebe uma, onde quer que esteja. Você pode colocá-la em mosaico usando o botão de mosaico dela ou `Super + T` (e apertar isso de novo para torná-la flutuante novamente, já que uma janela em mosaico não tem barra de título). Agora aperte `Super + Shift + F` para abrir o gerenciador de arquivos. Você terá uma configuração elegante de quatro vias:

![Quatro janelas em mosaico: navegador, terminal, monitor de atividade e gerenciador de arquivos](images/navigation-fourway-tiling.webp)

### Como se mover

Estas são as teclas de atalho que você usará o dia todo. A lista completa está em [atalhos de teclado](10-hotkeys.md), e `Super + K` a mostra na tela.

| Tecla de atalho | Função |
| --- | --- |
| `Super + Arrow` | Mover o foco para a janela naquela direção. O cursor se move para o centro dela, e na borda de uma tela, o foco continua para o monitor daquele lado |
| `Super + Shift + Arrow` | Trocar a janela pela que está naquela direção |
| `Super + 2` | Ir para o segundo espaço de trabalho |
| `Super + Shift + 2` | Mover a janela em foco para o segundo espaço de trabalho (`Super + Shift + 1` a traz de volta) |
| `Super + Shift + Alt + 2` | Mover a janela em foco para o segundo espaço de trabalho sem mudar para ele |
| `Super + W` ou `Super + Q` | Fechar a janela |
| `Ctrl + Alt + Delete` | Fechar todas as janelas |
| `Super + F` | Tela cheia |
| `Super + Alt + F` | Largura total, mantendo a barra superior |
| `Super + Ctrl + F` | Tela cheia dentro da janela (ótimo para o YouTube!) |

Se você segurar `Super` e usar o mouse para clicar em uma janela, poderá reorganizar onde ela fica. Se você segurar `Super` e usar o botão direito do mouse, poderá redimensionar a janela livremente.

### Mais de um monitor

Com mais de um monitor, cada monitor tem seus próprios espaços de trabalho de 1 a 10, e a barra superior de cada monitor mostra seus próprios espaços de trabalho e aquele que ele está exibindo.

- `Super + 2` vai para o segundo espaço de trabalho do monitor em que você está.
- `Super + Tab` alterna entre os espaços de trabalho no monitor em que você está.
- `Super + Shift + Ctrl + Arrows` move a janela em que você está para o monitor naquela direção, para o espaço de trabalho que ele está exibindo.
- `Super + Shift + Alt + Arrows` move o espaço de trabalho em que você está para o monitor naquela direção, onde ele assume o mesmo número se estiver livre.

Um monitor mantém seus espaços de trabalho quando você o desconecta: eles se juntam aos de outra tela, numerados depois dos que ela já tem, e voltam aos seus números antigos quando o monitor retorna.

### Layout dwindle vs. layout de rolagem

O layout padrão do Omarchy se chama dwindle. Ele mantém todas as janelas que você abre em um único espaço de trabalho visíveis o tempo todo, mesmo que precise encolhê-las.

![O layout dwindle com três janelas compartilhando um espaço de trabalho](images/navigation-dwindle-layout.webp)

Mas você também pode optar por transformar um espaço de trabalho no layout de rolagem, em que as janelas ficam alinhadas lado a lado, além da borda visível da tela. Ou você pode torná-lo flutuante, em que as janelas se sobrepõem livremente e você as posiciona por conta própria.

![O layout de rolagem com duas janelas de altura total e um aviso de que o layout do espaço de trabalho está definido para rolagem](images/navigation-scrolling-layout.webp)

Apertar `Super + L` torna um único espaço de trabalho flutuante, apertar de novo o torna de rolagem, e uma terceira vez o retorna ao dwindle. `Super + Alt + L` percorre os layouts na direção contrária.

A barra superior marca o espaço de trabalho em que você está com o layout dele: um quadrado para o dwindle, um triângulo para o flutuante e um círculo para o de rolagem. Clicar nessa marca também alterna o layout, assim como a tecla de tela em laptops que têm uma.

A escolha é por espaço de trabalho, e ela permanece. Assim, você pode manter o espaço de trabalho 1 no dwindle para navegar e o espaço de trabalho 2 no de rolagem para programar, e eles voltarão assim depois de uma reinicialização.

Uma janela que flutua de qualquer forma (uma que você destacou com `Super + T`, ou um app que sempre abre flutuante) continua flutuando quando o espaço de trabalho volta ao modo em mosaico.

### O layout padrão

Espaços de trabalho novos, e qualquer um ao qual você não tenha dado um layout próprio com `Super + L`, usam o layout padrão. Escolha-o em _Aparência > Layout do espaço de trabalho_: Em mosaico, Flutuante ou Rolagem. `omarchy hyprland workspace layout default scrolling` o define a partir de um terminal.

Mudar o padrão redefine para ele todo espaço de trabalho sem janelas, enquanto um com janelas mantém o layout que tem. Uma janela minimizada para a dock ainda conta como uma janela no espaço de trabalho que ela deixou.

### Espaços de trabalho flutuantes

Um espaço de trabalho flutuante funciona como uma área de trabalho tradicional: as janelas se sobrepõem, e você as move e dimensiona por conta própria. Cada janela recebe uma barra de título nas cores do seu tema, com botões para minimizar, maximizar, colocar em mosaico e fechar.

![Um espaço de trabalho flutuante com janelas sobrepostas, cada uma com uma barra de título e botões de minimizar, maximizar, colocar em mosaico e fechar](images/navigation-floating-workspace.webp)

- Clique em uma janela para trazê-la para a frente.
- Redimensione-a a partir de qualquer borda ou canto.
- Clique duas vezes em uma barra de título para maximizar a janela mantendo a barra superior visível, e de novo para recuperar o tamanho antigo dela.
- `Super + M` também minimiza a janela em foco. Uma janela minimizada espera na dock; clique no app dela para trazê-la de volta.

O Chrome e outros navegadores baseados no Chromium recebem a mesma barra de título, porque o Omarchy os configura para usar a barra de título do sistema. Um navegador que você voltou para o seu próprio quadro dispensa a barra de título e usa o seu próprio cabeçalho em vez disso; `Super + Alt + F` o maximiza, e `Super + M` o minimiza.

### A dock

Todo espaço de trabalho tem uma dock, com seus apps fixados, tudo o que está em execução e um botão de apps que abre uma grade de todos os apps. `Super + Alt + Space` e _Aplicativos_ no menu do Omarchy também abrem essa grade. A dock permanece visível enquanto um espaço de trabalho está vazio, e assim que o espaço de trabalho tem uma janela ela se esconde até o ponteiro alcançar sua borda. Uma janela em tela cheia a esconde por completo.

![A dock exibida sobre duas janelas em mosaico, o gerenciador de arquivos e o Neovim](images/navigation-dock-windows.webp)

![A grade de apps com um campo de busca e um ícone para cada app instalado](images/navigation-apps-grid.webp)

| Faça isto | Para |
| --- | --- |
| Clicar em um app | Abri-lo, ou trazer sua janela para a frente. Clique de novo para alternar entre as janelas dele |
| Clicar com o botão do meio em um app | Abrir uma nova janela |
| Clicar com o botão direito em um app | Mantê-lo na dock, tirá-lo dela ou encerrá-lo |
| Arrastar um ícone ao longo da dock | Movê-lo. Arrastar um app em execução para entre os outros o mantém ali |
| Arrastar o botão de apps em direção a outra borda da tela | Mover a dock para lá |
| Clicar com o botão direito no botão de apps | Definir _Posição_, _Layout_, _Visibilidade_ e _Plano de fundo_ |
| Clicar com o botão direito em um app na grade, ou apertar `Delete` | Desinstalá-lo |

Alguns apps respondem a um clique de forma diferente. O Files só traz de volta uma janela do espaço de trabalho em que você está e, caso contrário, abre uma nova. O Terminal e o Agent sempre iniciam outra janela, embora uma janela minimizada volte primeiro. Apps que você mantém na dock ficam esmaecidos enquanto não estão em execução.

O menu do botão de apps, _Aparência_ no menu do Omarchy e comandos em um terminal alteram as mesmas configurações:

| Configuração | O que ela faz | No menu do Omarchy | A partir de um terminal |
| --- | --- | --- | --- |
| _Posição_ | Escolhe a borda da tela em que a dock fica | _Aparência > Dock > Posição_ | `omarchy dock position left` |
| _Layout_ | Define [o layout padrão](#the-default-layout) | _Aparência > Layout do espaço de trabalho_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibilidade_ | Mantém a dock sempre visível, faz o primeiro app escondê-la ou a mantém sempre escondida | _Aparência > Dock > Visibilidade_ | `omarchy dock visibility always` |
| _Plano de fundo_ | Mantém os ícones sempre _Glassy_ ou _Clear_ | _Aparência > Dock > Plano de fundo_ | `omarchy dock background glassy` |

A menos que você defina um plano de fundo, os ícones ficam soltos em um espaço de trabalho vazio, e sobre uma prateleira vítrea que desfoca o que estiver atrás deles assim que o espaço de trabalho tem uma janela.

Para desligar a dock, use _Aparência > Dock > Visibilidade > Desativar_ ou `omarchy dock visibility off`.

### Ícones da área de trabalho

A área de trabalho vem vazia. _Aparência > Ícones da área de trabalho_ coloca ícones no lado esquerdo ou direito dela, para seu computador, pasta pessoal, documentos, disco, rede, navegador, terminal, configurações e lixeira. Clique duas vezes em um para abri-lo.

Para ter apenas alguns deles, nomeie os que você quer, em ordem:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Agrupando janelas

Um grupo é várias janelas compartilhando um mesmo bloco, como abas. Você agrupa janelas usando `Super + G`. Assim que você está em um grupo, toda janela que você iniciar enquanto ele estiver ativo pertencerá ao grupo. Você pode se mover entre essas janelas agrupadas usando `Super + Ctrl + Arrow Left/Right` ou `Super + Alt + 1/2/3/4` para ir diretamente às janelas agrupadas em ordem.

Você pode mover uma janela para fora do agrupamento com `Super + Alt + G` ou desfazer o grupo inteiro apertando `Super + G` de novo. Por fim, você pode mover janelas de fora do grupo para dentro dele com `Super + Alt + Arrows`.

### Destacando janelas

Você pode destacar uma janela da sua alocação no espaço de trabalho com `Super + O`. Isso a fixará como uma janela flutuante que acompanha você em qualquer espaço de trabalho para o qual você vá. Ótimo para players de vídeo e similares.

![O monitor de atividade destacado e flutuando acima de duas janelas em mosaico](images/navigation-popped-window.webp)

### Espaço de trabalho scratchpad

Há um espaço de trabalho scratchpad especial em tamanho total que se sobrepõe ao espaço de trabalho em que você está no momento. Você acessa o que está nele usando `Super + S`, e coloca janelas lá usando `Super + Alt + S`.

Ele funciona bem para controles ou um terminal com o qual você quer interagir rapidamente sem sair do espaço de trabalho atual.

### Console Quake

Por fim, há um console Quake de meia altura que desce sobre o espaço de trabalho em que você está no momento. Alterne-o com `Super + the key above Tab` (acento grave em layouts dos EUA), e coloque uma janela lá usando `Super + Shift + the key above Tab`.

Na primeira vez que ele abre, ele inicia seu [agente](32-ai.md) padrão, ou pede que você escolha um se ainda não escolheu nenhum. Enquanto o console contém uma única janela, ele desce como um painel centralizado em vez de ocupar toda a tela. Coloque um segundo app nele e ele volta à largura total, para que os dois tenham espaço para ficar lado a lado.

Para mover uma janela para fora do scratchpad ou do console, envie-a diretamente para outro espaço de trabalho com algo como `Super + Shift + 1`.

### Leva um tempo para se acostumar!

Leva um pouco de tempo para se acostumar a navegar pela sua área de trabalho assim, mas assim que você se acostumar, será difícil voltar a uma experiência tradicional de área de trabalho guiada pelo mouse!
