# Primeiros Passos

O Omarchy instala-se a partir de uma ISO. Pode escolher entre uma instalação no disco completo, que ocupa a totalidade do disco, ou uma instalação no espaço livre, que coloca o Omarchy no espaço não atribuído de um disco — é assim que faz dual boot ao lado do Windows ou de outro sistema operativo (consulte [instalação em dual boot](50-dual-boot-install.md) — tenha em atenção que primeiro terá de desativar o BitLocker no Windows). Em qualquer dos casos, a instalação utiliza por predefinição a encriptação total e a opção de disco completo irá apagar o disco selecionado, por isso não se esqueça de fazer uma cópia de segurança antes de utilizar um disco já existente!

Num Mac com Apple Silicon, a instalação faz-se a partir do macOS, sem ISO nem pen USB. Consulte [Omarchy para Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Transfira a ISO do Omarchy](https://omarchy.org/) primeiro, coloque-a numa pen USB (utilize o [Rufus](https://rufus.ie/) no Windows, o [balenaEtcher](https://etcher.balena.io/) no Mac ou o [caligula](https://github.com/ifd3f/caligula) no Linux) e arranque a partir da pen.

_Tem de desativar o Secure Boot e/ou o TPM na BIOS. Tem de os desativar para conseguir instalar o Omarchy. São esquemas de segurança da Microsoft destinados ao Windows e a distribuições Linux afiliadas à Microsoft._

Responda depois às perguntas de configuração e confirme-as assim:

 ![install-config](images/install-config.webp)

Selecione depois um disco para a instalação, sente-se e veja o espetáculo da instalação a decorrer. Pode ficar concluída em menos de um minuto nas máquinas modernas mais rápidas, mas não deverá demorar mais de 5 minutos, mesmo num computador mais antigo.

 ![install-done](images/install-done.webp)

Agora está pronto para o Omarchy!

### Utilize um teclado com fios ou de 2.4ghz!

A encriptação do disco completo não lhe permitirá introduzir a palavra-passe a partir de um teclado Bluetooth no arranque. Tal como não pode utilizar um teclado Bluetooth para entrar na BIOS num PC. Vai precisar de um teclado que utilize um dongle de 2.4ghz ou um cabo (que, de qualquer forma, é muito melhor para a latência!). Pessoalmente, adoro o [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalar para outro proprietário

Se estiver a preparar uma máquina para outra pessoa — um familiar, um novo funcionário, um comprador — não deve responder às perguntas pessoais em nome dela. Prima `Ctrl + C` no primeiríssimo ecrã do instalador (a seleção do teclado) e o Omarchy irá propor preparar a máquina para outro proprietário. O sistema instala-se de imediato, mas toda a configuração pessoal — disposição do teclado, nome de utilizador, palavra-passe — fica adiada até a máquina arrancar pela primeira vez. O disco continua encriptado por predefinição e a palavra-passe que o novo proprietário escolher nesse primeiro arranque torna-se também a palavra-passe de encriptação. (Uma máquina que já tenha estado a utilizar também pode ser entregue sem reinstalação — consulte [repor o computador](48-security.md).)

### Instalações não assistidas

A ISO também pode instalar-se completamente sozinha — sem teclado, sem assistente — quando a sua configuração lhe é fornecida num segundo disco. É essa a forma de tratar o Omarchy como imagem base para VMs e máquinas de uma frota. Consulte [instalações não assistidas](51-unattended-installs.md).

### Encriptação

O Omarchy é sempre instalado com encriptação. É a escolha segura e responsável para qualquer computador que possa ser perdido ou roubado. Não quer que qualquer pessoa com acesso ao seu hardware consiga aceder aos seus dados!

Para uma máquina que tenha de arrancar sem ninguém presente para escrever a palavra-passe do disco, como uma máquina remota ou uma que tenha entregue a um agent, ative antes o [início de sessão sem palavra-passe](48-security.md#passwordless-login).

### Idioma

O Omarchy fala 50 idiomas — o mesmo conjunto do omarchy.org — e o inglês é o idioma predefinido. Para mudar, abra o menu do Omarchy e aceda a _Setup > Region > Language_, ou execute `omarchy language <code>` num terminal (`omarchy language list` mostra os códigos). O menu, o ambiente de trabalho e as notificações do próprio Omarchy mudam de idioma imediatamente e todas as aplicações que abrir depois também acompanham a mudança. As aplicações que já estavam abertas mudam assim que as reiniciar.

Para manter o idioma mas escrever datas, horas, números, dinheiro, unidades e tamanhos de papel à maneira de outra região (inglês com datas europeias e um relógio de 24 horas, por exemplo), escolha uma região em _Setup > Region > Formats_, onde cada opção apresenta um exemplo, ou execute `omarchy region formats <code>` (`omarchy region formats list` mostra os códigos). _Same as language_ volta aos formatos do próprio idioma. Tal como numa mudança de idioma, a alteração abrange as aplicações que abrir depois.

### Ajuda se ficar bloqueado

Se ficar bloqueado, normalmente consegue encontrar alguém disposto a ajudar no canal _#omarchy-help_ no [Discord da comunidade](https://omarchy.org/discord).
