# Suspensão do sistema

O Omarchy ativa a suspensão por padrão, e a hibernação depois que ela é configurada, mas se você estiver tendo problemas com qualquer uma das duas na sua máquina, pode desativá-las.

Em máquinas NVIDIA GB10, como o DGX Spark e o ASUS Ascent GX10, a suspensão e a hibernação ficam desativadas, como no DGX OS da NVIDIA, porque ainda não foi demonstrado que o repouso funciona nesse hardware. A alternância da suspensão e a configuração da hibernação não se aplicam a elas. Para reativar o repouso, remova `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` com `sudo rm`; a Suspensão então volta ao menu, e a hibernação pode ser configurada como nas outras máquinas. Executar `sudo omarchy apply hardware --install-user "$USER"` coloca o arquivo de volta.

### Perfis de energia

Em um laptop, o Omarchy lembra seu perfil de energia separadamente para ligado na tomada e usando a bateria, e alterna entre os dois conforme você conecta e desconecta. De fábrica, isso significa desempenho na tomada e equilibrado na bateria.

A forma mais rápida de mudar é pelo painel de energia na barra superior (`Super + Ctrl + P`), que lista os perfis que sua máquina oferece. Em laptops compatíveis, ele também define um limite de carga, com uma carga completa até 100% para quando você for viajar.

Você pode ver o que sua máquina oferece com `omarchy powerprofiles list`, e definir o que você quer para o estado em que está no momento com `omarchy powerprofiles set autodetect power-saver`. Para definir o outro estado sem desconectar nada, nomeie-o diretamente: `omarchy powerprofiles set battery power-saver`. O que você escolher é o que você terá de volta da próxima vez que estiver nesse estado.

### Alternar a suspensão

Você alterna a suspensão executando `omarchy toggle suspend` no terminal. Isso apenas mostra/oculta a opção em _Sistema_ (ou `Super + Esc`), e aí você pode ver se ela funciona de forma consistente no seu sistema. Se não funcionar, você pode ocultá-la novamente com o mesmo comando.

### Alternar a hibernação

Você configura a hibernação executando `omarchy hibernation setup` no terminal (ela não está disponível em Macs com Apple Silicon). A hibernação cria um subvolume /swap na sua unidade de inicialização com o tamanho da sua alocação de RAM física, então garanta que você tenha bastante espaço sobrando. Em uma máquina de 32GB, você sempre vai precisar de mais de 32GB livres para esse volume. A hibernação funciona tanto com systemd-boot quanto com Limine, mas não enquanto o [Secure Boot](48-security.md#secure-boot) estiver ativado.

Depois de configurada, você verá a opção de hibernar em _Sistema_ (ou `Super + Esc`), e aí poderá ver se ela funciona de forma consistente no seu sistema. Se não funcionar, você pode removê-la novamente executando `omarchy hibernation remove`.
