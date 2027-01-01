# Instalando o Omarchy

Em um Mac com Apple Silicon, você instala a partir do macOS, sem ISO nem pen drive USB. Veja [Omarchy para Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Em outras máquinas compatíveis, o Omarchy é instalado a partir de um pen drive USB em apenas alguns segundos nas máquinas modernas mais rápidas e em no máximo 30 segundos mesmo em um computador mais antigo. A instalação é sempre totalmente criptografada, e uma instalação em disco inteiro apaga a unidade selecionada, então faça um backup antes de usar uma unidade existente!

1. [Baixe a ISO do Omarchy](https://omarchy.org/) para a sua máquina (veja [qual ISO](#which-iso) abaixo).
2. Coloque-a em um pen drive USB. Use o [Rufus](https://rufus.ie/) no Windows, o [balenaEtcher](https://etcher.balena.io/) no Mac ou o [caligula](https://github.com/ifd3f/caligula) no Linux.
3. Desative o **Secure Boot** nas configurações UEFI (a tela de firmware que os PCs mais antigos chamam de BIOS), mas mantenha o **TPM 2.0** ativado. O Omarchy oferece suporte ao Secure Boot, mas o próprio pen drive USB ainda não consegue iniciar com ele ativado, então você o [configura](49-security.md#secure-boot) depois que o Omarchy estiver instalado.
4. Inicie a partir do pen drive.
5. Responda às perguntas de configuração e confirme-as assim:

   ![A tabela de revisão do instalador com suas respostas, com Sim e "Não, alterar" abaixo](images/install-config.webp)

6. Selecione uma unidade para a instalação, sente-se e assista ao espetáculo da instalação.

   ![O instalador informando que o Omarchy foi instalado em 2.51 segundos, com um botão Reiniciar Agora](images/install-done.webp)

Agora você está pronto para o Omarchy!

Ainda não está pronto para instalar? Pressione `Space` na tela de boas-vindas do instalador para experimentar todo o desktop do Omarchy sem tocar nos seus discos. O hardware e os drivers da sua máquina são configurados para a sessão, então você pode testar Wi-Fi, som, temas e aplicativos de verdade.

### Qual ISO

Existem três ISOs, então escolha a que corresponde à sua máquina:

- **x86** para PCs com processador Intel ou AMD.
- **ARM** para o NVIDIA DGX Spark, laptops RTX Spark da ASUS e da Dell e o Raspberry Pi 4.
- **Snapdragon** para laptops com processador Qualcomm Snapdragon.

Na China continental, baixe as ISOs da edição da China em [omarchy.cn](https://omarchy.cn/).

### Disco inteiro ou dual boot

O instalador oferece dois tipos de instalação:

- Uma **instalação em disco inteiro** ocupa toda a unidade e a apaga.
- Uma **instalação em espaço livre** coloca o Omarchy no espaço não alocado de uma unidade. É assim que você faz dual boot ao lado do Windows ou de outro sistema operacional. Você precisará desativar o BitLocker no Windows primeiro. Veja [instalação em dual boot](04-dual-boot-install.md).

### Use um teclado com fio ou 2.4ghz!

A criptografia de disco inteiro não permite digitar a senha a partir de um teclado Bluetooth na inicialização, assim como você não pode usar um teclado Bluetooth para entrar na BIOS de um PC. Você precisará de um teclado que use um dongle 2.4ghz ou um cabo (o que também é muito melhor para a latência!). Pessoalmente, eu adoro o [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalando para outro proprietário

Se você está configurando uma máquina para outra pessoa (um familiar, um novo funcionário, um comprador), não deve responder às perguntas pessoais em nome dela. Pressione `Ctrl + C` logo na primeira tela do instalador (a seleção de teclado), e o Omarchy oferecerá preparar a máquina para outro proprietário.

O sistema é instalado imediatamente, mas toda a configuração pessoal (layout do teclado, nome de usuário, senha) fica adiada até a máquina iniciar pela primeira vez. A unidade continua criptografada, e a senha que o novo proprietário escolher nessa primeira inicialização também se torna a senha de criptografia.

Uma máquina que você já vem usando também pode ser entregue sem reinstalação. Veja [redefinir o computador](49-security.md).

### Instalações não assistidas

A ISO também pode instalar completamente sozinha, sem teclado e sem assistente, quando recebe sua configuração em uma segunda unidade. É assim que você trata o Omarchy como uma imagem base para VMs e máquinas de uma frota. Veja [instalações não assistidas](06-unattended-installs.md).

### Criptografia

Não há opção de instalar sem criptografia. É a escolha segura e responsável para qualquer computador que possa ser perdido ou roubado. Você não quer que qualquer pessoa com acesso ao seu hardware consiga obter seus dados!

Para uma máquina que precisa iniciar sem ninguém presente para digitar a senha do disco, como uma máquina remota ou uma que você entregou a um agente, ative o [Login sem senha](49-security.md#passwordless-login).

### Ajuda se você ficar travado

Se você ficar travado, geralmente consegue encontrar alguém disposto a ajudar no canal _#omarchy-help_ no [Discord da comunidade](https://omarchy.org/discord).
