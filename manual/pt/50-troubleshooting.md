# Resolução de problemas

Este capítulo é para quando alguma coisa está avariada. Encontre o seu sintoma abaixo. Para perguntas do tipo "como faço para...", consulte [as Perguntas Frequentes](51-faq.md).

Se o seu problema não estiver aqui, execute `omarchy debug` num terminal. Escolha _Carregar registo_ e partilhe a ligação em #omarchy-help no [Discord](https://omarchy.org/discord). Se estiver offline, escolha _Guardar na pasta atual_ e partilhe o registo quando voltar a estar online.

## Instalação e arranque

### A pen USB não arranca

Desligue o **Secure Boot** nas definições UEFI (o ecrã de configuração do firmware, também chamado BIOS) antes de arrancar a partir da pen, mas deixe o **TPM 2.0** ligado. O instalador não consegue arrancar com o Secure Boot ligado. Volta a [configurar o Secure Boot](49-security.md#secure-boot) depois de o Omarchy estar instalado. Consulte [Instalar o Omarchy](02-getting-started.md).

### Não consigo escrever a palavra-passe do disco no arranque

Provavelmente está a usar um teclado Bluetooth. Não é possível introduzir a palavra-passe do disco a partir de um teclado Bluetooth no arranque, tal como não é possível usar um teclado Bluetooth para entrar na BIOS de um PC. Use um teclado com cabo ou com um dongle de 2.4GHz. Consulte [Instalar o Omarchy](02-getting-started.md).

### O Windows desapareceu do menu de arranque

Execute `omarchy boot backend` para ver que gestor de arranque tem. Com o `systemd-boot`, mantenha premida a tecla `Space` enquanto o computador arranca para mostrar o menu e, se o Windows não estiver na lista, escolha antes o Windows Boot Manager no menu de arranque do próprio computador. Com o `limine`, execute `limine-scan` para adicionar o Windows. Consulte [arranque duplo](04-dual-boot-install.md#choosing-your-os-at-boot).

### O Windows pede uma chave de recuperação do BitLocker

Isso acontece quando o Windows com BitLocker é iniciado a partir do menu de arranque do Omarchy. Inicie-o antes a partir do menu de arranque do próprio computador. Consulte [arranque duplo](04-dual-boot-install.md#turning-bitlocker-back-on).

### A configuração do Secure Boot falha ou apresenta um erro

Consulte a [tabela de resolução de problemas do Secure Boot](49-security.md#troubleshooting).

## Atualizações

### Uma atualização avariou o meu sistema

Volte ao instantâneo criado imediatamente antes da atualização: consulte [instantâneos do sistema](48-system-snapshots.md). Se isso não resolver, execute `omarchy debug`, escolha _Carregar registo_ e partilhe a ligação em #omarchy-help no [Discord](https://omarchy.org/discord). Como último recurso, `omarchy reinstall` repõe todos os pacotes e configurações predefinidos e substitui as alterações às suas próprias configurações. Consulte [repor as predefinições](44-dotfiles.md#resetting-to-the-defaults).

## Iniciar sessão

### A minha palavra-passe é rejeitada ao iniciar sessão ou no sudo

Provavelmente escreveu-a mal dez vezes e ficou bloqueado. O bloqueio desaparece por si só ao fim de dois minutos.

Se tiver outra conta de administrador, prima `Ctrl + Alt + F2` para iniciar sessão nessa conta numa consola de texto e execute `sudo faillock --reset --user <your-username>`. Caso contrário, aguarde que o bloqueio desapareça antes de tentar novamente.

### A minha palavra-passe é aceite, mas volto ao ecrã de início de sessão

Um ficheiro de ambiente da sessão danificado pode impedir o ambiente de trabalho de arrancar, mesmo quando a palavra-passe está correta. Isto é especialmente importante verificar depois de editar `~/.config/uwsm/env.d/`.

Prima `Ctrl + Alt + F2`, inicie sessão com o seu nome de utilizador e a sua palavra-passe habituais e inspecione o journal do utilizador do arranque atual:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Procure um erro que indique um dos seus ficheiros de ambiente e mova esse ficheiro para fora de `env.d` antes de tentar iniciar sessão novamente. Por exemplo, se o erro indicar `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Um erro fatal durante a execução de uma substituição pode impedir o ambiente de trabalho de arrancar. Uma reposição a partir de um instantâneo do sistema deixa estes ficheiros em `/home` tal como estão.

Depois de conseguir iniciar sessão, corrija a cópia guardada antes de a voltar a mover para o sítio. O comando `bash -n` deteta erros de sintaxe sem executar o ficheiro. Mantenha um terminal funcional aberto enquanto testa alterações.

### O ambiente de trabalho não arranca, ou a máquina tem memória insuficiente para ele

O Tiny é o Omarchy com tudo removido, exceto o gestor de janelas. Fica com o Hyprland, com os seus atalhos de teclado e janelas reais, uma pequena barra de estado com os espaços de trabalho, o relógio e a bateria, e um pequeno lançador em `Super + Space` que abre aplicações e reinicia ou desliga o sistema. A barra superior, os painéis, as notificações e as animações ficam desligados.

Vai querê-lo em dois casos: como forma de voltar a entrar quando o ambiente de trabalho completo não arranca, ou para usar uma máquina com muito pouca memória (um portátil de 2 GB, um Raspberry Pi) ou uma máquina que deve dar toda a sua memória a uma única tarefa, como um modelo local.

Para entrar durante um único arranque, quando o ambiente de trabalho está avariado:

1. Abra o menu de arranque quando o computador estiver a arrancar. No systemd-boot, mantenha premida a tecla `Space`. No Limine, prima qualquer tecla assim que ele aparecer. (O comando `omarchy boot backend` disse-lhe qual deles tem, quando as coisas ainda funcionavam; se não souber, experimente os dois.)
2. No systemd-boot, escolha _Tiny Omarchy_. No Limine, prima `e` na entrada do Omarchy e adicione `omarchy.tiny` ao fim da linha de comandos do kernel.
3. Inicie sessão, abra um terminal e corrija o que estiver avariado. O arranque seguinte volta a ser o ambiente de trabalho completo.

Para ficar no Tiny até dizer o contrário:

1. Abra o menu Sistema (`Super + Escape`), mantenha premida a tecla `Ctrl` e _Reiniciar_ transforma-se em _Reiniciar para o Tiny_. Ou execute `omarchy system tiny on`.
2. Para voltar, execute `omarchy system tiny off`, que reinicia para o ambiente de trabalho completo.

O comando `omarchy system tiny status` diz-lhe em qual deles está e qual será o próximo arranque.

Algumas coisas funcionam de forma diferente no Tiny, porque as partes que normalmente tratam delas não estão em execução:

- Bloquear com `Super + Ctrl + L`, fechar a tampa ou suspender faz com que termine sessão e volte ao ecrã de início de sessão. Nada bloqueia quando a máquina está inativa, mas num portátil o ecrã desliga-se ao fim de dez minutos sem escrever nem mover o ponteiro (apenas deslocar, clicar ou tocar não conta) e qualquer tecla volta a ligá-lo. Os vídeos e os jogos mantêm-no ligado.
- Não há notificações.
- A rede Wi-Fi e o Bluetooth são configurados a partir do terminal: `nmtui` para Wi-Fi e `omarchy bluetooth start` para ligar o Bluetooth antes de usar `omarchy bluetooth`.
- Tudo o que normalmente abriria um pedido de palavra-passe precisa antes de `sudo` num terminal.
- Os temas são alterados com `omarchy theme set`.

## Teclado e ecrã

### Todos os meus atalhos com Super deixaram de funcionar

Em alguns portáteis ASUS ROG e TUF, `Fn + Super` é uma combinação fácil de passar despercebida que ativa e desativa um bloqueio da tecla Windows no firmware (pensado para jogar, para não sair de um jogo por acidente). Nada no ecrã indica que isso aconteceu. Enquanto o bloqueio estiver ativo, a tecla Super não emite absolutamente nada, pelo que todos os atalhos do Omarchy que usam Super simplesmente deixam de funcionar e parece que o Hyprland avariou.

Prima `Fn + Super` uma vez antes de começar a mexer em `~/.config/hypr/` e, se isso não trouxer a tecla Super de volta, prima-a novamente para não deixar o bloqueio ativo. Isto não é o Fn-lock, que apenas altera o comportamento da linha de teclas F.

### Algumas aplicações ficam enormes no meu ecrã

As aplicações GTK e X11 começam por ser desenhadas para um ecrã 2x. Se estiver num ecrã 1x, escolha 1x para ele no painel do ecrã (`Super + Ctrl + D`) e depois reinicie qualquer aplicação que esteja demasiado grande. Consulte [monitores](34-monitors.md#when-some-apps-come-out-oversized).

No Spotify, pode usar `Ctrl + Minus` para reduzir a interface de utilizador (e `Ctrl + Plus` para a aumentar).

## Hardware

### Todo o meu hardware está a funcionar?

Execute `omarchy rollcall` num terminal. Ele verifica as coisas que tendem a faltar em hardware novo ou invulgar e diz passa, falha ou ignorado para cada uma, com o motivo:

| Verificação | Passa quando |
| --- | --- |
| `wifi` | O adaptador Wi-Fi tem um driver e o NetworkManager consegue utilizá-lo |
| `bluetooth` | O controlador Bluetooth tem um driver e está ligado |
| `audio-output` | As colunas ou os auscultadores chegam ao sistema de som |
| `audio-input` | O microfone incorporado também chega ao sistema de som (portáteis) |
| `panel` | O ecrã incorporado está ligado (portáteis) |
| `backlight` | É possível definir o brilho do ecrã incorporado (portáteis) |
| `touchpad` | O painel tátil incorporado é detetado (portáteis) |
| `graphics` | O ambiente de trabalho é desenhado pela GPU, não pela CPU |
| `battery` | É possível ler a carga e o estado da bateria |
| `services` | Nenhum serviço do sistema falhou |

O hardware que a sua máquina não tem é ignorado, e o mesmo acontece a um rádio que tenha desligado. O hardware que está presente sem um driver funcional é uma falha.

Indique os nomes das verificações para executar apenas algumas, como `omarchy rollcall wifi bluetooth`. Não altera nada e não precisa de palavra-passe.

O relatório omite tudo o que é pessoal, como nomes de redes, números de série e o seu nome de utilizador, pelo que pode colá-lo diretamente numa [issue do GitHub](https://github.com/omacom/omarchy/issues) ou em #omarchy-help no Discord.

### O Wi-Fi, o Bluetooth, o áudio ou o painel tátil deixaram simplesmente de funcionar

Antes de reiniciar, experimente reiniciar sozinho o componente em questão. A opção _Atualizar > Hardware_ no menu do Omarchy (`Super + Space`) tem Wi-Fi, Bluetooth, Áudio e Painel tátil, e recarregar um deles resolve a maioria das situações do tipo "estava a funcionar há cinco minutos": uns auscultadores Bluetooth que não voltam a ligar-se, um painel tátil que deixou de funcionar depois de uma suspensão, som que desapareceu quando desligou um monitor.

### As minhas colunas externas não estão a tocar

Provavelmente porque não estão definidas como a saída principal. Clique no ícone da coluna no lado direito da barra superior e ele abre o painel de volume, onde pode escolher o dispositivo de saída (e misturar também os volumes por aplicação).

### As colunas do meu portátil soam estranhas

Em alguns portáteis, o Omarchy aplica automaticamente uma afinação das colunas que corrige a resposta de frequência das colunas incorporadas. O comando `omarchy audio tuning status` diz-lhe se está ativa uma afinação na sua máquina e `omarchy audio tuning off` desliga-a, se preferir ouvir as colunas sem qualquer tratamento.

### A suspensão ou a hibernação não funciona de forma fiável

Nem todo o hardware dorme bem. Pode ocultar a suspensão com `omarchy toggle suspend` e remover a hibernação com `omarchy hibernation remove`. Consulte [energia, suspensão e hibernação](37-system-sleep.md).

### A câmara do meu Mac Intel não aparece

O respetivo firmware é transferido assim que o Mac estiver online. Consulte [a câmara FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplicações

### Os pedidos de autorização do 1Password para o agente SSH ou para a CLI não aparecem

Há duas razões possíveis:

1. A aceleração de hardware está desligada. Para que o pedido de aprovação avançado apareça, a opção _Definições > Avançado > Use Hardware Acceleration_ tem de estar ligada no 1Password. Isto requer um reinício para começar a funcionar.
2. Ainda não iniciou o 1Password desde que ligou o computador. Inicie-o e os pedidos aparecem.

![Definições Avançadas do 1Password com a opção Use Hardware Acceleration assinalada](images/troubleshooting-1password.webp)
