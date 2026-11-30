# Primeiros passos

O Omarchy é instalado usando uma ISO. Você pode escolher entre uma instalação em disco inteiro, que toma conta de toda a unidade, ou uma instalação em espaço livre, que coloca o Omarchy no espaço não alocado de uma unidade — é assim que você faz dual boot ao lado do Windows ou de outro sistema operacional (veja [instalação em dual boot](50-dual-boot-install.md) — observe que você precisará desativar o BitLocker no Windows primeiro). De qualquer forma, a instalação usa criptografia completa por padrão, e a opção de disco inteiro vai apagar a unidade selecionada, então não deixe de fazer um backup antes de usar uma unidade existente!

Em um Mac com Apple Silicon, a instalação é feita a partir do macOS, sem ISO nem pendrive USB. Veja [Omarchy para Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Primeiro, [baixe a ISO do Omarchy](https://omarchy.org/), coloque-a em um pendrive USB (use o [Rufus](https://rufus.ie/) no Windows, o [balenaEtcher](https://etcher.balena.io/) no Mac ou o [caligula](https://github.com/ifd3f/caligula) no Linux) e inicialize a partir do pendrive.

_Você deve desativar o Secure Boot e/ou o TPM na BIOS. Você precisa desativar isso para conseguir instalar o Omarchy. São esquemas de segurança da Microsoft feitos para o Windows e para distribuições Linux afiliadas à Microsoft._

Depois, responda às perguntas de configuração e confirme-as assim:

 ![install-config](images/install-config.webp)

Depois, selecione uma unidade para a instalação e relaxe enquanto assiste ao show da instalação. Dá para terminar em menos de um minuto nas máquinas modernas mais rápidas, mas não deve levar mais de 5 minutos nem em um computador mais antigo.

 ![install-done](images/install-done.webp)

Agora você está pronto para o Omarchy!

### Use um teclado com fio ou 2.4ghz!

A criptografia de disco inteiro não vai permitir que você digite a senha com um teclado Bluetooth na inicialização. Assim como você não consegue usar um teclado Bluetooth para entrar na BIOS em um PC. Você vai precisar de um teclado que use um dongle de 2.4ghz ou um cabo (que, de qualquer forma, é muito melhor para a latência!). Eu pessoalmente adoro o [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalando para outro proprietário

Se você está preparando uma máquina para outra pessoa — um familiar, um novo funcionário, um comprador — não deveria responder às perguntas pessoais no lugar dela. Pressione `Ctrl + C` na primeiríssima tela do instalador (a seleção de teclado), e o Omarchy vai se oferecer para preparar a máquina para outro proprietário. O sistema é instalado na hora, mas toda a configuração pessoal — layout do teclado, nome de usuário, senha — fica adiada até a máquina ser inicializada pela primeira vez. A unidade continua criptografada por padrão, e a senha que o novo proprietário escolher nessa primeira inicialização também se torna a senha de criptografia. (Uma máquina que você já vem usando também pode ser entregue sem reinstalação — veja [redefinindo o computador](48-security.md).)

### Instalações desassistidas

A ISO também pode instalar tudo sozinha — sem teclado, sem assistente — quando recebe sua configuração em uma segunda unidade. É assim que você trata o Omarchy como uma imagem base para VMs e máquinas de uma frota. Veja [instalações desassistidas](51-unattended-installs.md).

### Criptografia

O Omarchy sempre é instalado com criptografia. É a escolha segura e responsável para qualquer computador que possa ser perdido ou roubado. Você não quer que qualquer pessoa com acesso ao seu hardware consiga obter seus dados!

Para uma máquina que precisa inicializar sem ninguém lá para digitar a senha do disco, como uma máquina remota ou uma que você entregou a um agent, ative o [login sem senha](48-security.md#passwordless-login) em vez disso.

### Idioma

O Omarchy fala 50 idiomas — o mesmo conjunto do omarchy.org — e o inglês é o padrão. Para trocar, abra o menu do Omarchy e vá para _Configuração > Região > Idioma_, ou execute `omarchy language <code>` em um terminal (`omarchy language list` mostra os códigos). O menu, a área de trabalho e as notificações do próprio Omarchy mudam de idioma imediatamente, e todos os aplicativos que você abrir depois também acompanham. Os apps que já estavam abertos mudam assim que você os reinicia.

Para manter o idioma, mas escrever datas, horas, números, dinheiro, unidades e tamanhos de papel do jeito que outra região faz (inglês com datas europeias e um relógio de 24 horas, por exemplo), escolha uma região em _Configuração > Região > Formatos_, onde cada opção mostra um exemplo, ou execute `omarchy region formats <code>` (`omarchy region formats list` mostra os códigos). _Igual ao idioma_ volta aos formatos do próprio idioma. Como na troca de idioma, isso alcança os apps que você abrir depois.

O Omarchy vem em duas edições. A edição China tem os mirrors da China do Omarchy e apps que funcionam na China continental no lugar dos bloqueados, com seus atalhos de teclado; a edição global é todo o resto. O instalador escolhe a edição China a partir de um fuso horário da China continental. Para trocar, escolha _China_ ou _Global_ em _Configuração > Região > Edição_, ou execute `omarchy region set cn` ou `omarchy region set global`. Isso adiciona os apps e atalhos de teclado da edição e atualiza o sistema a partir dos mirrors dela na hora; ferramentas de desenvolvedor como npm, pip e Go acompanham depois da sua próxima reinicialização. No Apple Silicon, os pacotes Asahi ainda vêm do GitHub, então atualizar lá exige que o GitHub esteja acessível.

### Ajuda se você ficar travado

Se você ficar travado, geralmente dá para encontrar alguém disposto a ajudar no canal _#omarchy-help_ do [Discord da comunidade](https://omarchy.org/discord).
