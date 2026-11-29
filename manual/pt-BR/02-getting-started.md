# Primeiros passos

Omarchy é instalado usando uma ISO. Você pode escolher entre uma instalação em disco inteiro, que ocupa o drive inteiro, ou uma instalação em espaço livre, que coloca o Omarchy no espaço não alocado de um drive — é assim que você faz dual boot ao lado do Windows ou de outro OS (veja [instalação em dual boot](50-dual-boot-install.md) — observe que você precisará desativar o BitLocker no Windows primeiro). De qualquer forma, a instalação usa criptografia completa por padrão, e a opção de disco inteiro vai apagar o drive selecionado, então certifique-se de fazer um backup antes de usar um existente!

Em um Mac com Apple Silicon, você instala a partir do macOS, sem ISO ou pen drive USB. Veja [Omarchy para Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Baixe a ISO do Omarchy](https://omarchy.org/) primeiro, coloque-a em um pen drive USB (use [Rufus](https://rufus.ie/) no Windows, [balenaEtcher](https://etcher.balena.io/) no Mac, ou [caligula](https://github.com/ifd3f/caligula) no Linux), e inicialize a partir do pen drive.

_Você deve desativar o Secure Boot e/ou TPM na BIOS. Você tem que desativar esses recursos para poder instalar o Omarchy. São esquemas de segurança da Microsoft feitos para o Windows e para distribuições Linux afiliadas à Microsoft._

Em seguida, responda às perguntas de configuração e confirme-as assim:

 ![install-config](images/install-config.webp)

Depois, selecione um drive para a sua instalação, sente-se e assista ao show da instalação. Ela pode ser concluída em menos de um minuto nas máquinas modernas mais rápidas, mas não deve levar mais de 5 minutos nem mesmo em um computador mais antigo.

 ![install-done](images/install-done.webp)

Agora você está pronto para o Omarchy!

### Use um teclado com fio ou 2.4ghz!

A criptografia de disco inteiro não permitirá que você digite a senha em um teclado Bluetooth na inicialização. Assim como você não pode usar um teclado Bluetooth para entrar na BIOS em um PC. Você precisará de um teclado que use um dongle 2.4ghz ou um cabo (que, de qualquer forma, é muito melhor para a latência!). Eu pessoalmente adoro o [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalando para outro proprietário

Se você está preparando uma máquina para outra pessoa — um membro da família, um novo funcionário, um comprador — você não deveria responder às perguntas pessoais em nome dela. Pressione `Ctrl + C` na primeira tela do instalador (a seleção do teclado), e o Omarchy oferecerá preparar a máquina para outro proprietário. O sistema é instalado imediatamente, mas toda a configuração pessoal — layout do teclado, nome de usuário, senha — fica adiada até a máquina inicializar pela primeira vez. O drive continua criptografado por padrão, e a senha que o novo proprietário escolher nessa primeira inicialização também se torna a senha da criptografia. (Uma máquina que você já vem usando também pode ser entregue sem reinstalação — veja [redefinindo o computador](48-security.md).)

### Instalações não assistidas

A ISO também pode instalar completamente sozinha — sem teclado, sem assistente — quando recebe sua configuração em um segundo drive. Essa é a forma de tratar o Omarchy como uma imagem base para VMs e máquinas de frota. Veja [instalações não assistidas](51-unattended-installs.md).

### Criptografia

Omarchy é sempre instalado com criptografia. É a escolha segura e responsável para qualquer computador que possa ser perdido ou roubado. Você não quer que ninguém com acesso ao seu hardware possa obter seus dados!

Para uma máquina que precisa inicializar sem ninguém presente para digitar a senha do disco, como uma máquina remota ou uma que você entregou a um agent, ative o [Login sem senha](48-security.md#passwordless-login) em vez disso.

### Idioma

Omarchy fala 50 idiomas — o mesmo conjunto do omarchy.org — e o inglês é o padrão. Para trocar, abra o menu do Omarchy e vá até _Setup > Region > Language_, ou execute `omarchy language <code>` em um terminal (`omarchy language list` mostra os códigos). O menu, a área de trabalho e as notificações do próprio Omarchy mudam de idioma imediatamente, e todos os aplicativos que você abrir depois também acompanham. Os aplicativos que já estavam abertos mudam assim que você os reinicia.

Para manter o idioma, mas escrever datas, horários, números, dinheiro, unidades e tamanhos de papel do jeito que outra região faz (inglês com datas europeias e um relógio de 24 horas, por exemplo), escolha uma região em _Setup > Region > Formats_, onde cada escolha mostra um exemplo, ou execute `omarchy region formats <code>` (`omarchy region formats list` mostra os códigos). _Same as language_ volta aos formatos próprios do idioma. Como em uma troca de idioma, isso alcança os aplicativos que você abrir depois.

### Ajuda se você ficar travado

Se você ficar travado, normalmente pode encontrar alguém disposto a ajudar no canal _#omarchy-help_ no [Discord da comunidade](https://omarchy.org/discord).
