# Solução de problemas

Este capítulo é para quando algo está quebrado. Encontre seu sintoma abaixo. Para perguntas do tipo "como eu faço...", veja [o FAQ](51-faq.md).

Se seu problema não está aqui, execute `omarchy debug` em um terminal. Escolha _Upload log_ e compartilhe o link em #omarchy-help no [Discord](https://omarchy.org/discord). Se você estiver offline, escolha _Save in current directory_ e compartilhe o log quando voltar a ficar online.

## Instalação e inicialização

### O pendrive USB não inicializa

Desligue o **Secure Boot** nas configurações UEFI (a tela de configuração do firmware, também chamada de BIOS) antes de inicializar pelo pendrive, mas deixe o **TPM 2.0** ligado. O instalador não consegue iniciar com o Secure Boot ligado. Você [configura o Secure Boot](49-security.md#secure-boot) novamente depois que o Omarchy estiver instalado. Veja [Instalando o Omarchy](02-getting-started.md).

### Não consigo digitar a senha do disco na inicialização

Você provavelmente está em um teclado Bluetooth. A senha do disco não pode ser digitada a partir de um deles na inicialização, assim como você não pode usar um teclado Bluetooth para entrar na BIOS em um PC. Use um teclado com cabo ou com um dongle de 2.4GHz. Veja [Instalando o Omarchy](02-getting-started.md).

### O Windows sumiu do menu de inicialização

Execute `omarchy boot backend` para ver qual bootloader você tem. Com `systemd-boot`, segure `Space` enquanto o computador inicia para mostrar o menu e, se o Windows não estiver listado, escolha o Windows Boot Manager no menu de inicialização do próprio computador. Com `limine`, execute `limine-scan` para adicionar o Windows. Veja [inicialização dupla](04-dual-boot-install.md#choosing-your-os-at-boot).

### O Windows pede uma chave de recuperação do BitLocker

Isso acontece quando o Windows com BitLocker é iniciado a partir do menu de inicialização do Omarchy. Inicie-o a partir do menu de inicialização do próprio computador. Veja [inicialização dupla](04-dual-boot-install.md#turning-bitlocker-back-on).

### A configuração do Secure Boot falha ou relata um erro

Veja a [tabela de solução de problemas do Secure Boot](49-security.md#troubleshooting).

## Atualizações

### Uma atualização quebrou meu sistema

Volte para o snapshot tirado logo antes da atualização: veja [snapshots do sistema](48-system-snapshots.md). Se isso não resolver, execute `omarchy debug`, escolha _Upload log_ e compartilhe o link em #omarchy-help no [Discord](https://omarchy.org/discord). Como último recurso, `omarchy reinstall` recoloca todos os pacotes e configurações padrão e sobrescreve suas próprias alterações de configuração. Veja [restaurando os padrões](44-dotfiles.md#resetting-to-the-defaults).

## Login

### Minha senha é rejeitada no login ou no sudo

Você provavelmente a digitou errado dez vezes e foi bloqueado. O bloqueio se desfaz sozinho depois de dois minutos.

Se você tiver outra conta de administrador, pressione `Ctrl + Alt + F2` para entrar nela em um console de texto e execute `sudo faillock --reset --user <your-username>`. Caso contrário, espere o bloqueio passar antes de tentar novamente.

### Minha senha é aceita, mas eu volto para a tela de login

Um arquivo de ambiente de sessão quebrado pode impedir que a área de trabalho inicie, mesmo quando sua senha está correta. Isso vale especialmente a pena verificar depois de editar `~/.config/uwsm/env.d/`.

Pressione `Ctrl + Alt + F2`, faça login com seu nome de usuário e senha normais e inspecione o journal do usuário da inicialização atual:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Procure um erro que nomeie um dos seus arquivos de ambiente e mova esse arquivo para fora de `env.d` antes de tentar fazer login novamente. Por exemplo, se o erro nomear `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Um erro fatal enquanto um override é executado pode impedir que a área de trabalho inicie. Um rollback para um snapshot do sistema deixa esses arquivos em `/home` como estão.

Depois que conseguir fazer login, corrija a cópia salva antes de movê-la de volta. `bash -n` detecta erros de sintaxe sem executar o arquivo. Mantenha um terminal funcionando aberto enquanto testa as alterações.

### A área de trabalho não inicia, ou a máquina tem memória muito pouca para ela

O Tiny é o Omarchy com tudo removido, exceto o gerenciador de janelas. Você ganha o Hyprland com suas teclas de atalho e janelas reais, uma pequena barra de status com os workspaces, o relógio e a bateria, e um pequeno launcher em `Super + Space` que abre apps e reinicia ou desliga. A barra superior, os painéis, as notificações e as animações ficam desligados.

Você iria querer ele em dois casos: como um caminho de volta quando a área de trabalho completa não sobe, ou para rodar uma máquina com muito pouca memória (um laptop de 2 GB, um Raspberry Pi) ou uma que deve dar toda a sua memória para um único trabalho, como um modelo local.

Para entrar por uma inicialização, quando a área de trabalho está quebrada:

1. Abra o menu de inicialização enquanto o computador inicia. No systemd-boot, segure `Space`. No Limine, pressione qualquer tecla assim que ele aparecer. (`omarchy boot backend` lhe disse qual você tem, quando as coisas funcionavam; se você não sabe, tente os dois.)
2. No systemd-boot, escolha _Tiny Omarchy_. No Limine, pressione `e` na entrada do Omarchy e adicione `omarchy.tiny` ao final da linha de comando do kernel.
3. Faça login, abra um terminal e corrija o que está quebrado. A próxima inicialização volta a ser a área de trabalho completa.

Para ficar no Tiny até você dizer o contrário:

1. Abra o menu System (`Super + Escape`), segure `Ctrl`, e _Reboot_ se transforma em _Reboot into Tiny_. Ou execute `omarchy system tiny on`.
2. Para voltar, execute `omarchy system tiny off`, que reinicia para a área de trabalho completa.

`omarchy system tiny status` lhe diz em qual você está e qual será a próxima inicialização.

Algumas coisas funcionam de forma diferente no Tiny, porque as partes que normalmente fazem isso não estão em execução:

- Bloquear com `Super + Ctrl + L`, fechar a tampa ou suspender desconecta você para a tela de login. Nada bloqueia quando a máquina fica ociosa, mas em um laptop a tela desliga depois de dez minutos sem digitar ou mover o ponteiro (rolar, clicar ou tocar sozinho não conta), e qualquer tecla a liga de volta. Vídeos e jogos a mantêm ligada.
- Não há notificações.
- Wi-Fi e Bluetooth são configurados a partir do terminal: `nmtui` para Wi-Fi, e `omarchy bluetooth start` para ligar o Bluetooth antes de usar `omarchy bluetooth`.
- Qualquer coisa que abriria um prompt de senha precisa de `sudo` em um terminal.
- Temas são alterados com `omarchy theme set`.

## Teclado e tela

### Todas as minhas teclas de atalho com Super pararam de funcionar

Em alguns laptops ASUS ROG e TUF, `Fn + Super` é uma combinação fácil de passar despercebida que alterna um bloqueio da tecla Windows no firmware (feito para jogos, para você não sair de um jogo por acidente). Nada na tela lhe diz que isso aconteceu. Enquanto o bloqueio está ativo, o Super não emite nada, então todo atalho do Omarchy que usa Super simplesmente para, e parece que o Hyprland quebrou.

Pressione `Fn + Super` uma vez antes de mexer em `~/.config/hypr/` e, se isso não trouxer o Super de volta, pressione novamente para não deixar o bloqueio ativo. Isso não é Fn-lock, que só muda o que a linha de teclas F faz.

### Alguns apps ficam enormes na minha tela

Apps GTK e X11 começam desenhados para uma tela 2x. Se você está em uma tela 1x, escolha 1x para ela no painel de tela (`Super + Ctrl + D`), depois reinicie qualquer app que estiver grande demais. Veja [monitores](34-monitors.md#when-some-apps-come-out-oversized).

Para o Spotify, você pode usar `Ctrl + Minus` para encolher a interface (e `Ctrl + Plus` para aumentá-la).

## Hardware

### Todo o meu hardware está funcionando?

Execute `omarchy rollcall` em um terminal. Ele verifica as coisas que costumam faltar em hardware novo ou incomum e diz pass, fail ou skip para cada uma, com o motivo:

| Verificação | Passa quando |
| --- | --- |
| `wifi` | O adaptador Wi-Fi tem um driver e o NetworkManager pode usá-lo |
| `bluetooth` | O controlador Bluetooth tem um driver e está ligado |
| `audio-output` | Alto-falantes ou fones de ouvido alcançam o sistema de som |
| `audio-input` | O microfone embutido também alcança (laptops) |
| `panel` | A tela embutida está conectada (laptops) |
| `backlight` | O brilho da tela embutida pode ser ajustado (laptops) |
| `touchpad` | O touchpad embutido é detectado (laptops) |
| `graphics` | A área de trabalho é desenhada pela GPU, não pela CPU |
| `battery` | A carga e a saúde da bateria podem ser lidas |
| `services` | Nenhum serviço do sistema falhou |

Hardware que sua máquina não tem é ignorado, e o mesmo vale para um rádio que você mesmo desligou. Hardware que está lá sem um driver funcionando é uma falha.

Nomeie as verificações para executar apenas algumas, como `omarchy rollcall wifi bluetooth`. Ele não altera nada e não precisa de senha.

O relatório omite qualquer coisa pessoal, como nomes de redes, números de série e seu nome de usuário, para que você possa colá-lo direto em uma [issue do GitHub](https://github.com/omacom/omarchy/issues) ou em #omarchy-help no Discord.

### Wi-Fi, Bluetooth, áudio ou o trackpad simplesmente pararam de funcionar

Antes de reiniciar, tente reiniciar a parte problemática sozinha. _Update > Hardware_ no menu do Omarchy (`Super + Space`) tem Wi-Fi, Bluetooth, Audio e Trackpad, e recarregar um deles resolve a maioria das situações do tipo "funcionava cinco minutos atrás": um headset Bluetooth que não reconecta, um trackpad que morreu depois de uma suspensão, som que sumiu quando você desconectou um monitor.

### Meus alto-falantes externos não estão tocando

Provavelmente porque eles não estão definidos como a saída principal. Clique no ícone de alto-falante no lado direito da barra superior, e ele abre o painel de volume onde você pode escolher o dispositivo de saída (e ajustar volumes por app também).

### Os alto-falantes do meu laptop soam estranhos

Em alguns laptops, o Omarchy aplica automaticamente um ajuste de alto-falante que corrige a resposta de frequência dos alto-falantes embutidos. `omarchy audio tuning status` lhe diz se um está ativo na sua máquina, e `omarchy audio tuning off` o desliga se você preferir ouvir os alto-falantes crus.

### Suspensão ou hibernação não funciona de forma confiável

Nem todo hardware dorme bem. Você pode ocultar a suspensão com `omarchy toggle suspend` e remover a hibernação com `omarchy hibernation remove`. Veja [energia, suspensão e hibernação](37-system-sleep.md).

### A câmera do meu Mac Intel não aparece

O firmware dela é baixado depois que o Mac fica online. Veja [a câmera FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Apps

### Os prompts de autorização do 1Password para o agente SSH ou a CLI não aparecem

Há duas razões possíveis:

1. A aceleração de hardware está desligada. Para que o prompt de aprovação completo apareça, _Settings > Advanced > Use Hardware Acceleration_ deve estar ativado no 1Password. Isso requer uma reinicialização para começar a funcionar.
2. Você não abriu o 1Password desde que ligou o computador. Abra-o, e os prompts aparecem.

![Configurações Advanced do 1Password com Use Hardware Acceleration marcado](images/troubleshooting-1password.webp)
