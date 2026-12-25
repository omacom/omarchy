# Perguntas frequentes

Respostas curtas às perguntas que as pessoas fazem nas primeiras semanas, com uma ligação ao capítulo que conta a história completa. Se algo está avariado em vez de ser desconhecido, consulte [Resolução de problemas](50-troubleshooting.md).

## Primeiro dia

### Como abro o menu ou inicio uma aplicação?

Prima `Super + Space`. Isso abre o menu do Omarchy, que também é o lançador de aplicações: comece a escrever o nome de uma aplicação e prima `Enter`. `Super + Alt + Space` mostra todas as aplicações numa grelha. Consulte [janelas e áreas de trabalho](08-navigation.md).

### Como fecho uma janela?

`Super + W`. Consulte [janelas e áreas de trabalho](08-navigation.md) para mover, redimensionar e o resto.

### Como vejo todos os atalhos de teclado?

`Super + K` mostra os principais no ecrã. Consulte [atalhos de teclado](10-hotkeys.md) para a referência completa.

### Como instalo uma aplicação?

Escolha _Instalar > Pacote_ no menu do Omarchy e escreva o nome. Se não estiver lá, experimente _Instalar > AUR_. Consulte [instalar e remover software](17-other-packages.md).

### Como me livro de todo o software extra?

Se não quer programas como o Obsidian ou o LibreOffice nem nenhum do outro material pré-instalado, pode removê-lo muito facilmente:

- **Um pacote de cada vez:** execute _Remover > Pacote_ para ver todos os pacotes instalados. Selecione os que quiser remover com `Tab` e, em seguida, remova tudo o que selecionou com `Return`.
- **Aplicações web:** utilize _Remover > Aplicação Web_ para remover qualquer uma das aplicações web pré-instaladas que não queira.
- **Tudo de uma vez:** execute _Remover > Pré-instalações_ para varrer todos os extras pré-instalados (aplicações web, TUIs e aplicações opcionais) de uma só vez. Os atalhos de teclado que os iniciavam desaparecem com eles, pelo que fica com uma folha limpa de atalhos para preencher com os seus em _Configuração > Teclado > Atribuições de teclas_.

### Como anulo uma atualização que correu mal?

Arranque novamente a partir do instantâneo que o Omarchy criou antes da atualização. Consulte [instantâneos do sistema](48-system-snapshots.md).

### Como altero a minha palavra-passe?

_Atualizar > Palavra-passe_ no menu do Omarchy altera em conjunto a sua palavra-passe de início de sessão e a palavra-passe do disco. Consulte [segurança](49-security.md#changing-your-passwords).

### Como executo o Omarchy ao lado do Windows?

Consulte [arranque duplo com o Windows](04-dual-boot-install.md). Para executar o Windows dentro do Omarchy, consulte [Windows VM](24-windows-vm.md).

## Teclado, relógio e região

### Como alterno entre esquemas de teclado?

Escolha os esquemas que quer em _Configuração > Teclado > Esquemas_ no menu do Omarchy e, em seguida, prima `Super + I` para percorrê-los e `Super + Shift + I` para voltar atrás. A barra superior mostra o seu esquema atual quando tem mais do que um, e também pode clicar nela para alternar. Consulte [Teclado, Rato, Trackpad](35-keyboard-mouse-trackpad.md).

### Como altero o formato do relógio para 12 horas?

Clique com o botão direito do rato no relógio da barra superior para percorrer os formatos comuns, incluindo os de 12 horas. Também pode definir o formato diretamente:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Isto apresentará domingo 10:55 AM.

### Como altero o meu fuso horário?

Execute _Configuração > Região > Fuso horário_ no menu do Omarchy e escolha a partir da lista. Se o fuso horário estiver correto, mas o próprio relógio tiver desfasado, _Atualizar > Hora_ reinicia a sincronização da hora por si.

## Rede e discos

### Como altero o meu DNS, partilho o meu Wi-Fi ou verifico a velocidade da minha ligação?

O DNS está em _Configuração > Rede > DNS_, _Configuração > Rede > Código QR_ mostra um código que um telemóvel pode ler para se ligar ao seu Wi-Fi e _Acionar > Teste de velocidade > Rede_ mede a sua ligação. Consulte [rede](36-networking.md).

### Como verifico a velocidade do meu disco?

_Acionar > Teste de velocidade > Disco_ mede em tempo real a velocidade de leitura e de escrita na sua unidade, ou `omarchy disk speedtest` a partir do terminal.

## Impressoras e ecrãs

### Como adiciono uma impressora?

A impressão está configurada e a funcionar logo à partida, mas as impressoras na rede não aparecem sozinhas, pelo que adiciona cada uma manualmente:

1. Abra _Definições de impressão_ a partir da grelha de aplicações (`Super + Alt + Space`).
2. Escolha _Adicionar_ e dê-lhe um momento para procurar. Uma impressora ligada por USB e a maioria das impressoras de rede são encontradas por si.
3. Se a sua não estiver na lista, escolha _Impressora de rede > Internet Printing Protocol (ipp)_ e introduza o respetivo endereço. O próprio ecrã da impressora ou a sua página web indicar-lhe-á qual é, normalmente algo como `192.168.1.50` com uma fila de `ipp/print`.
4. Escolha _Avançar_ e escolha um controlador. Uma impressora moderna funciona melhor com o perfil sem controlador _IPP Everywhere_, e uma mais antiga quer o controlador próprio do modelo.

Clique com o botão direito do rato numa impressora e escolha _Definir como predefinida_ para escolher qual é a primeira que as suas aplicações procuram, e _Propriedades_ para definir o tamanho do papel, o duplex e a qualidade.

Imprimir para um ficheiro PDF funciona sem qualquer impressora.

### Como ponho as colunas + a webcam a funcionar no meu Apple Studio Display?

Seria de pensar que tudo devia funcionar só com ligar por USB-C, mas infelizmente não é o caso. A solução que encontrei para pôr tudo a funcionar de forma fiável é utilizar [o cabo WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Depois, as colunas e a webcam funcionam que é uma maravilha.

O controlo de brilho para ecrãs Apple (tanto o Studio como o XDR) está integrado, nas teclas normais de brilho do teclado. Consulte [monitores](34-monitors.md#apple-displays).

## Ficheiros

### Como altero onde são guardadas as capturas de ecrã ou as gravações de ecrã?

As capturas de ecrã guardadas vão para `~/Pictures/Screenshots` por predefinição. Para utilizar outro diretório, adicione isto a um ficheiro em `~/.config/uwsm/env.d/` (como `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Pode fazer o mesmo para as gravações de ecrã utilizando `OMARCHY_SCREENRECORD_DIR`.

O Omasnap, a ferramenta de capturas de ecrã, cria automaticamente o diretório de capturas de ecrã. Crie manualmente o diretório de gravações de ecrã e, em seguida, reinicie o Omarchy para qualquer uma das alterações entrar em vigor.
