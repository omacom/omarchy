# Atualizações

Um único item de menu mantém tudo atualizado: _Atualizar > Omarchy_ no menu do Omarchy (`Super + Space`), ou `omarchy update` no terminal. Ele atualiza o próprio Omarchy e todos os pacotes do sistema, e tira um [snapshot](48-system-snapshots.md) antes, assim uma atualização ruim nunca está a mais de uma reinicialização de distância de ser desfeita.

Quando uma nova versão é lançada, um ícone de seta circular aparece à direita do seu relógio. Clique nele e o processo de atualização começará.

![O ícone de atualização ao lado do relógio na barra superior](images/update-available.webp)

### O que uma atualização faz

O próprio Omarchy é instalado como pacotes comuns do pacman (o pacman é o gerenciador de pacotes do Arch) a partir do [Repositório de Pacotes do Omarchy](https://github.com/omacom-io/omarchy-pkgs). Uma atualização:

1. Tira um snapshot do sistema como ele está.
2. Instala [a versão mais recente do Omarchy](https://github.com/omacom/omarchy/releases) e atualiza todos os pacotes do sistema a partir do [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror).
3. Executa quaisquer migrações pendentes, os pequenos scripts que colocam sua configuração existente em sintonia com a nova versão.
4. Atualiza pacotes do [AUR](https://aur.archlinux.org/), se você tiver instalado algum.

### Não atualize direto com o pacman ou o yay

Se você já conhece o Arch, pode ficar tentado a simplesmente executar `pacman -Syu` ou `yay -Syu` por conta própria. Mas aí você perderia o snapshot, as migrações e as atualizações de configuração que o Omarchy executa junto com os novos pacotes. É por isso que o Omarchy impede uma atualização direta do sistema e indica `omarchy update` no lugar. (Se você realmente sabe o que está fazendo, a proteção dirá como contorná-la para uma única transação.)

### Revertendo atualizações ruins

Se tiver um problema depois de uma atualização, reverta o sistema para o snapshot tirado logo antes dela. Escolha _Sistema > Snapshots_ no menu do Omarchy, ou segure `Space` enquanto a máquina inicia, e escolha o snapshot de antes da atualização. Em instalações mais antigas que inicializam com o Limine, pressione qualquer tecla quando o Limine iniciar e escolha o snapshot lá. Veja [snapshots do sistema](48-system-snapshots.md) para o procedimento completo, incluindo o que fazer quando a máquina não inicia de jeito nenhum.

Se o problema estiver nos seus arquivos de configuração, e não na atualização, veja [restaurar os padrões](44-dotfiles.md#resetting-to-the-defaults).

### Atualizações de firmware

Seus pacotes não são a única coisa que fica desatualizada. Muitos laptops e periféricos distribuem firmware de BIOS, SSD e dock pelo Linux Vendor Firmware Service, e _Atualizar > Firmware_ no menu do Omarchy buscará e instalará o que estiver esperando pelo seu hardware. Ele instala o `fwupd` na primeira vez que você o executa. Muitos firmwares só podem ser gravados durante uma reinicialização, então não se surpreenda se pedirem uma.

Quando precisar mudar uma configuração na própria BIOS, segure `Alt` no menu do sistema (`Super + Escape`) e _Reiniciar_ vira _Reiniciar para a BIOS_, que reinicia direto para a configuração do firmware, sem precisar acertar a tecla certa na inicialização. No terminal, é `omarchy system firmware`.

### Quatro canais

Um canal decide quão recentes são suas atualizações. A maioria das pessoas deve ficar no stable.

| Canal | O que você recebe | Para quem é |
| --- | --- | --- |
| stable | As [versões oficiais](https://github.com/omacom/omarchy/releases/), mais o [mirror Arch estável do Omarchy](https://github.com/omacom-io/omarchy-mirror), que fica um mês atrás dos pacotes mais recentes do Arch para que novas incompatibilidades sejam detectadas antes de causarem problemas para você | Todo mundo. Novas instalações começam aqui (edge no Apple Silicon, onde você pode escolher stable em _Atualizar > Canal_). |
| RC | O candidato a lançamento da próxima grande versão, para validação final | Qualquer pessoa que queira ajudar no acabamento final. Venha conversar em #omarchy-release-candidates no Discord. |
| edge | As compilações de desenvolvimento mais recentes do Omarchy, e os pacotes mais recentes do Arch assim que ficam disponíveis | Pessoas com experiência em Linux que sabem como recuperar um sistema com problemas e querem ajudar a detectar problemas cedo. |
| dev | O Omarchy ligado diretamente a um checkout git do código-fonte em `~/omarchy`, combinado com os pacotes edge | Usuários experientes de Linux trabalhando diretamente no Omarchy e dispostos a tolerar quebras. |

Alterne entre canais usando _Atualizar > Canal_ no menu do Omarchy, ou `omarchy channel set <stable|rc|edge|dev>` no terminal, com `omarchy channel current` para ver onde você está.

### Trocando de kernel

O kernel é o núcleo do Linux, a parte que conversa com o seu hardware. O Omarchy inicializa com seu próprio kernel `linux-omarchy`, mas você pode manter outros instalados ao lado dele, como o kernel `linux` padrão do Arch ou uma compilação experimental que você esteja testando.

Quando há mais de um, _Atualizar > Kernel_ no menu do Omarchy lista todos eles com uma marca ao lado daquele que inicializa por padrão. Escolha outro, digite sua senha uma vez, e ele inicializará após a próxima reinicialização. Os outros kernels permanecem no menu de inicialização, então você ainda pode escolher um manualmente se o novo padrão der problema.

No terminal:

- `omarchy kernel` mostra o padrão atual.
- `omarchy kernel list` mostra o que está instalado.
- `omarchy kernel set <kernel>` troca.
