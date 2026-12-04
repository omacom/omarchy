# Instantâneos do sistema

Criamos instantâneos automaticamente em cada atualização do Omarchy, mas, se quiser criar um seu, pode utilizar `omarchy-snapshot create`.

A forma como arranca e restaura um instantâneo depende do gestor de arranque com que a sua máquina inicia. As instalações UEFI novas utilizam o systemd-boot; as instalações mais antigas, as máquinas BIOS e os Macs Intel utilizam o Limine. `omarchy-boot-backend` diz-lhe qual é o seu. Uma instalação mais antiga passa para o systemd-boot quando executa _Configuração > Segurança > Secure Boot_ (ver [Secure Boot](48-security.md#secure-boot)). Essa mudança não pode ser anulada e apaga os instantâneos criados antes dela, por isso certifique-se primeiro de que não precisa de nenhum deles.

## Com o systemd-boot

Escolha _Sistema > Instantâneos_ no menu do Omarchy e selecione o instantâneo em que pretende arrancar. A máquina reinicia nesse instantâneo uma vez. Em alternativa, mantenha premida a tecla Space enquanto a máquina arranca para ver o menu de arranque, onde todos os instantâneos estão listados do mais recente para o mais antigo, com a respetiva versão do Omarchy e data.

Um instantâneo arranca com uma camada temporária por cima, por isso pode utilizá-lo normalmente, mas tudo o que alterar desaparece no próximo reinício. Para o manter, torne-o o seu sistema: clique na notificação que aparece quando inicia sessão, escolha _Sistema > Instantâneos > Restaurar Este Instantâneo_, ou execute `omarchy-snapshot restore`. O restauro acontece enquanto a máquina reinicia. O sistema tal como estava antes permanece no menu de arranque como _Antes do restauro_, e `omarchy-snapshot restore backup` volta a colocá-lo.

A partir do terminal:

- `omarchy-snapshot list` lista os instantâneos em que pode arrancar;
- `omarchy-snapshot boot 12` reinicia no instantâneo 12 uma vez;
- `omarchy-snapshot restore 12` torna o instantâneo 12 o sistema no próximo reinício, e `omarchy-snapshot restore --cancel` permite-lhe mudar de ideias antes desse reinício.

## Com o Limine

Para arrancar e restaurar um instantâneo, selecione-o a partir do gestor de arranque Limine. O menu de arranque fica oculto por predefinição, por isso prima qualquer tecla assim que o Limine arrancar para o apresentar.

Nesse ecrã, escolha o instantâneo em que pretende arrancar com base na data e na versão. A versão do Omarchy à data do instantâneo pode ser vista no canto inferior esquerdo.

 ![snapshots-bootloader](images/snapshots-bootloader.webp)

Quando entrar, irá aparecer uma notificação a indicar que está num instantâneo arrancável e, se clicar nela, irá iniciar o processo de restauro. Em alternativa, pode utilizar `omarchy-snapshot restore`.

 ![snapshots-restore](images/snapshots-restore.webp)

## O que abrange um restauro

Um restauro repõe o sistema de ficheiros raiz, mas não o seu `/home`. Por isso, funciona para reverter uma atualização do sistema que correu mal, mas não para recuperar ficheiros pessoais perdidos.

Isto também significa que o seu diretório `~/.config` é mantido tal como está. Por isso, se estiver a voltar a uma versão anterior de uma biblioteca ou aplicação que guarda ficheiros de configuração num formato novo, terá de resolver isso manualmente.

O mesmo se aplica ao registo do próprio Omarchy sobre quais as migrações que já foram executadas: vive no seu diretório pessoal, por isso sobrevive ao restauro. As migrações executadas depois de o instantâneo ter sido criado continuam marcadas como concluídas, mesmo que as alterações que fizeram ao sistema de ficheiros raiz tenham sido revertidas, e a próxima `omarchy update` não as voltará a executar. Por isso, se atualizar novamente depois de um restauro e algo que uma atualização anterior tinha configurado continuar em falta, é provável que seja essa a razão.
