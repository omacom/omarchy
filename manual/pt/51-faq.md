# FAQ

Respostas curtas às perguntas que as pessoas fazem nas primeiras semanas, com uma ligação ao capítulo que conta a história completa. Se algo estiver avariado e não apenas por descobrir, consulte [Resolução de problemas](50-troubleshooting.md).

## Primeiro dia

### Como abro o menu ou inicio uma aplicação?

Prima `Super + Space`. Isso abre o menu do Omarchy, que também é o lançador de aplicações: comece a escrever o nome de uma aplicação e prima `Enter`. `Super + Alt + Space` mostra todas as aplicações numa grelha. Consulte [janelas e áreas de trabalho](08-navigation.md).

### Como fecho uma janela?

`Super + W`. Consulte [janelas e áreas de trabalho](08-navigation.md) para mover, redimensionar e o resto.

### Como vejo todos os atalhos de teclado?

`Super + K` mostra todos os principais no ecrã. Consulte [atalhos de teclado](10-hotkeys.md) para a referência completa.

### Como instalo uma aplicação?

Escolha _Install > Package_ no menu do Omarchy e escreva o respetivo nome. Se não estiver lá, experimente _Install > AUR_. Consulte [instalar e remover software](17-other-packages.md).

### Como me livro de todo o software extra?

Se não quiser programas como o Obsidian ou o LibreOffice ou qualquer outro material pré-instalado, pode removê-lo muito facilmente:

- **Um pacote de cada vez:** execute _Remove > Package_ para ver todos os pacotes que estão instalados. Selecione os que quiser remover com `Tab`, depois remova tudo o que selecionou com `Return`.
- **Aplicações web:** use _Remove > Web App_ para remover qualquer uma das aplicações web pré-instaladas que não queira.
- **Tudo de uma vez:** execute _Remove > Preinstalls_ para varrer todos os extras pré-instalados (aplicações web, TUIs e aplicações opcionais) de uma só vez. Os atalhos que os lançavam desaparecem com eles, por isso fica com as associações de teclas limpas para preencher com as suas em _Setup > Keyboard > Keybindings_.

### Como anulo uma atualização que correu mal?

Arranque novamente a partir do instantâneo que o Omarchy criou antes da atualização. Consulte [instantâneos do sistema](48-system-snapshots.md).

### Como altero a minha palavra-passe?

_Update > Password_ no menu do Omarchy altera a sua palavra-passe de início de sessão e a palavra-passe do disco em conjunto. Consulte [segurança](49-security.md#changing-your-passwords).

### Como executo o Omarchy ao lado do Windows?

Consulte [arranque duplo com o Windows](04-dual-boot-install.md). Para executar o Windows dentro do Omarchy, consulte [VM do Windows](24-windows-vm.md).

## Teclado, relógio e região

### Como alterno entre disposições de teclado?

Escolha as disposições que quiser em _Setup > Keyboard > Layouts_ no menu do Omarchy, depois prima `Super + I` para as percorrer, e `Super + Shift + I` para voltar atrás. A barra superior mostra a sua disposição atual quando tiver mais do que uma, e também pode clicar nela para mudar. Consulte [Teclado, Rato, Trackpad](35-keyboard-mouse-trackpad.md).

### Como altero o formato do relógio para 12 horas?

Clique com o botão direito no relógio na barra superior para percorrer os formatos comuns, incluindo os de 12 horas. Também pode definir o formato diretamente:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Isto mostrará domingo 10:55 AM.

### Como altero o meu fuso horário?

Execute _Setup > Region > Timezone_ no menu do Omarchy e escolha a partir da lista. Quando viajar, o Omarchy repara que a hora local é diferente e oferece-se para mudar. Se o fuso horário estiver certo, mas o próprio relógio estiver desfasado, _Update > Time_ reinicia a sincronização da hora por si.

## Rede e discos

### Como altero o meu DNS, partilho o meu Wi-Fi ou verifico a velocidade da minha ligação?

O DNS está em _Setup > Network > DNS_, _Setup > Network > QR Code_ mostra um código que um telemóvel pode ler para se ligar ao seu Wi-Fi, e _Trigger > Speed Test > Network_ mede a sua ligação. Consulte [rede](36-networking.md).

### Como verifico a velocidade do meu disco?

_Trigger > Speed Test > Disk_ mede a velocidade de leitura e escrita em tempo real no seu disco, ou `omarchy disk speedtest` a partir do terminal.

## Impressoras e ecrãs

### Como adiciono uma impressora?

A impressão está configurada e a funcionar logo de início, mas as impressoras na rede não aparecem sozinhas, por isso tem de adicionar cada uma manualmente:

1. Abra _Print Settings_ a partir da grelha de aplicações (`Super + Alt + Space`).
2. Escolha _Add_ e dê-lhe um momento para procurar. Uma impressora ligada por USB e a maioria das impressoras de rede são detetadas automaticamente.
3. Se a sua não estiver na lista, escolha _Network Printer > Internet Printing Protocol (ipp)_ e introduza o respetivo endereço. O próprio ecrã da impressora ou a sua página web dir-lhe-á qual é, normalmente algo como `192.168.1.50` com uma fila de `ipp/print`.
4. Escolha _Forward_ e escolha um controlador. Uma impressora moderna funciona melhor com o perfil sem controlador _IPP Everywhere_, e uma mais antiga prefere o controlador próprio do modelo.

Clique com o botão direito numa impressora e escolha _Set as Default_ para escolher qual é que as suas aplicações utilizam primeiro, e _Properties_ para definir o tamanho do papel, o duplex e a qualidade.

Imprimir para um ficheiro PDF funciona sem qualquer impressora.

### Como ponho as colunas + a webcam do meu Apple Studio Display a funcionar?

Seria de pensar que tudo funcionaria simplesmente ao ligar por USB-C, mas infelizmente não é esse o caso. A solução que encontrei para pôr tudo a funcionar de forma fiável é usar [o cabo WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Depois, as colunas e a webcam funcionam às mil maravilhas.

O controlo de brilho para ecrãs Apple (tanto o Studio como o XDR) está integrado, nas teclas normais de brilho do teclado. Consulte [monitores](34-monitors.md#apple-displays).

## Ficheiros

### Como altero onde são guardadas as capturas de ecrã ou as gravações de ecrã?

As capturas de ecrã guardadas vão para `~/Pictures/Screenshots` por predefinição. Para usar outro diretório, adicione isto a um ficheiro em `~/.config/uwsm/env.d/` (como `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Pode fazer o mesmo para as gravações de ecrã com `OMARCHY_SCREENRECORD_DIR`.

O Omasnap, a ferramenta de capturas de ecrã, cria o respetivo diretório de capturas de ecrã automaticamente. Crie o diretório de gravações de ecrã manualmente, depois reinicie o Omarchy para que qualquer uma das alterações entre em vigor.
