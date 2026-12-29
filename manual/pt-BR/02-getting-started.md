# Primeiros Passos

O Omarchy é instalado usando uma ISO. Você pode escolher entre uma instalação em disco inteiro, que ocupa todo o drive, ou uma instalação em espaço livre, que coloca o Omarchy no espaço não alocado de um drive — é assim que você faz dual boot junto com o Windows ou outro sistema operacional (consulte [instalação em dual boot](50-dual-boot-install.md) — observe que primeiro você precisará desativar o BitLocker no Windows). De qualquer forma, a instalação é sempre totalmente criptografada, e a opção de disco inteiro apagará o drive selecionado, portanto faça um backup antes de usar um drive existente!

Em um Mac com Apple Silicon, a instalação é feita a partir do macOS, sem ISO nem pendrive USB. Consulte [Omarchy para Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Primeiro, [baixe a ISO do Omarchy](https://omarchy.org/), coloque-a em um pendrive USB (use o [Rufus](https://rufus.ie/) no Windows, o [balenaEtcher](https://etcher.balena.io/) no Mac ou o [caligula](https://github.com/ifd3f/caligula) no Linux) e inicialize a partir do pendrive.

Existem três ISOs, então escolha a adequada para a sua máquina:

- **x86** para PCs com processador Intel ou AMD.
- **ARM** para o NVIDIA DGX Spark, laptops RTX Spark da ASUS e da Dell, e o Raspberry Pi 4.
- **Snapdragon** para laptops com processador Qualcomm Snapdragon.

Na China continental, baixe as ISOs da edição China em [omarchy.cn](https://omarchy.cn/).

O Omarchy oferece suporte ao Secure Boot, e você o [configura](48-security.md#secure-boot) depois que o Omarchy estiver instalado. O próprio pendrive USB ainda não consegue inicializar com ele ativado, então desative o **Secure Boot** nas configurações UEFI antes de inicializar pelo pendrive, mas mantenha o **TPM 2.0** ativado.

Não está pronto para instalar? Pressione `Space` na tela de boas-vindas do instalador para experimentar toda a área de trabalho do Omarchy sem tocar nos seus discos. O hardware e os drivers da sua máquina são configurados para a sessão, para que você possa testar Wi-Fi, som, temas e aplicativos de verdade.

Em seguida, responda às perguntas de configuração e confirme-as assim:

 ![install-config](images/install-config.webp)

Depois selecione um drive para a instalação e relaxe enquanto assiste ao show da instalação. Ela pode terminar em menos de um minuto nas máquinas modernas mais rápidas, mas não deve levar mais de 5 minutos nem mesmo em um computador mais antigo.

 ![install-done](images/install-done.webp)

Agora você está pronto para o Omarchy!

### Use um teclado com fio ou de 2.4ghz!

A criptografia de disco inteiro não permitirá que você digite a senha em um teclado Bluetooth na inicialização. Assim como você não pode usar um teclado Bluetooth para entrar na BIOS de um PC. Você precisará de um teclado que use um dongle de 2.4ghz ou um cabo (que, aliás, é muito melhor para a latência!). Eu pessoalmente adoro o [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalando para outro proprietário

Se você estiver configurando uma máquina para outra pessoa — um familiar, um novo funcionário, um comprador — não deve responder às perguntas pessoais em nome dela. Pressione `Ctrl + C` na primeiríssima tela do instalador (a seleção de teclado), e o Omarchy oferecerá preparar a máquina para outro proprietário. O sistema é instalado na hora, mas toda a configuração pessoal — layout do teclado, nome de usuário, senha — é adiada até a máquina ser inicializada pela primeira vez. O drive continua criptografado, e a senha que o novo proprietário escolher nessa primeira inicialização também se torna a senha de criptografia. (Uma máquina que você já vinha usando também pode ser entregue sem reinstalação — consulte [redefinindo o computador](48-security.md).)

### Instalações autônomas

A ISO também pode instalar tudo completamente sozinha — sem teclado, sem assistente — quando recebe sua configuração em um segundo drive. É assim que se trata o Omarchy como uma imagem base para VMs e frotas de máquinas. Consulte [instalações autônomas](51-unattended-installs.md).

### Criptografia

O Omarchy é sempre instalado com criptografia. É a escolha segura e responsável para qualquer computador que possa ser perdido ou roubado. Você não quer que qualquer pessoa com acesso ao seu hardware consiga obter seus dados!

Para uma máquina que precisa inicializar sem ninguém presente para digitar a senha do disco, como uma máquina remota ou uma que você entregou a um agent, ative o [login sem senha](48-security.md#passwordless-login).

### Idioma

O Omarchy fala 50 idiomas — o mesmo conjunto do omarchy.org — e o inglês é o padrão. Para mudar, abra o menu do Omarchy e vá para _Configuração > Região > Idioma_, ou execute `omarchy language <code>` em um terminal (`omarchy language list` mostra os códigos). O menu, a área de trabalho e as notificações do próprio Omarchy mudam de idioma imediatamente, e todos os aplicativos que você abrir depois também acompanham. Os aplicativos que já estavam abertos mudam depois que você os reinicia.

Para manter o idioma, mas escrever datas, horas, números, dinheiro, unidades e tamanhos de papel do jeito que outra região faz (inglês com datas europeias e relógio de 24 horas, por exemplo), escolha uma região em _Configuração > Região > Formatos_, onde cada opção mostra um exemplo, ou execute `omarchy region formats <code>` (`omarchy region formats list` mostra os códigos). _O mesmo que o idioma_ volta aos formatos do próprio idioma. Como uma troca de idioma, ela alcança os aplicativos que você abrir depois.

O Omarchy vem em duas edições. A edição China tem os mirrors da China do Omarchy e aplicativos que funcionam na China continental no lugar dos bloqueados, com seus atalhos de teclado; a edição global é todo o resto. O instalador escolhe a edição China a partir de um fuso horário da China continental. Para trocar, escolha _China_ ou _Global_ em _Configuração > Região > Edição_, ou execute `omarchy region set cn` ou `omarchy region set global`. Ela adiciona os aplicativos e atalhos de teclado da edição e atualiza o sistema a partir de seus mirrors na hora; ferramentas de desenvolvedor como npm, pip e Go acompanham depois do próximo reinício.

### Ajuda se você travar

Se você travar, geralmente consegue encontrar alguém disposto a ajudar no canal _#omarchy-help_ no [Discord da comunidade](https://omarchy.org/discord).
