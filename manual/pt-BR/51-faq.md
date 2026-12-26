# FAQ

Respostas curtas às perguntas que as pessoas fazem nas primeiras semanas, com um link para o capítulo que traz a história completa. Se algo está quebrado em vez de desconhecido, consulte [Solução de problemas](50-troubleshooting.md).

## Primeiro dia

### Como abro o menu ou inicio um aplicativo?

Pressione `Super + Space`. Isso abre o menu do Omarchy, que também é o lançador de aplicativos: comece a digitar o nome de um aplicativo e pressione `Enter`. `Super + Alt + Space` mostra todos os aplicativos em uma grade. Consulte [janelas e espaços de trabalho](08-navigation.md).

### Como fecho uma janela?

`Super + W`. Consulte [janelas e espaços de trabalho](08-navigation.md) para mover, redimensionar e o resto.

### Como vejo todos os atalhos de teclado?

`Super + K` mostra todos os principais na tela. Consulte [atalhos de teclado](10-hotkeys.md) para a referência completa.

### Como instalo um aplicativo?

Escolha _Instalar > Pacote_ no menu do Omarchy e digite o nome dele. Se ele não estiver lá, tente _Instalar > AUR_. Consulte [instalar e remover software](17-other-packages.md).

### Como me livro de todo o software extra?

Se você não quer programas como Obsidian ou LibreOffice ou qualquer outra coisa pré-instalada, você pode removê-los com muita facilidade:

- **Um pacote de cada vez:** execute _Remover > Pacote_ para ver todos os pacotes instalados. Selecione qualquer um que você queira remover com `Tab`, depois remova tudo o que você selecionou com `Return`.
- **Aplicativos web:** use _Remover > Aplicativo Web_ para remover qualquer um dos aplicativos web pré-instalados que você não quer.
- **Tudo de uma vez:** execute _Remover > Pré-instalações_ para varrer todos os extras pré-instalados (aplicativos web, TUIs e aplicativos opcionais) de uma só vez. Os atalhos de teclado que os abriam desaparecem com eles, então você fica com um conjunto limpo de atalhos para preencher com os seus em _Configuração > Teclado > Atalhos de teclado_.

### Como desfaço uma atualização que deu errado?

Volte para o snapshot que o Omarchy fez antes da atualização. Consulte [snapshots do sistema](48-system-snapshots.md).

### Como altero minha senha?

_Atualizar > Senha_ no menu do Omarchy altera sua senha de login e a senha do disco juntas. Consulte [segurança](49-security.md#changing-your-passwords).

### Como executo o Omarchy ao lado do Windows?

Consulte [dual boot com o Windows](04-dual-boot-install.md). Para executar o Windows dentro do Omarchy, consulte [VM do Windows](24-windows-vm.md).

## Teclado, relógio e região

### Como alterno entre layouts de teclado?

Escolha os layouts que você quer em _Configuração > Teclado > Layouts_ no menu do Omarchy, depois pressione `Super + I` para alternar entre eles, e `Super + Shift + I` para voltar. A barra superior mostra seu layout atual quando você tem mais de um, e você também pode clicar nela para alternar. Consulte [Teclado, Mouse, Trackpad](35-keyboard-mouse-trackpad.md).

### Como altero o formato do relógio para 12 horas?

Clique com o botão direito no relógio na barra superior para alternar entre os formatos comuns, incluindo os de 12 horas. Você também pode definir o formato diretamente:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Isso exibirá domingo 10:55 AM.

### Como altero meu fuso horário?

Execute _Configuração > Região > Fuso Horário_ no menu do Omarchy e escolha na lista. Se o fuso horário estiver certo, mas o próprio relógio tiver dessincronizado, _Atualizar > Hora_ reinicia a sincronização de hora para você.

## Rede e discos

### Como altero meu DNS, compartilho meu Wi-Fi ou verifico a velocidade da minha conexão?

O DNS fica em _Configuração > Rede > DNS_, _Configuração > Rede > QR Code_ mostra um código que um telefone pode escanear para entrar no seu Wi-Fi, e _Disparar > Teste de Velocidade > Rede_ mede sua conexão. Consulte [rede](36-networking.md).

### Como verifico a velocidade do meu disco?

_Disparar > Teste de Velocidade > Disco_ mede a velocidade de leitura e gravação ao vivo no seu drive, ou `omarchy disk speedtest` no terminal.

## Impressoras e telas

### Como adiciono uma impressora?

A impressão já vem configurada e funcionando de fábrica, mas impressoras na rede não aparecem sozinhas, então você adiciona cada uma manualmente:

1. Abra _Configurações de Impressão_ na grade de aplicativos (`Super + Alt + Space`).
2. Escolha _Adicionar_ e espere um momento enquanto ele procura. Uma impressora conectada por USB, e a maioria das impressoras de rede, são encontradas para você.
3. Se a sua não estiver na lista, escolha _Impressora de Rede > Internet Printing Protocol (ipp)_ e insira o endereço dela. A própria tela da impressora ou a página web dela dirá qual é esse endereço, geralmente algo como `192.168.1.50` com uma fila de `ipp/print`.
4. Escolha _Avançar_ e selecione um driver. Uma impressora moderna funciona melhor com o perfil sem driver _IPP Everywhere_, e uma mais antiga quer o driver do próprio modelo.

Clique com o botão direito em uma impressora e escolha _Definir como Padrão_ para escolher qual delas seus aplicativos procurarão primeiro, e _Propriedades_ para definir tamanho do papel, duplex e qualidade.

Imprimir para um arquivo PDF funciona sem nenhuma impressora.

### Como faço os alto-falantes + webcam funcionarem no meu Apple Studio Display?

Você pensaria que tudo deveria funcionar só conectando o USB-C, mas infelizmente não é o caso. A solução que encontrei para fazer isso funcionar de forma confiável é usar [o cabo WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Então os alto-falantes e a webcam funcionam que é uma beleza.

O controle de brilho para telas da Apple (tanto Studio quanto XDR) é integrado, nas teclas regulares de brilho do teclado. Consulte [monitores](34-monitors.md#apple-displays).

## Arquivos

### Como altero onde as capturas de tela ou gravações de tela são salvas?

As capturas de tela salvas vão para `~/Pictures/Screenshots` por padrão. Para usar outro diretório, adicione isto a um arquivo em `~/.config/uwsm/env.d/` (como `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Você pode fazer o mesmo para gravações de tela usando `OMARCHY_SCREENRECORD_DIR`.

O Omasnap, a ferramenta de captura de tela, cria seu diretório de capturas de tela automaticamente. Crie você mesmo o diretório de gravações de tela, depois reinicie o Omarchy para qualquer uma das alterações entrar em vigor.
