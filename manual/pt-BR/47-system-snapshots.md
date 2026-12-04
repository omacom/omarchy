# Snapshots do sistema

Criamos snapshots automaticamente a cada atualização do Omarchy, mas, se você quiser criar o seu próprio, pode usar `omarchy-snapshot create`.

Como você inicializa e restaura um snapshot depende do carregador de boot com o qual sua máquina inicia. Novas instalações UEFI usam systemd-boot; instalações mais antigas, máquinas BIOS e Macs Intel usam Limine. `omarchy-boot-backend` informa qual deles você tem. Uma instalação mais antiga passa para systemd-boot quando você executa _Configuração > Segurança > Secure Boot_ (veja [Secure Boot](48-security.md#secure-boot)). Essa mudança não pode ser desfeita e apaga os snapshots criados antes dela, então verifique primeiro se você não precisa de nenhum deles.

## Com systemd-boot

Escolha _Sistema > Snapshots_ no menu do Omarchy e selecione o snapshot no qual você quer inicializar. A máquina reinicia nele uma única vez. Ou segure Space enquanto a máquina inicia para ver o menu de boot, onde todos os snapshots são listados do mais novo para o mais antigo, com sua versão do Omarchy e data.

Um snapshot inicializa com uma camada temporária por cima, então você pode usá-lo normalmente, mas tudo o que você alterar desaparece na próxima reinicialização. Para mantê-lo, torne-o o seu sistema: clique na notificação que aparece quando você faz login, escolha _Sistema > Snapshots > Restaurar Este Snapshot_ ou execute `omarchy-snapshot restore`. A restauração acontece enquanto a máquina reinicia. O sistema como ele estava antes permanece no menu de boot como _Antes da restauração_, e `omarchy-snapshot restore backup` o traz de volta.

Pelo terminal:

- `omarchy-snapshot list` lista os snapshots nos quais você pode inicializar;
- `omarchy-snapshot boot 12` reinicia no snapshot 12 uma única vez;
- `omarchy-snapshot restore 12` torna o snapshot 12 o sistema na próxima reinicialização, e `omarchy-snapshot restore --cancel` faz você mudar de ideia antes dessa reinicialização.

## Com Limine

Para inicializar e restaurar um snapshot, você o seleciona no carregador de boot Limine. O menu de boot fica oculto por padrão, então pressione qualquer tecla assim que o Limine iniciar para exibi-lo.

Nessa tela, escolha o snapshot no qual você quer inicializar com base na data e na versão. A versão do Omarchy no momento do snapshot pode ser vista no canto inferior esquerdo.

 ![snapshots-bootloader](images/snapshots-bootloader.webp)

Quando você chegar lá dentro, uma notificação vai aparecer avisando que você está em um snapshot inicializável e, se você clicar nela, iniciará o processo de restauração. Como alternativa, você pode utilizar `omarchy-snapshot restore`.

 ![snapshots-restore](images/snapshots-restore.webp)

## O que uma restauração cobre

Uma restauração traz de volta o seu sistema de arquivos raiz, mas não o seu `/home`. Então ela funciona para reverter uma atualização de sistema com problema, mas não para recuperar arquivos pessoais perdidos.

Isso também significa que o seu diretório `~/.config` é mantido exatamente como está. Então, se você estiver voltando para uma versão anterior de uma biblioteca ou aplicativo que armazena arquivos de configuração em um novo formato, terá que resolver isso manualmente.

O mesmo vale para o próprio registro do Omarchy de quais migrações já foram executadas: ele fica no seu diretório home, então sobrevive à restauração. Migrações executadas depois que o snapshot foi criado continuam marcadas como concluídas, mesmo que as alterações que elas fizeram no sistema de arquivos raiz tenham sido revertidas, e a próxima `omarchy update` não as executará de novo. Então, se você atualizar novamente depois de uma restauração e algo que uma atualização anterior tinha configurado ainda estiver faltando, esse é o motivo provável.
