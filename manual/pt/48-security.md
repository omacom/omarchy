# Segurança

O Omarchy leva a segurança extremamente a sério. Isto pretende ser um sistema operativo que pode utilizar para fazer _Trabalho a Sério_ no _Mundo Real_. Onde perder um portátil não pode levar a uma emergência de segurança. Eis o que fazemos:

1. *A encriptação total do disco está ativada por predefinição*: Esta é a medida mais importante para garantir a proteção física dos seus dados. Se o seu computador for perdido ou roubado, os dados estão totalmente encriptados com o LUKS (Linux Unified Key Setup) padrão. O instalador permite-lhe optar por não a utilizar em máquinas descartáveis (consulte [Começar](02-getting-started.md)); uma instalação sem encriptação não tem nenhuma desta proteção, e qualquer pessoa que tenha o disco na mão pode lê-lo.
2. *A firewall está ativada por predefinição*: Todo o tráfego de entrada está bloqueado por predefinição, com algumas exceções: a porta 53317 para o [LocalSend](https://localsend.org/); consultas DNS para o próprio resolver do computador no endereço da bridge Docker (172.17.0.1), aceites a partir dos intervalos de endereços privados que o Docker atribui aos seus contentores; e DNS multicast (porta 5353), que permite que impressoras e outros dispositivos na sua rede se encontrem uns aos outros e também anuncia o nome do seu computador nessa rede. Além dessas, a firewall mantém as permissões padrão do UFW para ping, para obter um endereço do seu router (DHCP) e para descoberta UPnP. Até o ssh está desligado até o ativar através de _Setup > Security > SSHD_, que autoriza a sua chave SSH, desativa os inícios de sessão com palavra-passe e só depois abre a porta 22 (com limite de taxa contra força bruta). Até restringimos o acesso ao Docker com a configuração [ufw-docker](https://github.com/chaifeng/ufw-docker) para impedir que os seus contentores sejam acidentalmente expostos ao mundo.
3. *O Arch tem sempre as atualizações mais recentes*: O Arch, a distro subjacente sobre a qual o Omarchy foi construído, é uma distribuição rolling. Isto significa que qualquer vulnerabilidade de segurança que seja descoberta e corrigida em qualquer pacote fica rapidamente disponível para instalação com `omarchy-update`. Dessa forma, está sempre a executar as versões mais recentes e mais seguras de tudo.
4. *O Omarchy mantém os seus próprios pacotes e mirror*: Por predefinição, o Omarchy depende apenas de pacotes dos repositórios core/extra/multilib do próprio Arch (os do Arch Linux ARM em máquinas ARM, mais o Asahi ALARM em Apple Silicon) e do seu próprio Omarchy Package Repository. Pode instalar software diretamente a partir do AUR, mas a instalação base não o faz — apenas algumas instalações opcionais, como os browsers de terceiros, recorrem ao AUR.
5. *A Cloudflare protege-nos contra DDoS*: A infraestrutura de distribuição do Omarchy — os ISOs, os pacotes do Omarchy, o mirror do Arch — está protegida atrás do formidável escudo anti-DDoS da Cloudflare e alojada na CDN deles. Isto proporciona uma disponibilidade soberba.

## Alterar as suas palavras-passe

Numa instalação encriptada, tem duas palavras-passe: a que desbloqueia o disco no arranque e a que utiliza para iniciar sessão e para o `sudo`. A configuração torna-as iguais. _Update > Password_ no menu do Omarchy altera ambas ao mesmo tempo, para que continuem iguais: pede a palavra-passe atual do disco, depois a nova, altera a do disco e depois define a sua palavra-passe de início de sessão para corresponder. Sem encriptação do disco, altera apenas a sua palavra-passe de início de sessão. Se uma alteração for interrompida, execute novamente _Update > Password_: pede a palavra-passe que desbloqueia o disco agora, termina a alteração e define a sua palavra-passe de início de sessão para essa. Para alterar a palavra-passe de outro disco encriptado, execute `omarchy-drive-password` num terminal.

## Entregar uma máquina que já utilizou

Se vai entregar a sua máquina a outra pessoa, não tem de a reinstalar. Execute _Remove > Factory Reset_ no menu do Omarchy, escreva `reset` para confirmar, introduza a sua palavra-passe de encriptação do disco se lhe for pedido, e reinicie. Isso apaga todas as contas de utilizador e tudo em `/home`, elimina todos os pacotes e alterações ao sistema que fez desde a instalação, e limpa a identidade da máquina — ligações de rede, chaves de host e tudo. O que volta a arrancar é o assistente de configuração do primeiro arranque, pronto para o novo proprietário introduzir o seu próprio nome, palavra-passe e palavra-passe de encriptação.

Funciona restaurando o snapshot de base que o instalador cria, por isso só está disponível em máquinas instaladas a partir do ISO do Omarchy. E num disco sem encriptação, uma reposição é uma eliminação e não um apagamento seguro, por isso, se os dados eram sensíveis, faça antes uma instalação de raiz.

## sudo sem palavra-passe

Por vezes, quer que o `sudo` deixe de pedir, na maioria das vezes quando um agente de IA está a fazer um longo período de trabalho de sistema por si. _Setup > Security > Passwordless Sudo_ pergunta durante quanto tempo pretende permitir o acesso: **15 minutos**, **1 Hora**, **1 Dia** ou **Permanentemente**. Aparece um ícone de aviso vermelho junto aos outros indicadores da barra de menus enquanto o acesso estiver ativo. Clique nele ou execute o comando novamente para desativar o acesso. Também pode passar o seu próprio número de minutos (de 1 a 1440) com `omarchy-sudo-passwordless 30`, ou utilizar `omarchy-sudo-passwordless permanent`.

O acesso temporizado expira automaticamente, incluindo imediatamente após retomar de uma suspensão que tenha ultrapassado o prazo. Reiniciar o computador termina-o mais cedo. O acesso permanente sobrevive aos reinícios e mantém-se ativado até o desativar.

Atualizar ou remover o pacote de definições do Omarchy termina qualquer concessão temporária antes de o respetivo suporte de expiração mudar. Se o comando apresentar um erro de autorização ou de limpeza, resolva-o antes de tentar ativar outra concessão; um erro não significa que o acesso sem palavra-passe esteja inativo.

Não se iluda quanto a isto: enquanto estiver ativado, qualquer coisa que esteja a ser executada como o seu utilizador pode fazer qualquer coisa como root sem lhe ser pedido. É exatamente esse o objetivo, e é também exatamente esse o risco.

## Chaves de Assinatura

A chave pública para todas as assinaturas de ISOs e pacotes do repositório do Omarchy é `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verificar em openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). O pacote `omarchy/omarchy-keyring` também a contém e será utilizado para distribuir eventuais atualizações sem complicações.

Pode encontrar a assinatura de qualquer lançamento ISO adicionando `.sig` ao seu URL, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` ou `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
