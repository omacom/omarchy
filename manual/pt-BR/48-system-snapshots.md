# Snapshots do sistema

Um snapshot é uma cópia salva do seu sistema para a qual você pode voltar ao inicializar quando algo quebra. O Omarchy cria um automaticamente antes de cada atualização, então uma atualização ruim nunca está a mais de uma reinicialização de distância de ser desfeita. Você pode criar o seu a qualquer momento com `omarchy snapshot create`.

Um snapshot cobre o sistema, não os seus arquivos pessoais. Ele traz de volta o sistema de arquivos raiz, que é onde ficam o sistema operacional e seus pacotes, mas não `/home`. Então ele é a solução para uma atualização de sistema quebrada, e não uma forma de recuperar arquivos pessoais perdidos. Para isso, você precisa de um backup seu: veja [snapshots não são backups](#snapshots-are-not-backups).

## Qual bootloader você tem?

O bootloader é o pequeno programa que inicia o Omarchy quando a máquina é ligada, e é também onde os snapshots são listados na inicialização. O Omarchy usa um de dois, e os passos são diferentes. Execute `omarchy boot backend` para ver qual você tem:

| O que ele imprime | Você tem | Encontrado em |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Novas instalações UEFI |
| `limine` | Limine | Instalações mais antigas, máquinas BIOS e Macs Intel |

## Com systemd-boot

1. **Inicie pelo snapshot.** Escolha _System > Snapshots_ no menu do Omarchy (`Super + Space`) e escolha o snapshot pelo qual você quer inicializar. A máquina reinicia nele uma única vez. Se o sistema não iniciar o suficiente para isso, segure `Space` enquanto a máquina inicia para ver o menu de inicialização, onde cada snapshot é listado do mais novo para o mais antigo com sua versão do Omarchy e sua data.
2. **Experimente.** Um snapshot inicializa com uma camada temporária por cima, então você pode usá-lo normalmente, mas qualquer coisa que você alterar sumirá na próxima reinicialização.
3. **Transforme-o no seu sistema.** Clique na notificação que aparece quando você faz login, escolha _System > Snapshots > Restore This Snapshot_ ou execute `omarchy snapshot restore`. A restauração acontece enquanto a máquina reinicia.

O sistema como ele era antes da restauração permanece no menu de inicialização como _Before restore_, e `omarchy snapshot restore backup` o traz de volta.

Pelo terminal:

| Comando | O que ele faz |
| --- | --- |
| `omarchy snapshot list` | Lista os snapshots pelos quais você pode inicializar |
| `omarchy snapshot boot 12` | Reinicia no snapshot 12 uma única vez |
| `omarchy snapshot restore 12` | Transforma o snapshot 12 no sistema na próxima reinicialização |
| `omarchy snapshot restore --cancel` | Faz você mudar de ideia antes dessa reinicialização |

## Com Limine

1. **Abra o menu de inicialização.** Ele fica oculto por padrão, então pressione qualquer tecla assim que o Limine iniciar para exibi-lo.
2. **Inicie pelo snapshot.** Escolha o snapshot pelo qual você quer inicializar com base na data e na versão. A versão do Omarchy na época do snapshot é mostrada no canto inferior esquerdo.

   ![O menu de inicialização do Limine com uma lista de snapshots datados em Omarchy](images/snapshots-bootloader.webp)

3. **Transforme-o no seu sistema.** Depois que você fizer login, uma notificação aparece informando que você está em um snapshot inicializável. Clique nela para iniciar a restauração ou execute `omarchy snapshot restore`.

   ![Uma notificação dizendo que você está em um snapshot e deve restaurá-lo antes de reiniciar](images/snapshots-restore.webp)

Uma instalação com Limine migra para systemd-boot quando você executa _Setup > Security > Secure Boot_ (veja [Secure Boot](49-security.md#secure-boot)). Essa migração não pode ser desfeita e apaga os snapshots criados antes dela, então certifique-se primeiro de que você não precisa de nenhum deles.

## O que uma restauração não altera

Como `/home` não é revertido, duas coisas podem surpreender você depois de uma restauração:

- **Seu diretório `~/.config` é mantido como está.** Se você está voltando para uma versão anterior de uma biblioteca ou aplicativo que armazena seus arquivos de configuração em um formato mais novo, você terá que resolver isso manualmente.
- **O registro do Omarchy de quais migrações já foram executadas também é mantido.** Ele fica no seu diretório pessoal, então as migrações executadas depois que o snapshot foi criado permanecem marcadas como concluídas, mesmo que as alterações que elas fizeram no sistema de arquivos raiz tenham sido revertidas, e a próxima `omarchy update` não as executará de novo. Então, se você atualizar de novo depois de uma restauração e algo que uma atualização anterior tinha configurado ainda estiver faltando, esse é o motivo provável.

## Snapshots não são backups

Snapshots protegem o sistema, não o seu trabalho. Eles não incluem seu diretório pessoal e ficam no mesmo disco que todo o resto, então eles não podem trazer de volta um arquivo que você apagou, e somem se o disco morrer ou o laptop for roubado. O Omarchy não faz backup dos seus arquivos para você. Você precisa escolher uma forma e configurá-la.

As coisas que vale a pena manter estão todas no seu diretório pessoal: seus documentos, fotos e projetos, suas configurações em `~/.config` e suas chaves em `~/.ssh`. Três formas fáceis de manter uma segunda cópia:

- **Sincronize com a nuvem.** Instale o Dropbox com _Install > Service > Dropbox_ e mantenha seus documentos na pasta dele. Veja [apps e serviços comerciais](22-commercial-apps-services.md).
- **Copie para um disco externo.** Conecte-o e verifique onde ele aparece em Files. Se ele montar em `/run/media/$USER/Backup`, execute `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Execuções posteriores copiam os arquivos alterados e mantêm os arquivos que você apagou do laptop. Use um disco criptografado se você estiver copiando arquivos sensíveis, como chaves SSH.
- **Copie para outra máquina.** O mesmo `rsync` funciona via SSH: `rsync -a ~/Work/ nas:Work/`. Para uma pasta que você quer espelhar continuamente enquanto trabalha, veja `rsw` em [funções do shell](28-shell-functions.md).

O código fica mais seguro quando enviado para um repositório remoto git. Para saber quais arquivos de configurações são seus para manter, veja [dotfiles](44-dotfiles.md).

Seja qual for a sua escolha, um backup que fica na mesma bolsa que o laptop só cobre metade do que pode dar errado.
