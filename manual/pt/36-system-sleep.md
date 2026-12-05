# Suspensão do sistema

O Omarchy ativa a suspensão por predefinição, e a hibernação depois de estar configurada, mas se estiver a ter problemas com qualquer uma delas na sua máquina, pode desativá-las.

Nas máquinas NVIDIA GB10, como a DGX Spark e a ASUS Ascent GX10, a suspensão e a hibernação estão desativadas, tal como no DGX OS da NVIDIA, porque ainda não foi demonstrado que a suspensão funciona nesse hardware. O comando para alternar a suspensão e a configuração da hibernação não se aplicam nesse caso. Para voltar a ativar a suspensão, remova `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` com `sudo rm`; a opção Suspender volta então ao menu, e a hibernação pode ser configurada como nas outras máquinas. Ao executar `sudo omarchy apply hardware --install-user "$USER"`, o ficheiro é reposto.

### Perfis de energia

Num portátil, o Omarchy memoriza o seu perfil de energia separadamente para quando está ligado à corrente e quando está a funcionar a bateria, e alterna entre os dois à medida que liga e desliga da corrente. De origem, isso significa desempenho com AC e equilibrado a bateria.

A forma mais rápida de o alterar é o painel de energia na barra superior (`Super + Ctrl + P`), que lista os perfis que a sua máquina oferece. Nos portáteis suportados, também define um limite de carregamento, com um carregamento até aos 100% para quando viaja.

Pode ver o que a sua máquina oferece com `omarchy powerprofiles list`, e definir o que pretende para o estado em que se encontra atualmente com `omarchy powerprofiles set autodetect power-saver`. Para definir o outro estado sem desligar nada da corrente, indique-o diretamente: `omarchy powerprofiles set battery power-saver`. Seja qual for a sua escolha, é esse perfil que voltará a ter da próxima vez que estiver nesse estado.

### Alternar a suspensão

Para alternar a suspensão, execute `omarchy toggle suspend` a partir do terminal. Isso apenas mostra/oculta a opção em _Sistema_ (ou `Super + Esc`), e assim pode verificar se funciona de forma consistente no seu sistema. Se não funcionar, pode ocultá-la novamente com o mesmo comando.

### Alternar a hibernação

Para configurar a hibernação, execute `omarchy hibernation setup` a partir do terminal (não está disponível em Macs com Apple Silicon). A hibernação cria um subvolume /swap na sua unidade de arranque com o tamanho da sua memória RAM física, por isso certifique-se de que tem bastante espaço livre. Numa máquina com 32GB, precisará sempre de mais de 32GB livres para este volume. A hibernação funciona tanto com systemd-boot como com Limine, mas não enquanto o [Secure Boot](48-security.md#secure-boot) estiver ativado.

Depois de configurada, verá a opção de hibernar em _Sistema_ (ou `Super + Esc`), e assim pode verificar se funciona de forma consistente no seu sistema. Se não funcionar, pode removê-la novamente ao executar `omarchy hibernation remove`.
