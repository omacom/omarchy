# Primeiros Passos

O Omarchy instala-se com um ISO. Pode escolher entre uma instalação em disco inteiro, que ocupa toda a unidade, ou uma instalação em espaço livre, que coloca o Omarchy no espaço não atribuído de uma unidade — é assim que faz dual boot ao lado do Windows ou de outro sistema operativo (consulte [instalação em dual boot](50-dual-boot-install.md) — tenha em atenção que primeiro terá de desativar o BitLocker no Windows). De qualquer forma, a instalação usa encriptação completa por defeito e a opção de disco inteiro apagará a unidade selecionada, por isso não se esqueça de fazer uma cópia de segurança antes de usar uma unidade existente!

Num Mac com Apple Silicon, a instalação faz-se a partir do macOS, sem ISO nem pen USB. Consulte [Omarchy para Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Primeiro, [transfira o ISO do Omarchy](https://omarchy.org/), coloque-o numa pen USB (use o [Rufus](https://rufus.ie/) no Windows, o [balenaEtcher](https://etcher.balena.io/) no Mac ou o [caligula](https://github.com/ifd3f/caligula) no Linux) e arranque a partir da pen.

_Deve desativar o Secure Boot e/ou o TPM na BIOS. Tem de desativar estas opções para poder instalar o Omarchy. São esquemas de segurança da Microsoft pensados para o Windows e para distribuições Linux afiliadas à Microsoft._

Em seguida, responda às perguntas de configuração e confirme-as assim:

 ![install-config](images/install-config.webp)

Depois, selecione uma unidade para a instalação, sente-se e veja o espetáculo da instalação a decorrer. Pode ficar concluída em menos de um minuto nas máquinas modernas mais rápidas, mas não deverá demorar mais de 5 minutos, mesmo num computador mais antigo.

 ![install-done](images/install-done.webp)

Agora está pronto para o Omarchy!

### Use um teclado com fios ou de 2,4 GHz!

A encriptação completa do disco não lhe permitirá introduzir a palavra-passe a partir de um teclado Bluetooth no arranque. Tal como não pode usar um teclado Bluetooth para entrar na BIOS de um PC. Precisará de um teclado que use um dongle de 2,4 GHz ou um cabo (o que, de qualquer forma, é muito melhor para a latência!). Pessoalmente, adoro o [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalar para outro proprietário

Se estiver a preparar uma máquina para outra pessoa — um familiar, um novo colaborador, um comprador — não deve responder às perguntas pessoais em nome dela. Prima `Ctrl + C` no primeiríssimo ecrã do instalador (a seleção do teclado), e o Omarchy propor-lhe-á preparar a máquina para outro proprietário. O sistema instala-se de imediato, mas toda a configuração pessoal — disposição do teclado, nome de utilizador, palavra-passe — fica adiada até a máquina arrancar pela primeira vez. A unidade continua encriptada, e a palavra-passe que o novo proprietário escolher nesse primeiro arranque torna-se também a palavra-passe de encriptação. (Uma máquina que já tenha usado também pode ser entregue sem reinstalação — consulte [repor o computador](48-security.md).)

### Instalações não assistidas

O ISO também pode instalar-se completamente sozinho — sem teclado, sem assistente — quando a sua configuração lhe é fornecida numa segunda unidade. É assim que deve tratar o Omarchy como imagem base para VMs e máquinas de uma frota. Consulte [instalações não assistidas](51-unattended-installs.md).

### Encriptação

O Omarchy é sempre instalado com encriptação. É a escolha segura e responsável para qualquer computador que possa ser perdido ou roubado. Não vai querer que alguém com acesso ao seu hardware consiga chegar aos seus dados!

Para uma máquina que tenha de arrancar sem ninguém presente para escrever a palavra-passe do disco, como uma máquina remota ou uma que tenha entregue a um agent, ative antes o [início de sessão sem palavra-passe](48-security.md#passwordless-login).

### Idioma

O Omarchy fala 50 idiomas — o mesmo conjunto do omarchy.org — e o inglês é o idioma por defeito. Para mudar, abra o menu do Omarchy e vá a _Setup > Region > Language_, ou execute `omarchy language <code>` num terminal (`omarchy language list` mostra os códigos). O menu, o ambiente de trabalho e as próprias notificações do Omarchy mudam de idioma imediatamente, e todas as aplicações que abrir a seguir acompanham a mudança. As aplicações que já estavam abertas mudam quando as reiniciar.

Para manter o idioma mas escrever datas, horas, números, valores monetários, unidades e tamanhos de papel à maneira de outra região (inglês com datas europeias e um relógio de 24 horas, por exemplo), escolha uma região em _Setup > Region > Formats_, onde cada opção mostra um exemplo, ou execute `omarchy region formats <code>` (`omarchy region formats list` mostra os códigos). _Same as language_ repõe os formatos próprios do idioma. Tal como numa mudança de idioma, a alteração abrange as aplicações que abrir a seguir.

O Omarchy tem duas edições. A edição China tem os mirrors da China do Omarchy e aplicações que funcionam na China continental em vez das bloqueadas, com os respetivos atalhos de teclado; a edição global é tudo o resto. O instalador escolhe a edição China a partir de um fuso horário da China continental. Para mudar, escolha _China_ ou _Global_ em _Setup > Region > Edition_, ou execute `omarchy region set cn` ou `omarchy region set global`. A mudança adiciona as aplicações e os atalhos de teclado da edição e atualiza o sistema a partir dos seus mirrors de imediato; as ferramentas de desenvolvimento, como o npm, o pip e o Go, acompanham a mudança após o próximo reinício.

### Ajuda se ficar bloqueado

Se ficar bloqueado, normalmente encontrará alguém disposto a ajudar no canal _#omarchy-help_ do [Discord da comunidade](https://omarchy.org/discord).
