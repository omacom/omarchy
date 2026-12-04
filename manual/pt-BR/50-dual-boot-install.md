# Instalação em Dual Boot

Você pode instalar o Omarchy em uma única partição, ao lado do Windows ou de outras instalações.

Este método de instalação ainda vem com criptografia LUKS para a partição por padrão, então, na prática, não é diferente de usar a unidade inteira e simplesmente exige que haja espaço livre disponível no disco.

## Liberando Espaço no Windows

Para instalar ao lado do Windows, digite `disk management` no menu Iniciar e selecione a opção **Criar e formatar partições do disco rígido**.

 ![dual-boot-1](images/dual-boot-1.webp)

Se o Windows usa BitLocker, [desative-o](#bitlocker) primeiro. Depois, clique com o botão direito na partição e escolha **Diminuir Volume**.

![dual-boot-2](images/dual-boot-2.webp)

 Insira o tamanho pelo qual você deseja diminuir o volume. Observe que esse será o tamanho da sua futura instalação do Omarchy, incluindo a partição de inicialização.

 ![dual-boot-3](images/dual-boot-3.webp)

Quando terminar, você deverá ver algo assim, em que a seção de 50GB é onde instalaremos o Omarchy neste exemplo.

 ![dual-boot-4](images/dual-boot-4.webp)

## Instalando o Omarchy

O processo de instalação do Omarchy é, na prática, igual ao normal. Depois de selecionar seu disco, você terá a opção **Instalação em espaço livre**. Selecione essa opção para evitar apagar o disco inteiro.

 ![dual-boot-5](images/dual-boot-5.webp)

Confirme se está tudo certo e aguarde a instalação terminar, como de costume.
 ![dual-boot-6](images/dual-boot-6.webp)

## Escolhendo seu sistema operacional na inicialização

Execute `omarchy-boot-backend` para ver qual menu de inicialização você tem:

- **`systemd-boot`:** o Windows aparece no menu sozinho. Se o menu não aparecer, segure `Space` enquanto o computador inicia. Se o Windows não estiver listado, escolha o Windows Boot Manager no menu de inicialização do próprio computador.
- **`limine`:** execute `limine-scan` para adicionar o Windows ao menu. Pressione qualquer tecla assim que o Limine iniciar para abrir o menu.

## BitLocker

O instalador para se o disco ainda usa BitLocker. No Windows, desative o BitLocker para todas as unidades desse disco em **Painel de Controle > Criptografia de Unidade de Disco BitLocker** ou desative **Configurações > Privacidade e segurança > Criptografia do dispositivo**. Aguarde até a descriptografia terminar antes de diminuir o volume. Suspender o BitLocker não é suficiente.

 ![dual-boot-7](images/dual-boot-7.webp)

Se você reativar o BitLocker depois, [suspenda-o](48-security.md#windows-and-bitlocker) antes de configurar o Secure Boot.

## Reinstalando o Windows

Se este computador veio com o Windows de fábrica, a chave do produto dele está armazenada no firmware. Execute `omarchy windows key` para exibi-la, para que você possa ativar o Windows novamente se algum dia reinstalá-lo nesta máquina.
