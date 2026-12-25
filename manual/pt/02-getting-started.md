# Instalar o Omarchy

Num Mac com Apple Silicon, a instalação é feita a partir do macOS, sem ISO nem pen USB. Consulte [Omarchy para Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Nas outras máquinas suportadas, o Omarchy instala-se a partir de uma pen USB em menos de um minuto nas máquinas modernas mais rápidas e em não mais de 5 minutos mesmo num computador mais antigo. A instalação é sempre totalmente encriptada e uma instalação em todo o disco apaga a unidade selecionada, por isso não se esqueça de fazer uma cópia de segurança antes de usar uma unidade existente!

1. [Descarregue o ISO do Omarchy](https://omarchy.org/) para a sua máquina (consulte [que ISO](#which-iso) abaixo).
2. Coloque-o numa pen USB. Use o [Rufus](https://rufus.ie/) no Windows, o [balenaEtcher](https://etcher.balena.io/) no Mac ou o [caligula](https://github.com/ifd3f/caligula) no Linux.
3. Desative o **Secure Boot** nas definições UEFI (o ecrã de firmware a que os PC mais antigos chamam BIOS), mas deixe o **TPM 2.0** ativado. O Omarchy suporta o Secure Boot, mas a própria pen USB ainda não consegue arrancar com ele ativado, por isso [configure-o](49-security.md#secure-boot) depois de o Omarchy estar instalado.
4. Arranque a partir da pen.
5. Responda às perguntas de configuração e confirme-as assim:

![A tabela de revisão do instalador com as suas respostas, com Sim e "Não, alterar" por baixo](images/install-config.webp)

6. Selecione uma unidade para a instalação e relaxe enquanto assiste ao espetáculo da instalação.

![O instalador a indicar que o Omarchy foi instalado em 2,51 segundos, com um botão Reiniciar Agora](images/install-done.webp)

Agora está pronto para o Omarchy!

Ainda não está pronto para instalar? Prima `Space` no ecrã de boas-vindas do instalador para experimentar todo o ambiente de trabalho do Omarchy sem tocar nos seus discos. O hardware e os controladores da sua máquina são configurados para a sessão, para poder testar a sério o Wi-Fi, o som, os temas e as aplicações.

### Que ISO

Existem três ISO, por isso escolha o indicado para a sua máquina:

- **x86** para PC com um processador Intel ou AMD.
- **ARM** para o NVIDIA DGX Spark, para os portáteis RTX Spark da ASUS e da Dell e para o Raspberry Pi 4.
- **Snapdragon** para portáteis com um processador Qualcomm Snapdragon.

Na China continental, descarregue antes os ISO da edição para a China a partir de [omarchy.cn](https://omarchy.cn/).

### Instalação em todo o disco ou em dual boot

O instalador oferece dois tipos de instalação:

- Uma **instalação em todo o disco** ocupa toda a unidade e apaga-a.
- Uma **instalação em espaço livre** coloca o Omarchy no espaço não atribuído de uma unidade. É assim que faz dual boot ao lado do Windows ou de outro sistema operativo. Primeiro, tem de desativar o BitLocker no Windows. Consulte [instalação em dual boot](04-dual-boot-install.md).

### Use um teclado com fios ou de 2.4ghz!

A encriptação de todo o disco não lhe vai permitir introduzir a palavra-passe a partir de um teclado Bluetooth no arranque, tal como não pode usar um teclado Bluetooth para entrar na BIOS de um PC. Vai precisar de um teclado que use um dongle de 2.4ghz ou um cabo (o que, de qualquer forma, é muito melhor para a latência!). Pessoalmente, adoro o [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalar para outro proprietário

Se estiver a configurar uma máquina para outra pessoa (um familiar, um novo funcionário, um comprador), não deve responder às perguntas pessoais em nome dela. Prima `Ctrl + C` logo no primeiro ecrã do instalador (a seleção do teclado) e o Omarchy vai propor preparar a máquina para outro proprietário.

O sistema instala-se de imediato, mas toda a configuração pessoal (disposição do teclado, nome de utilizador, palavra-passe) fica adiada até a máquina arrancar pela primeira vez. A unidade continua encriptada e a palavra-passe que o novo proprietário escolher nesse primeiro arranque passa a ser também a palavra-passe de encriptação.

Uma máquina que já tenha estado a usar também pode ser entregue a outra pessoa sem reinstalação. Consulte [repor o computador](49-security.md).

### Instalações não assistidas

O ISO também pode instalar-se completamente sozinho, sem teclado e sem assistente, quando a sua configuração lhe é fornecida numa segunda unidade. É assim que se trata o Omarchy como uma imagem de base para VMs e para frotas de máquinas. Consulte [instalações não assistidas](06-unattended-installs.md).

### Encriptação

Não existe opção para instalar sem encriptação. É a escolha segura e responsável para qualquer computador que possa ser perdido ou roubado. Não quer que qualquer pessoa com acesso ao seu hardware consiga chegar aos seus dados!

Para uma máquina que tem de arrancar sem ninguém presente para escrever a palavra-passe do disco, como uma máquina remota ou uma que tenha entregue a um agente, ative antes o [início de sessão sem palavra-passe](49-security.md#passwordless-login).

### Idioma

O Omarchy fala 50 idiomas, o mesmo conjunto do omarchy.org, e o inglês é a predefinição. Para mudar, abra o menu do Omarchy e vá a _Definições > Região > Idioma_ ou execute `omarchy language <code>` num terminal (`omarchy language list` mostra os códigos). O menu, o ambiente de trabalho e as próprias notificações do Omarchy mudam de idioma imediatamente, e todas as aplicações que abrir depois também seguem essa mudança. As aplicações que já estavam abertas mudam quando as reiniciar.

![O menu do Omarchy a alternar entre inglês, catalão, grego, polaco e cingalês](images/language-menu.webp)

Para manter o idioma mas escrever datas, horas, números, dinheiro, unidades e tamanhos de papel como se faz noutra região (inglês com datas europeias e relógio de 24 horas, por exemplo), escolha uma região em _Definições > Região > Formatos_, onde cada opção mostra um exemplo, ou execute `omarchy region formats <code>` (`omarchy region formats list` mostra os códigos). _Igual ao idioma_ volta aos formatos próprios do idioma. Tal como numa mudança de idioma, esta alteração chega às aplicações que abrir depois.

O Omarchy existe em duas edições. A edição para a China tem os mirrors do Omarchy para a China (os servidores a partir dos quais as atualizações são descarregadas) e aplicações que funcionam na China continental em vez das bloqueadas, com os respetivos atalhos de teclado. A edição global é tudo o resto. O instalador escolhe a edição para a China a partir de um fuso horário da China continental.

Para mudar, escolha _China_ ou _Global_ em _Definições > Região > Edição_ ou execute `omarchy region set cn` ou `omarchy region set global`. A edição adiciona de imediato as suas aplicações e atalhos de teclado e atualiza o sistema a partir dos seus mirrors; as ferramentas de desenvolvimento, como o npm, o pip e o Go, seguem essa mudança depois do próximo reinício.

### Ajuda se ficar bloqueado

Se ficar bloqueado, costuma conseguir encontrar alguém disposto a ajudar no canal _#omarchy-help_ do [Discord da comunidade](https://omarchy.org/discord).
