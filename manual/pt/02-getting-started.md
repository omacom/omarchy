# Instalar o Omarchy

Num Mac com Apple Silicon, a instalação faz-se a partir do macOS, sem ISO nem pen USB. Veja [Omarchy para Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Nas outras máquinas suportadas, o Omarchy instala-se a partir de uma pen USB em apenas alguns segundos nas máquinas modernas mais rápidas e em não mais de 30 segundos mesmo num computador mais antigo. A instalação é sempre totalmente encriptada, e uma instalação em disco completo apaga o disco selecionado, por isso certifique-se de que faz uma cópia de segurança antes de usar um disco existente!

1. [Descarregue o ISO do Omarchy](https://omarchy.org/) para a sua máquina (veja [qual ISO](#which-iso) abaixo).
2. Coloque-o numa pen USB. Utilize o [Rufus](https://rufus.ie/) no Windows, o [balenaEtcher](https://etcher.balena.io/) no Mac ou o [caligula](https://github.com/ifd3f/caligula) no Linux.
3. Desligue o **Secure Boot** nas definições UEFI (o ecrã de firmware a que os PCs mais antigos chamam BIOS), mas deixe o **TPM 2.0** ligado. O Omarchy suporta Secure Boot, mas a pen USB em si ainda não consegue arrancar com ele ligado, por isso [configure-o](49-security.md#secure-boot) depois de o Omarchy estar instalado.
4. Arranque a partir da pen.
5. Responda às perguntas de configuração e confirme-as assim:

   ![A tabela de revisão do instalador com as suas respostas, com Sim e "Não, alterar" abaixo](images/install-config.webp)

6. Selecione um disco para a instalação e sente-se a ver o espetáculo da instalação a decorrer.

   ![O instalador a indicar que o Omarchy foi instalado em 2.51 segundos, com um botão Reiniciar agora](images/install-done.webp)

Agora está pronto para o Omarchy!

Não está pronto para instalar? Prima `Space` no ecrã de boas-vindas do instalador para experimentar todo o ambiente de trabalho Omarchy sem tocar nos seus discos. O hardware e os controladores da sua máquina são configurados para a sessão, para poder testar Wi-Fi, som, temas e aplicações a sério.

### Qual ISO

Existem três ISO, por isso escolha o indicado para a sua máquina:

- **x86** para PCs com um processador Intel ou AMD.
- **ARM** para o NVIDIA DGX Spark, portáteis RTX Spark da ASUS e da Dell, e o Raspberry Pi 4.
- **Snapdragon** para portáteis com um processador Qualcomm Snapdragon.

Na China continental, descarregue os ISO da edição China a partir de [omarchy.cn](https://omarchy.cn/) em vez disso.

### Disco completo ou dual boot

O instalador oferece dois tipos de instalação:

- Uma **instalação em disco completo** ocupa todo o disco e apaga-o.
- Uma **instalação em espaço livre** coloca o Omarchy no espaço não atribuído de um disco. É assim que faz dual boot ao lado do Windows ou de outro sistema operativo. Terá de desligar primeiro o BitLocker no Windows. Veja [instalação em dual boot](04-dual-boot-install.md).

### Utilize um teclado com fios ou de 2.4ghz!

A encriptação de disco completo não permite introduzir a palavra-passe a partir de um teclado Bluetooth no arranque, tal como não é possível usar um teclado Bluetooth para entrar na BIOS num PC. Precisa de um teclado que utilize um dongle de 2.4ghz ou um cabo (o que até é muito melhor para a latência!). Pessoalmente, adoro o [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalar para outro proprietário

Se estiver a configurar uma máquina para outra pessoa (um familiar, um novo funcionário, um comprador), não deve responder às perguntas pessoais em nome dela. Prima `Ctrl + C` logo no primeiro ecrã do instalador (a seleção do teclado), e o Omarchy irá oferecer-se para preparar a máquina para outro proprietário.

O sistema instala-se de imediato, mas toda a configuração pessoal (disposição do teclado, nome de utilizador, palavra-passe) fica adiada até a máquina arrancar pela primeira vez. O disco continua encriptado, e a palavra-passe que o novo proprietário escolher nesse primeiro arranque torna-se também a palavra-passe de encriptação.

Uma máquina que já esteja a usar também pode ser entregue sem reinstalação. Veja [repor o computador](49-security.md).

### Instalações não assistidas

O ISO também consegue instalar-se completamente sozinho, sem teclado e sem assistente, quando a sua configuração lhe é fornecida num segundo disco. É assim que se trata o Omarchy como imagem base para VMs e máquinas de uma frota. Veja [instalações não assistidas](06-unattended-installs.md).

### Encriptação

Não existe opção para instalar sem encriptação. É a escolha segura e responsável para qualquer computador que possa ser perdido ou roubado. Não quer que alguém com acesso ao seu hardware consiga aceder aos seus dados!

Para uma máquina que tem de arrancar sem ninguém presente para escrever a palavra-passe do disco, como uma máquina remota ou uma que entregou a um agente, ative o [Início de sessão sem palavra-passe](49-security.md#passwordless-login) em vez disso.

### Ajuda se ficar bloqueado

Se ficar bloqueado, costuma encontrar alguém disposto a ajudar no canal _#omarchy-help_ no [Discord da comunidade](https://omarchy.org/discord).
