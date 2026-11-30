# Segurança

O Omarchy leva a segurança extremamente a sério. Foi feito para ser um sistema operativo que pode usar para fazer _Trabalho a Sério_ no _Mundo Real_. Em que perder um computador portátil não pode dar origem a uma emergência de segurança. Por isso, eis o que fazemos:

1. *Encriptação total do disco sempre ativada*: Este é o passo mais importante para garantir a proteção física dos seus dados. Se o seu computador for perdido ou roubado, os dados estão totalmente encriptados com o LUKS (Linux Unified Key Setup) padrão.
2. *Firewall ativada por predefinição*: Todo o tráfego de entrada está bloqueado por predefinição, com algumas exceções: a porta 53317 para o [LocalSend](https://localsend.org/); consultas DNS para o resolver do próprio computador no endereço da bridge do Docker (172.17.0.1), aceites a partir dos intervalos de endereços privados que o Docker atribui aos seus contentores; e DNS multicast (porta 5353), que permite que impressoras e outros dispositivos na sua rede se encontrem uns aos outros e também anuncia o nome do seu computador nessa rede. Para além dessas, a firewall mantém as permissões padrão do UFW para ping, para obter um endereço do seu router (DHCP) e para descoberta UPnP. Até o ssh está desligado até o ativar através de _Setup > Security > SSHD_, que autoriza a sua chave SSH, desliga os inícios de sessão com palavra-passe e só então abre a porta 22 (com limite de taxa contra ataques de força bruta). Até bloqueamos o acesso ao Docker com a configuração [ufw-docker](https://github.com/chaifeng/ufw-docker) para impedir que os seus contentores fiquem acidentalmente expostos ao mundo.
3. *O Arch tem sempre as atualizações mais recentes*: O Arch, a distro subjacente sobre a qual o Omarchy assenta, é uma distribuição rolling. Isto significa que qualquer vulnerabilidade de segurança que seja descoberta e corrigida em qualquer pacote fica rapidamente disponível para instalação com `omarchy-update`. Dessa forma, está sempre a executar as versões mais recentes e mais seguras de tudo.
4. *O Omarchy mantém os seus próprios pacotes e mirror*: Por predefinição, o Omarchy depende apenas de pacotes dos repositórios core/extra/multilib do próprio Arch (os do Arch Linux ARM em máquinas ARM, mais o Asahi ALARM em Apple Silicon) e do seu próprio Omarchy Package Repository. Pode instalar software diretamente a partir do AUR, mas a instalação base não o faz — apenas algumas instalações opcionais, como os browsers de terceiros, recorrem ao AUR.
5. *A Cloudflare protege-nos contra DDoS*: A infraestrutura de distribuição do Omarchy — os ISOs, os pacotes do Omarchy, o mirror do Arch — está protegida atrás do formidável escudo anti-DDoS da Cloudflare e alojada na sua CDN. Isto proporciona uma disponibilidade excelente.

## Alterar as suas palavras-passe

Tem duas palavras-passe numa instalação encriptada: a que desbloqueia a unidade no arranque e a que usa para iniciar sessão e para o `sudo`. A configuração inicial define-as iguais. _Update > Password_ no menu do Omarchy altera as duas em simultâneo, para que continuem iguais: pede a palavra-passe atual da unidade, depois a nova, altera a da unidade e, em seguida, define a sua palavra-passe de início de sessão para corresponder. Sem encriptação da unidade, altera apenas a sua palavra-passe de início de sessão. Se uma alteração for interrompida, execute _Update > Password_ novamente: pede a palavra-passe que desbloqueia a unidade neste momento, conclui a alteração e define a sua palavra-passe de início de sessão para essa. Para alterar a palavra-passe de outra unidade encriptada, execute `omarchy-drive-password` num terminal.

## Entregar uma máquina que já utilizou

Se for entregar a sua máquina a outra pessoa, não tem de a reinstalar. Execute _Remove > Factory Reset_ no menu do Omarchy, escreva `reset` para confirmar, introduza a sua palavra-passe de encriptação da unidade, se lhe for pedido, e reinicie. Isto apaga todas as contas de utilizador e tudo o que está em `/home`, descarta todos os pacotes e alterações ao sistema que fez desde a instalação e limpa a identidade da máquina — ligações de rede, chaves de anfitrião e tudo o resto. O que volta a arrancar é o assistente de configuração do primeiro arranque, pronto para o novo proprietário introduzir o seu próprio nome, palavra-passe e palavra-passe de encriptação.

Funciona restaurando o instantâneo de base que o instalador cria, por isso só está disponível em máquinas instaladas a partir do ISO do Omarchy. E numa unidade instalada sem encriptação, como os instaladores mais antigos permitiam, uma reposição é uma eliminação e não uma limpeza segura, pelo que, se os dados eram sensíveis, faça antes uma instalação de raiz.

## Sudo sem palavra-passe

Por vezes quer que o `sudo` deixe de pedir, na maioria dos casos quando um agente de IA está a fazer um trabalho de sistema prolongado por si. _Setup > Security > Passwordless Sudo_ pergunta durante quanto tempo quer permitir o acesso: **15 minutos**, **1 Hora**, **1 Dia** ou **Permanentemente**. Aparece um ícone de aviso vermelho junto aos outros indicadores da barra de menus enquanto o acesso estiver ativo. Clique nele ou execute o comando novamente para desligar o acesso. Também pode passar o seu próprio número de minutos (de 1 a 1440) com `omarchy-sudo-passwordless 30`, ou usar `omarchy-sudo-passwordless permanent`.

O acesso temporizado expira automaticamente, incluindo imediatamente após retomar de uma suspensão que tenha ultrapassado o prazo. Reiniciar o computador termina-o mais cedo. O acesso permanente sobrevive aos reinícios e mantém-se ativado até o desativar.

Atualizar ou remover o pacote de definições do Omarchy termina qualquer concessão temporária antes de o seu suporte de expiração mudar. Se o comando reportar um erro de autorização ou de limpeza, resolva-o antes de tentar ativar outra concessão; um erro não significa que o acesso sem palavra-passe esteja inativo.

Tenha isto bem presente: enquanto estiver ativo, qualquer coisa que esteja a ser executada como o seu utilizador pode fazer qualquer coisa como root sem lhe ser pedido. É exatamente esse o objetivo, e é também exatamente esse o risco.

## Início de sessão sem palavra-passe

Algumas máquinas têm de arrancar sem ninguém presente para escrever a palavra-passe do disco: uma máquina remota, um servidor doméstico ou uma que tenha entregue a um agente. _Setup > Security > Passwordless Login_ coloca uma chave que desbloqueia o disco na imagem de arranque, para que a máquina arranque diretamente para o seu ambiente de trabalho, para o **Próximo arranque**, para os **Próximos 3 arranques** ou **Sempre**. Ao acordar do modo de suspensão, também deixa de pedir a sua palavra-passe. Execute-o novamente para o desligar, o que remove a chave do disco.

Enquanto estiver ativo, a encriptação já não protege a máquina contra alguém que a leve: a chave viaja com ela. Ative-o apenas durante o tempo de que precisar.

## Chaves de assinatura

A chave pública de todas as assinaturas de ISO e do pacote do repositório do Omarchy é `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verificar em openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). O pacote `omarchy/omarchy-keyring` também a contém e será utilizado para distribuir eventuais atualizações sem complicações.

Pode encontrar a assinatura de qualquer lançamento de ISO adicionando `.sig` ao seu URL, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` ou `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
