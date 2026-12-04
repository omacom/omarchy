# Primeiros passos

O Omarchy é instalado através de um ISO. Pode escolher entre uma instalação em disco completo, que ocupa todo o disco, ou uma instalação em espaço livre, que coloca o Omarchy no espaço não atribuído de um disco — é assim que faz arranque duplo ao lado do Windows ou de outro sistema operativo (consulte [instalação em arranque duplo](50-dual-boot-install.md) — tenha em atenção que primeiro terá de desativar o BitLocker no Windows). De qualquer forma, a instalação é sempre totalmente encriptada, e a opção de disco completo irá apagar o disco selecionado, por isso faça uma cópia de segurança antes de utilizar um disco existente!

Num Mac com Apple Silicon, a instalação é feita a partir do macOS, sem ISO nem pen USB. Consulte [Omarchy para Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Primeiro, [transfira o ISO do Omarchy](https://omarchy.org/), coloque-o numa pen USB (utilize o [Rufus](https://rufus.ie/) no Windows, o [balenaEtcher](https://etcher.balena.io/) no Mac ou o [caligula](https://github.com/ifd3f/caligula) no Linux) e arranque a partir da pen.

Existem três ISOs, por isso escolha o adequado para a sua máquina:

- **x86** para PCs com um processador Intel ou AMD.
- **ARM** para o NVIDIA DGX Spark, para os computadores portáteis RTX Spark da ASUS e da Dell e para o Raspberry Pi 4.
- **Snapdragon** para computadores portáteis com um processador Qualcomm Snapdragon.

Na China continental, transfira os ISOs da edição para a China a partir de [omarchy.cn](https://omarchy.cn/).

O Omarchy suporta Secure Boot, e pode [configurá-lo](48-security.md#secure-boot) assim que o Omarchy estiver instalado. A própria pen USB ainda não consegue arrancar com ele ativado, por isso desative o **Secure Boot** nas definições UEFI antes de arrancar a partir da pen, mas deixe o **TPM 2.0** ativado.

Ainda não está pronto para instalar? Prima `Space` no ecrã de boas-vindas do instalador para experimentar todo o ambiente de trabalho Omarchy sem tocar nos seus discos. O hardware e os controladores da sua máquina são configurados para a sessão, para que possa testar a sério o Wi-Fi, o som, os temas e as aplicações.

Depois, responda às perguntas de configuração e confirme-as assim:

 ![install-config](images/install-config.webp)

Em seguida, selecione um disco para a instalação, relaxe e veja o espetáculo da instalação a decorrer. Pode ficar concluída em menos de um minuto nas máquinas modernas mais rápidas, mas não deverá demorar mais de 5 minutos mesmo num computador mais antigo.

 ![install-done](images/install-done.webp)

Agora está pronto para o Omarchy!

### Utilize um teclado com fios ou de 2,4 GHz!

A encriptação de disco completo não lhe permitirá introduzir a palavra-passe a partir de um teclado Bluetooth no arranque. Tal como não pode utilizar um teclado Bluetooth para aceder à BIOS num PC. Vai precisar de um teclado que utilize um recetor de 2,4 GHz ou um cabo (que, de qualquer forma, é muito melhor para a latência!). Pessoalmente, adoro o [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalar para outro proprietário

Se estiver a configurar uma máquina para outra pessoa — um familiar, um novo colaborador, um comprador — não deve responder às perguntas pessoais em nome dela. Prima `Ctrl + C` no primeiro ecrã do instalador (a seleção do teclado) e o Omarchy irá propor preparar a máquina para outro proprietário. O sistema é instalado de imediato, mas toda a configuração pessoal — disposição do teclado, nome de utilizador, palavra-passe — é adiada até a máquina arrancar pela primeira vez. O disco continua encriptado, e a palavra-passe que o novo proprietário escolher nesse primeiro arranque torna-se também a palavra-passe de encriptação. (Uma máquina que já tenha estado a utilizar também pode ser entregue sem reinstalação — consulte [repor o computador](48-security.md).)

### Instalações não assistidas

O ISO também pode instalar-se completamente sozinho — sem teclado, sem assistente — quando a configuração lhe é entregue num segundo disco. É assim que deve tratar o Omarchy como uma imagem de base para VMs e máquinas de uma frota. Consulte [instalações não assistidas](51-unattended-installs.md).

### Encriptação

O Omarchy é sempre instalado com encriptação. É a escolha segura e responsável para qualquer computador que possa ser perdido ou roubado. Não quer que qualquer pessoa com acesso ao seu hardware consiga aceder aos seus dados!

Para uma máquina que tem de arrancar sem ninguém presente para escrever a palavra-passe do disco, como uma máquina remota ou uma que tenha entregue a um agente, ative antes o [início de sessão sem palavra-passe](48-security.md#passwordless-login).

### Idioma

O Omarchy fala 50 idiomas — o mesmo conjunto que omarchy.org — e o inglês é o idioma predefinido. Para mudar, abra o menu Omarchy e aceda a _Setup > Region > Language_ ou execute `omarchy language <code>` num terminal (`omarchy language list` mostra os códigos). O menu, o ambiente de trabalho e as próprias notificações do Omarchy mudam de idioma imediatamente, e todas as aplicações que abrir depois também seguem o novo idioma. As aplicações que já estavam abertas mudam assim que as reiniciar.

Para manter o idioma mas escrever datas, horas, números, valores monetários, unidades e tamanhos de papel como noutra região (inglês com datas europeias e um relógio de 24 horas, por exemplo), escolha uma região em _Setup > Region > Formats_, onde cada opção mostra um exemplo, ou execute `omarchy region formats <code>` (`omarchy region formats list` mostra os códigos). _Same as language_ volta aos formatos próprios do idioma. Tal como uma mudança de idioma, esta alteração chega às aplicações que abrir depois.

O Omarchy está disponível em duas edições. A edição para a China inclui os mirrors da China do Omarchy e aplicações que funcionam na China continental em vez das bloqueadas, com os respetivos atalhos de teclado; a edição global é tudo o resto. O instalador escolhe a edição para a China a partir de um fuso horário da China continental. Para mudar, escolha _China_ ou _Global_ em _Setup > Region > Edition_ ou execute `omarchy region set cn` ou `omarchy region set global`. A alteração adiciona as aplicações e os atalhos de teclado da edição e atualiza o sistema a partir dos respetivos mirrors de imediato; ferramentas de desenvolvimento como o npm, o pip e o Go seguem a alteração após o próximo reinício.

### Ajuda se ficar bloqueado

Se ficar bloqueado, normalmente consegue encontrar alguém disposto a ajudar no canal _#omarchy-help_ no [Discord da comunidade](https://omarchy.org/discord).
