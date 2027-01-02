# Instantâneos do Sistema

Um instantâneo é uma cópia guardada do seu sistema para a qual pode voltar a arrancar quando algo se avaria. O Omarchy cria um automaticamente antes de cada atualização, por isso uma atualização com problemas nunca está a mais de um reinício de distância de ser desfeita. Pode criar o seu a qualquer momento com `omarchy snapshot create`.

Um instantâneo abrange o sistema, não os seus ficheiros pessoais. Repõe o sistema de ficheiros raiz, que é onde vivem o sistema operativo e os seus pacotes, mas não `/home`. Por isso, é a solução para uma atualização do sistema com problemas, e não uma forma de recuperar ficheiros pessoais perdidos. Para isso, precisa de uma cópia de segurança feita por si: consulte [os instantâneos não são cópias de segurança](#snapshots-are-not-backups).

## Que bootloader tem?

O bootloader é o pequeno programa que inicia o Omarchy quando o computador é ligado, e é também onde os instantâneos são listados no arranque. O Omarchy utiliza um de dois, e os passos diferem. Execute `omarchy boot backend` para ver qual tem:

| O que imprime | O que tem | Encontrado em |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Novas instalações UEFI |
| `limine` | Limine | Instalações mais antigas, máquinas BIOS e Macs Intel |

## Com systemd-boot

1. **Arranque a partir do instantâneo.** Escolha _System > Snapshots_ no menu do Omarchy (`Super + Space`) e escolha o instantâneo a partir do qual quer arrancar. O computador arranca a partir dele uma única vez. Se o sistema não arrancar o suficiente para isso, mantenha premida a tecla `Space` enquanto o computador arranca para ver o menu de arranque, onde cada instantâneo aparece listado do mais recente para o mais antigo, com a respetiva versão do Omarchy e data.
2. **Experimente-o.** Um instantâneo arranca com uma camada temporária por cima, por isso pode utilizá-lo normalmente, mas tudo o que alterar desaparece no próximo reinício.
3. **Torne-o no seu sistema.** Clique na notificação que aparece quando inicia sessão, escolha _System > Snapshots > Restore This Snapshot_, ou execute `omarchy snapshot restore`. O restauro acontece enquanto o computador reinicia.

O sistema tal como estava antes do restauro permanece no menu de arranque como _Before restore_, e `omarchy snapshot restore backup` repõe-no.

A partir do terminal:

| Comando | O que faz |
| --- | --- |
| `omarchy snapshot list` | Lista os instantâneos a partir dos quais pode arrancar |
| `omarchy snapshot boot 12` | Reinicia uma vez a partir do instantâneo 12 |
| `omarchy snapshot restore 12` | Torna o instantâneo 12 no sistema no próximo reinício |
| `omarchy snapshot restore --cancel` | Muda de ideias antes desse reinício |

## Com Limine

1. **Abra o menu de arranque.** Permanece oculto por predefinição, por isso prima qualquer tecla assim que o Limine arrancar para o mostrar.
2. **Arranque a partir do instantâneo.** Escolha o instantâneo a partir do qual quer arrancar com base na data e na versão. A versão do Omarchy à data do instantâneo é mostrada no canto inferior esquerdo.

   ![O menu de arranque do Limine com uma lista de instantâneos datados sob Omarchy](images/snapshots-bootloader.webp)

3. **Torne-o no seu sistema.** Quando tiver iniciado sessão, surge uma notificação a dizer-lhe que está num instantâneo de arranque. Clique nela para iniciar o restauro, ou execute `omarchy snapshot restore`.

   ![Uma notificação a dizer que está num instantâneo e que deve restaurá-lo antes de reiniciar](images/snapshots-restore.webp)

Uma instalação com Limine passa para systemd-boot quando executa _Setup > Security > Secure Boot_ (consulte [Secure Boot](49-security.md#secure-boot)). Essa mudança não pode ser anulada e elimina os instantâneos criados antes dela, por isso certifique-se primeiro de que não precisa de nenhum deles.

## O que um restauro não altera

Como `/home` não é revertido, duas coisas podem surpreendê-lo após um restauro:

- **O seu diretório `~/.config` é mantido tal como está.** Se estiver a reverter para uma versão anterior de uma biblioteca ou aplicação que guarda os seus ficheiros de configuração num formato mais recente, terá de resolver isso manualmente.
- **O registo do Omarchy sobre quais as migrações que já foram executadas também é mantido.** Vive no seu diretório pessoal, por isso as migrações executadas depois de o instantâneo ter sido criado permanecem marcadas como concluídas, mesmo que as alterações que fizeram ao sistema de ficheiros raiz tenham sido revertidas, e a próxima `omarchy update` não as voltará a executar. Por isso, se atualizar novamente após um restauro e algo que uma atualização anterior tinha configurado continuar em falta, essa é a razão provável.

## Os instantâneos não são cópias de segurança

Os instantâneos protegem o sistema, não o seu trabalho. Não incluem o seu diretório pessoal e estão no mesmo disco que tudo o resto, por isso não conseguem recuperar um ficheiro que eliminou, e desaparecem se o disco morrer ou se o portátil for roubado. O Omarchy não faz cópias de segurança dos seus ficheiros por si. Tem de escolher uma forma e configurá-la.

As coisas que vale a pena guardar estão todas no seu diretório pessoal: os seus documentos, fotografias e projetos, as suas definições em `~/.config` e as suas chaves em `~/.ssh`. Três formas simples de manter uma segunda cópia:

- **Sincronizar para a nuvem.** Instale o Dropbox com _Install > Service > Dropbox_ e guarde os seus documentos na respetiva pasta. Consulte [aplicações e serviços comerciais](22-commercial-apps-services.md).
- **Copiar para um disco externo.** Ligue-o e veja onde aparece no Files. Se for montado em `/run/media/$USER/Backup`, execute `rsync -a ~/ "/run/media/$USER/Backup/home/"`. As execuções posteriores copiam os ficheiros alterados e mantêm os ficheiros que eliminou do portátil. Utilize um disco encriptado se estiver a copiar ficheiros sensíveis, como chaves SSH.
- **Copiar para outra máquina.** O mesmo `rsync` funciona sobre SSH: `rsync -a ~/Work/ nas:Work/`. Para uma pasta que quer espelhada continuamente enquanto trabalha, consulte `rsw` em [funções da shell](28-shell-functions.md).

O código está mais seguro quando é enviado para um remoto git. Para saber quais os ficheiros de definições que deve guardar, consulte [dotfiles](44-dotfiles.md).

Qualquer que seja a sua escolha, uma cópia de segurança que anda na mesma mala do portátil só cobre metade do que pode correr mal.
