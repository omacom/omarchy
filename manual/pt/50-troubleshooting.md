# Resolução de problemas

Este capítulo é para quando alguma coisa está avariada. Encontre o seu sintoma abaixo. Para perguntas do tipo "como faço para...", consulte [as Perguntas Frequentes](51-faq.md).

Se o seu problema não estiver aqui, execute `omarchy debug` num terminal. Escolha _Enviar registo_ e partilhe a ligação no #omarchy-help no [Discord](https://omarchy.org/discord). Se estiver offline, escolha _Guardar no diretório atual_ e partilhe o registo quando voltar a estar online.

## Instalação e arranque

### A pen USB não arranca

Desative o **Secure Boot** nas definições UEFI (o ecrã de configuração do firmware, também chamado BIOS) antes de arrancar a partir da pen, mas deixe o **TPM 2.0** ativado. O instalador não consegue arrancar com o Secure Boot ativado. Volta a [configurar o Secure Boot](49-security.md#secure-boot) depois de o Omarchy estar instalado. Consulte [Instalar o Omarchy](02-getting-started.md).

### Não consigo escrever a palavra-passe do disco no arranque

Provavelmente está a usar um teclado Bluetooth. A palavra-passe do disco não pode ser introduzida a partir de um no arranque, tal como não pode usar um teclado Bluetooth para entrar na BIOS num PC. Utilize um teclado com cabo ou com um dongle de 2.4GHz. Consulte [Instalar o Omarchy](02-getting-started.md).

### O Windows desapareceu do menu de arranque

Execute `omarchy boot backend` para ver que carregador de arranque tem. Com o `systemd-boot`, mantenha premida a tecla `Space` enquanto o computador arranca para mostrar o menu e, se o Windows não estiver listado, escolha antes o Windows Boot Manager no menu de arranque do próprio computador. Com o `limine`, execute `limine-scan` para adicionar o Windows. Consulte [arranque duplo](04-dual-boot-install.md#choosing-your-os-at-boot).

### O Windows pede uma chave de recuperação do BitLocker

Isso acontece quando o Windows com BitLocker é iniciado a partir do menu de arranque do Omarchy. Inicie-o antes a partir do menu de arranque do próprio computador. Consulte [arranque duplo](04-dual-boot-install.md#turning-bitlocker-back-on).

### A configuração do Secure Boot falha ou apresenta um erro

Consulte a [tabela de resolução de problemas do Secure Boot](49-security.md#troubleshooting).

## Atualizações

### Uma atualização estragou o meu sistema

Reverta para o instantâneo criado imediatamente antes da atualização: consulte [instantâneos do sistema](48-system-snapshots.md). Se isso não resolver, execute `omarchy debug`, escolha _Enviar registo_ e partilhe a ligação no #omarchy-help no [Discord](https://omarchy.org/discord). Como último recurso, `omarchy reinstall` repõe todos os pacotes e configurações predefinidos e substitui as alterações às suas próprias configurações. Consulte [repor as predefinições](44-dotfiles.md#resetting-to-the-defaults).

## Iniciar sessão

### A minha palavra-passe é rejeitada no início de sessão ou no sudo

Provavelmente escreveu-a mal dez vezes e ficou bloqueado. O bloqueio desaparece por si ao fim de dois minutos.

Se tiver outra conta de administrador, prima `Ctrl + Alt + F2` para iniciar sessão nela numa consola de texto e execute `sudo faillock --reset --user <your-username>`. Caso contrário, aguarde que o bloqueio desapareça antes de tentar novamente.

### A minha palavra-passe é aceite, mas volto ao ecrã de início de sessão

Um ficheiro de ambiente de sessão danificado pode impedir o ambiente de trabalho de arrancar, mesmo quando a palavra-passe está correta. Vale especialmente a pena verificar isto depois de editar `~/.config/uwsm/env.d/`.

Prima `Ctrl + Alt + F2`, inicie sessão com o seu nome de utilizador e palavra-passe habituais e inspecione o diário do utilizador do arranque atual:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Procure um erro que nomeie um dos seus ficheiros de ambiente, como `bad substitution`, imediatamente antes de uma mensagem a indicar que a marca de saída do ambiente não foi encontrada. Mova esse ficheiro para fora de `env.d` antes de tentar iniciar sessão novamente. Por exemplo, se o erro nomear `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

O UWSM, o gestor de sessão que inicia o ambiente de trabalho, ignora um ficheiro com um erro de sintaxe, mas um erro fatal que só aparece enquanto o ficheiro é executado, como `bad substitution`, pode ainda assim impedir o ambiente de trabalho de arrancar. Reverter um instantâneo do sistema não repara estes ficheiros, porque `/home` não é revertido.

Assim que conseguir iniciar sessão, corrija a cópia guardada antes de a voltar a colocar no lugar. O `sh -n` deteta erros de sintaxe sem executar o ficheiro, mas não consegue detetar todos os erros que ocorrem quando ele é carregado. Mantenha aberto um terminal funcional enquanto testa as alterações.

### O ambiente de trabalho não arranca, ou a máquina tem memória insuficiente para ele

O Tiny é o Omarchy sem tudo exceto o gestor de janelas. Fica com o Hyprland com os seus atalhos de teclado e janelas reais, uma pequena barra de estado com as áreas de trabalho, o relógio e a bateria, e um pequeno lançador em `Super + Space` que abre aplicações e reinicia ou desliga. A barra superior, os painéis, as notificações e as animações ficam desativados.

Vai querer usá-lo em dois casos: como forma de voltar a entrar quando o ambiente de trabalho completo não arranca, ou para usar uma máquina com muito pouca memória (um portátil de 2 GB, um Raspberry Pi) ou uma que deva dar toda a sua memória a uma única tarefa, como um modelo local.

Para entrar durante um único arranque, quando o ambiente de trabalho está avariado:

1. Abra o menu de arranque quando o computador iniciar. No systemd-boot, mantenha premida a tecla `Space`. No Limine, prima qualquer tecla assim que ele aparecer. (O `omarchy boot backend` disse-lhe qual tem, quando as coisas ainda funcionavam; se não souber, experimente os dois.)
2. No systemd-boot, escolha _Tiny Omarchy_. No Limine, prima `e` na entrada do Omarchy e adicione `omarchy.tiny` ao fim da linha de comandos do kernel.
3. Inicie sessão, abra um terminal e corrija o que está avariado. O arranque seguinte volta a ser o ambiente de trabalho completo.

Para ficar no Tiny até dizer o contrário:

1. Abra o menu Sistema (`Super + Escape`), mantenha premido `Ctrl`, e _Reiniciar_ transforma-se em _Reiniciar no Tiny_. Ou execute `omarchy system tiny on`.
2. Para voltar, execute `omarchy system tiny off`, que reinicia para o ambiente de trabalho completo.

O `omarchy system tiny status` diz-lhe em qual está e qual será o do próximo arranque.

Algumas coisas funcionam de forma diferente no Tiny, porque as partes que normalmente tratam delas não estão a ser executadas:

- Bloquear com `Super + Ctrl + L`, fechar a tampa ou suspender termina a sua sessão e leva-o para o ecrã de início de sessão. Nada bloqueia quando a máquina fica inativa.
- Não há notificações.
- O Wi-Fi e o Bluetooth são configurados a partir do terminal: `nmtui` para o Wi-Fi, e `omarchy bluetooth start` para ativar o Bluetooth antes de usar `omarchy bluetooth`.
- Qualquer coisa que abriria um pedido de palavra-passe precisa, em vez disso, de `sudo` num terminal.
- Os temas são alterados com `omarchy theme set`.

## Teclado e ecrã

### Todos os meus atalhos com Super deixaram de funcionar

Em alguns portáteis ASUS ROG e TUF, `Fn + Super` é uma combinação fácil de premir sem dar por isso que ativa e desativa um bloqueio da tecla Windows no firmware (pensado para jogos, para não sair de um jogo por acidente). Nada no ecrã indica que isso aconteceu. Enquanto o bloqueio estiver ativo, a tecla Super não emite absolutamente nada, por isso todos os atalhos do Omarchy que usam Super simplesmente deixam de funcionar, e parece que o Hyprland avariou.

Prima `Fn + Super` uma vez antes de ir mexer em `~/.config/hypr/` e, se isso não trouxer a tecla Super de volta, prima-a novamente para não deixar o bloqueio ativo. Isto não é o Fn-lock, que só altera o comportamento da fila de teclas F.

### Algumas aplicações aparecem enormes no meu ecrã

As aplicações GTK e X11 começam por ser desenhadas para um ecrã 2x. Se estiver num ecrã 1x, escolha 1x para ele no painel do ecrã (`Super + Ctrl + D`) e depois reinicie qualquer aplicação que esteja sobredimensionada. Consulte [monitores](34-monitors.md#when-some-apps-come-out-oversized).

No Spotify, pode usar `Ctrl + Minus` para reduzir a interface (e `Ctrl + Plus` para a aumentar).

## Hardware

### Todo o meu hardware está a funcionar?

Execute `omarchy rollcall` num terminal. Ele verifica as coisas que tendem a faltar em hardware novo ou invulgar e diz aprovado, reprovado ou ignorado para cada uma, com o motivo:

| Verificação | É aprovada quando |
| --- | --- |
| `wifi` | O adaptador Wi-Fi tem um controlador e o NetworkManager consegue utilizá-lo |
| `bluetooth` | O controlador Bluetooth tem um controlador e está ligado |
| `audio-output` | As colunas ou os auscultadores chegam ao sistema de som |
| `audio-input` | O microfone incorporado também (portáteis) |
| `panel` | O ecrã incorporado está ligado (portáteis) |
| `backlight` | O brilho do ecrã incorporado pode ser definido (portáteis) |
| `touchpad` | O touchpad incorporado é detetado (portáteis) |
| `graphics` | O ambiente de trabalho é desenhado pela GPU, não pela CPU |
| `battery` | A carga e o estado de saúde da bateria podem ser lidos |
| `services` | Nenhum serviço do sistema falhou |

O hardware que a sua máquina não tem é ignorado, e o mesmo acontece a um rádio que tenha desligado. O hardware que está presente sem um controlador funcional é uma falha.

Indique as verificações para executar apenas algumas, como `omarchy rollcall wifi bluetooth`. Não altera nada e não precisa de palavra-passe.

O relatório omite tudo o que é pessoal, como nomes de redes, números de série e o seu nome de utilizador, por isso pode colá-lo diretamente numa [issue do GitHub](https://github.com/omacom/omarchy/issues) ou no #omarchy-help no Discord.

### O Wi-Fi, o Bluetooth, o áudio ou o trackpad deixaram simplesmente de funcionar

Antes de reiniciar, tente reiniciar apenas a parte problemática. _Atualizar > Hardware_ no menu do Omarchy (`Super + Space`) tem Wi-Fi, Bluetooth, Áudio e Trackpad, e recarregar um deles resolve a maioria das situações do tipo "estava a funcionar há cinco minutos": uns auscultadores Bluetooth que não voltam a ligar, um trackpad que deixou de responder depois de uma suspensão, som que desapareceu quando desligou um monitor.

### As minhas colunas externas não estão a tocar

Provavelmente porque não estão definidas como saída principal. Clique no ícone da coluna no lado direito da barra superior, e ele abre o painel de volume onde pode escolher o dispositivo de saída (e misturar também os volumes por aplicação).

### As colunas do meu portátil soam estranhas

Em alguns portáteis, o Omarchy aplica automaticamente um ajuste das colunas que corrige a resposta de frequência das colunas incorporadas. O `omarchy audio tuning status` diz-lhe se está algum ativo na sua máquina, e o `omarchy audio tuning off` desativa-o se preferir ouvir as colunas sem qualquer correção.

### A suspensão ou a hibernação não funcionam de forma fiável

Nem todo o hardware dorme bem. Pode ocultar a suspensão com `omarchy toggle suspend` e remover a hibernação com `omarchy hibernation remove`. Consulte [energia, suspensão e hibernação](37-system-sleep.md).

### A câmara do meu Mac Intel não aparece

O firmware dela é descarregado assim que o Mac tiver estado online. Consulte [a câmara FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplicações

### Os pedidos de autorização do 1Password para o agente SSH ou para a CLI não aparecem

Há duas razões possíveis:

1. A aceleração por hardware está desativada. Para o pedido de aprovação completo aparecer, _Definições > Avançado > Usar Aceleração por Hardware_ tem de estar ativado no 1Password. Isto requer um reinício para começar a funcionar.
2. Não iniciou o 1Password desde que arrancou o sistema. Inicie-o, e os pedidos aparecem.

![Definições Avançadas do 1Password com Usar Aceleração por Hardware assinalado](images/troubleshooting-1password.webp)
