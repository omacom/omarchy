# Instalação em Dual Boot

Você pode instalar o Omarchy em uma única partição ao lado do Windows ou de outras instalações.

Este método de instalação ainda criptografa a partição com LUKS, então, na prática, não é diferente de uma instalação no disco inteiro e simplesmente exige que haja espaço livre disponível no disco.

## Abrindo Espaço no Windows

Para instalar ao lado do Windows, digite `disk management` no menu Iniciar e selecione a opção **Criar e formatar partições do disco rígido**.

 ![dual-boot-1](images/dual-boot-1.webp)

Se o Windows usa BitLocker, [desligue-o](#bitlocker) primeiro. Depois, clique com o botão direito na partição e escolha **Diminuir Volume**.

![dual-boot-2](images/dual-boot-2.webp)

 Informe a quantidade pela qual você quer diminuir o volume. Observe que esse será o tamanho da sua futura instalação do Omarchy, incluindo a partição de inicialização.

 ![dual-boot-3](images/dual-boot-3.webp)

Quando terminar, você deverá ver algo assim, onde a seção de 50GB é onde instalaremos o Omarchy neste exemplo.

 ![dual-boot-4](images/dual-boot-4.webp)

## Instalando o Omarchy

O processo de instalação do Omarchy é, na prática, o mesmo de sempre. Depois de selecionar seu disco, você terá a opção **Instalação em espaço livre**. Selecione essa opção para evitar apagar o disco inteiro.

 ![dual-boot-5](images/dual-boot-5.webp)

Confirme se está tudo certo e aguarde a instalação terminar, como de costume.
 ![dual-boot-6](images/dual-boot-6.webp)

## Escolhendo seu sistema operacional na inicialização

Execute `omarchy-boot-backend` para ver qual menu de inicialização você tem:

- **`systemd-boot`:** O Windows aparece no menu por conta própria. Se o menu não aparecer, segure `Space` enquanto o computador inicia. Se o Windows não estiver listado, escolha o Windows Boot Manager no menu de inicialização do seu próprio computador.
- **`limine`:** Execute `limine-scan` para adicionar o Windows ao menu. Pressione qualquer tecla assim que o Limine iniciar para abrir o menu.

## BitLocker

O instalador para se o disco ainda usa BitLocker. No Windows, desligue o BitLocker de todas as unidades desse disco em **Painel de Controle > Criptografia de Unidade de Disco BitLocker**, ou desligue **Configurações > Privacidade e segurança > Criptografia do dispositivo**. Aguarde até terminar a descriptografia antes de diminuir o volume. Suspender o BitLocker não é suficiente.

 ![dual-boot-7](images/dual-boot-7.webp)

Se você ligar o BitLocker de volta depois, inicie o Windows pelo menu de inicialização do seu próprio computador, e não pelo do Omarchy. Iniciado pelo menu do Omarchy, o Windows pede sua chave de recuperação do BitLocker. E [suspenda o BitLocker](48-security.md#windows-and-bitlocker) antes de configurar o Secure Boot.

## Reinstalando o Windows

Se este computador veio com o Windows, sua chave do produto fica armazenada no firmware. Execute `omarchy windows key` para imprimi-la, para que você possa ativar o Windows novamente se um dia reinstalá-lo nesta máquina.
