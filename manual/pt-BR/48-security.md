# Segurança

O Omarchy leva a segurança extremamente a sério. Este deve ser um sistema operacional que você pode usar para fazer _Trabalho de Verdade_ no _Mundo Real_. Em que perder um laptop não pode levar a uma emergência de segurança. Então, aqui está o que fazemos:

1. *A criptografia de disco completo está sempre ativada*: Esta é a etapa mais importante para garantir a proteção física dos seus dados. Se o seu computador for perdido ou roubado, os dados estão totalmente criptografados usando o LUKS padrão (Linux Unified Key Setup).
2. *O firewall vem ativado por padrão*: Todo o tráfego de entrada é bloqueado por padrão, com algumas exceções: a porta 53317 para o [LocalSend](https://localsend.org/); consultas DNS ao próprio resolvedor do computador no endereço da bridge do Docker (172.17.0.1), aceitas a partir das faixas de endereços privados que o Docker atribui aos seus contêineres; e o DNS multicast (porta 5353), que permite que impressoras e outros dispositivos na sua rede se encontrem e também anuncia o nome do seu computador ali. Além dessas, o firewall mantém as permissões padrão do UFW para ping, obtenção de um endereço do seu roteador (DHCP) e descoberta UPnP. Até o ssh fica desativado até você ativá-lo em _Configuração > Segurança > SSHD_, que autoriza sua chave SSH, desativa os logins por senha e só então abre a porta 22 (com limite de taxa contra força bruta). Nós até restringimos o acesso ao Docker usando a configuração do [ufw-docker](https://github.com/chaifeng/ufw-docker) para impedir que seus contêineres sejam expostos acidentalmente ao mundo.
3. *O Arch sempre tem as atualizações mais recentes*: O Arch, a distro subjacente na qual o Omarchy é construído, é uma distribuição rolling. Isso significa que qualquer vulnerabilidade de segurança que seja descoberta e corrigida em qualquer pacote fica rapidamente disponível para instalação usando `omarchy-update`. Dessa forma, você está sempre executando as versões mais recentes e mais seguras de tudo.
4. *O Omarchy mantém seus próprios pacotes e mirror*: O Omarchy depende apenas de pacotes dos repositórios core/extra/multilib do próprio Arch (os do Arch Linux ARM em máquinas ARM) e do seu próprio Omarchy Package Repository por padrão. Você pode instalar software diretamente do AUR, mas a instalação base não faz isso — apenas algumas instalações opcionais, como os navegadores de terceiros, vêm do AUR.
5. *A Cloudflare nos protege contra DDoS*: A infraestrutura de distribuição do Omarchy — as ISOs, os pacotes do Omarchy, o mirror do Arch — está protegida atrás do formidável escudo contra DDoS da Cloudflare e hospedada na CDN deles. Isso proporciona uma disponibilidade excelente.

## Alterando suas senhas

Em uma instalação criptografada, você tem duas senhas: a que desbloqueia o drive na inicialização e a que você usa para fazer login e usar o `sudo`. A configuração inicial as deixa iguais. _Atualizar > Senha_ no menu do Omarchy altera as duas de uma vez, para que continuem iguais: ele pede a senha atual do drive, depois a nova, altera a do drive e então define sua senha de login para corresponder a ela. Sem criptografia de drive, ele altera apenas sua senha de login. Se uma alteração for interrompida, execute _Atualizar > Senha_ novamente: ele pede a senha que desbloqueia o drive agora, conclui a alteração e define sua senha de login como ela. Para alterar a senha de outro drive criptografado, execute `omarchy-drive-password` em um terminal.

## Passando adiante uma máquina que você já usou

Se você vai entregar sua máquina para outra pessoa, não precisa reinstalá-la. Execute _Remover > Restauração de Fábrica_ no menu do Omarchy, digite `reset` para confirmar, insira sua senha de criptografia do drive se for solicitado e reinicie. Isso apaga todas as contas de usuário e tudo em `/home`, descarta todos os pacotes e alterações no sistema que você fez desde a instalação e limpa a identidade da máquina — conexões de rede, chaves de host e tudo. O que volta a subir é o assistente de configuração da primeira inicialização, pronto para o novo proprietário inserir o próprio nome, senha e senha de criptografia.

Ele funciona restaurando o snapshot de referência que o instalador cria, portanto só está disponível em máquinas instaladas a partir da ISO do Omarchy. E em um drive instalado sem criptografia, como instaladores mais antigos permitiam, uma restauração é uma exclusão, e não um apagamento seguro, então, se os dados eram sensíveis, faça uma instalação nova em vez disso.

## sudo sem senha

Às vezes você quer que o `sudo` pare de pedir, na maioria das vezes quando um agente de IA está fazendo um longo trecho de trabalho no sistema para você. _Configuração > Segurança > Sudo sem Senha_ pergunta por quanto tempo permitir o acesso: **15 minutos**, **1 Hora**, **1 Dia** ou **Permanentemente**. Um ícone de aviso vermelho aparece ao lado dos outros indicadores da barra de menus enquanto o acesso está ativo. Clique nele ou execute o comando novamente para desativar o acesso. Você também pode passar seu próprio número de minutos (de 1 a 1440) com `omarchy-sudo-passwordless 30`, ou usar `omarchy-sudo-passwordless permanent`.

O acesso temporizado expira automaticamente, inclusive imediatamente após retomar de uma suspensão que ultrapassou o prazo. Reiniciar o computador o encerra antes. O acesso permanente sobrevive a reinicializações e permanece ativado até você desativá-lo.

Atualizar ou remover o pacote de configurações do Omarchy encerra qualquer concessão temporária antes que o suporte à sua expiração mude. Se o comando relatar um erro de autorização ou de limpeza, resolva-o antes de tentar ativar outra concessão; um erro não significa que o acesso sem senha esteja inativo.

Tenha os olhos bem abertos quanto a isso: enquanto estiver ativado, qualquer coisa executando como seu usuário pode fazer qualquer coisa como root sem ser perguntada. Esse é exatamente o objetivo, e também é exatamente o risco.

## Login sem senha

Algumas máquinas precisam iniciar sem ninguém presente para digitar a senha do disco: uma máquina remota, um servidor doméstico ou uma que você entregou a um agente. _Configuração > Segurança > Login sem Senha_ coloca uma chave que desbloqueia o disco na imagem de inicialização, para que a máquina inicialize direto para a sua área de trabalho, pela **Próxima inicialização**, pelas **Próximas 3 inicializações** ou **Sempre**. Ao despertar do sono, ele também para de pedir sua senha. Execute-o novamente para desativá-lo, o que remove a chave do disco.

Enquanto estiver ativado, a criptografia não protege mais a máquina contra alguém que a pegue: a chave viaja com ela. Ative-o apenas pelo tempo que você precisar.

## Chaves de Assinatura

A chave pública para todas as assinaturas de ISO e pacotes do repositório do Omarchy é `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verificar em openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). O pacote `omarchy/omarchy-keyring` também contém essa chave e será usado para distribuir quaisquer atualizações potenciais de forma transparente.

Você pode encontrar a assinatura de qualquer lançamento de ISO adicionando `.sig` à sua URL, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` ou `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
