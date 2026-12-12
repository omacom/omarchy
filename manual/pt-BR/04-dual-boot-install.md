# Inicialização dupla com o Windows

Você pode instalar o Omarchy ao lado do Windows (ou de outro sistema operacional) na mesma unidade e escolher entre eles quando o computador iniciar. O Omarchy só precisa de espaço não alocado, que você cria reduzindo a partição do Windows. O lado do Omarchy é criptografado exatamente como em uma instalação em disco inteiro, com o LUKS, a criptografia de disco padrão do Linux.

O processo inteiro tem quatro etapas:

1. Desative o [BitLocker](#bitlocker) no Windows, se ele estiver ativado.
2. [Libere espaço](#making-space-on-windows) reduzindo a partição do Windows.
3. [Instale o Omarchy](#installing-omarchy) no espaço livre.
4. [Escolha seu sistema operacional](#choosing-your-os-at-boot) na inicialização.

Faça backup de tudo o que você não pode se dar ao luxo de perder antes de começar. Redimensionar partições é rotina, mas ainda é uma cirurgia no seu disco.

## BitLocker

O BitLocker é a criptografia de disco do Windows, e o instalador do Omarchy para se o disco ainda a estiver usando. Então desative-o primeiro:

1. No Windows, desative o BitLocker para todas as unidades nesse disco em **Painel de Controle > Criptografia de Unidade de Disco BitLocker** ou desative a opção em **Configurações > Privacidade e segurança > Criptografia do dispositivo**.
2. Espere até ele terminar de descriptografar antes de reduzir o volume.

Suspender o BitLocker não é suficiente aqui. (Suspender é o que você faz antes de [configurar o Secure Boot](49-security.md#windows-and-bitlocker), que é outra tarefa.)

![Configurações do Windows com a Criptografia do dispositivo desativada](images/dual-boot-7.webp)

## Liberando espaço no Windows

1. Digite `disk management` no menu Iniciar e selecione a opção **Criar e formatar partições do disco rígido**.

![Pesquisando "disk management" no menu Iniciar do Windows](images/dual-boot-1.webp)

2. Clique com o botão direito na partição do Windows e escolha **Diminuir Volume**.

![Clicando com o botão direito na partição C: no Gerenciamento de Disco e escolhendo Diminuir Volume](images/dual-boot-2.webp)

3. Digite a quantidade pela qual você quer reduzir o volume. Esse será o tamanho da sua futura instalação do Omarchy, incluindo a partição de inicialização dela.

![A caixa de diálogo Diminuir com 51200 MB inseridos como a quantidade a reduzir](images/dual-boot-3.webp)

Quando terminar, você deverá ver algo assim, em que a seção de 50GB é onde o Omarchy será instalado neste exemplo.

![Gerenciamento de Disco mostrando 50 GB de espaço não alocado depois da partição C:](images/dual-boot-4.webp)

## Instalando o Omarchy

Inicie a partir do pendrive USB do Omarchy e passe pelo instalador como em [Instalando o Omarchy](02-getting-started.md). A única diferença vem depois que você seleciona seu disco: você recebe a opção **Instalação em espaço livre**. Selecione-a para impedir que o instalador apague o disco inteiro.

![O instalador com "Instalação em espaço livre (ao lado dos dados existentes)" selecionada](images/dual-boot-5.webp)

Confirme se está tudo certo e espere a instalação terminar, como de costume.

![O instalador pedindo para confirmar a instalação do Omarchy nos 50 GB de espaço livre](images/dual-boot-6.webp)

## Escolhendo seu sistema operacional na inicialização

Como você escolhe entre o Omarchy e o Windows depende do seu bootloader, o pequeno programa que inicia o sistema operacional. Execute `omarchy boot backend` para ver qual é o seu:

| Ele imprime | Como chegar ao Windows |
| --- | --- |
| `systemd-boot` | O Windows aparece sozinho no menu de inicialização. Se o menu não aparecer, segure `Space` enquanto o computador inicia. Se o Windows não estiver na lista, escolha o Windows Boot Manager no menu de inicialização do próprio computador. |
| `limine` | Execute `limine-scan` para adicionar o Windows ao menu. Pressione qualquer tecla assim que o Limine iniciar para abrir o menu. |

## Reativando o BitLocker

Se você reativar o BitLocker depois, inicie o Windows a partir do menu de inicialização do próprio computador, e não pelo menu do Omarchy. Quando iniciado pelo menu do Omarchy, o Windows pede sua chave de recuperação do BitLocker.

E, se você configurar o Secure Boot depois, [suspenda o BitLocker](49-security.md#windows-and-bitlocker) antes de fazer isso.

## Reinstalando o Windows

Se este computador veio com o Windows, a chave do produto dele está armazenada no firmware. Execute `omarchy windows key` para imprimi-la, assim você poderá ativar o Windows novamente se algum dia o reinstalar nesta máquina.
