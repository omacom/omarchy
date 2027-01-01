# Vir do Mac ou do Windows

Se passaste anos no macOS ou no Windows, os teus dedos sabem cem coisas que o teu cérebro já esqueceu que aprendeu. Este capítulo é a camada de tradução: para onde vão esses instintos no Omarchy. As funcionalidades em si são tratadas em profundidade noutras partes. Isto é apenas o mapa.

### O Super é o centro de tudo

Toda a memória muscular que construíste à volta do Cmd ou da tecla Windows transfere-se para uma só tecla: Super. É a tecla Windows num teclado de PC e é a âncora de quase todos os atalhos de teclado no Omarchy.

O teu reflexo do Spotlight, do Raycast ou do menu Iniciar passa a ser `Super + Space`. Isso abre o menu do Omarchy, que lança aplicações, altera definições, instala software, captura o ecrã e faz praticamente tudo o resto. Começa a escrever para filtrar. `Super + Alt + Space` mostra todas as aplicações numa única grelha, tal como faz o Launchpad. Ver [janelas e áreas de trabalho](08-navigation.md).

### Sem ícones no ambiente de trabalho, e a dock não estorva

Não há ícones para organizar no ambiente de trabalho. Há uma dock, mas ela esconde-se assim que uma área de trabalho tem uma janela, até empurrares o ponteiro para o bordo correspondente do ecrã (o de baixo, a menos que a movas). Ver [a dock](08-navigation.md#the-dock).

As aplicações arrancam a partir de um atalho de teclado ou do menu: `Super + Return` para o terminal, `Super + Shift + Return` para o navegador e `Super + K` para uma lista de tudo o que está mapeado.

A única peça persistente da interface é [a barra superior](09-the-top-bar.md), que assume o que a barra de menus, a área de notificação do sistema e a Central de Notificações faziam por ti antes. Quase todos os widgets nela fazem alguma coisa com o clique esquerdo, direito e do meio.

### As janelas posicionam-se sozinhas

A maior mudança de mentalidade: não arrastas janelas de um lado para o outro nem as encostas a metades do ecrã. Abres uma janela e ela ocupa o ecrã inteiro. Abres uma segunda e elas dividem-no. Nunca andas a pescar uma janela debaixo de outra, porque as janelas não se sobrepõem.

Quando precisas mesmo de uma janela flutuante, `Super + T` tira a janela ativa do modo em mosaico (e volta a colocá-la lá). Mas dá primeiro uma oportunidade a sério ao modo em mosaico. É o coração de tudo isto. [Janelas e áreas de trabalho](08-navigation.md) explica-te tudo.

As áreas de trabalho vão ser-te familiares: são os Spaces do macOS ou os ambientes de trabalho virtuais do Windows, exceto que vais mesmo usá-las, porque `Super + 1/2/3/4` salta diretamente para uma e `Super + Shift + 1/2/3/4` envia a janela ativa para lá. Sem atrasos de animação, só saltos instantâneos. Isto significa que até podes nem precisar de vários monitores, se estavas habituado a isso antes.

### Copiar e colar funciona sem mais

No Mac tinhas Cmd + C em todo o lado. No Windows tinhas Ctrl + C em todo o lado, exceto no terminal, onde ele mata o teu programa. O Omarchy dá-te `Super + C`, `Super + X` e `Super + V`, e eles funcionam em todo o lado, incluindo no terminal. Não há nenhum reflexo separado para aprenderes para a shell.

Utilizadores do Windows: o vosso histórico da área de transferência do Win + V está no `Super + Ctrl + V` e guarda imagens, além de texto. Ver [área de transferência](11-unified-clipboard-history.md).

### A tabela de tradução

| Aquilo a que recorres | No Omarchy |
| ------------- | ---------- |
| Spotlight / Raycast / menu Iniciar | `Super + Space`, o menu do Omarchy |
| AirDrop | LocalSend, através de `Super + Ctrl + S`. Ver [aplicações de ambiente de trabalho](20-guis.md#localsend) |
| Cmd + Shift + 4 / Win + Shift + S | `Super + Ctrl + Alt + C` ou `Print Screen`. Ver [capturas de ecrã e gravação](14-screenshots-recording.md) |
| Partilhar o ecrã numa chamada | Começa a partir da chamada e depois escolhe um ecrã, uma janela ou uma região. Ver [partilha de ecrã](14-screenshots-recording.md#sharing-your-screen-in-a-call) |
| Impressoras e scanners | _Print Settings_ na grelha de aplicações (`Super + Alt + Space`). Ver [como adiciono uma impressora?](51-faq.md#how-do-i-add-a-printer) |
| Central de Notificações | Histórico de notificações em `Super + Shift + Alt + ,` |
| Time Machine (para o sistema) | [Instantâneos do sistema](48-system-snapshots.md) automáticos a cada atualização |
| App Store / descarregar um instalador | _Install_ no menu, ou `omarchy pkg add`. Ver [outros pacotes](17-other-packages.md) |
| Definições do Sistema / Painel de Controlo | _Setup_ no menu, que edita ficheiros de configuração simples. Ver [dotfiles](44-dotfiles.md) |
| Finder / Explorador de Ficheiros | Files, em `Super + Shift + F`. Ver [aplicações de ambiente de trabalho](20-guis.md#files) |
| Safari / Edge | Google Chrome em `Super + Shift + Return`; escolhe outro em _Setup > Defaults > Browser_. Ver [navegadores](18-browsers.md) |
| Preview / Photos | Omaview para fotografias, vídeo e música, Document Viewer para PDFs. Ver [aplicações de ambiente de trabalho](20-guis.md#omaview) |
| TextEdit / Notepad | Plain, em `Super + Shift + N`; escolhe outro em _Setup > Defaults > Editor_ |

### Algumas coisas são mesmo diferentes

Muitas definições vivem em ficheiros de texto que editas, e não em painéis onde clicas. Isso soa primitivo até perceberes que significa que cada ajuste pode ser visto, copiado para a tua próxima máquina e colocado sob controlo de versões. O menu _Setup_ deixa-te diretamente no ficheiro certo e reinicia o que precisar de ser reiniciado quando terminas.

As atualizações chegam através de um único comando, _Update > Omarchy_, que atualiza o próprio Omarchy e todos os pacotes do sistema, criando primeiro um instantâneo. Sem atualizadores por aplicação a chatear-te a horas aleatórias. Ver [atualizações](47-updates.md).

O software vem de um gestor de pacotes, e não de instaladores descarregados. Ver [outros pacotes](17-other-packages.md).

E quando fechas uma janela, a aplicação fecha mesmo. Não há o limbo do macOS em que o programa continua a correr sem janelas nenhumas. `Super + W` (ou `Super + Q`, se foi com essa memória nos dedos que chegaste) significa que desapareceu.

### Em hardware Mac

O Omarchy corre bem em Macs Intel e em Macs M1, M2 e M3 com o Omarchy for Apple Silicon. Ver [suporte a Mac](05-mac-support.md). E o teclado é simpático contigo: o Omarchy não remapeia nada e o Linux trata a tecla Command como Super, por isso o Super fica exatamente onde o Cmd sempre esteve. O teu polegar nem vai notar a mudança.

### Dá-lhe duas semanas

Os instintos transferem-se mais depressa do que pensas. Lê o capítulo dos [atalhos de teclado](10-hotkeys.md) uma vez, na diagonal, e sempre que te der uma branca numa combinação, carrega em `Super + K`. Ele mostra-te todas. É o único atalho de teclado que tens mesmo de memorizar.
