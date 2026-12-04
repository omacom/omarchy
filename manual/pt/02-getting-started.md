# Primeiros Passos

O Omarchy instala-se com uma ISO. Pode escolher entre uma instalação em todo o disco, que ocupa a unidade inteira, ou uma instalação em espaço livre, que coloca o Omarchy no espaço não atribuído de uma unidade — é assim que faz dual boot ao lado do Windows ou de outro sistema operativo (consulte [instalação em dual boot](50-dual-boot-install.md) — note que primeiro terá de desligar o BitLocker no Windows). De qualquer forma, a instalação usa encriptação total por defeito e a opção de todo o disco vai apagar a unidade selecionada, por isso certifique-se de que faz uma cópia de segurança antes de usar uma unidade existente!

Num Mac com Apple Silicon, a instalação faz-se a partir do macOS, sem ISO nem pen USB. Consulte [Omarchy para Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Primeiro, [descarregue a ISO do Omarchy](https://omarchy.org/), coloque-a numa pen USB (use [Rufus](https://rufus.ie/) no Windows, [balenaEtcher](https://etcher.balena.io/) no Mac ou [caligula](https://github.com/ifd3f/caligula) no Linux) e arranque a partir da pen.

Desligue o **Secure Boot** nas definições UEFI antes de arrancar a partir da pen USB, mas deixe o **TPM 2.0** ligado. Pode [configurar o Secure Boot](48-security.md#secure-boot) depois de o Omarchy estar instalado.

Depois, responda às perguntas de configuração e confirme-as assim:

 ![install-config](images/install-config.webp)

Depois, selecione uma unidade para a instalação, recoste-se e veja o espetáculo da instalação a acontecer. Pode ficar pronta em menos de um minuto nas máquinas modernas mais rápidas, mas não deve demorar mais de 5 minutos mesmo num computador mais antigo.

 ![install-done](images/install-done.webp)

Agora está pronto para o Omarchy!

### Utilize um teclado com fios ou de 2.4ghz!

A encriptação de todo o disco não lhe permite introduzir a palavra-passe a partir de um teclado Bluetooth no arranque. Tal como não pode usar um teclado Bluetooth para entrar na BIOS de um PC. Precisa de um teclado que use um dongle de 2.4ghz ou um cabo (o que é muito melhor para a latência, de qualquer forma!). Pessoalmente, adoro o [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalar para outro proprietário

Se estiver a configurar uma máquina para outra pessoa — um familiar, um novo funcionário, um comprador — não deve responder às perguntas pessoais em nome dela. Prima `Ctrl + C` no primeiríssimo ecrã do instalador (a seleção do teclado) e o Omarchy irá propor preparar a máquina para outro proprietário. O sistema instala-se de imediato, mas toda a configuração pessoal — disposição do teclado, nome de utilizador, palavra-passe — fica adiada até a máquina arrancar pela primeira vez. A unidade continua encriptada e a palavra-passe que o novo proprietário escolher nesse primeiro arranque também se torna a palavra-passe de encriptação. (Uma máquina que já tenha estado a usar também pode ser entregue sem reinstalação — consulte [repor o computador](48-security.md).)

### Instalações não assistidas

A ISO também se pode instalar completamente sozinha — sem teclado, sem assistente — quando lhe é fornecida a sua configuração numa segunda unidade. É assim que deve tratar o Omarchy como imagem de base para VMs e máquinas de um parque. Consulte [instalações não assistidas](51-unattended-installs.md).

### Encriptação

O Omarchy é sempre instalado com encriptação. É a escolha segura e responsável para qualquer computador que possa ser perdido ou roubado. Não quer que ninguém com acesso ao seu hardware consiga obter os seus dados!

Para uma máquina que tem de arrancar sem ninguém presente para introduzir a palavra-passe do disco, como uma máquina remota ou uma que tenha entregue a um agente, ative, em vez disso, [o início de sessão sem palavra-passe](48-security.md#passwordless-login).

### Idioma

O Omarchy fala 50 idiomas — o mesmo conjunto de omarchy.org — e o inglês é o idioma por defeito. Para mudar, abra o menu do Omarchy e vá a _Configuração > Região > Idioma_, ou execute `omarchy language <code>` num terminal (`omarchy language list` mostra os códigos). O menu, o ambiente de trabalho e as notificações do próprio Omarchy mudam de idioma de imediato, e todas as aplicações que abrir depois também acompanham. As aplicações que já estavam abertas mudam assim que as reiniciar.

Para manter o idioma mas escrever datas, horas, números, dinheiro, unidades e tamanhos de papel como faz outra região (inglês com datas europeias e um relógio de 24 horas, por exemplo), escolha uma região em _Configuração > Região > Formatos_, onde cada opção mostra um exemplo, ou execute `omarchy region formats <code>` (`omarchy region formats list` mostra os códigos). _Igual ao idioma_ volta aos formatos do próprio idioma. Tal como numa mudança de idioma, chega às aplicações que abrir depois.

O Omarchy tem duas edições. A edição China tem os mirrors da China do Omarchy e aplicações que funcionam na China continental em vez das bloqueadas, com os respetivos atalhos de teclado; a edição global é tudo o resto. O instalador escolhe a edição China a partir de um fuso horário da China continental. Para mudar, escolha _China_ ou _Global_ em _Configuração > Região > Edição_, ou execute `omarchy region set cn` ou `omarchy region set global`. Adiciona as aplicações e os atalhos de teclado da edição e atualiza o sistema a partir dos seus mirrors de imediato; as ferramentas de desenvolvimento, como npm, pip e Go, acompanham depois do próximo reinício.

### Ajuda se ficar bloqueado

Se ficar bloqueado, normalmente encontra alguém disposto a ajudar no canal _#omarchy-help_ no [Discord da comunidade](https://omarchy.org/discord).
