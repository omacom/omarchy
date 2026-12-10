# FAQ

Respostas curtas às perguntas que as pessoas fazem nas primeiras semanas, com uma ligação ao capítulo que tem a história completa. Se alguma coisa estiver avariada em vez de desconhecida, vê [Resolução de problemas](50-troubleshooting.md).

## Primeiro dia

### Como abro o menu ou inicio uma aplicação?

Prime `Super + Space`. Isso abre o menu do Omarchy, que também é o lançador de aplicações: começa a escrever o nome de uma aplicação e prime `Enter`. `Super + Alt + Space` mostra todas as aplicações numa grelha. Vê [janelas e áreas de trabalho](08-navigation.md).

### Como fecho uma janela?

`Super + W`. Vê [janelas e áreas de trabalho](08-navigation.md) para moveres, redimensionares e o resto.

### Como vejo todos os atalhos de teclado?

`Super + K` mostra todos os principais no ecrã. Vê [atalhos de teclado](10-hotkeys.md) para a referência completa.

### Como instalo uma aplicação?

Escolhe _Instalar > Pacote_ no menu do Omarchy e escreve o nome dela. Se não estiver lá, experimenta _Instalar > AUR_. Vê [instalar e remover software](17-other-packages.md).

### Como me livro de todo o software extra?

Se não queres programas como o Obsidian ou o LibreOffice ou qualquer outra coisa pré-instalada, podes removê-los muito facilmente:

- **Um pacote de cada vez:** executa _Remover > Pacote_ para veres todos os pacotes que estão instalados. Seleciona qualquer um que queiras remover com `Tab`, depois remove tudo o que selecionaste com `Return`.
- **Aplicações web:** usa _Remover > Aplicação Web_ para removeres qualquer uma das aplicações web pré-instaladas que não queiras.
- **Tudo de uma vez:** executa _Remover > Pré-instalados_ para varreres todos os extras pré-instalados (aplicações web, TUIs e aplicações opcionais) de uma só vez. As teclas de atalho que as lançavam desaparecem com elas, por isso ficas com uma lista limpa de associações para preencheres com as tuas em _Configuração > Teclado > Associações de Teclas_.

### Como anulo uma atualização que correu mal?

Volta a arrancar a partir do instantâneo que o Omarchy fez antes da atualização. Vê [instantâneos do sistema](48-system-snapshots.md).

### Como altero a minha palavra-passe?

_Atualizar > Palavra-passe_ no menu do Omarchy altera em conjunto a tua palavra-passe de início de sessão e a palavra-passe do disco. Vê [segurança](49-security.md#changing-your-passwords).

### Como executo o Omarchy ao lado do Windows?

Vê [arranque duplo com o Windows](04-dual-boot-install.md). Para executares o Windows dentro do Omarchy, em vez disso, vê [VM do Windows](24-windows-vm.md).

## Teclado, relógio e região

### Como alterno entre disposições de teclado?

Escolhe as disposições que queres em _Configuração > Teclado > Entradas do Teclado_ no menu do Omarchy, depois prime `Super + I` para percorrer as disposições, e `Super + Shift + I` para voltar atrás. A barra superior mostra a tua disposição atual quando tens mais do que uma, e também podes clicar nela para alternar. Vê [Teclado, Rato, Trackpad](35-keyboard-mouse-trackpad.md).

### Como altero o formato do relógio para 12 horas?

Clica com o botão direito do rato no relógio na barra superior para percorrer os formatos comuns, incluindo os de 12 horas. Também podes definir o formato diretamente:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Isto vai mostrar domingo 10:55 AM.

### Como altero o meu fuso horário?

Executa _Configuração > Região > Fuso Horário_ no menu do Omarchy e escolhe a partir da lista. Se o fuso horário estiver certo, mas o próprio relógio se tiver desviado, _Atualizar > Hora_ reinicia a sincronização da hora por ti.

## Rede e discos

### Como altero o meu DNS, partilho o meu Wi-Fi ou verifico a velocidade da minha ligação?

O DNS está em _Configuração > Rede > DNS_, _Configuração > Rede > Código QR_ mostra um código que um telemóvel pode digitalizar para se ligar ao teu Wi-Fi, e _Acionar > Teste de Velocidade > Teste de Velocidade da Rede_ mede a tua ligação. Vê [rede](36-networking.md).

### Como verifico a velocidade do meu disco?

_Acionar > Teste de Velocidade > Teste de Velocidade do Disco_ mede em tempo real a velocidade de leitura e de escrita no teu disco, ou `omarchy disk speedtest` a partir do terminal.

## Impressoras e ecrãs

### Como adiciono uma impressora?

A impressão está configurada e a funcionar logo de início, mas as impressoras na rede não aparecem sozinhas, por isso adicionas cada uma tu próprio:

1. Abre _Definições de Impressão_ a partir da grelha de aplicações (`Super + Alt + Space`).
2. Escolhe _Adicionar_ e dá-lhe um momento para procurar. As impressoras ligadas por USB, bem como a maioria das impressoras de rede, são detetadas automaticamente.
3. Se a tua não estiver na lista, escolhe _Impressora de Rede > Internet Printing Protocol (ipp)_ e introduz o endereço dela. O próprio ecrã da impressora ou a sua página web diz-te qual é, normalmente algo como `192.168.1.50` com uma fila de `ipp/print`.
4. Escolhe _Avançar_ e seleciona um controlador. Uma impressora moderna funciona melhor com o perfil sem controlador _IPP Everywhere_, e uma mais antiga quer o controlador próprio do modelo.

Clica com o botão direito do rato numa impressora e escolhe _Definir como Predefinida_ para escolheres qual é que as tuas aplicações usam em primeiro lugar, e _Propriedades_ para definires o tamanho do papel, o duplex e a qualidade.

Imprimir para um ficheiro PDF funciona sem qualquer impressora.

### Como ponho as colunas + a webcam a funcionar no meu Apple Studio Display?

Seria de pensar que devia tudo funcionar só ao ligar por USB-C, mas infelizmente não é o caso. A solução que encontrei para pôr tudo a funcionar de forma fiável é usar [o cabo WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Depois, as colunas e a webcam funcionam que é uma maravilha.

O controlo de brilho para ecrãs Apple (tanto o Studio como o XDR) está integrado, nas teclas normais de brilho do teclado. Vê [monitores](34-monitors.md#apple-displays).

## Ficheiros

### Como altero onde são guardadas as capturas de ecrã ou as gravações de ecrã?

As capturas de ecrã guardadas vão para `~/Pictures/Screenshots` por predefinição. Para usares outra pasta, adiciona isto a um ficheiro em `~/.config/uwsm/env.d/` (como `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Podes fazer o mesmo para as gravações de ecrã usando `OMARCHY_SCREENRECORD_DIR`.

O Omasnap, a ferramenta de capturas de ecrã, cria automaticamente a sua pasta de capturas de ecrã. Cria tu próprio a pasta das gravações de ecrã, depois reinicia o Omarchy para qualquer uma das alterações entrar em vigor.
