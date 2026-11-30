# Primeiros Passos

O Omarchy é instalado através de um ISO. Pode escolher entre uma instalação em disco inteiro, que ocupa toda a unidade, ou uma instalação em espaço livre, que coloca o Omarchy no espaço não atribuído de uma unidade — é assim que faz arranque duplo juntamente com o Windows ou outro sistema operativo (consulte [instalação em arranque duplo](50-dual-boot-install.md) — tenha em atenção que terá primeiro de desativar o BitLocker no Windows). De qualquer forma, a instalação tem por predefinição a encriptação completa, e a opção de disco inteiro vai apagar a unidade selecionada, por isso não se esqueça de fazer uma cópia de segurança antes de utilizar uma unidade existente!

Num Mac com Apple Silicon, a instalação é feita a partir do macOS, sem ISO nem pen USB. Consulte [Omarchy para Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Primeiro, [transfira o ISO do Omarchy](https://omarchy.org/), coloque-o numa pen USB (utilize o [Rufus](https://rufus.ie/) no Windows, o [balenaEtcher](https://etcher.balena.io/) no Mac ou o [caligula](https://github.com/ifd3f/caligula) no Linux) e arranque a partir da pen.

_Tem de desativar o Secure Boot e/ou o TPM na BIOS. Tem de os desativar para conseguir instalar o Omarchy. São esquemas de segurança da Microsoft pensados para o Windows e para distribuições Linux afiliadas à Microsoft._

Depois responda às perguntas de configuração e confirme-as assim:

 ![install-config](images/install-config.webp)

Depois selecione uma unidade para a instalação e relaxe enquanto assiste ao espetáculo da instalação. Nas máquinas modernas mais rápidas, fica pronto em menos de um minuto, mas não deverá demorar mais de 5 minutos, mesmo num computador mais antigo.

 ![install-done](images/install-done.webp)

Agora está pronto para o Omarchy!

### Utilize um teclado com fios ou de 2.4ghz!

A encriptação de disco inteiro não lhe vai permitir introduzir a palavra-passe a partir de um teclado Bluetooth no arranque. Tal como não pode utilizar um teclado Bluetooth para aceder à BIOS num PC. Vai precisar de um teclado que utilize um dongle de 2.4ghz ou um cabo (o que até é muito melhor em termos de latência!). Pessoalmente, adoro o [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalar para outro proprietário

Se estiver a configurar uma máquina para outra pessoa — um familiar, um novo funcionário, um comprador — não deve responder às perguntas pessoais em nome dela. Prima `Ctrl + C` no primeiro ecrã do instalador (a seleção do teclado), e o Omarchy vai propor preparar a máquina para outro proprietário. O sistema é instalado de imediato, mas toda a configuração pessoal — disposição do teclado, nome de utilizador, palavra-passe — é adiada até a máquina arrancar pela primeira vez. A unidade continua encriptada por predefinição, e a palavra-passe que o novo proprietário escolher nesse primeiro arranque torna-se também a palavra-passe de encriptação. (Uma máquina que já tenha estado a utilizar também pode ser entregue sem reinstalação — consulte [repor o computador](48-security.md).)

### Instalações não assistidas

O ISO também se pode instalar completamente sozinho — sem teclado, sem assistente — quando a configuração lhe é fornecida numa segunda unidade. É assim que se trata o Omarchy como uma imagem base para VMs e máquinas de frota. Consulte [instalações não assistidas](51-unattended-installs.md).

### Encriptação

O Omarchy é sempre instalado com encriptação. É a escolha segura e responsável para qualquer computador que possa ser perdido ou roubado. Não quer que qualquer pessoa com acesso ao seu hardware consiga obter os seus dados!

Para uma máquina que tenha de arrancar sem ninguém presente para escrever a palavra-passe do disco, como uma máquina remota ou uma que tenha entregue a um agent, ative antes o [início de sessão sem palavra-passe](48-security.md#passwordless-login).

### Idioma

O Omarchy fala 50 idiomas — o mesmo conjunto que o omarchy.org — e o inglês é o predefinido. Para mudar, abra o menu do Omarchy e vá a _Setup > Region > Language_, ou execute `omarchy language <code>` num terminal (`omarchy language list` mostra os códigos). O menu, o ambiente de trabalho e as notificações do próprio Omarchy mudam de idioma de imediato, e todas as aplicações que abrir depois também acompanham. As aplicações que já estavam abertas mudam assim que as reiniciar.

Para manter o idioma mas escrever datas, horas, números, dinheiro, unidades e tamanhos de papel como se faz noutra região (inglês com datas europeias e relógio de 24 horas, por exemplo), escolha uma região em _Setup > Region > Formats_, onde cada opção mostra um exemplo, ou execute `omarchy region formats <code>` (`omarchy region formats list` mostra os códigos). _Same as language_ repõe os formatos próprios do idioma. Tal como numa mudança de idioma, afeta as aplicações que abrir depois.

O Omarchy está disponível em duas edições. A edição China inclui os mirrors da China do Omarchy e aplicações que funcionam na China continental em vez das bloqueadas, com os respetivos atalhos de teclado; a edição global é tudo o resto. O instalador escolhe a edição China a partir de um fuso horário da China continental. Para mudar, escolha _China_ ou _Global_ em _Setup > Region > Edition_, ou execute `omarchy region set cn` ou `omarchy region set global`. Adiciona as aplicações e atalhos de teclado da edição e atualiza o sistema a partir dos seus mirrors de imediato; ferramentas de desenvolvimento como npm, pip e Go acompanham após o próximo reinício. Em máquinas ARM, os pacotes do sistema continuam a vir dos mirrors globais, uma vez que os da China até agora só têm pacotes x86.

### Ajuda se ficar bloqueado

Se ficar bloqueado, normalmente encontra alguém disposto a ajudar no canal _#omarchy-help_ no [Discord da comunidade](https://omarchy.org/discord).
