# Instantâneos do sistema

Um instantâneo é uma cópia guardada do seu sistema com a qual pode voltar a arrancar quando algo se parte. O Omarchy cria um automaticamente antes de cada atualização, por isso uma atualização que corra mal nunca está a mais do que um reinício de distância de ser desfeita. Pode criar o seu a qualquer momento com `omarchy snapshot create`.

Um instantâneo abrange o sistema, não os seus próprios ficheiros. Repõe o sistema de ficheiros raiz, que é onde vivem o sistema operativo e os seus pacotes, mas não `/home`. Por isso, é a solução para uma atualização do sistema que correu mal, e não uma forma de recuperar ficheiros pessoais perdidos. Para esses, precisa de uma cópia de segurança sua: veja [os instantâneos não são cópias de segurança](#snapshots-are-not-backups).

## Que gestor de arranque tem?

O gestor de arranque é o pequeno programa que arranca o Omarchy quando a máquina liga, e é também onde os instantâneos são listados no arranque. O Omarchy usa um de dois, e os passos diferem. Execute `omarchy boot backend` para ver qual tem:

| Imprime | Tem | Encontrado em |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Novas instalações UEFI |
| `limine` | Limine | Instalações mais antigas, máquinas BIOS e Macs Intel |

## Com o systemd-boot

1. **Arranque com o instantâneo.** Escolha _System > Snapshots_ no menu do Omarchy (`Super + Space`) e escolha o instantâneo com que quer arrancar. A máquina reinicia uma vez com ele. Se o sistema não arrancar o suficiente para isso, mantenha premida a tecla `Space` enquanto a máquina arranca para ver o menu de arranque, onde todos os instantâneos estão listados do mais recente para o mais antigo, com a sua versão do Omarchy e a data.
2. **Experimente-o.** Um instantâneo arranca com uma camada temporária por cima, por isso pode usá-lo normalmente, mas tudo o que alterar desaparece no reinício seguinte.
3. **Torne-o no seu sistema.** Clique na notificação que aparece quando inicia sessão, escolha _System > Snapshots > Restore This Snapshot_, ou execute `omarchy snapshot restore`. A reposição acontece enquanto a máquina reinicia.

O sistema tal como estava antes da reposição permanece no menu de arranque como _Before restore_, e `omarchy snapshot restore backup` repõe-no.

A partir do terminal:

| Comando | O que faz |
| --- | --- |
| `omarchy snapshot list` | Lista os instantâneos com que pode arrancar |
| `omarchy snapshot boot 12` | Reinicia uma vez com o instantâneo 12 |
| `omarchy snapshot restore 12` | Torna o instantâneo 12 no sistema no reinício seguinte |
| `omarchy snapshot restore --cancel` | Muda de ideias antes desse reinício |

## Com o Limine

1. **Abra o menu de arranque.** Fica oculto por omissão, por isso prima qualquer tecla assim que o Limine arrancar para o mostrar.
2. **Arranque com o instantâneo.** Escolha o instantâneo com que quer arrancar com base na data e na versão. A versão do Omarchy na altura do instantâneo é mostrada no canto inferior esquerdo.

![O menu de arranque do Limine com uma lista de instantâneos datados sob Omarchy](images/snapshots-bootloader.webp)

3. **Torne-o no seu sistema.** Assim que iniciar sessão, surge uma notificação a dizer-lhe que está num instantâneo de arranque. Clique nela para iniciar a reposição, ou execute `omarchy snapshot restore`.

![Uma notificação a dizer que está num instantâneo e que deve repô-lo antes de reiniciar](images/snapshots-restore.webp)

Uma instalação com Limine passa para systemd-boot quando executa _Setup > Security > Secure Boot_ (veja [Secure Boot](49-security.md#secure-boot)). Essa mudança não pode ser desfeita e apaga os instantâneos criados antes dela, por isso certifique-se primeiro de que não precisa de nenhum deles.

## O que uma reposição não toca

Como `/home` não é reposto, duas coisas podem surpreendê-lo depois de uma reposição:

- **O seu diretório `~/.config` é mantido tal como está.** Se estiver a voltar a uma versão anterior de uma biblioteca ou de uma aplicação que guarda os seus ficheiros de configuração num formato mais recente, terá de resolver isso manualmente.
- **O registo do Omarchy das migrações que já foram executadas também é mantido.** Vive no seu diretório pessoal, por isso as migrações que foram executadas depois de o instantâneo ter sido criado permanecem marcadas como concluídas, mesmo que as alterações que fizeram ao sistema de ficheiros raiz tenham sido revertidas, e o próximo `omarchy update` não as voltará a executar. Por isso, se atualizar outra vez depois de uma reposição e ainda faltar algo que uma atualização anterior tinha configurado, essa é a razão provável.

## Os instantâneos não são cópias de segurança

Os instantâneos protegem o sistema, não o seu trabalho. Não incluem o seu diretório pessoal e vivem no mesmo disco que tudo o resto, por isso não conseguem recuperar um ficheiro que apagou e desaparecem se o disco morrer ou se o portátil for roubado. O Omarchy não faz cópias de segurança dos seus ficheiros por si. Tem de escolher uma forma e configurá-la.

As coisas que vale a pena guardar estão todas no seu diretório pessoal: os seus documentos, imagens e projetos, as suas definições em `~/.config` e as suas chaves em `~/.ssh`. Três formas fáceis de guardar uma segunda cópia:

- **Sincronizar com a nuvem.** Instale o Dropbox com _Install > Service > Dropbox_ e guarde os seus documentos na pasta dele. Veja [aplicações e serviços comerciais](22-commercial-apps-services.md).
- **Copiar para um disco externo.** Ligue-o e veja onde aparece no Files. Se for montado em `/run/media/$USER/Backup`, execute `rsync -a ~/ "/run/media/$USER/Backup/home/"`. As execuções posteriores copiam os ficheiros alterados e mantêm os ficheiros que apagou do portátil. Use um disco encriptado se estiver a copiar ficheiros sensíveis, como chaves SSH.
- **Copiar para outra máquina.** O mesmo `rsync` funciona por SSH: `rsync -a ~/Work/ nas:Work/`. Para uma pasta que quer manter espelhada continuamente enquanto trabalha, veja `rsw` em [funções da shell](28-shell-functions.md).

O código está mais seguro quando é enviado para um remoto git. Para saber que ficheiros de definições são seus para guardar, veja [dotfiles](44-dotfiles.md).

Seja qual for a que escolher, uma cópia de segurança que anda na mesma mochila que o portátil só cobre metade do que pode correr mal.
