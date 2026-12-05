# Instalação em Arranque Duplo

Pode instalar o Omarchy numa única partição ao lado do Windows ou de outras instalações.

Este método de instalação continua a encriptar a partição com LUKS, por isso, na prática, não é diferente de uma instalação em todo o disco e simplesmente requer espaço livre disponível no disco.

## Criar Espaço no Windows

Para instalar ao lado do Windows, escreva `disk management` no menu Iniciar e selecione a opção **Criar e formatar partições do disco rígido**.

 ![dual-boot-1](images/dual-boot-1.webp)

Se o Windows utilizar o BitLocker, [desative-o](#bitlocker) primeiro. Depois, clique com o botão direito do rato na partição e escolha **Reduzir Volume**.

![dual-boot-2](images/dual-boot-2.webp)

 Introduza a quantidade pela qual pretende reduzir o volume. Tenha em atenção que este será o tamanho da sua futura instalação do Omarchy, incluindo a partição de arranque.

 ![dual-boot-3](images/dual-boot-3.webp)

Quando terminar, deverá ver algo como isto, em que a secção de 50GB é onde vamos instalar o Omarchy neste exemplo.

 ![dual-boot-4](images/dual-boot-4.webp)

## Instalar o Omarchy

O processo de instalação do Omarchy é, na prática, igual ao normal. Depois de selecionar o disco, ser-lhe-á dada a opção **Instalação em espaço livre**. Selecione essa opção para evitar apagar todo o disco.

 ![dual-boot-5](images/dual-boot-5.webp)

Confirme que está tudo bem e aguarde que a instalação termine, como habitualmente.
 ![dual-boot-6](images/dual-boot-6.webp)

## Escolher o sistema operativo no arranque

Execute `omarchy-boot-backend` para ver que menu de arranque tem:

- **`systemd-boot`:** O Windows aparece no menu por si só. Se o menu não aparecer, mantenha premido `Space` enquanto o computador arranca. Se o Windows não estiver listado, escolha antes o Windows Boot Manager no menu de arranque do próprio computador.
- **`limine`:** Execute `limine-scan` para adicionar o Windows ao menu. Prima qualquer tecla assim que o Limine arrancar para abrir o menu.

## BitLocker

O instalador para se o disco ainda utilizar o BitLocker. No Windows, desative o BitLocker em todas as unidades desse disco em **Painel de Controlo > Encriptação de Unidade BitLocker**, ou desative **Definições > Privacidade e segurança > Encriptação do dispositivo**. Aguarde até terminar a desencriptação antes de reduzir o volume. Suspender o BitLocker não é suficiente.

 ![dual-boot-7](images/dual-boot-7.webp)

Se voltar a ativar o BitLocker mais tarde, inicie o Windows a partir do menu de arranque do próprio computador, e não do menu do Omarchy. Quando iniciado a partir do menu do Omarchy, o Windows pede a respetiva chave de recuperação do BitLocker. E [suspenda o BitLocker](48-security.md#windows-and-bitlocker) antes de configurar o Secure Boot.

## Reinstalar o Windows

Se este computador vinha com o Windows, a respetiva chave de produto está guardada no firmware. Execute `omarchy windows key` para a imprimir, para poder ativar o Windows novamente se alguma vez o reinstalar nesta máquina.
