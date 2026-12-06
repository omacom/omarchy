# Resolução de problemas

Este capítulo é para quando alguma coisa está avariada. Encontre o seu sintoma abaixo. Para perguntas do tipo "como faço para...", consulte [as FAQ](51-faq.md).

Se o seu problema não estiver aqui, execute `omarchy debug` num terminal. Escolha _Upload log_ e partilhe a ligação no #omarchy-help no [Discord](https://omarchy.org/discord). Se estiver offline, escolha _Save in current directory_ e partilhe o registo quando voltar a estar online.

## Instalação e arranque

### A pen USB não arranca

Desative o **Secure Boot** nas definições UEFI (o ecrã de configuração do firmware, também chamado BIOS) antes de arrancar a partir da pen, mas deixe o **TPM 2.0** ativo. O instalador não consegue arrancar com o Secure Boot ativo. [Volta a configurar o Secure Boot](49-security.md#secure-boot) depois de o Omarchy estar instalado. Consulte [Instalar o Omarchy](02-getting-started.md).

### Não consigo escrever a palavra-passe do disco no arranque

Provavelmente está a usar um teclado Bluetooth. Não é possível introduzir a palavra-passe do disco a partir de um teclado desses no arranque, tal como não consegue usar um teclado Bluetooth para entrar na BIOS num PC. Use um teclado com cabo ou com um dongle de 2.4GHz. Consulte [Instalar o Omarchy](02-getting-started.md).

### O Windows desapareceu do menu de arranque

Execute `omarchy boot backend` para ver qual é o seu gestor de arranque. Com o `systemd-boot`, mantenha premida a tecla `Space` enquanto o computador arranca para mostrar o menu e, se o Windows não estiver na lista, escolha antes o Windows Boot Manager no menu de arranque do próprio computador. Com o `limine`, execute `limine-scan` para adicionar o Windows. Consulte [arranque duplo](04-dual-boot-install.md#choosing-your-os-at-boot).

### O Windows pede uma chave de recuperação do BitLocker

Isso acontece quando o Windows com BitLocker é iniciado a partir do menu de arranque do Omarchy. Inicie-o antes a partir do menu de arranque do próprio computador. Consulte [arranque duplo](04-dual-boot-install.md#turning-bitlocker-back-on).

### A configuração do Secure Boot falha ou apresenta um erro

Consulte a [tabela de resolução de problemas do Secure Boot](49-security.md#troubleshooting).

## Atualizações

### Uma atualização estragou o meu sistema

Volte ao snapshot criado imediatamente antes da atualização: consulte [snapshots do sistema](48-system-snapshots.md). Se isso não resolver, execute `omarchy debug`, escolha _Upload log_ e partilhe a ligação no #omarchy-help no [Discord](https://omarchy.org/discord). Como último recurso, o `omarchy reinstall` repõe todos os pacotes e configurações predefinidos e substitui as alterações às suas próprias configurações. Consulte [repor os valores predefinidos](44-dotfiles.md#resetting-to-the-defaults).

## Iniciar sessão

### A minha palavra-passe é rejeitada no início de sessão ou no sudo

Provavelmente escreveu-a mal dez vezes e ficou bloqueado. O bloqueio desaparece sozinho ao fim de dois minutos.

Se tiver outra conta de administrador, prima `Ctrl + Alt + F2` para iniciar sessão nela numa consola de texto e execute `sudo faillock --reset --user <your-username>`. Caso contrário, aguarde que o bloqueio termine antes de tentar novamente.

### A minha palavra-passe é aceite, mas volto ao ecrã de início de sessão

Um ficheiro de ambiente de sessão danificado pode impedir o ambiente de trabalho de arrancar mesmo quando a palavra-passe está correta. Vale especialmente a pena verificar isto depois de editar `~/.config/uwsm/env.d/`.

Prima `Ctrl + Alt + F2`, inicie sessão com o seu nome de utilizador e palavra-passe habituais e inspecione o journal do utilizador do arranque atual:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Procure um erro que indique um dos seus ficheiros de ambiente, como `bad substitution`, imediatamente antes de uma mensagem a dizer que a marca de saída do env não foi encontrada. Mova esse ficheiro para fora de `env.d` antes de tentar iniciar sessão novamente. Por exemplo, se o erro indicar `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

O UWSM, o gestor de sessão que inicia o ambiente de trabalho, ignora um ficheiro com um erro de sintaxe, mas um erro fatal que só aparece enquanto o ficheiro está a ser executado, como `bad substitution`, pode mesmo assim impedir o ambiente de trabalho de arrancar. Reverter para um snapshot do sistema não repara estes ficheiros, porque `/home` não é revertido.

Assim que conseguir iniciar sessão, corrija a cópia guardada antes de a voltar a colocar no sítio. O `sh -n` apanha erros de sintaxe sem executar o ficheiro, mas não consegue detetar todos os erros que ocorrem quando o ficheiro é carregado. Mantenha um terminal a funcionar aberto enquanto testa as alterações.

### O ambiente de trabalho não arranca, ou a máquina tem memória insuficiente para ele

O Tiny é o Omarchy sem tudo exceto o gestor de janelas. Fica com o Hyprland com os seus atalhos de teclado e janelas a sério, uma pequena barra de estado com os workspaces, o relógio e a bateria, e um pequeno lançador em `Super + Space` que abre aplicações e reinicia ou desliga. A barra superior, os painéis, as notificações e as animações ficam desligados.

Vai querer usá-lo em dois casos: como forma de voltar a entrar quando o ambiente de trabalho completo não arranca, ou para usar uma máquina com muito pouca memória (um portátil com 2 GB, um Raspberry Pi) ou uma máquina que deve entregar toda a memória a uma única tarefa, como um modelo local.

Para entrar durante um único arranque, quando o ambiente de trabalho está avariado:

1. Abra o menu de arranque quando o computador estiver a arrancar. No systemd-boot, mantenha premida a tecla `Space`. No Limine, prima qualquer tecla assim que ele aparecer. (O `omarchy boot backend` disse-lhe qual deles tem, quando as coisas ainda funcionavam; se não souber, tente os dois.)
2. No systemd-boot, escolha _Tiny Omarchy_. No Limine, prima `e` na entrada do Omarchy e adicione `omarchy.tiny` ao fim da linha de comandos do kernel.
3. Inicie sessão, abra um terminal e corrija o que estiver avariado. O arranque seguinte volta a ser o ambiente de trabalho completo.

Para ficar no Tiny até dizer o contrário:

1. Abra o menu System (`Super + Escape`), mantenha premida a tecla `Ctrl` e _Reboot_ transforma-se em _Reboot into Tiny_. Ou execute `omarchy system tiny on`.
2. Para voltar, execute `omarchy system tiny off`, que reinicia para o ambiente de trabalho completo.

O `omarchy system tiny status` diz-lhe em qual deles está e qual será o do próximo arranque.

Algumas coisas funcionam de forma diferente no Tiny, porque as partes que normalmente tratam delas não estão em execução:

- Bloquear com `Super + Ctrl + L`, fechar a tampa ou suspender termina a sua sessão e leva-o para o ecrã de início de sessão. Nada bloqueia quando a máquina está inativa, mas num portátil o ecrã desliga-se ao fim de dez minutos sem escrever ou mover o ponteiro (fazer scroll, clicar ou tocar, só por si, não conta) e qualquer tecla volta a ligá-lo. Os vídeos e os jogos mantêm-no ligado.
- Não há notificações.
- O Wi-Fi e o Bluetooth configuram-se a partir do terminal: `nmtui` para o Wi-Fi e `omarchy bluetooth start` para ativar o Bluetooth antes de usar `omarchy bluetooth`.
- Tudo o que normalmente mostraria um pedido de palavra-passe precisa, em vez disso, de `sudo` num terminal.
- Os temas mudam-se com `omarchy theme set`.

## Teclado e ecrã

### Todos os meus atalhos com Super deixaram de funcionar

Em alguns portáteis ASUS ROG e TUF, `Fn + Super` é uma combinação fácil de fazer sem reparar que ativa e desativa um bloqueio da tecla Windows no firmware (pensado para gaming, para não sair de um jogo por acidente). Nada no ecrã lhe diz que isso aconteceu. Enquanto o bloqueio estiver ativo, a tecla Super não emite absolutamente nada, por isso todos os atalhos do Omarchy que usam Super simplesmente deixam de funcionar e parece que o Hyprland avariou.

Prima `Fn + Super` uma vez antes de começar a mexer em `~/.config/hypr/` e, se isso não trouxer a tecla Super de volta, prima-a outra vez para não deixar o bloqueio ativo. Isto não é o Fn-lock, que só muda o comportamento da linha de teclas F.

### Algumas aplicações aparecem enormes no meu ecrã

As aplicações GTK e X11 começam por ser desenhadas para um ecrã 2x. Se estiver num ecrã 1x, escolha 1x para ele no painel do ecrã (`Super + Ctrl + D`) e depois reinicie qualquer aplicação que esteja demasiado grande. Consulte [monitores](34-monitors.md#when-some-apps-come-out-oversized).

No Spotify, pode usar `Ctrl + Minus` para reduzir a interface (e `Ctrl + Plus` para a aumentar).

## Hardware

### Está todo o meu hardware a funcionar?

Execute `omarchy rollcall` num terminal. Ele verifica as coisas que costumam faltar em hardware novo ou invulgar e diz pass, fail ou skip para cada uma, com o motivo:

| Verificação | Passa quando |
| --- | --- |
| `wifi` | O adaptador Wi-Fi tem um driver e o NetworkManager consegue usá-lo |
| `bluetooth` | O controlador Bluetooth tem um driver e está ligado |
| `audio-output` | As colunas ou os auscultadores chegam ao sistema de som |
| `audio-input` | O microfone incorporado também (portáteis) |
| `panel` | O ecrã incorporado está ligado (portáteis) |
| `backlight` | O brilho do ecrã incorporado pode ser definido (portáteis) |
| `touchpad` | O touchpad incorporado é detetado (portáteis) |
| `graphics` | O ambiente de trabalho é desenhado pela GPU, não pela CPU |
| `battery` | A carga e o estado da bateria podem ser lidos |
| `services` | Nenhum serviço do sistema falhou |

O hardware que a sua máquina não tem é ignorado, e o mesmo acontece com um rádio que tenha sido desligado por si. Hardware que está presente sem um driver a funcionar é uma falha.

Indique os nomes das verificações para executar apenas algumas, como `omarchy rollcall wifi bluetooth`. Não altera nada e não precisa de palavra-passe.

O relatório omite tudo o que é pessoal, como nomes de redes, números de série e o seu nome de utilizador, por isso pode colá-lo diretamente numa [issue do GitHub](https://github.com/omacom/omarchy/issues) ou no #omarchy-help no Discord.

### O Wi-Fi, o Bluetooth, o áudio ou o trackpad deixaram simplesmente de funcionar

Antes de reiniciar, tente reiniciar apenas a parte problemática. O _Update > Hardware_ no menu do Omarchy (`Super + Space`) tem Wi-Fi, Bluetooth, Audio e Trackpad, e recarregar uma dessas partes resolve a maioria das situações do tipo "estava a funcionar há cinco minutos": um headset Bluetooth que não volta a ligar, um trackpad que deixou de responder depois de uma suspensão, som que desapareceu quando desligou um monitor.

### As minhas colunas externas não estão a tocar

Provavelmente porque não estão definidas como saída principal. Clique no ícone da coluna no lado direito da barra superior e ele abre o painel de volume, onde pode escolher o dispositivo de saída (e também ajustar o volume por aplicação).

### As colunas do meu portátil têm um som estranho

Em alguns portáteis, o Omarchy aplica automaticamente uma afinação das colunas que corrige a resposta de frequência das colunas incorporadas. O `omarchy audio tuning status` diz-lhe se está uma ativa na sua máquina e o `omarchy audio tuning off` desliga-a, se preferir ouvir as colunas sem qualquer correção.

### A suspensão ou a hibernação não funcionam de forma fiável

Nem todo o hardware dorme bem. Pode ocultar a suspensão com `omarchy toggle suspend` e remover a hibernação com `omarchy hibernation remove`. Consulte [energia, suspensão e hibernação](37-system-sleep.md).

### A câmara do meu Mac Intel não aparece

O firmware dela é transferido assim que o Mac tiver estado online. Consulte [a câmara FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplicações

### Os pedidos de autorização do 1Password para o agente SSH ou para a CLI não aparecem

Há duas razões possíveis:

1. A aceleração por hardware está desligada. Para o pedido de aprovação completo aparecer, a opção _Settings > Advanced > Use Hardware Acceleration_ tem de estar ativada no 1Password. Isto requer um reinício para começar a funcionar.
2. Não abriu o 1Password desde que arrancou o computador. Abra-o e os pedidos aparecem.

![Definições Advanced do 1Password com Use Hardware Acceleration assinalado](images/troubleshooting-1password.webp)
