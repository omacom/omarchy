# Snapshots do sistema

Um snapshot é uma cópia salva do seu sistema para a qual você pode voltar a inicializar quando algo quebra. O Omarchy cria um automaticamente antes de cada atualização, então uma atualização ruim nunca está a mais de uma reinicialização de distância de ser desfeita. Você pode criar o seu a qualquer momento com `omarchy snapshot create`.

Um snapshot cobre o sistema, não seus próprios arquivos. Ele traz de volta o sistema de arquivos raiz, que é onde vivem o sistema operacional e seus pacotes, mas não `/home`. Então é a correção para uma atualização de sistema quebrada, e não uma forma de recuperar arquivos pessoais perdidos. Para esses você precisa de um backup próprio: veja [snapshots não são backups](#snapshots-are-not-backups).

## Qual bootloader você tem?

O bootloader é o pequeno programa que inicia o Omarchy quando a máquina liga, e é também onde os snapshots são listados na inicialização. O Omarchy usa um de dois, e os passos diferem. Execute `omarchy boot backend` para ver qual você tem:

| Ele imprime | Você tem | Encontrado em |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Novas instalações UEFI |
| `limine` | Limine | Instalações mais antigas, máquinas BIOS e Macs Intel |

## Com systemd-boot

1. **Inicialize o snapshot.** Escolha _System > Snapshots_ no menu do Omarchy (`Super + Space`) e escolha o snapshot no qual você quer inicializar. A máquina reinicia nele uma vez. Se o sistema não iniciar o suficiente para isso, segure `Space` enquanto a máquina inicia para ver o menu de inicialização, onde cada snapshot é listado do mais novo para o mais antigo com sua versão do Omarchy e data.
2. **Experimente.** Um snapshot inicializa com uma camada temporária por cima, então você pode usá-lo normalmente, mas tudo o que você alterar desaparece na próxima reinicialização.
3. **Torne-o seu sistema.** Clique na notificação que aparece quando você faz login, escolha _System > Snapshots > Restore This Snapshot_, ou execute `omarchy snapshot restore`. A restauração acontece enquanto a máquina reinicia.

O sistema como era antes da restauração permanece no menu de inicialização como _Before restore_, e `omarchy snapshot restore backup` o traz de volta.

Pelo terminal:

| Comando | O que ele faz |
| --- | --- |
| `omarchy snapshot list` | Lista os snapshots que você pode inicializar |
| `omarchy snapshot boot 12` | Reinicia no snapshot 12 uma vez |
| `omarchy snapshot restore 12` | Torna o snapshot 12 o sistema na próxima reinicialização |
| `omarchy snapshot restore --cancel` | Muda de ideia antes dessa reinicialização |

## Com Limine

1. **Abra o menu de inicialização.** Ele fica oculto por padrão, então pressione qualquer tecla assim que o Limine iniciar para exibi-lo.
2. **Inicialize o snapshot.** Escolha o snapshot no qual você quer inicializar com base na data e na versão. A versão do Omarchy no momento do snapshot é mostrada no canto inferior esquerdo.

![O menu de inicialização do Limine com uma lista de snapshots datados sob Omarchy](images/snapshots-bootloader.webp)

3. **Torne-o seu sistema.** Depois que você faz login, uma notificação aparece informando que você está em um snapshot inicializável. Clique nela para iniciar a restauração, ou execute `omarchy snapshot restore`.

![Uma notificação dizendo que você está em um snapshot e deve restaurá-lo antes de reiniciar](images/snapshots-restore.webp)

Uma instalação com Limine muda para systemd-boot quando você executa _Setup > Security > Secure Boot_ (veja [Secure Boot](49-security.md#secure-boot)). Essa mudança não pode ser desfeita e apaga os snapshots criados antes dela, então certifique-se primeiro de que você não precisa de nenhum deles.

## O que uma restauração não toca

Como `/home` não é revertido, duas coisas podem surpreender você depois de uma restauração:

- **Seu diretório `~/.config` é mantido como está.** Se você está voltando para uma versão anterior de uma biblioteca ou aplicativo que armazena seus arquivos de configuração em um formato mais novo, você terá que resolver isso manualmente.
- **O registro do Omarchy de quais migrações foram executadas também é mantido.** Ele vive no seu diretório home, então migrações que foram executadas depois que o snapshot foi criado permanecem marcadas como concluídas, mesmo que as alterações que elas fizeram no sistema de arquivos raiz tenham sido revertidas, e o próximo `omarchy update` não as executará de novo. Então, se você atualizar de novo depois de uma restauração e algo que uma atualização anterior tinha configurado ainda estiver faltando, essa é a razão provável.

## Snapshots não são backups

Snapshots protegem o sistema, não seu trabalho. Eles não incluem seu diretório home, e vivem no mesmo drive que todo o resto, então não podem trazer de volta um arquivo que você apagou, e desaparecem se o drive morrer ou o laptop for roubado. O Omarchy não faz backup dos seus arquivos por você. Você tem que escolher uma forma e configurá-la.

As coisas que vale a pena guardar estão todas no seu diretório home: seus documentos, fotos e projetos, suas configurações em `~/.config`, e suas chaves em `~/.ssh`. Três formas fáceis de manter uma segunda cópia:

- **Sincronize com a nuvem.** Instale o Dropbox com _Install > Service > Dropbox_ e mantenha seus documentos na pasta dele. Veja [aplicativos e serviços comerciais](22-commercial-apps-services.md).
- **Copie para um drive externo.** Conecte-o e verifique onde ele aparece em Files. Se ele montar em `/run/media/$USER/Backup`, execute `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Execuções posteriores copiam arquivos alterados e mantêm arquivos que você apagou do laptop. Use um drive criptografado se você estiver copiando arquivos sensíveis, como chaves SSH.
- **Copie para outra máquina.** O mesmo `rsync` funciona via SSH: `rsync -a ~/Work/ nas:Work/`. Para uma pasta que você quer espelhada continuamente enquanto trabalha, veja `rsw` em [funções do shell](28-shell-functions.md).

Código fica mais seguro enviado para um remoto git. Para saber quais arquivos de configurações são seus para guardar, veja [dotfiles](44-dotfiles.md).

Qualquer que você escolha, um backup que fica na mesma mochila que o laptop só cobre metade do que pode dar errado.
