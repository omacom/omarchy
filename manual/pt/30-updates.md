# Atualizações

O Omarchy e os teus pacotes são mantidos atualizados através de _Atualizar > Omarchy_ no menu do Omarchy (`Super + Space`).

O próprio Omarchy é instalado como pacotes pacman normais a partir do [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs), por isso uma atualização instala [a versão mais recente do Omarchy](https://github.com/omacom/omarchy/releases), executa quaisquer migrações pendentes para deixar o teu sistema sincronizado com a versão mais recente e atualiza todos os pacotes do sistema a partir do [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror) e do [AUR](https://aur.archlinux.org/) (se tiveres instalado algum pacote AUR).

Quando forem lançadas novas versões, vai aparecer um ícone de seta circular à direita do teu relógio. Clica nele e o processo de atualização vai começar.

![update-available](images/update-available.webp)

### Quatro canais

O Omarchy é atualizado através de quatro canais: stable, RC, edge e dev. As novas instalações começam no canal stable (edge no Apple Silicon, onde podes escolher stable em _Atualizar > Canal_), que acompanha os [lançamentos oficiais](https://github.com/omacom/omarchy/releases/), bem como o [mirror estável do Omarchy Arch](https://github.com/omacom-io/omarchy-mirror) que está um mês atrás do mais recente, para podermos detetar quaisquer novas incompatibilidades que exijam alterações de configuração antes de causarem problemas às pessoas.

Mas se quiseres ajudar a detetar esses potenciais problemas, podes usar o canal edge. Isso vai manter os teus pacotes Omarchy a acompanhar as compilações de desenvolvimento mais recentes e permite-te atualizar para os pacotes Arch mais recentes assim que estiverem disponíveis. Só deves fazer isto se tiveres experiência com Linux e souberes como recuperar um sistema com problemas.

Antes de qualquer novo lançamento importante, vamos estar a fazer a validação final com o canal RC. Se estiveres interessado em ajudar nos retoques finais, aparece em #omarchy-release-candidates no Discord.

Por fim, há o canal dev, que liga o Omarchy diretamente a um checkout git do código-fonte em `~/omarchy`, combinado com os pacotes edge. Só deves usar este canal se fores um utilizador de Linux experiente, estiveres a trabalhar diretamente no Omarchy e estiveres disposto a tolerar falhas.

Podes alternar entre canais através de _Atualizar > Canal_ no menu do Omarchy (ou `omarchy channel set <stable|rc|edge|dev>` no terminal, com `omarchy channel current` para veres onde estás).

### Mudar de kernel

O Omarchy arranca com o seu próprio kernel `linux-omarchy`, mas podes manter outros instalados ao lado dele, como o kernel `linux` padrão do Arch ou uma compilação experimental que estejas a testar. Quando houver mais do que um, _Atualizar > Kernel_ no menu do Omarchy lista-os com um visto junto daquele que arranca por predefinição. Escolhe outro, introduz a tua palavra-passe uma vez e ele vai arrancar após o próximo reinício. Os outros kernels continuam no menu de arranque, por isso ainda podes escolher um manualmente se o novo predefinido te der problemas. No terminal, é `omarchy kernel` para veres o predefinido atual, `omarchy kernel list` para veres o que está instalado e `omarchy kernel set <kernel>` para mudares.

### Atualizações de firmware

Os teus pacotes não são a única coisa que fica desatualizada. Muitos portáteis e periféricos disponibilizam firmware de BIOS, SSD e dock através do Linux Vendor Firmware Service, e _Atualizar > Firmware_ no menu do Omarchy vai buscar e instalar o que o teu hardware tiver à espera. Instala o `fwupd` da primeira vez que o executares. Muito firmware só pode ser escrito durante um reinício, por isso não te surpreendas se te for pedido um.

Quando precisares de alterar uma definição na própria BIOS, mantém premido `Alt` no menu do sistema (`Super + Escape`) e _Reiniciar_ transforma-se em _Reiniciar para a BIOS_, que reinicia diretamente para a configuração do firmware sem teres de apanhar a tecla certa no arranque. A partir do terminal, é `omarchy system firmware`.

### Aviso sobre atualizações diretas com pacman/yay

Se já conheces o Arch, podes sentir-te tentado a executar simplesmente `pacman -Syu` ou `yay -Syu` por ti próprio, mas se o fizeres, vais perder o snapshot, as migrações e as atualizações de configuração que o Omarchy executa juntamente com os novos pacotes. É por isso que o Omarchy vai mesmo impedir uma atualização direta do sistema e encaminhar-te para `omarchy update`. (Se souberes mesmo o que estás a fazer, a proteção vai indicar-te como contorná-la para uma única transação.)

### Reverter atualizações com problemas

Se alguma vez tiveres um problema depois de fazeres uma atualização, podes reverter o teu sistema para o snapshot criado antes da atualização. Nas novas instalações, escolhe _Sistema > Snapshots_ no menu do Omarchy, ou mantém premida a tecla `Space` enquanto a máquina arranca, e escolhe o snapshot anterior à atualização. Nas instalações mais antigas que arrancam com Limine, prime qualquer tecla quando o Limine estiver a arrancar e escolhe o snapshot aí. Consulta [snapshots do sistema](47-system-snapshots.md) para tornares um snapshot novamente o teu sistema.

![bootloader](images/bootloader.webp)

Se, de alguma forma, os teus ficheiros de configuração tiverem sido corrompidos, também podes fazer uma reinstalação do Omarchy com `omarchy reinstall` no terminal. Isto vai reinstalar todos os pacotes predefinidos do Omarchy, colocar-te no stable (edge no Apple Silicon) e fazer downgrade de quaisquer pacotes demasiado recentes, e repor todos os ficheiros de configuração. Tem em atenção que todas as alterações de configuração de utilizador que fizeste aos padrões do Omarchy vão ser substituídas ao fazeres isto!
