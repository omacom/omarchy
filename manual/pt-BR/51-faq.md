# Perguntas frequentes

Respostas curtas às perguntas que as pessoas fazem nas primeiras semanas, com um link para o capítulo que traz a história completa. Se algo está quebrado em vez de desconhecido, consulte [Solução de problemas](50-troubleshooting.md).

## Primeiro dia

### Como abro o menu ou inicio um app?

Pressione `Super + Space`. Isso abre o menu do Omarchy, que também é o inicializador de apps: comece a digitar o nome de um app e pressione `Enter`. `Super + Alt + Space` mostra todos os apps em uma grade. Consulte [janelas e áreas de trabalho](08-navigation.md).

### Como fecho uma janela?

`Super + W`. Consulte [janelas e áreas de trabalho](08-navigation.md) para mover, redimensionar e o resto.

### Como vejo todas as teclas de atalho?

`Super + K` mostra todas as principais na tela. Consulte [teclas de atalho](10-hotkeys.md) para a referência completa.

### Como instalo um app?

Escolha _Instalar > Pacote_ no menu do Omarchy e digite o nome dele. Se ele não estiver lá, tente _Instalar > AUR_. Consulte [instalação e remoção de software](17-other-packages.md).

### Como me livro de todo o software extra?

Se você não quer programas como Obsidian ou LibreOffice ou qualquer outro material pré-instalado, você pode removê-lo com muita facilidade:

- **Um pacote de cada vez:** execute _Remover > Pacote_ para ver todos os pacotes que estão instalados. Selecione qualquer um que você queira remover com `Tab` e então remova tudo o que você selecionou com `Return`.
- **Apps web:** use _Remover > App Web_ para remover qualquer um dos apps web pré-instalados que você não quer.
- **Tudo de uma vez:** execute _Remover > Pré-instalados_ para varrer todos os extras pré-instalados (apps web, TUIs e aplicativos opcionais) de uma só vez. As teclas de atalho que os abriam desaparecem com eles, então você fica com um quadro limpo de atalhos para preencher com os seus em _Configuração > Teclado > Atalhos de Teclado_.

### Como desfaço uma atualização que deu errado?

Inicialize de volta no snapshot que o Omarchy criou antes da atualização. Consulte [snapshots do sistema](48-system-snapshots.md).

### Como altero minha senha?

_Atualizar > Senha_ no menu do Omarchy altera sua senha de login e a senha do disco juntas. Consulte [segurança](49-security.md#changing-your-passwords).

### Como executo o Omarchy ao lado do Windows?

Consulte [dual boot com o Windows](04-dual-boot-install.md). Para executar o Windows dentro do Omarchy, consulte [VM do Windows](24-windows-vm.md).

## Teclado, relógio e região

### Como alterno entre layouts de teclado?

Escolha os layouts que você quer em _Configuração > Teclado > Layouts_ no menu do Omarchy, depois pressione `Super + I` para percorrê-los e `Super + Shift + I` para voltar. A barra superior mostra seu layout atual quando você tem mais de um, e você também pode clicar nela para alternar. Consulte [Teclado, Mouse, Trackpad](35-keyboard-mouse-trackpad.md).

### Como altero o formato do relógio para 12 horas?

Clique com o botão direito no relógio na barra superior para percorrer os formatos comuns, incluindo os de 12 horas. Você também pode definir o formato diretamente:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Isso exibirá domingo 10:55 AM.

### Como altero meu fuso horário?

Execute _Configuração > Região > Fuso Horário_ no menu do Omarchy e escolha na lista. Quando você viaja, o Omarchy percebe que o horário local é diferente e oferece a troca. Se o fuso horário estiver certo, mas o próprio relógio tiver desviado, _Atualizar > Horário_ reinicia a sincronização de horário para você.

## Rede e discos

### Como altero meu DNS, compartilho meu Wi-Fi ou verifico a velocidade da minha conexão?

O DNS fica em _Configuração > Rede > DNS_, _Configuração > Rede > QR Code_ mostra um código que um telefone pode escanear para entrar no seu Wi-Fi e _Acionar > Teste de Velocidade > Rede_ mede sua conexão. Consulte [rede](36-networking.md).

### Como verifico a velocidade do meu disco?

_Acionar > Teste de Velocidade > Disco_ mede a velocidade de leitura e gravação ao vivo na sua unidade, ou `omarchy disk speedtest` no terminal.

## Impressoras e monitores

### Como adiciono uma impressora?

A impressão já vem configurada e funcionando de fábrica, mas impressoras na rede não aparecem sozinhas, então você adiciona cada uma por conta própria:

1. Abra _Print Settings_ na grade de apps (`Super + Alt + Space`).
2. Escolha _Adicionar_ e aguarde um momento enquanto ele procura. Uma impressora conectada por USB, e a maioria das impressoras de rede, são encontradas para você.
3. Se a sua não estiver na lista, escolha _Impressora de Rede > Internet Printing Protocol (ipp)_ e insira o endereço dela. A própria tela da impressora ou a página web dela dirá qual é esse endereço, geralmente algo como `192.168.1.50` com uma fila de `ipp/print`.
4. Escolha _Avançar_ e escolha um driver. Uma impressora moderna funciona melhor com o perfil _IPP Everywhere_ sem driver, e uma mais antiga quer o driver do próprio modelo.

Clique com o botão direito em uma impressora e escolha _Definir como Padrão_ para escolher qual delas seus apps procuram primeiro, e _Propriedades_ para definir tamanho do papel, duplex e qualidade.

Imprimir em um arquivo PDF funciona sem nenhuma impressora.

### Como faço os alto-falantes + webcam funcionarem no meu Apple Studio Display?

Você pensaria que tudo deveria funcionar só de conectar o USB-C, mas infelizmente não é o caso. A solução que encontrei para fazer funcionar de forma confiável é usar [o cabo WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Então os alto-falantes e a webcam funcionam que é uma beleza.

O controle de brilho para monitores Apple (tanto Studio quanto XDR) é integrado, nas teclas regulares de brilho do teclado. Consulte [monitores](34-monitors.md#apple-displays).

## Arquivos

### Como altero onde as capturas de tela ou gravações de tela são salvas?

As capturas de tela salvas vão para `~/Pictures/Screenshots` por padrão. Para usar outro diretório, adicione isto a um arquivo em `~/.config/uwsm/env.d/` (como `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Você pode fazer o mesmo para gravações de tela usando `OMARCHY_SCREENRECORD_DIR`.

O Omasnap, a ferramenta de captura de tela, cria seu diretório de capturas de tela automaticamente. Crie você mesmo o diretório de gravação de tela e então reinicie o Omarchy para qualquer uma das alterações entrar em vigor.
