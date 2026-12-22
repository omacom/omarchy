# Perguntas frequentes

Respostas curtas às perguntas que as pessoas fazem nas primeiras semanas, com um link para o capítulo que traz a história completa. Se algo estiver quebrado, e não apenas desconhecido, consulte [Solução de problemas](50-troubleshooting.md).

## Primeiro dia

### Como abro o menu ou inicio um aplicativo?

Pressione `Super + Space`. Isso abre o menu do Omarchy, que também é o lançador de aplicativos: comece a digitar o nome de um aplicativo e pressione `Enter`. `Super + Alt + Space` mostra todos os aplicativos em uma grade. Consulte [janelas e espaços de trabalho](08-navigation.md).

### Como fecho uma janela?

`Super + W`. Consulte [janelas e espaços de trabalho](08-navigation.md) para mover, redimensionar e o resto.

### Como vejo todas as teclas de atalho?

`Super + K` mostra todas as principais na tela. Consulte [teclas de atalho](10-hotkeys.md) para a referência completa.

### Como instalo um aplicativo?

Escolha _Install > Package_ no menu do Omarchy e digite o nome dele. Se ele não estiver lá, tente _Install > AUR_. Consulte [instalação e remoção de software](17-other-packages.md).

### Como me livro de todo o software extra?

Se você não quer programas como Obsidian ou LibreOffice ou qualquer outro material pré-instalado, pode removê-los com muita facilidade:

- **Um pacote de cada vez:** execute _Remove > Package_ para ver todos os pacotes instalados. Selecione qualquer um que queira remover com `Tab` e depois remova tudo o que selecionou com `Return`.
- **Aplicativos web:** use _Remove > Web App_ para remover qualquer um dos aplicativos web pré-instalados que você não quer.
- **Tudo de uma vez:** execute _Remove > Preinstalls_ para varrer todos os extras pré-instalados (aplicativos web, TUIs e aplicativos opcionais) de uma só vez. As teclas de atalho que os lançavam desaparecem junto com eles, então você fica com um quadro limpo de atalhos para preencher com os seus em _Setup > Keyboard > Keybindings_.

### Como desfaço uma atualização que deu errado?

Inicialize de volta no snapshot que o Omarchy fez antes da atualização. Consulte [snapshots do sistema](48-system-snapshots.md).

### Como altero minha senha?

_Update > Password_ no menu do Omarchy altera sua senha de login e a senha do disco juntas. Consulte [segurança](49-security.md#changing-your-passwords).

### Como executo o Omarchy ao lado do Windows?

Consulte [inicialização dupla com o Windows](04-dual-boot-install.md). Para executar o Windows dentro do Omarchy, consulte [VM do Windows](24-windows-vm.md).

## Teclado, relógio e região

### Como alterno entre layouts de teclado?

Escolha os layouts que você quer em _Setup > Keyboard > Keyboard Inputs_ no menu do Omarchy, depois pressione `Super + I` para alternar entre eles e `Super + Shift + I` para voltar. A barra superior mostra seu layout atual quando você tem mais de um, e você também pode clicar nela para alternar. Consulte [Teclado, Mouse, Trackpad](35-keyboard-mouse-trackpad.md).

### Como altero o formato do relógio para 12 horas?

Clique com o botão direito no relógio na barra superior para alternar entre os formatos comuns, incluindo os de 12 horas. Você também pode definir o formato diretamente:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Isso exibirá Domingo 10:55 AM.

### Como altero meu fuso horário?

Execute _Setup > Region > Timezone_ no menu do Omarchy e escolha na lista. Se o fuso horário estiver certo, mas o próprio relógio tiver desajustado, _Update > Time_ reinicia a sincronização de horário para você.

## Rede e discos

### Como altero meu DNS, compartilho meu Wi-Fi ou verifico a velocidade da minha conexão?

O DNS fica em _Setup > Network > DNS_, _Setup > Network > QR Code_ mostra um código que um telefone pode escanear para entrar no seu Wi-Fi, e _Trigger > Speed Test > Network Speed Test_ mede sua conexão. Consulte [rede](36-networking.md).

### Como verifico a velocidade do meu disco?

_Trigger > Speed Test > Disk Speed Test_ mede a velocidade de leitura e escrita ao vivo no seu disco, ou `omarchy disk speedtest` a partir do terminal.

## Impressoras e monitores

### Como adiciono uma impressora?

A impressão já está configurada e funcionando de fábrica, mas impressoras na rede não aparecem sozinhas, então você adiciona cada uma manualmente:

1. Abra _Print Settings_ na grade de aplicativos (`Super + Alt + Space`).
2. Escolha _Add_ e aguarde um momento enquanto ele procura. Uma impressora conectada via USB, e a maioria das impressoras de rede, são encontradas para você.
3. Se a sua não estiver na lista, escolha _Network Printer > Internet Printing Protocol (ipp)_ e digite o endereço dela. A própria tela da impressora ou a página web dela dirá qual é esse endereço, geralmente algo como `192.168.1.50` com uma fila `ipp/print`.
4. Escolha _Forward_ e selecione um driver. Uma impressora moderna funciona melhor com o perfil sem driver _IPP Everywhere_, e uma mais antiga precisa do driver do próprio modelo.

Clique com o botão direito em uma impressora e escolha _Set as Default_ para definir qual delas seus aplicativos procurarão primeiro, e _Properties_ para definir tamanho do papel, frente e verso e qualidade.

Imprimir para um arquivo PDF funciona sem nenhuma impressora.

### Como faço os alto-falantes + a webcam funcionarem no meu Apple Studio Display?

Você pensaria que tudo deveria funcionar só conectando o USB-C, mas infelizmente não é o caso. A solução que encontrei para fazer isso funcionar de forma confiável é usar [o cabo WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Aí os alto-falantes e a webcam funcionam perfeitamente.

O controle de brilho para telas da Apple (tanto Studio quanto XDR) já vem integrado, nas teclas normais de brilho do teclado. Consulte [monitores](34-monitors.md#apple-displays).

## Arquivos

### Como altero onde as capturas de tela ou gravações de tela são salvas?

As capturas de tela salvas vão para `~/Pictures/Screenshots` por padrão. Para usar outro diretório, adicione isto a um arquivo em `~/.config/uwsm/env.d/` (como `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Você pode fazer o mesmo para gravações de tela usando `OMARCHY_SCREENRECORD_DIR`.

O Omasnap, a ferramenta de captura de tela, cria seu diretório de capturas de tela automaticamente. Crie você mesmo o diretório de gravação de tela e depois reinicie o Omarchy para qualquer uma das alterações entrar em vigor.
