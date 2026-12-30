# Solução de problemas

Este capítulo é para quando algo está quebrado. Encontre seu sintoma abaixo. Para perguntas do tipo "como faço para...", veja [o FAQ](51-faq.md).

Se o seu problema não estiver aqui, execute `omarchy debug` em um terminal. Escolha _Enviar log_ e compartilhe o link em #omarchy-help no [Discord](https://omarchy.org/discord). Se você estiver offline, escolha _Salvar no diretório atual_ e compartilhe o log quando voltar a ficar online.

## Instalação e inicialização

### O pendrive USB não inicializa

Desative o **Secure Boot** nas configurações UEFI (a tela de configuração do firmware, também chamada de BIOS) antes de inicializar pelo pendrive, mas deixe o **TPM 2.0** ativado. O instalador não consegue iniciar com o Secure Boot ativado. Você [configura o Secure Boot](49-security.md#secure-boot) novamente depois que o Omarchy estiver instalado. Veja [Instalando o Omarchy](02-getting-started.md).

### Não consigo digitar a senha do disco na inicialização

Você provavelmente está em um teclado Bluetooth. A senha do disco não pode ser digitada a partir de um deles na inicialização, assim como você não pode usar um teclado Bluetooth para entrar na BIOS em um PC. Use um teclado com cabo ou com um dongle de 2.4GHz. Veja [Instalando o Omarchy](02-getting-started.md).

### O Windows sumiu do menu de inicialização

Execute `omarchy boot backend` para ver qual bootloader você tem. Com o `systemd-boot`, segure `Space` enquanto o computador inicia para mostrar o menu e, se o Windows não estiver listado, escolha o Windows Boot Manager no menu de inicialização do próprio computador. Com o `limine`, execute `limine-scan` para adicionar o Windows. Veja [dual boot](04-dual-boot-install.md#choosing-your-os-at-boot).

### O Windows pede uma chave de recuperação do BitLocker

Isso acontece quando o Windows com BitLocker é iniciado a partir do menu de inicialização do Omarchy. Inicie-o a partir do menu de inicialização do próprio computador. Veja [dual boot](04-dual-boot-install.md#turning-bitlocker-back-on).

### A configuração do Secure Boot falha ou relata um erro

Veja a [tabela de solução de problemas do Secure Boot](49-security.md#troubleshooting).

## Atualizações

### Uma atualização quebrou meu sistema

Volte para o snapshot tirado logo antes da atualização: veja [snapshots do sistema](48-system-snapshots.md). Se isso não resolver, execute `omarchy debug`, escolha _Enviar log_ e compartilhe o link em #omarchy-help no [Discord](https://omarchy.org/discord). Como último recurso, `omarchy reinstall` recoloca todos os pacotes e configurações padrão e sobrescreve suas próprias alterações de configuração. Veja [redefinindo para os padrões](44-dotfiles.md#resetting-to-the-defaults).

## Login

### Minha senha é rejeitada no login ou no sudo

Você provavelmente a digitou errado dez vezes e foi bloqueado. O bloqueio desaparece sozinho depois de dois minutos.

Se você tiver outra conta de administrador, pressione `Ctrl + Alt + F2` para entrar nela em um console de texto e execute `sudo faillock --reset --user <your-username>`. Caso contrário, espere o bloqueio desaparecer antes de tentar de novo.

### Minha senha é aceita, mas volto para a tela de login

Um arquivo de ambiente da sessão quebrado pode impedir a área de trabalho de iniciar, mesmo quando sua senha está correta. Vale especialmente a pena verificar isso depois de editar `~/.config/uwsm/env.d/`.

Pressione `Ctrl + Alt + F2`, faça login com seu nome de usuário e senha normais e inspecione o journal do usuário da inicialização atual:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Procure um erro que nomeie um dos seus arquivos de ambiente e mova esse arquivo para fora de `env.d` antes de tentar fazer login de novo. Por exemplo, se o erro nomear `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Um erro fatal enquanto uma substituição é executada pode impedir a área de trabalho de iniciar. Uma reversão para um snapshot do sistema deixa esses arquivos em `/home` como estão.

Depois que você conseguir fazer login, corrija a cópia salva antes de movê-la de volta. `bash -n` detecta erros de sintaxe sem executar o arquivo. Mantenha um terminal funcionando aberto enquanto testa as alterações.

### A área de trabalho não inicia, ou a máquina tem memória insuficiente para ela

Tiny é o Omarchy com tudo removido, exceto o gerenciador de janelas. Você ganha o Hyprland com seus atalhos e janelas de verdade, uma pequena barra de status com os workspaces, o relógio e a bateria, e um pequeno launcher em `Super + Space` que abre apps e reinicia ou desliga. A barra superior, os painéis, as notificações e as animações ficam desligados.

Você o desejaria em dois casos: como uma forma de voltar quando a área de trabalho completa não sobe, ou para rodar uma máquina com muito pouca memória (um laptop de 2 GB, um Raspberry Pi) ou uma que deva dar toda a sua memória para um único trabalho, como um modelo local.

Para entrar por uma inicialização, quando a área de trabalho estiver quebrada:

1. Abra o menu de inicialização quando o computador iniciar. No systemd-boot, segure `Space`. No Limine, pressione qualquer tecla assim que ele aparecer. (O `omarchy boot backend` lhe disse qual deles você tem, na época em que as coisas funcionavam; se você não souber, tente os dois.)
2. No systemd-boot, escolha _Tiny Omarchy_. No Limine, pressione `e` na entrada do Omarchy e adicione `omarchy.tiny` ao final da linha de comando do kernel.
3. Faça login, abra um terminal e corrija o que estiver quebrado. A próxima inicialização volta a ser a área de trabalho completa.

Para ficar no Tiny até você dizer o contrário:

1. Abra o menu System (`Super + Escape`), segure `Ctrl`, e _Reiniciar_ se transforma em _Reiniciar no Tiny_. Ou execute `omarchy system tiny on`.
2. Para voltar, execute `omarchy system tiny off`, que reinicia na área de trabalho completa.

`omarchy system tiny status` lhe diz em qual deles você está e qual deles será a próxima inicialização.

Algumas coisas funcionam de forma diferente no Tiny, porque as partes que normalmente cuidam delas não estão em execução:

- Travar com `Super + Ctrl + L`, fechar a tampa ou suspender desconecta você e volta para a tela de login. Nada trava quando a máquina fica ociosa, mas em um laptop a tela se apaga depois de dez minutos sem digitar ou mover o ponteiro (rolar, clicar ou tocar sozinho não conta), e qualquer tecla a liga de novo. Vídeos e jogos a mantêm ligada.
- Não há notificações.
- Wi-Fi e Bluetooth são configurados a partir do terminal: `nmtui` para Wi-Fi, e `omarchy bluetooth start` para ligar o Bluetooth antes de usar `omarchy bluetooth`.
- Qualquer coisa que abriria um prompt de senha precisa de `sudo` em um terminal.
- Os temas são alterados com `omarchy theme set`.

## Teclado e tela

### Todos os meus atalhos com Super pararam de funcionar

Em alguns laptops ASUS ROG e TUF, `Fn + Super` é um acorde fácil de não perceber que alterna um bloqueio da tecla Windows no firmware (pensado para jogos, para você não sair de um jogo por acidente). Nada na tela lhe diz que isso aconteceu. Enquanto o bloqueio estiver ativado, Super não emite nada, então todo atalho do Omarchy que usa Super simplesmente para, e parece que o Hyprland quebrou.

Pressione `Fn + Super` uma vez antes de fuçar em `~/.config/hypr/` e, se isso não trouxer o Super de volta, pressione de novo para não deixar o bloqueio ativado. Isso não é o Fn-lock, que só muda o que a fileira de teclas F faz.

### Alguns apps estão grandes ou pequenos demais na minha tela

Apps GTK e X11 compartilham uma única escala em todas as telas. Com várias telas conectadas, os apps podem parecer pequenos na mais densa. Se os apps estiverem grandes demais, verifique se há uma substituição `GDK_SCALE` em `~/.config/hypr/monitors.lua`. Escolha uma escala para a sua tela no painel de tela (`Super + Ctrl + D`) e reinicie os apps afetados. Veja [monitores](34-monitors.md#when-some-apps-come-out-oversized).

Para o Spotify, você pode usar `Ctrl + Minus` para encolher a interface (e `Ctrl + Plus` para aumentá-la).

## Hardware

### Todo o meu hardware está funcionando?

Execute `omarchy rollcall` em um terminal. Ele verifica as coisas que costumam sumir em hardware novo ou incomum e diz aprovado, reprovado ou ignorado para cada uma, com o motivo:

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

Hardware que a sua máquina não tem é ignorado, e um rádio que você mesmo desligou também. Hardware que está lá sem um driver funcionando é uma falha.

Nomeie as verificações para executar apenas algumas, como `omarchy rollcall wifi bluetooth`. Ele não altera nada e não pede senha.

O relatório omite qualquer coisa pessoal, como nomes de rede, números de série e seu nome de usuário, então você pode colá-lo direto em uma [issue no GitHub](https://github.com/omacom/omarchy/issues) ou em #omarchy-help no Discord.

### Wi-Fi, Bluetooth, áudio ou o trackpad simplesmente pararam de funcionar

Antes de reiniciar, tente reiniciar a parte problemática sozinha. _Atualizar > Hardware_ no menu do Omarchy (`Super + Space`) tem Wi-Fi, Bluetooth, Áudio e Trackpad, e recarregar um deles resolve a maioria das situações do tipo "funcionava cinco minutos atrás": um headset Bluetooth que não reconecta, um trackpad que morreu depois de uma suspensão, o som que sumiu quando você desconectou um monitor.

### Meus alto-falantes externos não estão tocando

Provavelmente porque eles não estão definidos como a saída principal. Clique no ícone de alto-falante no lado direito da barra superior, e ele abre o painel de volume onde você pode escolher o dispositivo de saída (e mixar os volumes por app também).

### Os alto-falantes do meu laptop soam estranhos

Em alguns laptops, o Omarchy aplica automaticamente um ajuste de alto-falante que corrige a resposta de frequência dos alto-falantes embutidos. `omarchy audio tuning status` lhe diz se um ajuste está ativo na sua máquina, e `omarchy audio tuning off` o desativa se você preferir ouvir os alto-falantes crus.

### Suspensão ou hibernação não funcionam de forma confiável

Nem todo hardware dorme bem. Você pode ocultar a suspensão com `omarchy toggle suspend` e remover a hibernação com `omarchy hibernation remove`. Veja [energia, suspensão e hibernação](37-system-sleep.md).

### A câmera do meu Mac Intel não aparece

O firmware dela é baixado depois que o Mac fica online. Veja [a câmera FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Apps

### Os prompts de autorização do 1Password para o agente SSH ou a CLI não aparecem

Há dois motivos possíveis:

1. A aceleração de hardware está desligada. Para o prompt de aprovação completo aparecer, _Configurações > Avançado > Use Hardware Acceleration_ precisa estar ativado no 1Password. Isso exige uma reinicialização para começar a funcionar.
2. Você não abriu o 1Password desde que ligou o computador. Abra-o, e os prompts aparecem.

![Configurações avançadas do 1Password com Use Hardware Acceleration marcado](images/troubleshooting-1password.webp)
