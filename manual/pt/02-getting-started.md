# Primeiros passos

O Omarchy instala-se com uma ISO. Pode escolher entre uma instalação em disco completo, que ocupa todo o disco, e uma instalação em espaço livre, que coloca o Omarchy no espaço não atribuído de um disco — é assim que faz arranque duplo ao lado do Windows ou de outro sistema operativo (consulte [instalação em arranque duplo](50-dual-boot-install.md) — tenha em atenção que primeiro terá de desativar o BitLocker no Windows). Em qualquer dos casos, a instalação utiliza encriptação completa por predefinição e a opção de disco completo irá apagar o disco selecionado, por isso certifique-se de que faz uma cópia de segurança antes de utilizar um disco já existente!

Num Mac com Apple Silicon, a instalação faz-se a partir do macOS, sem ISO nem pen USB. Consulte [Omarchy para Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Descarregue a ISO do Omarchy](https://omarchy.org/) primeiro, coloque-a numa pen USB (utilize o [Rufus](https://rufus.ie/) no Windows, o [balenaEtcher](https://etcher.balena.io/) no Mac ou o [caligula](https://github.com/ifd3f/caligula) no Linux) e arranque a partir da pen.

_Tem de desativar o Secure Boot e/ou o TPM na BIOS. Tem de os desativar para conseguir instalar o Omarchy. São esquemas de segurança da Microsoft destinados ao Windows e a distribuições Linux associadas à Microsoft._

Depois responda às perguntas de configuração e confirme-as assim:

 ![install-config](images/install-config.webp)

Depois selecione um disco para a instalação e recoste-se a assistir ao espetáculo da instalação. Pode ficar concluída em menos de um minuto nas máquinas modernas mais rápidas, mas não deve demorar mais de 5 minutos, mesmo num computador mais antigo.

 ![install-done](images/install-done.webp)

Agora está pronto para o Omarchy!

### Utilize um teclado com cabo ou de 2,4 GHz!

A encriptação de disco completo não permite introduzir a palavra-passe a partir de um teclado Bluetooth no arranque. Tal como não pode utilizar um teclado Bluetooth para entrar na BIOS num PC. Precisa de um teclado que utilize um dongle de 2,4 GHz ou um cabo (o que, de qualquer forma, é muito melhor para a latência!). Pessoalmente, adoro o [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalar para outro proprietário

Se estiver a preparar uma máquina para outra pessoa — um familiar, um novo funcionário ou um comprador — não deve responder às perguntas pessoais em nome dela. Prima `Ctrl + C` no primeiríssimo ecrã do instalador (a seleção do teclado) e o Omarchy proporá preparar a máquina para outro proprietário. O sistema instala-se de imediato, mas toda a configuração pessoal — disposição do teclado, nome de utilizador e palavra-passe — fica adiada até a máquina arrancar pela primeira vez. O disco continua encriptado por predefinição e a palavra-passe que o novo proprietário escolher nesse primeiro arranque torna-se também a palavra-passe de encriptação. (Uma máquina que já esteja a utilizar também pode ser entregue sem reinstalação — consulte [repor o computador](48-security.md).)

### Instalações não assistidas

A ISO também pode instalar-se completamente sozinha — sem teclado, sem assistente — quando lhe é entregue a configuração num segundo disco. É essa a forma de tratar o Omarchy como uma imagem de base para VMs e para um parque de máquinas. Consulte [instalações não assistidas](51-unattended-installs.md).

### Encriptação

O Omarchy é sempre instalado com encriptação. É a opção segura e responsável para qualquer computador que possa ser perdido ou roubado. Não quer que alguém com acesso ao seu hardware consiga aceder aos seus dados!

Para uma máquina que tem de arrancar sem ninguém presente para introduzir a palavra-passe do disco, como uma máquina remota ou uma que tenha entregue a um agente, ative o [início de sessão sem palavra-passe](48-security.md#passwordless-login) em vez disso.

### Idioma

O Omarchy fala 50 línguas — o mesmo conjunto de omarchy.org — e o inglês é a predefinição. Para mudar, abra o menu do Omarchy e aceda a _Configuração > Região > Idioma_, ou execute `omarchy language <code>` num terminal (`omarchy language list` mostra os códigos). O menu, o ambiente de trabalho e as notificações do próprio Omarchy mudam de idioma de imediato e todas as aplicações que abrir depois também seguem essa mudança. As aplicações que já estavam abertas mudam assim que as reiniciar.

Para manter o idioma, mas escrever datas, horas, números, valores monetários, unidades e tamanhos de papel à maneira de outra região (inglês com datas europeias e um relógio de 24 horas, por exemplo), escolha uma região em _Configuração > Região > Formatos_, onde cada opção mostra um exemplo, ou execute `omarchy region formats <code>` (`omarchy region formats list` mostra os códigos). _Igual ao idioma_ volta aos formatos próprios do idioma. Tal como uma mudança de idioma, esta alteração aplica-se às aplicações que abrir depois.

O Omarchy está disponível em duas edições. A edição China inclui os mirrors da China do Omarchy e aplicações que funcionam na China continental em substituição das bloqueadas, com as respetivas teclas de atalho; a edição global é tudo o resto. O instalador escolhe a edição China a partir de um fuso horário da China continental. Para mudar, escolha _China_ ou _Global_ em _Configuração > Região > Edição_, ou execute `omarchy region set cn` ou `omarchy region set global`. A mudança adiciona as aplicações e teclas de atalho da edição e atualiza o sistema a partir dos respetivos mirrors de imediato; as ferramentas de desenvolvimento, como o npm, o pip e o Go, seguem essa mudança após o próximo reinício. No Apple Silicon, os pacotes Asahi continuam a vir do GitHub, pelo que atualizar aí exige que o GitHub esteja acessível.

### Ajuda se ficar bloqueado

Se ficar bloqueado, costuma encontrar alguém disponível para ajudar no canal _#omarchy-help_ no [Discord da comunidade](https://omarchy.org/discord).
