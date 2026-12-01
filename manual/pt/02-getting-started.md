# Como Começar

O Omarchy instala-se com um ISO. Pode escolher entre uma instalação em todo o disco, que ocupa a unidade inteira, ou uma instalação no espaço livre, que coloca o Omarchy no espaço não atribuído de uma unidade — é assim que faz dual boot juntamente com o Windows ou outro sistema operativo (consulte [instalação em dual boot](50-dual-boot-install.md) — note que primeiro terá de desativar o BitLocker no Windows). Em qualquer dos casos, a instalação utiliza encriptação total por predefinição, e a opção de todo o disco irá apagar a unidade selecionada, por isso não se esqueça de fazer uma cópia de segurança antes de utilizar uma unidade existente!

Num Mac com Apple Silicon, a instalação faz-se a partir do macOS, sem ISO nem pen USB. Consulte [Omarchy para Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Descarregue primeiro o [ISO do Omarchy](https://omarchy.org/), coloque-o numa pen USB (utilize o [Rufus](https://rufus.ie/) no Windows, o [balenaEtcher](https://etcher.balena.io/) no Mac ou o [caligula](https://github.com/ifd3f/caligula) no Linux) e arranque a partir da pen.

_Tem de desativar o Secure Boot e/ou o TPM na BIOS. Tem de desativar isto para poder instalar o Omarchy. São esquemas de segurança da Microsoft destinados ao Windows e a distribuições Linux associadas à Microsoft._

Depois responda às perguntas de configuração e confirme-as assim:

 ![install-config](images/install-config.webp)

Depois selecione uma unidade para a instalação e recoste-se a ver o espetáculo da instalação. Pode ficar concluída em menos de um minuto nas máquinas modernas mais rápidas, mas não deverá demorar mais de 5 minutos nem num computador mais antigo.

 ![install-done](images/install-done.webp)

Agora está pronto para o Omarchy!

### Utilize um teclado com fios ou 2.4ghz!

A encriptação de todo o disco não lhe permitirá introduzir a palavra-passe a partir de um teclado Bluetooth no arranque. Tal como não pode utilizar um teclado Bluetooth para entrar na BIOS num PC. Precisará de um teclado que utilize um dongle 2.4ghz ou um cabo (o que, de qualquer forma, é muito melhor para a latência!). Pessoalmente, adoro o [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalar para outro proprietário

Se estiver a preparar uma máquina para outra pessoa — um familiar, um novo funcionário, um comprador — não deve responder às perguntas pessoais em nome dela. Prima `Ctrl + C` no primeiríssimo ecrã do instalador (a seleção do teclado), e o Omarchy irá propor preparar a máquina para outro proprietário. O sistema instala-se de imediato, mas toda a configuração pessoal — disposição do teclado, nome de utilizador, palavra-passe — fica adiada até a máquina arrancar pela primeira vez. A unidade continua encriptada por predefinição, e a palavra-passe que o novo proprietário escolher nesse primeiro arranque torna-se também a palavra-passe de encriptação. (Uma máquina que já tenha estado a utilizar também pode ser entregue sem reinstalação — consulte [repor o computador](48-security.md).)

### Instalações não assistidas

O ISO também pode instalar-se completamente sozinho — sem teclado, sem assistente — quando recebe a sua configuração numa segunda unidade. É assim que se trata o Omarchy como uma imagem de base para VMs e máquinas de uma frota. Consulte [instalações não assistidas](51-unattended-installs.md).

### Encriptação

O Omarchy é sempre instalado com encriptação. É a escolha segura e responsável para qualquer computador que possa ser perdido ou roubado. Não quer que qualquer pessoa com acesso ao seu hardware consiga aceder aos seus dados!

Para uma máquina que tenha de arrancar sem ninguém presente para escrever a palavra-passe do disco, como uma máquina remota ou uma que tenha entregue a um agent, ative antes o [Início de sessão sem palavra-passe](48-security.md#passwordless-login).

### Idioma

O Omarchy fala 50 idiomas — o mesmo conjunto do omarchy.org — e o inglês é a predefinição. Para mudar, abra o menu do Omarchy e vá a _Configuração > Região > Idioma_, ou execute `omarchy language <code>` num terminal (`omarchy language list` mostra os códigos). O menu, o ambiente de trabalho e as próprias notificações do Omarchy mudam de idioma de imediato, e todas as aplicações que abrir depois também seguem. As aplicações que já estavam abertas mudam assim que as reiniciar.

Para manter o idioma, mas escrever datas, horas, números, valores monetários, unidades e tamanhos de papel como se faz noutra região (inglês com datas europeias e um relógio de 24 horas, por exemplo), escolha uma região em _Configuração > Região > Formatos_, onde cada escolha apresenta um exemplo, ou execute `omarchy region formats <code>` (`omarchy region formats list` mostra os códigos). _Igual ao idioma_ volta aos formatos do próprio idioma. Tal como uma mudança de idioma, alcança as aplicações que abrir depois.

O Omarchy tem duas edições. A edição China tem os mirrors da China do Omarchy e aplicações que funcionam na China continental em vez das bloqueadas, com os respetivos atalhos; a edição global é tudo o resto. O instalador escolhe a edição China a partir de um fuso horário da China continental. Para mudar, escolha _China_ ou _Global_ em _Configuração > Região > Edição_, ou execute `omarchy region set cn` ou `omarchy region set global`. Adiciona as aplicações e os atalhos da edição e atualiza o sistema a partir dos seus mirrors de imediato; ferramentas de desenvolvimento como o npm, o pip e o Go seguem após o próximo reinício.

### Ajuda se ficar bloqueado

Se ficar bloqueado, costuma conseguir encontrar alguém disposto a ajudar no canal _#omarchy-help_ no [Discord da comunidade](https://omarchy.org/discord).
