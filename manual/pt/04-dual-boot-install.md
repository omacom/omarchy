# Arranque duplo com o Windows

Pode instalar o Omarchy ao lado do Windows (ou de outro sistema operativo) no mesmo disco, e escolher entre eles quando o computador arranca. O Omarchy só precisa de espaço não alocado, que cria ao reduzir o Windows. O lado do Omarchy é encriptado exatamente como numa instalação em todo o disco, com LUKS, a encriptação de disco padrão do Linux.

É tudo uma questão de quatro passos:

1. Desative o [BitLocker](#bitlocker) no Windows, se estiver ativado.
2. [Crie espaço](#making-space-on-windows) ao reduzir a partição do Windows.
3. [Instale o Omarchy](#installing-omarchy) no espaço livre.
4. [Escolha o sistema operativo](#choosing-your-os-at-boot) no arranque.

Faça uma cópia de segurança de tudo o que não pode perder antes de começar. Redimensionar partições é rotina, mas não deixa de ser uma cirurgia ao seu disco.

## BitLocker

O BitLocker é a encriptação de disco do Windows, e o instalador do Omarchy não avança se o disco ainda a utilizar. Por isso, desative-o primeiro:

1. No Windows, desative o BitLocker para todas as unidades nesse disco em **Control Panel > BitLocker Drive Encryption**, ou desative **Settings > Privacy & security > Device encryption**.
2. Aguarde até a desencriptação estar concluída antes de reduzir o volume.

Suspender o BitLocker não é suficiente aqui. (Suspender é o que faz antes de [configurar o Secure Boot](49-security.md#windows-and-bitlocker), que é uma tarefa diferente.)

![Definições do Windows com a encriptação do dispositivo desativada](images/dual-boot-7.webp)

## Criar espaço no Windows

1. Escreva `disk management` no menu Iniciar e selecione a opção **Create and format hard disk partitions**.

![A pesquisar "disk management" no menu Iniciar do Windows](images/dual-boot-1.webp)

2. Clique com o botão direito do rato na partição do Windows e escolha **Shrink Volume**.

![A clicar com o botão direito do rato na partição C: no Disk Management e a escolher Shrink Volume](images/dual-boot-2.webp)

3. Introduza a quantidade em que pretende reduzir o volume. Será o tamanho da sua futura instalação do Omarchy, incluindo a partição de arranque.

![A caixa de diálogo Shrink com 51200 MB introduzidos como quantidade a reduzir](images/dual-boot-3.webp)

Quando terminar, deverá ver algo semelhante a isto, em que a secção de 50 GB é onde o Omarchy será instalado neste exemplo.

![Disk Management a mostrar 50 GB de espaço não alocado depois da partição C:](images/dual-boot-4.webp)

## Instalar o Omarchy

Arranque a partir da pen USB do Omarchy e siga o instalador como em [Instalar o Omarchy](02-getting-started.md). A única diferença surge depois de selecionar o disco: é-lhe apresentada a opção **Free space install**. Selecione-a para impedir que o instalador apague todo o disco.

![O instalador com "Free space install (alongside existing data)" selecionado](images/dual-boot-5.webp)

Confirme que está tudo correto e aguarde que a instalação termine como habitualmente.

![O instalador a pedir confirmação para instalar o Omarchy nos 50 GB de espaço livre](images/dual-boot-6.webp)

## Escolher o sistema operativo no arranque

O modo como escolhe entre o Omarchy e o Windows depende do seu gestor de arranque, o pequeno programa que inicia o sistema operativo. Execute `omarchy boot backend` para ver qual tem:

| Se imprimir | Como chegar ao Windows |
| --- | --- |
| `systemd-boot` | O Windows aparece no menu de arranque por si só. Se o menu não aparecer, mantenha premida a tecla `Space` enquanto o computador arranca. Se o Windows não estiver listado, escolha antes o Windows Boot Manager no menu de arranque do próprio computador. |
| `limine` | Execute `limine-scan` para adicionar o Windows ao menu. Prima qualquer tecla assim que o Limine arrancar para abrir o menu. |

## Voltar a ativar o BitLocker

Se voltar a ativar o BitLocker mais tarde, inicie o Windows a partir do menu de arranque do próprio computador e não a partir do menu do Omarchy. Se for iniciado a partir do menu do Omarchy, o Windows pede a chave de recuperação do BitLocker.

E se configurar o Secure Boot depois, [suspenda o BitLocker](49-security.md#windows-and-bitlocker) antes de o fazer.

## Reinstalar o Windows

Se este computador vinha com o Windows, a chave de produto está guardada no firmware. Execute `omarchy windows key` para a imprimir, para poder ativar novamente o Windows se alguma vez o reinstalar nesta máquina.
