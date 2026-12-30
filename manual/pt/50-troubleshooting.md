# Resolução de problemas

Este capítulo serve para quando alguma coisa está avariada. Encontre o seu sintoma abaixo. Para perguntas do tipo «como faço...», consulte [as perguntas frequentes](51-faq.md).

Se o seu problema não estiver aqui, execute `omarchy debug` num terminal. Escolha _Upload log_ e partilhe a ligação em #omarchy-help no [Discord](https://omarchy.org/discord). Se estiver offline, escolha _Save in current directory_ e partilhe o registo quando voltar a estar online.

## Instalação e arranque

### A pen USB não arranca

Desative o **Secure Boot** nas definições UEFI (o ecrã de configuração do firmware, também chamado BIOS) antes de arrancar a partir da pen, mas deixe o **TPM 2.0** ativado. O instalador não consegue arrancar com o Secure Boot ativado. Volta a [configurar o Secure Boot](49-security.md#secure-boot) depois de o Omarchy estar instalado. Consulte [Instalar o Omarchy](02-getting-started.md).

### Não consigo escrever a palavra-passe do disco no arranque

Provavelmente está a usar um teclado Bluetooth. Não é possível introduzir a palavra-passe do disco a partir de um teclado Bluetooth no arranque, tal como não consegue usar um teclado Bluetooth para entrar na BIOS num PC. Use um teclado com cabo ou um dongle de 2,4 GHz. Consulte [Instalar o Omarchy](02-getting-started.md).

### O Windows desapareceu do menu de arranque

Execute `omarchy boot backend` para ver qual é o seu gestor de arranque. Com o `systemd-boot`, mantenha premido `Space` enquanto o computador arranca para mostrar o menu e, se o Windows não estiver listado, escolha antes o Windows Boot Manager no menu de arranque do próprio computador. Com o `limine`, execute `limine-scan` para adicionar o Windows. Consulte [o arranque duplo](04-dual-boot-install.md#choosing-your-os-at-boot).

### O Windows pede uma chave de recuperação do BitLocker

Isso acontece quando o Windows com BitLocker é iniciado a partir do menu de arranque do Omarchy. Inicie-o a partir do menu de arranque do próprio computador. Consulte [o arranque duplo](04-dual-boot-install.md#turning-bitlocker-back-on).

### A configuração do Secure Boot falha ou apresenta um erro

Consulte [a tabela de resolução de problemas do Secure Boot](49-security.md#troubleshooting).

## Atualizações

### Uma atualização avariou o meu sistema

Reverta para o snapshot tirado mesmo antes da atualização: consulte [os snapshots do sistema](48-system-snapshots.md). Se isso não resolver, execute `omarchy debug`, escolha _Upload log_ e partilhe a ligação em #omarchy-help no [Discord](https://omarchy.org/discord). Como último recurso, `omarchy reinstall` repõe todos os pacotes e todas as configurações predefinidas e substitui as suas próprias alterações de configuração. Consulte [repor os valores predefinidos](44-dotfiles.md#resetting-to-the-defaults).

## Iniciar sessão

### A minha palavra-passe é rejeitada ao iniciar sessão ou no sudo

Provavelmente enganou-se a escrevê-la dez vezes e ficou bloqueado. O bloqueio desaparece por si ao fim de dois minutos.

Se tiver outra conta de administrador, prima `Ctrl + Alt + F2` para iniciar sessão nela numa consola de texto e execute `sudo faillock --reset --user <your-username>`. Caso contrário, aguarde até que o bloqueio desapareça antes de tentar novamente.

### A minha palavra-passe é aceite, mas volto ao ecrã de início de sessão

Um ficheiro de ambiente de sessão danificado pode impedir o ambiente de trabalho de arrancar, mesmo quando a palavra-passe está correta. Vale especialmente a pena verificar isto depois de editar `~/.config/uwsm/env.d/`.

Prima `Ctrl + Alt + F2`, inicie sessão com o seu nome de utilizador e a sua palavra-passe habituais e inspecione o registo do utilizador do arranque atual:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Procure um erro que indique um dos seus ficheiros de ambiente e mova esse ficheiro para fora de `env.d` antes de tentar iniciar sessão novamente. Por exemplo, se o erro indicar `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Um erro fatal enquanto uma substituição é executada pode impedir o ambiente de trabalho de arrancar. Uma reversão para um snapshot do sistema deixa estes ficheiros em `/home` tal como estão.

Assim que conseguir iniciar sessão, corrija a cópia guardada antes de a voltar a colocar no lugar. O `bash -n` deteta erros de sintaxe sem executar o ficheiro. Mantenha um terminal funcional aberto enquanto testa as alterações.

### O ambiente de trabalho não arranca ou a máquina tem memória insuficiente para ele

O Tiny é o Omarchy sem tudo exceto o gestor de janelas. Fica com o Hyprland com as suas teclas de atalho e janelas reais, uma pequena barra de estado com os espaços de trabalho, o relógio e a bateria, e um pequeno lançador em `Super + Space` que abre aplicações e reinicia ou desliga. A barra superior, os painéis, as notificações e as animações ficam desativados.

Vai querer usá-lo em dois casos: como forma de voltar a entrar quando o ambiente de trabalho completo não arranca, ou para usar uma máquina com muito pouca memória (um portátil de 2 GB, um Raspberry Pi) ou uma máquina que deve dar toda a sua memória a uma única tarefa, como um modelo local.

Para entrar durante um único arranque, quando o ambiente de trabalho está avariado:

1. Abra o menu de arranque quando o computador iniciar. No systemd-boot, mantenha premido `Space`. No Limine, prima qualquer tecla assim que ele aparecer. (O `omarchy boot backend` disse-lhe qual tem, quando tudo funcionava; se não souber, experimente os dois.)
2. No systemd-boot, escolha _Tiny Omarchy_. No Limine, prima `e` na entrada do Omarchy e adicione `omarchy.tiny` ao fim da linha de comandos do kernel.
3. Inicie sessão, abra um terminal e corrija o que está avariado. O arranque seguinte volta a ser o ambiente de trabalho completo.

Para ficar no Tiny até dizer o contrário:

1. Abra o menu do Sistema (`Super + Escape`), mantenha premido `Ctrl` e _Reboot_ transforma-se em _Reboot into Tiny_. Ou execute `omarchy system tiny on`.
2. Para voltar, execute `omarchy system tiny off`, que reinicia para o ambiente de trabalho completo.

O `omarchy system tiny status` diz-lhe em qual está e qual será o do próximo arranque.

Algumas coisas funcionam de forma diferente no Tiny, porque as partes que normalmente tratam delas não estão em execução:

- Bloquear com `Super + Ctrl + L`, fechar a tampa ou suspender termina a sua sessão e leva-o ao ecrã de início de sessão. Nada bloqueia quando a máquina está inativa, mas num portátil o ecrã desliga-se ao fim de dez minutos sem escrever ou mover o ponteiro (fazer scroll, clicar ou tocar sozinho não conta) e qualquer tecla volta a ligá-lo. Os vídeos e os jogos mantêm-no ligado.
- Não há notificações.
- O Wi-Fi e o Bluetooth configuram-se a partir do terminal: `nmtui` para o Wi-Fi e `omarchy bluetooth start` para ativar o Bluetooth antes de usar `omarchy bluetooth`.
- Tudo o que abriria um pedido de palavra-passe precisa, em vez disso, de `sudo` num terminal.
- Os temas mudam-se com `omarchy theme set`.

## Teclado e ecrã

### Todas as minhas teclas de atalho com Super deixaram de funcionar

Em alguns portáteis ASUS ROG e TUF, `Fn + Super` é uma combinação fácil de fazer sem reparar que alterna um bloqueio da tecla Windows no firmware (pensado para jogar, para não sair de um jogo por acidente). Nada no ecrã indica que isso aconteceu. Enquanto o bloqueio está ativo, a tecla Super não emite absolutamente nada, por isso todas as teclas de atalho do Omarchy que usam Super simplesmente param e parece que o Hyprland avariou.

Prima `Fn + Super` uma vez antes de começar a mexer em `~/.config/hypr/` e, se isso não trouxer a tecla Super de volta, prima-a outra vez para não deixar o bloqueio ativo. Isto não é o bloqueio Fn, que apenas altera o que a fila de teclas F faz.

### Algumas aplicações são demasiado grandes ou demasiado pequenas no meu ecrã

As aplicações GTK e X11 partilham uma única escala em todos os ecrãs. Com vários ecrãs ligados, as aplicações podem parecer pequenas no ecrã mais denso. Se as aplicações estiverem sobredimensionadas, verifique se existe uma substituição `GDK_SCALE` em `~/.config/hypr/monitors.lua`. Escolha uma escala para o seu ecrã no painel do ecrã (`Super + Ctrl + D`) e reinicie as aplicações afetadas. Consulte [os monitores](34-monitors.md#when-some-apps-come-out-oversized).

No Spotify, pode usar `Ctrl + Minus` para reduzir a interface (e `Ctrl + Plus` para a aumentar).

## Hardware

### Todo o meu hardware está a funcionar?

Execute `omarchy rollcall` num terminal. Ele verifica as coisas que costumam faltar em hardware novo ou invulgar e diz se cada uma passou, falhou ou foi ignorada, com o motivo:

| Verificação | Passa quando |
| --- | --- |
| `wifi` | O adaptador Wi-Fi tem um driver e o NetworkManager consegue utilizá-lo |
| `bluetooth` | O controlador Bluetooth tem um driver e está ligado |
| `audio-output` | Os altifalantes ou os auscultadores chegam ao sistema de som |
| `audio-input` | O microfone integrado também chega ao sistema de som (portáteis) |
| `panel` | O ecrã integrado está ligado (portáteis) |
| `backlight` | É possível ajustar o brilho do ecrã integrado (portáteis) |
| `touchpad` | O touchpad integrado é detetado (portáteis) |
| `graphics` | O ambiente de trabalho é desenhado pela GPU, não pela CPU |
| `battery` | A carga e a saúde da bateria podem ser lidas |
| `services` | Nenhum serviço do sistema falhou |

O hardware que a sua máquina não tem é ignorado, e o mesmo acontece a um componente de rádio que foi desligado por si. O hardware que está presente mas sem um driver funcional é uma falha.

Indique as verificações a executar para executar apenas algumas, como `omarchy rollcall wifi bluetooth`. Não altera nada e não precisa de palavra-passe.

O relatório omite tudo o que é pessoal, como nomes de redes, números de série e o seu nome de utilizador, por isso pode colá-lo diretamente numa [issue do GitHub](https://github.com/omacom/omarchy/issues) ou no #omarchy-help no Discord.

### O Wi-Fi, o Bluetooth, o áudio ou o trackpad deixaram de funcionar de repente

Antes de reiniciar, experimente reiniciar apenas a parte problemática. _Update > Hardware_ no menu do Omarchy (`Super + Space`) tem Wi-Fi, Bluetooth, Audio e Trackpad, e recarregar um deles resolve a maioria das situações do tipo «estava a funcionar há cinco minutos»: uns auscultadores Bluetooth que não voltam a ligar-se, um trackpad que deixou de responder depois de uma suspensão, som que desapareceu quando desligou um monitor.

### Os meus altifalantes externos não estão a reproduzir som

Provavelmente porque não estão definidos como saída principal. Clique no ícone do altifalante no lado direito da barra superior; abre-se o painel de volume, onde pode escolher o dispositivo de saída (e também misturar os volumes por aplicação).

### Os altifalantes do meu portátil têm um som estranho

Em alguns portáteis, o Omarchy aplica automaticamente uma afinação dos altifalantes que corrige a resposta de frequência dos altifalantes integrados. O `omarchy audio tuning status` diz-lhe se está uma ativa na sua máquina e o `omarchy audio tuning off` desativa-a se preferir ouvir os altifalantes sem qualquer correção.

### A suspensão ou a hibernação não funciona de forma fiável

Nem todo o hardware dorme bem. Pode ocultar a suspensão com `omarchy toggle suspend` e remover a hibernação com `omarchy hibernation remove`. Consulte [energia, suspensão e hibernação](37-system-sleep.md).

### A câmara do meu Mac Intel não aparece

O firmware é transferido assim que o Mac estiver online. Consulte [a câmara FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplicações

### Os pedidos de autorização do 1Password para o agente SSH ou a CLI não aparecem

Existem dois motivos possíveis:

1. A aceleração por hardware está desativada. Para o pedido de aprovação completo aparecer, _Settings > Advanced > Use Hardware Acceleration_ tem de estar ativado no 1Password. Isto requer um reinício para começar a funcionar.
2. Ainda não abriu o 1Password desde que arrancou. Abra-o e os pedidos aparecem.

![Definições avançadas do 1Password com Use Hardware Acceleration assinalado](images/troubleshooting-1password.webp)
