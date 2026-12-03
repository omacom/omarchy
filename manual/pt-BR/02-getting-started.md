# Primeiros passos

O Omarchy é instalado usando uma ISO. Você pode escolher entre uma instalação em disco inteiro, que ocupa todo o drive, ou uma instalação em espaço livre, que coloca o Omarchy no espaço não alocado de um drive — é assim que você faz dual boot junto com o Windows ou outro sistema operacional (veja [instalação em dual boot](50-dual-boot-install.md) — observe que você precisará desativar o BitLocker no Windows primeiro). De qualquer forma, a instalação usa criptografia completa por padrão, e a opção de disco inteiro apagará o drive selecionado, então faça um backup antes de usar um drive existente!

Em um Mac com Apple Silicon, a instalação é feita a partir do macOS, sem ISO nem pendrive USB. Veja [Omarchy para Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Baixe a ISO do Omarchy](https://omarchy.org/) primeiro, coloque-a em um pendrive USB (use o [Rufus](https://rufus.ie/) no Windows, o [balenaEtcher](https://etcher.balena.io/) no Mac ou o [caligula](https://github.com/ifd3f/caligula) no Linux) e inicialize a partir do pendrive.

_Você deve desativar o Secure Boot e/ou o TPM na BIOS. Você tem que desativar isso para conseguir instalar o Omarchy. São esquemas de segurança da Microsoft feitos para o Windows e para distribuições Linux afiliadas à Microsoft._

Depois, responda às perguntas de configuração e confirme-as assim:

 ![install-config](images/install-config.webp)

Depois, selecione um drive para a instalação e relaxe enquanto assiste ao show da instalação. Ela pode ficar pronta em menos de um minuto nas máquinas modernas mais rápidas, mas não deve levar mais de 5 minutos nem mesmo em um computador mais antigo.

 ![install-done](images/install-done.webp)

Agora você está pronto para o Omarchy!

### Use um teclado com fio ou 2.4ghz!

A criptografia de disco inteiro não permitirá que você digite a senha em um teclado Bluetooth na inicialização. Assim como você não consegue usar um teclado Bluetooth para entrar na BIOS de um PC. Você precisará de um teclado que use um dongle 2.4ghz ou um cabo (que é muito melhor para a latência, de qualquer forma!). Eu, pessoalmente, adoro o [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalando para outro proprietário

Se você estiver configurando uma máquina para outra pessoa — um familiar, um novo funcionário, um comprador — não deveria responder às perguntas pessoais no lugar dela. Pressione `Ctrl + C` na primeira tela do instalador (a seleção de teclado), e o Omarchy oferecerá preparar a máquina para outro proprietário. O sistema é instalado imediatamente, mas toda a configuração pessoal — layout do teclado, nome de usuário, senha — fica para quando a máquina for inicializada pela primeira vez. O drive continua criptografado, e a senha que o novo proprietário escolher nessa primeira inicialização também se torna a senha de criptografia. (Uma máquina que você já está usando também pode ser entregue sem reinstalação — veja [redefinindo o computador](48-security.md).)

### Instalações não assistidas

A ISO também pode instalar tudo completamente sozinha — sem teclado, sem assistente — quando recebe sua configuração em um segundo drive. É assim que você trata o Omarchy como uma imagem base para VMs e máquinas de uma frota. Veja [instalações não assistidas](51-unattended-installs.md).

### Criptografia

O Omarchy sempre é instalado com criptografia. É a escolha segura e responsável para qualquer computador que possa ser perdido ou roubado. Você não quer que qualquer pessoa com acesso ao seu hardware consiga obter seus dados!

Para uma máquina que precisa inicializar sem ninguém presente para digitar a senha do disco, como uma máquina remota ou uma que você entregou a um agente, ative o [Login sem senha](48-security.md#passwordless-login).

### Idioma

O Omarchy fala 50 idiomas — o mesmo conjunto do omarchy.org — e o inglês é o padrão. Para trocar, abra o menu do Omarchy e vá para _Setup > Region > Language_, ou execute `omarchy language <code>` em um terminal (`omarchy language list` mostra os códigos). O menu, a área de trabalho e as notificações do próprio Omarchy mudam de idioma imediatamente, e todos os aplicativos que você abrir depois também acompanharão a mudança. Os aplicativos que já estavam abertos mudam depois que você os reinicia.

Para manter o idioma, mas escrever datas, horas, números, dinheiro, unidades e tamanhos de papel do jeito que outra região faz (inglês com datas europeias e relógio de 24 horas, por exemplo), escolha uma região em _Setup > Region > Formats_, onde cada opção mostra um exemplo, ou execute `omarchy region formats <code>` (`omarchy region formats list` mostra os códigos). _Same as language_ volta aos formatos do próprio idioma. Como na troca de idioma, a mudança alcança os aplicativos que você abrir depois.

O Omarchy vem em duas edições. A edição China tem os mirrors da China do Omarchy e aplicativos que funcionam na China continental no lugar dos bloqueados, com seus atalhos de teclado; a edição global é todo o resto. O instalador escolhe a edição China a partir de um fuso horário da China continental. Para trocar, escolha _China_ ou _Global_ em _Setup > Region > Edition_, ou execute `omarchy region set cn` ou `omarchy region set global`. Isso adiciona os aplicativos e atalhos de teclado da edição e atualiza o sistema a partir de seus mirrors imediatamente; ferramentas de desenvolvimento como npm, pip e Go acompanham a mudança depois da próxima reinicialização.

### Ajuda se você travar

Se você travar, geralmente é possível encontrar alguém disposto a ajudar no canal _#omarchy-help_ no [Discord da comunidade](https://omarchy.org/discord).
