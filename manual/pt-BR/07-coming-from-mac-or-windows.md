# Vindo do Mac ou do Windows

Se você passou anos no macOS ou no Windows, seus dedos sabem cem coisas que seu cérebro esqueceu que um dia aprendeu. Este capítulo é a camada de tradução: para onde vão esses instintos no Omarchy. Os recursos em si são abordados em profundidade em outros lugares. Isto é só o mapa.

### O Super é o centro de tudo

Toda a memória muscular que você construiu em torno do Cmd ou da tecla Windows se transfere para uma única tecla: Super. É a tecla Windows em um teclado de PC, e é a âncora de quase todos os atalhos no Omarchy.

Seu reflexo de Spotlight, Raycast ou menu Iniciar vira `Super + Space`. Isso abre o menu do Omarchy, que lança apps, muda configurações, instala software, captura a tela e praticamente todo o resto. Comece a digitar para filtrar. `Super + Alt + Space` mostra todos os apps em uma única grade, do jeito que o Launchpad faz. Veja [janelas e espaços de trabalho](08-navigation.md).

### Sem ícones na área de trabalho, e a dock fica fora do caminho

Não há ícones para organizar na área de trabalho. Há uma dock, mas ela se esconde quando um espaço de trabalho tem uma janela, até você empurrar o ponteiro para a borda dela na tela (a de baixo, a menos que você a mova). Veja [a dock](08-navigation.md#the-dock).

Os apps começam a partir de um atalho ou do menu: `Super + Return` para o terminal, `Super + Shift + Return` para o navegador e `Super + K` para uma lista de tudo o que está mapeado.

A única parte persistente da interface é [a barra superior](09-the-top-bar.md), que cobre o que a barra de menus, a bandeja do sistema e a Notification Center faziam por você antes. Quase todo widget nela faz alguma coisa com clique esquerdo, direito e do meio.

### As janelas se posicionam sozinhas

A maior mudança de mentalidade: você não arrasta janelas por aí nem as encaixa em metades da tela. Abra uma janela e ela ocupa a tela inteira. Abra uma segunda e elas dividem a tela. Você nunca pesca uma janela debaixo de outra, porque as janelas não se sobrepõem.

Quando você realmente precisa de uma janela flutuante, `Super + T` alterna a janela ativa para fora do tiling (e de volta). Mas dê uma chance de verdade ao tiling primeiro. Ele é o coração de tudo. [Janelas e espaços de trabalho](08-navigation.md) guia você por ele.

Os espaços de trabalho vão parecer familiares: são os Spaces do macOS ou as áreas de trabalho virtuais do Windows, exceto que você vai realmente usá-los, porque `Super + 1/2/3/4` pula direto para um deles e `Super + Shift + 1/2/3/4` envia a janela ativa para lá. Sem atraso de animação, só saltos instantâneos. Isso significa que você talvez nem precise de vários monitores, se era a isso que você estava acostumado antes.

### Copiar e colar simplesmente funcionam

No Mac você tinha Cmd + C em todo lugar. No Windows você tinha Ctrl + C em todo lugar, exceto no terminal, onde ele mata seu programa. O Omarchy oferece `Super + C`, `Super + X` e `Super + V`, e eles funcionam em todo lugar, inclusive no terminal. Nenhum reflexo separado para aprender para o shell.

Pessoal do Windows: seu histórico da área de transferência do Win + V vive em `Super + Ctrl + V`, e ele guarda imagens além de texto. Veja [área de transferência](11-unified-clipboard-history.md).

### A tabela de tradução

| Você procura | No Omarchy |
| ------------- | ---------- |
| Spotlight / Raycast / menu Iniciar | `Super + Space`, o menu do Omarchy |
| AirDrop | LocalSend, via `Super + Ctrl + S`. Veja [apps de área de trabalho](20-guis.md#localsend) |
| Cmd + Shift + 4 / Win + Shift + S | `Super + Ctrl + Alt + C` ou `Print Screen`. Veja [capturas de tela e gravação](14-screenshots-recording.md) |
| Compartilhar a tela em uma chamada | Comece a partir da chamada e depois escolha uma tela, janela ou região. Veja [compartilhamento de tela](14-screenshots-recording.md#sharing-your-screen-in-a-call) |
| Printers & Scanners | _Print Settings_ na grade de apps (`Super + Alt + Space`). Veja [como adiciono uma impressora?](51-faq.md#how-do-i-add-a-printer) |
| Notification Center | Histórico de notificações em `Super + Shift + Alt + ,` |
| Time Machine (para o sistema) | [Snapshots do sistema](48-system-snapshots.md) automáticos a cada atualização |
| App Store / baixar um instalador | _Install_ no menu, ou `omarchy pkg add`. Veja [outros pacotes](17-other-packages.md) |
| System Settings / Control Panel | _Setup_ no menu, que edita arquivos de configuração simples. Veja [dotfiles](44-dotfiles.md) |
| Finder / File Explorer | Files, em `Super + Shift + F`. Veja [apps de área de trabalho](20-guis.md#files) |
| Safari / Edge | Google Chrome em `Super + Shift + Return`; escolha outro em _Setup > Defaults > Browser_. Veja [navegadores](18-browsers.md) |
| Preview / Photos | Omaview para fotos, vídeo e música, Document Viewer para PDFs. Veja [apps de área de trabalho](20-guis.md#omaview) |
| TextEdit / Notepad | Plain, em `Super + Shift + N`; escolha outro em _Setup > Defaults > Editor_ |

### Algumas coisas realmente são diferentes

Muitas configurações vivem em arquivos de texto que você edita, não em painéis pelos quais você clica. Isso parece primitivo até você perceber que significa que cada ajuste pode ser visto, copiado para sua próxima máquina e colocado sob controle de versão. O menu _Setup_ coloca você direto no arquivo certo e reinicia o que precisar ser reiniciado quando você terminar.

As atualizações vêm por um único comando, _Update > Omarchy_, que atualiza o próprio Omarchy e todos os pacotes do sistema, criando um snapshot antes. Nada de atualizadores por app incomodando você em momentos aleatórios. Veja [atualizações](47-updates.md).

O software vem de um gerenciador de pacotes, não de instaladores baixados. Veja [outros pacotes](17-other-packages.md).

E quando você fecha uma janela, o app realmente encerra. Não existe aquele limbo do macOS em que o programa continua rodando sem nenhuma janela. `Super + W` (ou `Super + Q`, se foi com essa memória nos dedos que você chegou) significa que acabou.

### Em hardware Mac

O Omarchy roda bem em Macs Intel e em Macs M1, M2 e M3 com o Omarchy for Apple Silicon. Veja [suporte a Mac](05-mac-support.md). E o teclado é gentil com você: o Omarchy não remapeia nada, e o Linux trata a tecla Command como Super, então o Super fica exatamente onde o Cmd sempre esteve. Seu polegar nem vai notar a mudança.

### Dê duas semanas

Os instintos se transferem mais rápido do que você imagina. Dê uma olhada rápida no capítulo de [atalhos](10-hotkeys.md) uma vez e, sempre que der um branco em um atalho, aperte `Super + K`. Ele mostra todos eles. Esse é o único atalho que você realmente precisa memorizar.
