# Energia, Suspensão e Hibernação

Este capítulo abrange a forma como a sua máquina poupa energia: o perfil de energia em que funciona, a suspensão (sleep, com a sua sessão mantida em memória) e a hibernação (a sua sessão guardada em disco e a máquina desligada). A suspensão está ativada por predefinição. A hibernação só precisa de um comando para ser configurada. Se alguma delas se comportar mal no seu hardware, pode desativá-la.

### Perfis de energia

Um perfil de energia troca desempenho por autonomia da bateria. Num portátil, o Omarchy guarda o seu perfil separadamente para quando está ligado à corrente e para quando está a funcionar com bateria, e alterna entre os dois à medida que liga e desliga da corrente. De origem, isto significa desempenho com AC e equilibrado com bateria.

A forma mais rápida de o alterar é o painel de energia na barra superior (`Super + Ctrl + P`), que lista os perfis que a sua máquina oferece. Se o seu portátil tiver uma tecla de desempenho, ela percorre os perfis. Nos portáteis suportados, também define um limite de carga, com um carregamento até 100% para quando viaja.

![O painel de energia a mostrar a carga da bateria, o estado de saúde, um dia de histórico da bateria e os três perfis de energia](images/power-panel.webp)

A partir do terminal:

| Comando | O que faz |
| --- | --- |
| `omarchy powerprofiles list` | Mostra os perfis que a sua máquina oferece |
| `omarchy powerprofiles set autodetect power-saver` | Define o perfil para o estado em que se encontra de momento |
| `omarchy powerprofiles set battery power-saver` | Define o perfil para um estado pelo nome, sem desligar nada da corrente |

Aquilo que escolher é o que volta a ter da próxima vez que estiver nesse estado.

Numa máquina com muito pouca memória, ou numa que deva dar tudo o que tem a uma única tarefa, pode executar o Omarchy sem a barra superior, os painéis e as animações de todo. Consulte [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Ativar e desativar a suspensão

A suspensão está no menu do sistema, em _System_ no menu do Omarchy ou com `Super + Esc`. Fechar a tampa de um portátil quando está com bateria também suspende (consulte [monitores](34-monitors.md#extending-and-mirroring-laptop-displays) para saber o que a tampa faz quando está ligado à corrente).

Se a suspensão não funcionar de forma consistente na sua máquina, execute `omarchy toggle suspend` no terminal para ocultar a opção do menu do sistema. O mesmo comando volta a mostrá-la.

### Ativar e desativar a hibernação

A hibernação não fica configurada até a pedir:

1. Certifique-se de que tem espaço em disco. A hibernação cria um volume `/swap` na unidade de arranque com o tamanho da sua RAM, por isso, numa máquina com 32GB, vai precisar sempre de 32GB+ livres para isso.
2. Execute `omarchy hibernation setup` no terminal.
3. Procure a opção de hibernação no menu do sistema (_System_ ou `Super + Esc`) e veja se funciona de forma consistente no seu sistema.

Se não funcionar, remova-a novamente com `omarchy hibernation remove`.

A hibernação funciona com qualquer um dos bootloaders (systemd-boot ou Limine), mas não enquanto o [Secure Boot](49-security.md#secure-boot) estiver ativado, e não está disponível em Macs com Apple Silicon.

### NVIDIA DGX Spark e outras máquinas GB10

Nas máquinas NVIDIA GB10, como a DGX Spark e a ASUS Ascent GX10, a suspensão e a hibernação estão desativadas, tal como no DGX OS da NVIDIA, porque ainda não foi demonstrado que a suspensão funciona nesse hardware. A ativação e desativação da suspensão e a configuração da hibernação não se aplicam aí.

Para voltar a ativar a suspensão mesmo assim, remova `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` com `sudo rm`. A suspensão volta então ao menu, e a hibernação pode ser configurada como nas outras máquinas. Executar `sudo omarchy apply hardware --install-user "$USER"` volta a colocar o ficheiro no sítio.
