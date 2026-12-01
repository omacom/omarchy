# Segurança

Omarchy leva a segurança extremamente a sério. Isto destina-se a ser um sistema operativo que pode utilizar para fazer _Trabalho a Sério_ no _Mundo Real_. Onde perder um portátil não pode levar a uma emergência de segurança. Por isso, eis o que fazemos:

1. *A encriptação total do disco está sempre ativada*: Este é o passo mais importante para garantir a proteção física dos seus dados. Se o seu computador se perder ou for roubado, os dados estão totalmente encriptados utilizando o LUKS (Linux Unified Key Setup) padrão.
2. *A firewall está ativada por predefinição*: Todo o tráfego de entrada está bloqueado por predefinição, com algumas exceções: a porta 53317 para o [LocalSend](https://localsend.org/); consultas DNS para o resolvedor do próprio computador no endereço da bridge Docker (172.17.0.1), aceites a partir dos intervalos de endereços privados que o Docker atribui aos seus contentores; e DNS multicast (porta 5353), que permite que impressoras e outros dispositivos na sua rede se encontrem uns aos outros e também anuncia o nome do seu computador nessa rede. Além dessas, a firewall mantém as permissões padrão do UFW para ping, para obter um endereço do seu router (DHCP) e para a descoberta UPnP. Até o ssh está desligado até o ativar através de _Configuração > Segurança > SSHD_, que autoriza a sua chave SSH, desliga os inícios de sessão com palavra-passe e só então abre a porta 22 (com limitação de frequência contra força bruta). Até bloqueamos o acesso ao Docker utilizando a configuração [ufw-docker](https://github.com/chaifeng/ufw-docker) para impedir que os seus contentores sejam expostos acidentalmente ao mundo.
3. *O Arch tem sempre as atualizações mais recentes*: O Arch, a distro subjacente sobre a qual o Omarchy é construído, é uma distribuição de atualização contínua. Isto significa que qualquer vulnerabilidade de segurança que seja descoberta e corrigida em qualquer pacote fica rapidamente disponível para instalação utilizando `omarchy-update`. Dessa forma, está sempre a executar as versões mais recentes e mais seguras de tudo.
4. *O Omarchy mantém os seus próprios pacotes e mirror*: Por predefinição, o Omarchy só depende de pacotes dos repositórios core/extra/multilib do próprio Arch (os do Arch Linux ARM em máquinas ARM) e do seu próprio Omarchy Package Repository. Pode instalar software diretamente a partir do AUR, mas a instalação base não o faz — apenas algumas instalações opcionais, como os navegadores de terceiros, vão buscar pacotes ao AUR.
5. *A Cloudflare protege-nos de DDoS*: A infraestrutura de distribuição do Omarchy — os ISOs, os pacotes Omarchy, o mirror Arch — está protegida atrás do formidável escudo DDoS da Cloudflare e alojada na CDN deles. Isto proporciona uma disponibilidade soberba.

## Alterar as suas palavras-passe

Numa instalação encriptada, tem duas palavras-passe: a que desbloqueia a unidade no arranque e a que utiliza para iniciar sessão e para o `sudo`. A Configuração faz com que sejam a mesma. _Atualizar > Palavra-passe_ no menu Omarchy altera ambas de uma só vez, para que continuem a ser a mesma: pede a palavra-passe atual da unidade, depois a nova, altera a da unidade e depois define a sua palavra-passe de início de sessão para corresponder. Sem encriptação da unidade, altera apenas a sua palavra-passe de início de sessão. Se uma alteração for interrompida, execute novamente _Atualizar > Palavra-passe_: pede a palavra-passe que desbloqueia a unidade agora, conclui a alteração e define a sua palavra-passe de início de sessão para essa. Para alterar a palavra-passe de outra unidade encriptada, execute `omarchy-drive-password` num terminal.

## Entregar uma máquina que já utilizou

Se vai entregar a sua máquina a outra pessoa, não tem de a reinstalar. Execute _Remover > Reposição de Fábrica_ no menu Omarchy, escreva `reset` para confirmar, introduza a sua palavra-passe de encriptação da unidade se lhe for pedido e reinicie. Isso apaga todas as contas de utilizador e tudo em `/home`, descarta todos os pacotes e alterações ao sistema que fez desde a instalação e limpa a identidade da máquina — ligações de rede, chaves de anfitrião e tudo. O que volta a arrancar é o assistente de configuração do primeiro arranque, pronto para o seu novo proprietário introduzir o seu próprio nome, palavra-passe e palavra-passe de encriptação.

Funciona ao restaurar o snapshot de base que o instalador cria, por isso só está disponível em máquinas instaladas a partir do ISO Omarchy. E numa unidade instalada sem encriptação, como os instaladores mais antigos permitiam, uma reposição é uma eliminação e não um apagamento seguro, por isso, se os dados eram sensíveis, faça antes uma instalação de raiz.

## Sudo sem palavra-passe

Por vezes, quer que o `sudo` deixe de pedir a palavra-passe, na maioria das vezes quando um agente de IA está a fazer um longo trecho de trabalho de sistema por si. _Configuração > Segurança > Sudo sem Palavra-passe_ pergunta durante quanto tempo pretende permitir o acesso: **15 minutos**, **1 Hora**, **1 Dia** ou **Permanentemente**. Aparece um ícone de aviso vermelho junto aos outros indicadores da barra de menus enquanto o acesso estiver ativo. Clique nele ou execute novamente o comando para desligar o acesso. Também pode passar o seu próprio número de minutos (de 1 a 1440) com `omarchy-sudo-passwordless 30`, ou utilizar `omarchy-sudo-passwordless permanent`.

O acesso temporizado expira automaticamente, incluindo imediatamente após retomar de uma suspensão que tenha ultrapassado o prazo. Reiniciar o computador termina-o mais cedo. O acesso permanente sobrevive a reinícios e mantém-se ativado até o desativar.

Atualizar ou remover o pacote de definições do Omarchy termina qualquer concessão temporária antes de o respetivo suporte de expiração mudar. Se o comando comunicar um erro de autorização ou de limpeza, resolva-o antes de tentar ativar outra concessão; um erro não significa que o acesso sem palavra-passe esteja inativo.

Tenha os olhos bem abertos quanto a isto: enquanto estiver ativado, tudo o que estiver a ser executado como o seu utilizador pode fazer tudo como root sem que lhe seja pedido. É exatamente esse o objetivo, e é também exatamente esse o risco.

## Início de sessão sem palavra-passe

Algumas máquinas têm de arrancar sem ninguém presente para escrever a palavra-passe do disco: uma máquina remota, um servidor doméstico ou uma que entregou a um agente. _Configuração > Segurança > Início de Sessão sem Palavra-passe_ coloca na imagem de arranque uma chave que desbloqueia o disco, para que a máquina arranque diretamente para o seu ambiente de trabalho, para o **Próximo arranque**, os **Próximos 3 arranques** ou **Sempre**. Acordar do modo de suspensão também deixa de lhe pedir a palavra-passe. Execute-o novamente para o desligar, o que remove a chave do disco.

Enquanto estiver ativado, a encriptação já não protege a máquina contra alguém que a leve: a chave viaja com ela. Ative-o apenas durante o tempo de que precisar.

## Chaves de Assinatura

A chave pública para todas as assinaturas ISO e pacotes do repositório Omarchy é `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verificar em openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). O pacote `omarchy/omarchy-keyring` também a contém e será utilizado para implementar eventuais atualizações de forma transparente.

Pode encontrar a assinatura de qualquer lançamento ISO adicionando `.sig` ao seu URL, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` ou `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
