# Primeiros passos

O Omarchy é instalado usando uma ISO. Você pode escolher entre uma instalação em disco inteiro, que ocupa a unidade inteira, ou uma instalação em espaço livre, que coloca o Omarchy no espaço não alocado de uma unidade — é assim que você faz dual boot junto com o Windows ou outro sistema operacional (veja [instalação em dual boot](50-dual-boot-install.md) — note que primeiro você vai precisar desativar o BitLocker no Windows). De qualquer forma, a instalação usa criptografia completa por padrão, e a opção de disco inteiro vai apagar a unidade selecionada, então faça um backup antes de usar uma unidade já existente!

Em um Mac com Apple Silicon, a instalação é feita a partir do macOS, sem ISO nem pendrive USB. Veja [Omarchy para Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Primeiro [baixe a ISO do Omarchy](https://omarchy.org/), coloque-a em um pendrive USB (use o [Rufus](https://rufus.ie/) no Windows, o [balenaEtcher](https://etcher.balena.io/) no Mac ou o [caligula](https://github.com/ifd3f/caligula) no Linux) e inicialize pelo pendrive.

_Você deve desativar o Secure Boot e/ou o TPM na BIOS. Você precisa desativar isso para conseguir instalar o Omarchy. São esquemas de segurança da Microsoft feitos para o Windows e para distribuições Linux afiliadas à Microsoft._

Depois responda às perguntas de configuração e confirme-as assim:

 ![install-config](images/install-config.webp)

Depois selecione uma unidade para a instalação e relaxe enquanto assiste ao show da instalação. Dá para terminar em menos de um minuto nas máquinas modernas mais rápidas, mas não deve levar mais de 5 minutos nem em um computador mais antigo.

 ![install-done](images/install-done.webp)

Agora você está pronto para o Omarchy!

### Use um teclado com fio ou 2.4ghz!

A criptografia de disco completo não vai deixar você digitar a senha de um teclado Bluetooth na inicialização. Assim como você não consegue usar um teclado Bluetooth para entrar na BIOS em um PC. Você vai precisar de um teclado que use um dongle 2.4ghz ou um cabo (que, de qualquer forma, é muito melhor para a latência!). Eu pessoalmente adoro o [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalando para outro dono

Se você está configurando uma máquina para outra pessoa — um familiar, um funcionário novo, um comprador — você não deveria responder às perguntas pessoais no lugar dela. Aperte `Ctrl + C` na primeiríssima tela do instalador (a de seleção de teclado), e o Omarchy vai oferecer preparar a máquina para outro dono. O sistema é instalado na hora, mas toda a configuração pessoal — layout de teclado, nome de usuário, senha — fica adiada até a máquina inicializar pela primeira vez. A unidade continua criptografada por padrão, e a senha que o novo dono escolher nessa primeira inicialização também vira a senha de criptografia. (Uma máquina que você já vinha usando também pode ser entregue sem reinstalar — veja [redefinir o computador](48-security.md).)

### Instalações não assistidas

A ISO também pode instalar tudo completamente sozinha — sem teclado, sem assistente — quando recebe sua configuração em uma segunda unidade. É assim que você trata o Omarchy como uma imagem base para VMs e máquinas de frota. Veja [instalações não assistidas](51-unattended-installs.md).

### Criptografia

O Omarchy é sempre instalado com criptografia. É a escolha segura e responsável para qualquer computador que possa ser perdido ou roubado. Você não quer que qualquer pessoa com acesso ao seu hardware consiga pegar seus dados!

Para uma máquina que precisa inicializar sem ninguém lá para digitar a senha do disco, como uma máquina remota ou uma que você entregou a um agent, ative o [login sem senha](48-security.md#passwordless-login).

### Idioma

O Omarchy fala 50 idiomas — o mesmo conjunto do omarchy.org — e o inglês é o padrão. Para trocar, abra o menu do Omarchy e vá para _Setup > Region > Language_, ou execute `omarchy language <code>` em um terminal (`omarchy language list` mostra os códigos). O menu, a área de trabalho e as notificações do próprio Omarchy mudam de idioma imediatamente, e todos os aplicativos que você abrir depois também seguem. Os aplicativos que já estavam abertos trocam quando você reiniciá-los.

Para manter o idioma, mas escrever datas, horas, números, dinheiro, unidades e tamanhos de papel do jeito que outra região faz (inglês com datas europeias e relógio de 24 horas, por exemplo), escolha uma região em _Setup > Region > Formats_, onde cada opção mostra um exemplo, ou execute `omarchy region formats <code>` (`omarchy region formats list` mostra os códigos). _Same as language_ volta para os formatos do próprio idioma. Como uma troca de idioma, ele alcança os aplicativos que você abrir depois.

O Omarchy vem em duas edições. A edição China tem os mirrors da China do Omarchy e aplicativos que funcionam na China continental no lugar dos bloqueados, com suas teclas de atalho; a edição global é todo o resto. O instalador escolhe a edição China a partir de um fuso horário da China continental. Para trocar, escolha _China_ ou _Global_ em _Setup > Region > Edition_, ou execute `omarchy region set cn` ou `omarchy region set global`. Ele adiciona os aplicativos e as teclas de atalho da edição e atualiza o sistema a partir dos seus mirrors na hora; ferramentas de desenvolvedor como npm, pip e Go seguem depois da sua próxima reinicialização.

### Ajuda se você ficar travado

Se você ficar travado, normalmente dá para encontrar alguém disposto a ajudar no canal _#omarchy-help_ no [Discord da comunidade](https://omarchy.org/discord).
