# Instalando o Omarchy

Em um Mac com Apple Silicon, você instala a partir do macOS, sem ISO nem pendrive USB. Veja [Omarchy para Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Em outras máquinas compatíveis, o Omarchy instala a partir de um pendrive USB em menos de um minuto nas máquinas modernas mais rápidas e em no máximo 5 minutos mesmo em um computador mais antigo. A instalação é sempre totalmente criptografada, e uma instalação em disco inteiro apaga a unidade selecionada, então não deixe de fazer um backup antes de usar uma unidade existente!

1. [Baixe a ISO do Omarchy](https://omarchy.org/) para sua máquina (veja [qual ISO](#which-iso) abaixo).
2. Coloque-a em um pendrive USB. Use o [Rufus](https://rufus.ie/) no Windows, o [balenaEtcher](https://etcher.balena.io/) no Mac ou o [caligula](https://github.com/ifd3f/caligula) no Linux.
3. Desative o **Secure Boot** nas configurações UEFI (a tela de firmware que os PCs mais antigos chamam de BIOS), mas deixe o **TPM 2.0** ativado. O Omarchy oferece suporte ao Secure Boot, mas o pendrive USB em si ainda não consegue iniciar com ele ativado, então você [configura isso](49-security.md#secure-boot) depois que o Omarchy estiver instalado.
4. Inicie pelo pendrive.
5. Responda às perguntas de configuração e confirme-as assim:

![A tabela de revisão do instalador com suas respostas, com Sim e "Não, alterar" abaixo](images/install-config.webp)

6. Selecione uma unidade para a instalação, sente-se e assista ao show da instalação.

![O instalador informando que o Omarchy foi instalado em 2.51 segundos, com um botão Reiniciar agora](images/install-done.webp)

Agora você está pronto para usar o Omarchy!

Ainda não está pronto para instalar? Pressione `Space` na tela de boas-vindas do instalador para experimentar a área de trabalho completa do Omarchy sem tocar nos seus discos. O hardware e os drivers da sua máquina são configurados para a sessão, então você pode testar Wi-Fi, som, temas e aplicativos de verdade.

### Qual ISO

Existem três ISOs, então escolha a da sua máquina:

- **x86** para PCs com processador Intel ou AMD.
- **ARM** para o NVIDIA DGX Spark, laptops RTX Spark da ASUS e da Dell e o Raspberry Pi 4.
- **Snapdragon** para laptops com processador Qualcomm Snapdragon.

Na China continental, baixe as ISOs da edição China em [omarchy.cn](https://omarchy.cn/) instead.

### Disco inteiro ou dual boot

O instalador oferece dois tipos de instalação:

- Uma **instalação em disco inteiro** assume toda a unidade e a apaga.
- Uma **instalação em espaço livre** coloca o Omarchy no espaço não alocado de uma unidade. É assim que você faz dual boot ao lado do Windows ou de outro sistema operacional. Você precisará desativar o BitLocker no Windows antes. Veja [instalação em dual boot](04-dual-boot-install.md).

### Use um teclado com fio ou de 2.4ghz!

A criptografia de disco inteiro não permitirá que você digite a senha em um teclado Bluetooth na inicialização, assim como você não pode usar um teclado Bluetooth para entrar na BIOS em um PC. Você precisará de um teclado que use um dongle de 2.4ghz ou um cabo (o que é muito melhor para a latência, aliás!). Eu pessoalmente adoro o [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Instalando para outro proprietário

Se você está configurando uma máquina para outra pessoa (um familiar, um novo funcionário, um comprador), não deveria responder às perguntas pessoais em nome dela. Pressione `Ctrl + C` na primeiríssima tela do instalador (a seleção de teclado), e o Omarchy oferecerá preparar a máquina para outro proprietário.

O sistema instala na hora, mas toda a configuração pessoal (layout de teclado, nome de usuário, senha) é adiada até a máquina ser ligada pela primeira vez. A unidade continua criptografada, e a senha que o novo proprietário escolher nessa primeira inicialização também se torna a senha de criptografia.

Uma máquina que você já vem usando também pode ser entregue sem reinstalação. Veja [redefinindo o computador](49-security.md).

### Instalações não assistidas

A ISO também pode instalar completamente sozinha, sem teclado e sem assistente, quando recebe sua configuração em uma segunda unidade. É a maneira de tratar o Omarchy como uma imagem base para VMs e máquinas de uma frota. Veja [instalações não assistidas](06-unattended-installs.md).

### Criptografia

Não há opção de instalar sem criptografia. É a escolha segura e responsável para qualquer computador que possa ser perdido ou roubado. Você não quer que qualquer pessoa com acesso ao seu hardware consiga obter seus dados!

Para uma máquina que precisa inicializar sem ninguém presente para digitar a senha do disco, como uma máquina remota ou uma que você entregou a um agente, ative o [Login sem senha](49-security.md#passwordless-login).

### Idioma

O Omarchy fala 50 idiomas, o mesmo conjunto do omarchy.org, e o inglês é o padrão. Para trocar, abra o menu do Omarchy e vá para _Setup > Region > Language_, ou execute `omarchy language <code>` em um terminal (`omarchy language list` mostra os códigos). O menu, a área de trabalho e as próprias notificações do Omarchy mudam de idioma imediatamente, e todos os aplicativos que você abrir depois também acompanham. Os aplicativos que já estavam abertos mudam quando você os reinicia.

![O menu do Omarchy alternando entre inglês, catalão, grego, polonês e cingalês](images/language-menu.webp)

Para manter o idioma, mas escrever datas, horas, números, dinheiro, unidades e tamanhos de papel do jeito de outra região (inglês com datas europeias e relógio de 24 horas, por exemplo), escolha uma região em _Setup > Region > Formats_, onde cada opção mostra um exemplo, ou execute `omarchy region formats <code>` (`omarchy region formats list` mostra os códigos). _Same as language_ volta aos formatos do próprio idioma. Como na troca de idioma, isso vale para os aplicativos que você abrir depois.

O Omarchy vem em duas edições. A edição China tem os mirrors da China do Omarchy (os servidores de onde as atualizações são baixadas) e aplicativos que funcionam na China continental no lugar dos bloqueados, com suas teclas de atalho. A edição global é todo o resto. O instalador escolhe a edição China a partir de um fuso horário da China continental.

Para trocar, escolha _China_ ou _Global_ em _Setup > Region > Edition_, ou execute `omarchy region set cn` ou `omarchy region set global`. Isso adiciona os aplicativos e as teclas de atalho da edição e atualiza o sistema a partir dos mirrors dela na hora; ferramentas de desenvolvedor como npm, pip e Go acompanham após a próxima reinicialização.

### Ajuda se você travar

Se você travar, geralmente pode encontrar alguém disposto a ajudar no canal _#omarchy-help_ no [Discord da comunidade](https://omarchy.org/discord).
