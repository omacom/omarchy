# Energia, Suspensão e Hibernação

Este capítulo aborda como sua máquina economiza energia: o perfil de energia em que ela funciona, a suspensão (repouso, com sua sessão mantida na memória) e a hibernação (sua sessão salva no disco e a máquina desligada). A suspensão vem ativada por padrão. A hibernação leva um comando para ser configurada. Se qualquer uma das duas se comportar mal no seu hardware, você pode desativá-la.

### Perfis de energia

Um perfil de energia equilibra desempenho e duração da bateria. Em um laptop, o Omarchy lembra seu perfil separadamente para quando ele está conectado à tomada e quando está funcionando na bateria, e alterna entre os dois conforme você conecta e desconecta o cabo. De fábrica, isso significa desempenho na tomada e equilibrado na bateria.

A forma mais rápida de mudar é pelo painel de energia na barra superior (`Super + Ctrl + P`), que lista os perfis que sua máquina oferece. Se seu laptop tiver uma tecla de desempenho, ela alterna entre eles. Em laptops compatíveis, ele também define um limite de carga, com uma carga completa até 100% para quando você viaja.

![O painel de energia mostrando a carga da bateria, a saúde, um dia de histórico da bateria e os três perfis de energia](images/power-panel.webp)

Pelo terminal:

| Comando | O que faz |
| --- | --- |
| `omarchy powerprofiles list` | Mostra os perfis que sua máquina oferece |
| `omarchy powerprofiles set autodetect power-saver` | Define o perfil para o estado em que você está no momento |
| `omarchy powerprofiles set battery power-saver` | Define o perfil para um estado pelo nome, sem desconectar nada |

Tudo o que você escolher é o que você terá de volta da próxima vez que estiver nesse estado.

Em uma máquina com muito pouca memória, ou uma que deva dar tudo o que tem a uma única tarefa, você pode executar o Omarchy sem a barra superior, os painéis e as animações. Veja [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Ativar e desativar a suspensão

A suspensão está no menu do sistema, em _System_ no menu do Omarchy ou em `Super + Esc`. Fechar a tampa de um laptop na bateria também suspende (veja [monitores](34-monitors.md#extending-and-mirroring-laptop-displays) para saber o que a tampa faz quando você está conectado à tomada).

Se a suspensão não funcionar de forma consistente na sua máquina, execute `omarchy toggle suspend` no terminal para ocultar a opção do menu do sistema. O mesmo comando a traz de volta.

### Ativar e desativar a hibernação

A hibernação não é configurada até você pedir:

1. Certifique-se de que você tem espaço em disco. A hibernação cria um volume `/swap` na sua unidade de inicialização do tamanho da sua RAM, então, em uma máquina de 32GB, você sempre precisará de mais de 32GB livres para ela.
2. Execute `omarchy hibernation setup` no terminal.
3. Procure a opção de hibernar no menu do sistema (_System_ ou `Super + Esc`) e veja se ela funciona de forma consistente no seu sistema.

Se não funcionar, remova-a novamente com `omarchy hibernation remove`.

A hibernação funciona com qualquer bootloader (systemd-boot ou Limine), mas não enquanto o [Secure Boot](49-security.md#secure-boot) estiver ativado, e ela não está disponível em Macs com Apple Silicon.

### NVIDIA DGX Spark e outras máquinas GB10

Em máquinas NVIDIA GB10, como o DGX Spark e o ASUS Ascent GX10, a suspensão e a hibernação vêm desativadas, como acontece no DGX OS da NVIDIA, porque ainda não foi demonstrado que o repouso funciona nesse hardware. O interruptor de suspensão e a configuração da hibernação não se aplicam a elas.

Para reativar o repouso mesmo assim, remova `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` com `sudo rm`. A suspensão então retorna ao menu, e a hibernação pode ser configurada como em outras máquinas. Executar `sudo omarchy apply hardware --install-user "$USER"` coloca o arquivo de volta.
