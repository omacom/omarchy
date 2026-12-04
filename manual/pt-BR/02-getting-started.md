# Primeiros passos

O Omarchy é instalado usando uma ISO. Você pode escolher entre uma instalação em disco inteiro, que ocupa a unidade inteira, ou uma instalação em espaço livre, que coloca o Omarchy no espaço não alocado de uma unidade — é assim que você faz dual boot ao lado do Windows ou de outro sistema operacional (consulte [instalação em dual boot](50-dual-boot-install.md) — observe que primeiro você precisará desativar o BitLocker no Windows). De qualquer forma, a instalação usa criptografia completa por padrão, e a opção de disco inteiro apagará a unidade selecionada, portanto, faça um backup antes de usar uma unidade existente!

Em um Mac com Apple Silicon, você instala a partir do macOS, sem ISO ou pen drive USB. Consulte [Omarchy para Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Primeiro, [baixe a ISO do Omarchy](https://omarchy.org/), coloque-a em um pen drive USB (use o [Rufus](https://rufus.ie/) no Windows, o [balenaEtcher](https://etcher.balena.io/) no Mac ou o [caligula](https://github.com/ifd3f/caligula) no Linux) e inicialize a partir do pen drive.

Desative o **Secure Boot** nas configurações UEFI antes de inicializar pelo pen drive USB, mas mantenha o **TPM 2.0** ativado. Você pode [configurar o Secure Boot](48-security.md#secure-boot) depois que o Omarchy estiver instalado.

Em seguida, responda às perguntas de configuração e confirme-as assim:

 ![install-config](images/install-config.webp)

Depois, selecione uma unidade para a sua instalação e relaxe enquanto assiste ao show da instalação. Ela pode ser concluída em menos de um minuto nas máquinas modernas mais rápidas, mas não deve levar mais de 5 minutos mesmo em um computador mais antigo.

 ![install-done](images/install-done.webp)

Agora você está pronto para usar o Omarchy!

### Use um teclado com fio ou de 2.4ghz!

A criptografia de disco inteiro não permitirá que você digite a senha com um teclado Bluetooth na inicialização. Assim como você não pode usar um teclado Bluetooth para entrar na BIOS em um PC. Você precisará de um teclado que use um dongle de 2.4ghz ou um cabo (o que é muito melhor para a latência, de qualquer forma!). Pessoalmente, eu adoro o [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalando para outro proprietário

Se você está configurando uma máquina para outra pessoa — um familiar, um novo funcionário, um comprador — não deve responder às perguntas pessoais em nome dela. Pressione `Ctrl + C` na primeiríssima tela do instalador (a de seleção do teclado), e o Omarchy oferecerá preparar a máquina para outro proprietário. O sistema é instalado imediatamente, mas toda a configuração pessoal — layout do teclado, nome de usuário, senha — é adiada até a máquina ser inicializada pela primeira vez. A unidade continua criptografada, e a senha que o novo proprietário escolher nessa primeira inicialização também se torna a senha de criptografia. (Uma máquina que você já vinha usando também pode ser entregue sem reinstalação — consulte [redefinindo o computador](48-security.md).)

### Instalações não assistidas

A ISO também pode instalar completamente sozinha — sem teclado, sem assistente — quando recebe a sua configuração em uma segunda unidade. É assim que se trata o Omarchy como uma imagem base para VMs e frotas de máquinas. Consulte [instalações não assistidas](51-unattended-installs.md).

### Criptografia

O Omarchy é sempre instalado com criptografia. É a escolha segura e responsável para qualquer computador que possa ser perdido ou roubado. Você não quer que qualquer pessoa com acesso ao seu hardware consiga obter os seus dados!

Para uma máquina que precisa inicializar sem ninguém presente para digitar a senha do disco, como uma máquina remota ou uma que você entregou a um agent, ative o [login sem senha](48-security.md#passwordless-login).

### Idioma

O Omarchy fala 50 idiomas — o mesmo conjunto do omarchy.org — e o inglês é o padrão. Para trocar, abra o menu do Omarchy e vá para _Configuração > Região > Idioma_, ou execute `omarchy language <code>` em um terminal (`omarchy language list` mostra os códigos). O menu, a área de trabalho e as notificações do próprio Omarchy mudam de idioma imediatamente, e todos os aplicativos que você abrir depois também acompanham. Aplicativos que já estavam abertos mudam depois que você os reinicia.

Para manter o idioma, mas escrever datas, horários, números, dinheiro, unidades e tamanhos de papel do jeito de outra região (inglês com datas europeias e um relógio de 24 horas, por exemplo), escolha uma região em _Configuração > Região > Formatos_, onde cada opção mostra um exemplo, ou execute `omarchy region formats <code>` (`omarchy region formats list` mostra os códigos). _Igual ao idioma_ volta aos formatos do próprio idioma. Como em uma troca de idioma, isso alcança os aplicativos que você abrir depois.

O Omarchy vem em duas edições. A edição China tem os espelhos da China do Omarchy, e aplicativos que funcionam na China continental no lugar dos bloqueados, com os seus atalhos; a edição global é todo o resto. O instalador escolhe a edição China a partir de um fuso horário da China continental. Para trocar, escolha _China_ ou _Global_ em _Configuração > Região > Edição_, ou execute `omarchy region set cn` ou `omarchy region set global`. Isso adiciona os aplicativos e atalhos da edição e atualiza o sistema a partir dos seus espelhos imediatamente; ferramentas de desenvolvedor como npm, pip e Go acompanham após a sua próxima reinicialização.

### Ajuda se você travar

Se você travar, geralmente consegue encontrar alguém disposto a ajudar no canal _#omarchy-help_ na [Discord da comunidade](https://omarchy.org/discord).
