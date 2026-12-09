# Atualizações

Uma única entrada de menu mantém tudo atualizado: _Atualizar > Omarchy_ no menu do Omarchy (`Super + Space`), ou `omarchy update` no terminal. Atualiza o próprio Omarchy e todos os pacotes do sistema, e cria primeiro um [snapshot](48-system-snapshots.md), para que nunca esteja a mais de um reinício de distância de desfazer uma atualização problemática.

Quando sai uma nova versão, aparece um ícone de seta circular à direita do seu relógio. Clique nele e o processo de atualização começará.

![O ícone de atualização junto ao relógio na barra superior](images/update-available.webp)

### O que faz uma atualização

O próprio Omarchy está instalado como pacotes normais do pacman (o pacman é o gestor de pacotes do Arch) a partir do [Repositório de Pacotes do Omarchy](https://github.com/omacom-io/omarchy-pkgs). Uma atualização:

1. Cria um snapshot do sistema tal como ele está.
2. Instala [a versão mais recente do Omarchy](https://github.com/omacom/omarchy/releases) e atualiza todos os pacotes do sistema a partir do [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror).
3. Executa as migrações pendentes, os pequenos scripts que põem a sua configuração existente em sintonia com a nova versão.
4. Atualiza pacotes do [AUR](https://aur.archlinux.org/), se tiver instalado algum.

### Não atualize diretamente com o pacman ou o yay

Se já conhece o Arch, pode sentir-se tentado a executar simplesmente `pacman -Syu` ou `yay -Syu` por si. Mas então perderia o snapshot, as migrações e as atualizações de configuração que o Omarchy executa juntamente com os novos pacotes. É por isso que o Omarchy impede uma atualização direta do sistema e o encaminha antes para `omarchy update`. (Se sabe mesmo o que está a fazer, a proteção dir-lhe-á como contorná-la para uma única transação.)

### Reverter atualizações problemáticas

Se tiver um problema depois de uma atualização, reverta o sistema para o snapshot criado imediatamente antes dela. Escolha _Sistema > Snapshots_ no menu do Omarchy, ou mantenha premida a tecla `Space` enquanto a máquina arranca, e escolha o snapshot anterior à atualização. Nas instalações mais antigas que arrancam com o Limine, prima qualquer tecla quando o Limine estiver a arrancar e escolha lá o snapshot. Consulte [snapshots do sistema](48-system-snapshots.md) para ver o procedimento completo, incluindo o que fazer quando a máquina nem sequer arranca.

Se forem os seus ficheiros de configuração que estão avariados e não a atualização, consulte [repor os valores predefinidos](44-dotfiles.md#resetting-to-the-defaults).

### Atualizações de firmware

Os seus pacotes não são a única coisa que fica desatualizada. Muitos portáteis e periféricos disponibilizam firmware da BIOS, do SSD e da estação de ancoragem através do Linux Vendor Firmware Service, e _Atualizar > Firmware_ no menu do Omarchy vai buscar e instala o que o seu hardware tiver à espera. Instala o `fwupd` na primeira vez que o executar. Muito firmware só pode ser escrito durante um reinício, por isso não se surpreenda se lhe for pedido um.

Quando precisar de alterar uma definição na própria BIOS, mantenha premida a tecla `Alt` no menu do sistema (`Super + Escape`) e _Reiniciar_ transforma-se em _Reiniciar para a BIOS_, que reinicia diretamente para a configuração do firmware sem ter de apanhar a tecla certa no arranque. A partir do terminal, é `omarchy system firmware`.

### Quatro canais

Um canal decide quão recentes são as suas atualizações. A maioria das pessoas deve manter-se no stable.

| Canal | O que recebe | Para quem é |
| --- | --- | --- |
| stable | As [versões oficiais](https://github.com/omacom/omarchy/releases/), mais o [mirror Arch estável do Omarchy](https://github.com/omacom-io/omarchy-mirror), que vai um mês atrás dos pacotes Arch mais recentes, para que as novas incompatibilidades sejam detetadas antes de lhe causarem problemas | Toda a gente. As novas instalações começam aqui (edge no Apple Silicon, onde pode escolher stable em _Atualizar > Canal_). |
| RC | A release candidate da próxima versão principal, para validação final | Qualquer pessoa que queira ajudar no polimento final. Venha conviver no #omarchy-release-candidates no Discord. |
| edge | As compilações de desenvolvimento mais recentes do Omarchy e os pacotes Arch mais recentes assim que ficam disponíveis | Pessoas com experiência em Linux que sabem como recuperar um sistema com problemas e querem ajudar a detetar problemas cedo. |
| dev | O Omarchy ligado diretamente a um checkout git do código fonte em `~/omarchy`, combinado com os pacotes edge | Utilizadores de Linux experientes a trabalhar diretamente no Omarchy e dispostos a tolerar falhas. |

Mude de canal com _Atualizar > Canal_ no menu do Omarchy, ou `omarchy channel set <stable|rc|edge|dev>` no terminal, com `omarchy channel current` para ver onde está.

### Mudar de kernel

O kernel é o núcleo do Linux, a parte que fala com o seu hardware. O Omarchy arranca com o seu próprio kernel `linux-omarchy`, mas pode manter outros instalados ao lado dele, como o kernel `linux` padrão do Arch ou uma compilação experimental que esteja a testar.

Quando há mais do que um, _Atualizar > Kernel_ no menu do Omarchy lista-os com um visto junto àquele que arranca por predefinição. Escolha outro, introduza a sua palavra-passe uma vez e ele arrancará após o próximo reinício. Os outros kernels mantêm-se no menu de arranque, por isso pode continuar a escolher um manualmente se a nova predefinição lhe der problemas.

No terminal:

- `omarchy kernel` mostra a predefinição atual.
- `omarchy kernel list` mostra o que está instalado.
- `omarchy kernel set <kernel>` muda.
