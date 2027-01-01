# Arranque dual com o Windows

Pode instalar o Omarchy ao lado do Windows (ou de outro sistema operativo) no mesmo disco e escolher entre eles quando o computador arranca. O Omarchy só precisa de espaço não atribuído, que cria ao reduzir o Windows. O lado do Omarchy é encriptado exatamente como numa instalação em todo o disco, com LUKS, a encriptação de disco padrão do Linux.

Tudo se resume a quatro passos:

1. Desligue o [BitLocker](#bitlocker) no Windows, se estiver ligado.
2. [Crie espaço](#making-space-on-windows) ao reduzir a partição do Windows.
3. [Instale o Omarchy](#installing-omarchy) no espaço livre.
4. [Escolha o seu sistema operativo](#choosing-your-os-at-boot) no arranque.

Faça uma cópia de segurança de tudo o que não pode perder antes de começar. Redimensionar partições é rotina, mas continua a ser cirurgia no seu disco.

## BitLocker

O BitLocker é a encriptação de disco do Windows, e o instalador do Omarchy para se o disco ainda a utilizar. Por isso, desligue-o primeiro:

1. No Windows, desligue o BitLocker para todas as unidades nesse disco em **Control Panel > BitLocker Drive Encryption**, ou desligue **Settings > Privacy & security > Device encryption**.
2. Aguarde até terminar de desencriptar antes de reduzir o volume.

Suspender o BitLocker não chega aqui. (Suspender é o que se faz antes de [configurar o Secure Boot](49-security.md#windows-and-bitlocker), que é outra tarefa.)

![Definições do Windows com a encriptação do dispositivo desligada](images/dual-boot-7.webp)

## Criar espaço no Windows

1. Escreva `disk management` no menu Iniciar e selecione a opção **Create and format hard disk partitions**.

   ![A pesquisar "disk management" no menu Iniciar do Windows](images/dual-boot-1.webp)

2. Clique com o botão direito do rato na partição do Windows e escolha **Shrink Volume**.

   ![A clicar com o botão direito do rato na partição C: na Gestão de Discos e a escolher Shrink Volume](images/dual-boot-2.webp)

3. Introduza a quantidade pela qual pretende reduzir o volume. Será o tamanho da sua futura instalação do Omarchy, incluindo a partição de arranque.

   ![A caixa de diálogo de redução com 51200 MB introduzidos como a quantidade a reduzir](images/dual-boot-3.webp)

Quando terminar, deverá ver algo semelhante a isto, em que a secção de 50GB é onde o Omarchy será instalado neste exemplo.

![Gestão de Discos a mostrar 50 GB de espaço não atribuído depois da partição C:](images/dual-boot-4.webp)

## Instalar o Omarchy

Arranque pela pen USB do Omarchy e avance pelo instalador como em [Instalar o Omarchy](02-getting-started.md). A única diferença surge depois de selecionar o disco: é-lhe apresentada a opção **Free space install**. Selecione-a para impedir que o instalador apague todo o disco.

![O instalador com "Free space install (alongside existing data)" selecionado](images/dual-boot-5.webp)

Confirme que está tudo bem e aguarde que a instalação termine, como habitualmente.

![O instalador a pedir para confirmar a instalação do Omarchy nos 50 GB de espaço livre](images/dual-boot-6.webp)

## Escolher o seu sistema operativo no arranque

A forma de escolher entre o Omarchy e o Windows depende do seu bootloader, o pequeno programa que inicia o sistema operativo. Execute `omarchy boot backend` para ver qual tem:

| O que apresenta | Como chegar ao Windows |
| --- | --- |
| `systemd-boot` | O Windows aparece no menu de arranque por si só. Se o menu não aparecer, mantenha premida a tecla `Space` enquanto o computador arranca. Se o Windows não estiver na lista, escolha antes o Windows Boot Manager no menu de arranque do próprio computador. |
| `limine` | Execute `limine-scan` para adicionar o Windows ao menu. Prima qualquer tecla assim que o Limine arrancar para abrir o menu. |

## Voltar a ligar o BitLocker

Se voltar a ligar o BitLocker mais tarde, inicie o Windows a partir do menu de arranque do próprio computador, e não do menu do Omarchy. Quando iniciado a partir do menu do Omarchy, o Windows pede a respetiva chave de recuperação do BitLocker.

E se configurar o Secure Boot depois, [suspenda o BitLocker](49-security.md#windows-and-bitlocker) antes de o fazer.

## Reinstalar o Windows

Se este computador vinha com o Windows, a respetiva chave de produto está guardada no firmware. Execute `omarchy windows key` para a apresentar, para poder ativar novamente o Windows se alguma vez o reinstalar nesta máquina.
