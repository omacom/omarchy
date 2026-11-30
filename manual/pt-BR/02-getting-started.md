# Primeiros passos

O Omarchy é instalado usando uma ISO. Você pode escolher entre uma instalação em disco inteiro, que ocupa toda a unidade, ou uma instalação em espaço livre, que coloca o Omarchy no espaço não alocado de uma unidade — é assim que você faz dual boot ao lado do Windows ou de outro sistema operacional (consulte [instalação em dual boot](50-dual-boot-install.md) — observe que primeiro você precisará desativar o BitLocker no Windows). De qualquer forma, a instalação usa criptografia completa por padrão, e a opção de disco inteiro apagará a unidade selecionada, portanto faça um backup antes de usar uma unidade existente!

Em um Mac com Apple Silicon, a instalação é feita a partir do macOS, sem ISO nem pendrive USB. Consulte [Omarchy para Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Primeiro [baixe a ISO do Omarchy](https://omarchy.org/), coloque-a em um pendrive USB (use o [Rufus](https://rufus.ie/) no Windows, o [balenaEtcher](https://etcher.balena.io/) no Mac ou o [caligula](https://github.com/ifd3f/caligula) no Linux) e inicialize a partir do pendrive.

_Você deve desativar o Secure Boot e/ou o TPM na BIOS. Você precisa desativar isso para poder instalar o Omarchy. São esquemas de segurança da Microsoft feitos para o Windows e para distribuições Linux afiliadas à Microsoft._

Em seguida, responda às perguntas de configuração e confirme-as assim:

 ![install-config](images/install-config.webp)

Depois selecione uma unidade para a instalação e relaxe enquanto assiste ao espetáculo da instalação. Em máquinas modernas mais rápidas, ela pode terminar em menos de um minuto, mas não deve levar mais de 5 minutos nem mesmo em um computador mais antigo.

 ![install-done](images/install-done.webp)

Agora você está pronto para o Omarchy!

### Use um teclado com fio ou de 2.4ghz!

A criptografia de disco inteiro não permitirá digitar a senha com um teclado Bluetooth na inicialização. É igual a não poder usar um teclado Bluetooth para entrar na BIOS de um PC. Você precisará de um teclado que use um dongle de 2.4ghz ou um cabo (que também é muito melhor para a latência!). Eu pessoalmente adoro o [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalando para outro proprietário

Se você estiver configurando uma máquina para outra pessoa — um familiar, um novo funcionário, um comprador — não deve responder às perguntas pessoais em nome dela. Pressione `Ctrl + C` logo na primeira tela do instalador (a seleção de teclado), e o Omarchy oferecerá preparar a máquina para outro proprietário. O sistema é instalado imediatamente, mas toda a configuração pessoal — layout do teclado, nome de usuário, senha — é adiada até a máquina inicializar pela primeira vez. A unidade continua criptografada por padrão, e a senha que o novo proprietário escolher nessa primeira inicialização também se torna a senha de criptografia. (Uma máquina que você já vinha usando também pode ser entregue sem reinstalação — consulte [redefinir o computador](48-security.md).)

### Instalações não assistidas

A ISO também pode instalar tudo completamente sozinha — sem teclado, sem assistente — quando recebe sua configuração em uma segunda unidade. É assim que se trata o Omarchy como uma imagem base para VMs e máquinas de uma frota. Consulte [instalações não assistidas](51-unattended-installs.md).

### Criptografia

O Omarchy é sempre instalado com criptografia. É a escolha segura e responsável para qualquer computador que possa ser perdido ou roubado. Você não quer que qualquer pessoa com acesso ao seu hardware consiga obter seus dados!

Para uma máquina que precisa inicializar sem ninguém presente para digitar a senha do disco, como uma máquina remota ou uma que você entregou a um agente, ative o [Login sem senha](48-security.md#passwordless-login).

### Idioma

O Omarchy fala 50 idiomas — o mesmo conjunto do omarchy.org — e o inglês é o padrão. Para trocar, abra o menu do Omarchy e vá para _Configuração > Região > Idioma_, ou execute `omarchy language <code>` em um terminal (`omarchy language list` mostra os códigos). O menu, a área de trabalho e as notificações do próprio Omarchy mudam de idioma imediatamente, e todos os aplicativos abertos depois também acompanham. Os aplicativos que já estavam abertos mudam quando você os reinicia.

Para manter o idioma, mas escrever datas, horários, números, dinheiro, unidades e tamanhos de papel do jeito que outra região faz (inglês com datas europeias e relógio de 24 horas, por exemplo), escolha uma região em _Configuração > Região > Formatos_, onde cada opção mostra um exemplo, ou execute `omarchy region formats <code>` (`omarchy region formats list` mostra os códigos). _O mesmo do idioma_ volta aos formatos próprios do idioma. Assim como na troca de idioma, isso vale para os aplicativos abertos depois.

O Omarchy vem em duas edições. A edição China tem os espelhos do Omarchy na China e aplicativos que funcionam na China continental no lugar dos bloqueados, com suas teclas de atalho; a edição global é todo o resto. O instalador escolhe a edição China a partir de um fuso horário da China continental. Para trocar, escolha _China_ ou _Global_ em _Configuração > Região > Edição_, ou execute `omarchy region set cn` ou `omarchy region set global`. Isso adiciona os aplicativos e as teclas de atalho da edição e atualiza o sistema a partir de seus espelhos imediatamente; ferramentas de desenvolvedor como npm, pip e Go acompanham após a próxima reinicialização. Em máquinas ARM, os pacotes do sistema continuam vindo dos espelhos globais, pois os da China por enquanto só têm pacotes x86.

### Ajuda se você ficar travado

Se você ficar travado, geralmente dá para encontrar alguém disposto a ajudar no canal _#omarchy-help_ no [Discord da comunidade](https://omarchy.org/discord).
