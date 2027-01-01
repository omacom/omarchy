# Segurança

O Omarchy leva a segurança extremamente a sério. Isto destina-se a ser um sistema operativo que pode utilizar para fazer _Trabalho a Sério_ no _Mundo Real_, onde perder um portátil não pode conduzir a uma emergência de segurança. Pronto a usar, sem nada para configurar:

- **A ISO atual do Omarchy encripta o seu sistema e os seus ficheiros.** Utiliza o LUKS, a encriptação de disco padrão do Linux. A sua palavra-passe do disco protege os seus ficheiros se o computador for perdido ou roubado. Instalações mais antigas podem ter sido configuradas sem encriptação.
- **A firewall está ativa.** Todo o tráfego de entrada está bloqueado, exceto o pouco de que uma rede doméstica precisa. Consulte [a firewall](#the-firewall).
- **As correções de segurança chegam rapidamente.** O Arch, a distribuição na qual o Omarchy assenta, é uma distribuição de atualização contínua, por isso uma correção para qualquer vulnerabilidade fica disponível assim que é empacotada. Execute `omarchy update` e já a tem.
- **O seu software vem de uma lista curta de fontes.** Consulte [de onde vem o seu software](#where-your-software-comes-from).

O resto deste capítulo é o que pode alterar: as suas palavras-passe, quando a máquina as pede, como entregar uma máquina a outra pessoa e o Secure Boot. Para autenticação por impressão digital e FIDO2, consulte [autenticação por hardware](38-hardware-authentication.md).

## Alterar as suas palavras-passe

Uma instalação encriptada tem duas palavras-passe: uma desbloqueia a unidade no arranque, a outra é para iniciar sessão e para o `sudo`. A configuração torna-as iguais, e _Update > Password_ no menu do Omarchy (`Super + Space`) altera ambas em conjunto, por isso continuam iguais. Pede a palavra-passe atual da unidade, depois a nova, altera a da unidade e, em seguida, define a sua palavra-passe de início de sessão para corresponder.

- Numa máquina sem encriptação da unidade, altera apenas a sua palavra-passe de início de sessão.
- Se uma alteração for interrompida, execute _Update > Password_ novamente. Pede a palavra-passe que desbloqueia a unidade agora, conclui a alteração e define a sua palavra-passe de início de sessão para essa.
- Para alterar a palavra-passe de outra unidade encriptada, execute `omarchy drive password` num terminal.

## Partilhar um computador

_Setup > Users > Add_ dá a outra pessoa uma conta no seu computador. Cada pessoa escolhe uma palavra-passe sua, e essa palavra-passe é tudo o que é preciso para dizer quem é: escreva a sua quando o computador arranca e abre o seu ambiente de trabalho, escreva a deles e abre o deles. O ecrã de início de sessão funciona da mesma maneira.

Para mudar de pessoa, bloqueie o ecrã e peça-lhes que escrevam a palavra-passe deles. O seu ambiente de trabalho continua aberto atrás do deles e regressa tal como o deixou quando bloquear o deles e escrever a sua. O ícone de pessoas na extremidade direita da barra superior mostra quem tem sessão iniciada e quanto espaço os ficheiros de cada um ocupam; escolher alguém ali bloqueia o ecrã para si. Encerrar ou reiniciar avisa-o quando outra pessoa ainda tem sessão iniciada.

- Os **administradores** podem alterar o sistema e adicionar ou eliminar pessoas. Os utilizadores **Standard** não podem.
- Cada palavra-passe tem de ser diferente da de todas as outras pessoas. Um administrador pode definir uma nova para qualquer pessoa em _Setup > Users_. Os utilizadores Standard alteram a sua em _Update > Password_, exceto se o computador estiver encriptado, onde um administrador o faz.
- Num computador encriptado, a palavra-passe de cada pessoa abre o disco, por isso o disco só é tão seguro quanto a mais fraca delas. As contas mantêm as pessoas fora dos ficheiros umas das outras no uso quotidiano, mas alguém que consiga abrir o disco e saiba como pode ler tudo o que lá está, por isso partilhe um computador com pessoas em quem confia.
- O Disk Lock (abaixo) funciona para uma pessoa. Adicionar uma segunda desativa-o, juntamente com a sua chave de recuperação.
- Quando elimina alguém, a palavra-passe dessa pessoa deixa de abrir o disco. Pode manter os ficheiros dela, que passam então a ser seus.

## Sudo sem palavra-passe

Às vezes quer que o `sudo` deixe de pedir, na maioria das vezes quando um agente de IA está a fazer um longo trecho de trabalho de sistema por si. _Setup > Security > Passwordless Sudo_ ativa isso, e continua ativo, também entre reinícios, até o desativar. Um ícone de aviso, vermelho na maioria dos temas, fica ao lado dos outros indicadores na barra superior durante todo esse tempo. Clique nele, ou execute o comando novamente, para desativar o sudo sem palavra-passe. A partir de um terminal, é `omarchy security passwordless sudo`.

Se o comando comunicar um erro de autorização ou de limpeza, resolva-o antes de tentar novamente: um erro não significa que o sudo sem palavra-passe esteja desativado.

Tenha os olhos bem abertos quanto a isto: enquanto estiver ativo, qualquer coisa que esteja a ser executada como o seu utilizador pode fazer qualquer coisa como root sem lhe ser pedido. É esse todo o objetivo, e é também todo o risco.

## Disk Lock

Num computador com um chip de segurança TPM 2.0, _Setup > Security > Disk Lock_ liga o seu disco encriptado a este computador. Continua a escrever a mesma palavra-passe do disco no arranque, mas esta só funciona em conjunto com o chip, por isso alguém que retire o disco, ou o copie, não o pode abrir apenas com a palavra-passe. Uma nova instalação normalmente ativa isto por si só quando o computador o suporta, mas deixa-o desativado num disco encriptado que preparou por si próprio.

Ativá-lo dá-lhe uma chave de recuperação, exceto se o disco já tiver uma. Guarde-a no seu gestor de palavras-passe: abre o disco se o chip alguma vez for reposto ou substituído. Escolha Disk Lock novamente para o desativar, o que deve fazer antes de mover o disco para outro computador ou de substituir a motherboard. Num terminal, `omarchy security tpm` faz o mesmo.

## Início de sessão sem palavra-passe

Algumas máquinas têm de arrancar sem ninguém presente para escrever a palavra-passe do disco: uma máquina remota, um servidor doméstico ou uma que entregou a um agente. _Setup > Security > Passwordless Login_ coloca uma chave que desbloqueia o disco na imagem de arranque, por isso a máquina arranca diretamente para o seu ambiente de trabalho. Acordar da suspensão ou de um ecrã inativo também deixa de pedir a sua palavra-passe, por isso só lhe é pedida quando bloqueou o ecrã por si próprio. Continua ativo, com um ícone de aviso na barra superior, até clicar nesse ícone ou o executar novamente para o desativar, o que remove a chave do disco.

Enquanto estiver ativo, a encriptação já não protege a máquina contra alguém que a leve: a chave viaja com ela. Ative-o apenas durante o tempo de que precisa. (Para instalações sem intervenção de máquinas deste tipo, consulte [instalações não assistidas](06-unattended-installs.md).)

## Chaves SSH

Cada computador com um TPM, o chip de segurança integrado na maioria dos portáteis desde 2016, pode ter uma chave SSH sua, ligada a esse chip. Nada secreto é alguma vez copiado entre os seus computadores, e perder um portátil significa remover uma chave. Execute `omarchy security ssh key` para ver a chave pública deste computador. Da primeira vez, cria uma.

A chave funciona sem frase-passe nem pedido, e o seu ficheiro é inútil em qualquer outra máquina, por isso não pode ser copiado para fora e utilizado noutro lugar. Um programa que esteja a ser executado como si neste computador pode, ainda assim, utilizá-la enquanto estiver a ser executado. As chaves TPM são ECDSA, não Ed25519, que o GitHub e o OpenSSH aceitam ambos.

Um computador sem um TPM, como um Mac com Apple Silicon, não recebe nenhuma chave do Omarchy. Traga a sua, com uma frase-passe.

Para utilizar a chave entre os seus computadores, inicie sessão com `gh auth login` para mostrar Publish e Revoke no menu SSH.

1. Escolha _Setup > Security > SSH > Publish Key to GitHub_ em cada computador, ou execute `omarchy security ssh publish`. Cria a chave se ainda não existir uma, copia-a e abre a página do GitHub para a adicionar. Dê-lhe como título o nome do computador, para os poder distinguir. É também isso que lhe permite fazer `git push` por SSH.
2. Num computador no qual quer iniciar sessão, escolha _Setup > Security > SSH > Allow Logins_ e escolha ir buscar as suas chaves ao GitHub.
3. Quando adicionar ou retirar um computador, escolha _Setup > Security > SSH > Sync Keys from GitHub_ (ou execute `omarchy security ssh sync`) naqueles em que inicia sessão. Adiciona as chaves publicadas desde então e remove as que eliminou do GitHub. As chaves que adicionou à mão são deixadas em paz. Cada conta está fixada ao seu ID de conta do GitHub, por isso, se outra pessoa alguma vez ficar com o seu nome de utilizador, a sincronização recusa, em vez de deixar entrar as chaves dessa pessoa. Depois de mudar o nome da sua própria conta, sincronize o novo nome.

Para retirar um computador, ou cortar o acesso a um que perdeu, escolha _Setup > Security > SSH > Revoke Key on GitHub_ (ou execute `omarchy security ssh revoke`). Abre a página do GitHub com as suas chaves e mostra a impressão digital deste computador, para poder eliminar a certa, e depois sincronize como no passo 3. Se eliminar a última chave da sua conta do GitHub, a sincronização recusa, em vez de o deixar bloqueado do lado de fora, por isso remova à mão a sua linha `github:` de `~/.ssh/authorized_keys`.

Se cada chave de uma conta sincronizada já tiver restrições SSH locais, a sincronização regista o seu ID de conta do GitHub num comentário `# omarchy-ssh-sync` em `~/.ssh/authorized_keys`. Remova esse comentário para parar de sincronizar, mantendo as suas chaves com restrições.

O GitHub remove chaves que não tenham sido utilizadas com ele durante um ano. Um computador que só alguma vez inicia sessão nos seus outros computadores vai cair dessa maneira, e a sincronização seguinte remove o seu acesso.

## Agente SSH

Num computador com um TPM, o Omarchy executa um agente SSH pronto a usar: o agente TPM, que detém a chave deste computador. As outras chaves que adicionar com `ssh-add` vão para o próprio agente do OpenSSH atrás dele, por isso um agente serve ambos, e escreve a frase-passe de uma chave uma vez por início de sessão.

Se configurou antes o agente gcr mais antigo, o Omarchy deixou-o em paz. Escolha _Setup > Security > SSH > Switch to TPM_ para mudar, e depois termine sessão e volte a iniciar sessão. Cria a chave deste computador e, se `~/.ssh/config` enviar o ssh para o gcr, aponta essa linha para o agente TPM e mantém o ficheiro antigo como `~/.ssh/config.bak`. Execute `ssh-add path/to/private-key` depois de cada início de sessão para desbloquear uma chave que o gcr costumava desbloquear a partir do seu chaveiro.

Se utilizar o 1Password para SSH, a sua linha `IdentityAgent` em `~/.ssh/config` envia o ssh para lá da chave deste computador, e `omarchy security ssh key` diz isso mesmo. Remova essa linha para utilizar a chave TPM, ou mantenha ambas: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` mostra como permitir que o agente TPM também chegue às chaves do 1Password.

## A firewall

A firewall está ativa por predefinição e bloqueia todo o tráfego de entrada, com algumas exceções:

| Permitido na entrada | Porquê |
| --- | --- |
| Porta 53317 | Partilha de ficheiros [LocalSend](https://localsend.org/) |
| Multicast DNS (porta 5353) | Permite que impressoras e outros dispositivos na sua rede se encontrem uns aos outros. Também anuncia ali o nome do seu computador. |
| Ping, DHCP e descoberta UPnP | As permissões padrão do UFW, incluindo obter um endereço do seu router |
| Consultas DNS de contentores Docker | Aceites apenas no endereço da bridge Docker (172.17.0.1), o resolvedor do próprio computador, a partir dos intervalos de endereços privados que o Docker atribui aos seus contentores |

Mais duas coisas estão bloqueadas que talvez esperasse que estivessem abertas:

- **O SSH está desativado** até o ativar através de _Setup > Security > SSH > Allow Logins_, que autoriza a sua chave SSH, desativa os inícios de sessão com palavra-passe e só então abre a porta 22 (com limite de ritmo contra força bruta). _Stop Logins_ no mesmo menu volta a desativá-lo.
- **O Docker não pode abrir portas para o mundo por acidente.** O Omarchy utiliza a configuração [ufw-docker](https://github.com/chaifeng/ufw-docker) para impedir que os seus contentores sejam expostos.

## De onde vem o seu software

Por predefinição, o Omarchy depende apenas de pacotes dos repositórios core/extra/multilib do próprio Arch (os do Arch Linux ARM em máquinas ARM) e do seu próprio Omarchy Package Repository. Os instaladores integrados do browser e do editor também utilizam estes repositórios. Pode ainda instalar software a partir do AUR utilizando _Install > AUR_.

A infraestrutura de distribuição do Omarchy (as ISO, os pacotes Omarchy, o mirror do Arch) está alojada na CDN da Cloudflare, atrás da sua proteção contra DDoS, que a mantém disponível. Tudo está assinado, consulte [chaves de assinatura](#signing-keys).

## Entregar uma máquina que já utilizou

Se estiver a entregar a sua máquina a outra pessoa, não tem de a reinstalar. Execute _Remove > Factory Reset_ no menu do Omarchy, escreva `reset` para confirmar, introduza a sua palavra-passe de encriptação da unidade se lhe for pedido, e reinicie.

Isso apaga cada conta de utilizador e tudo em `/home`, deita fora todos os pacotes e alterações ao sistema que fez desde a instalação, e limpa a identidade da máquina: ligações de rede, chaves de host, tudo. O que volta a arrancar é o assistente de configuração do primeiro arranque, pronto para o seu novo dono introduzir o seu próprio nome e uma palavra-passe, que também desbloqueia a unidade se estiver encriptada.

Três coisas para saber primeiro:

- Funciona ao restaurar o [snapshot](48-system-snapshots.md) de base que o instalador tira, por isso só está disponível em máquinas instaladas a partir da ISO do Omarchy.
- A reposição de fábrica não é uma eliminação segura. Numa unidade não encriptada, elimina os seus ficheiros e, numa encriptada, altera a palavra-passe sem voltar a encriptar o que lá estava. Se os dados forem sensíveis, utilize o procedimento de eliminação segura do fabricante da unidade antes de reinstalar e entregar a máquina.
- Se ativou o Secure Boot, [desative-o](#turn-off-secure-boot) antes da reposição. Uma máquina que foi movida para o systemd-boot para o Secure Boot regressa ao seu bootloader original, por isso o seu próximo dono configura o Secure Boot desde o início.

## Chaves de assinatura

Cada ISO e pacote do Omarchy está assinado, para poder verificar que o que transferiu é o que o Omarchy publicou. A chave pública para todas as assinaturas de ISO e pacotes do repositório Omarchy é `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verificar em openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). O pacote `omarchy/omarchy-keyring` também a contém, e é assim que qualquer futura alteração de chave chega à sua máquina.

Pode encontrar a assinatura de qualquer lançamento de ISO ao adicionar `.sig` ao seu URL, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ou `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. As ISO da edição da China começam antes com `omarchy-cn`, como `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

O Secure Boot faz o seu computador verificar que o bootloader (o pequeno programa que arranca o Omarchy) e o kernel estão assinados antes de os arrancar, para que nada adulterado possa carregar no arranque. Não precisa dele para o uso quotidiano, mas alguns jogos precisam, como o [Fortnite](23-gaming.md#fortnite).

Funciona na maioria dos PC Intel e AMD e em máquinas UEFI ARM64 com TPM 2.0, ARM SMMU e o kernel ARM64 assinado (`linux-omarchy-efi-signed`, como os portáteis Snapdragon suportados). Não está disponível em Macs, no Raspberry Pi, na Steam Deck nem em máquinas ARM sem TPM 2.0 ou sem gestão de chaves do UEFI Secure Boot.

A maneira mais fácil de o configurar é _Setup > Security > Secure Boot_ no menu do Omarchy (`Super + Space`), que o guia ao longo da configuração e volta a abrir depois de cada reinício. Se esse item de menu não estiver lá, o Secure Boot não está disponível nesta instalação. Os passos abaixo são a mesma coisa feita à mão. Em placas MSI, verifique também a predefinição de firmware no passo 4 de [Ativar o Secure Boot](#turn-on-secure-boot).

Vários passos acontecem nas suas definições UEFI, o ecrã de configuração do firmware que antigamente se chamava BIOS. `systemctl reboot --firmware-setup` reinicia diretamente para lá.

### Antes de começar

Saiba a que está a renunciar:

- A hibernação não funciona enquanto o Secure Boot estiver ativo.
- Alguns snapshots mais antigos não podem ser restaurados.

Depois verifique cada um destes:

- **Windows com BitLocker?** [Suspenda o BitLocker](#windows-and-bitlocker) antes de alterar qualquer coisa nas suas definições UEFI.
- **Atualizado?** Execute `omarchy update` e reinicie se lhe for pedido.
- **TPM 2.0 e IOMMU ativos?** Nas suas definições UEFI, ative o **TPM 2.0**, o chip de segurança no seu computador (muitas vezes chamado Intel PTT ou AMD fTPM), e o **IOMMU**, que veda aquilo a que os dispositivos podem aceder na memória (Intel VT-d ou AMD-Vi).
- **Consegue limpar as chaves do Secure Boot?** As suas definições UEFI têm de o permitir. Alguns portáteis, como muitos Razer Blades, não permitem, e ainda não podem utilizar o Secure Boot.
- **Ainda está no Limine com um disco MBR?** Antes de o Omarchy poder mudar para o systemd-boot para o Secure Boot, o disco que contém a sua partição de sistema EFI tem de utilizar GPT. A mudança para antes de fazer alterações se encontrar MBR (`dos`).
- **Qual bootloader?** Execute `omarchy boot backend`. Se disser `limine`, tem de utilizar o menu em vez dos passos abaixo, porque primeiro move o seu computador para o systemd-boot, o bootloader de que o Secure Boot precisa. Isso demora dois reinícios e não pode ser anulado. A mudança elimina os seus snapshots mais antigos, e o Windows pode cair do menu de arranque, por isso certifique-se de que o próprio menu de arranque do seu computador consegue arrancar o Windows antes de começar.

### Ativar o Secure Boot

1. Verifique se o seu computador está pronto.

   ```bash
   sudo omarchy boot secure --check
   ```

   Se não imprimir nada, está pronto. Se comunicar um problema, corrija-o (consulte [Resolução de problemas](#troubleshooting)) e execute a verificação novamente.

2. Se já configurou o Secure Boot do Omarchy e manteve as suas chaves, ou gere as suas chaves com o `sbctl`, avance para o passo 3. Se depender de outras chaves personalizadas do Secure Boot, pare aqui e verifique com quem gere essas chaves. Alterá-las pode impedir outro sistema operativo de arrancar. Caso contrário, reinicie para as suas definições UEFI com `systemctl reboot --firmware-setup` e siga os passos para o seu firmware abaixo para entrar no Setup Mode. Guarde as suas alterações finais e arranque o Omarchy.

3. De volta ao Omarchy, inscreva as chaves do Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   No Snapdragon X2 HP OmniBook Ultra 14, reinicie diretamente para as definições UEFI com `systemctl reboot --firmware-setup` e defina **Secure Boot** como **Enabled** antes de arrancar o Omarchy. No primeiro arranque imediatamente depois de **Clear All Secure Boot Keys**, o firmware HP pode apagar uma vez as chaves recém-inscritas (mesmo ao entrar diretamente na UEFI); se a UEFI ainda mostrar **Platform Key: Not Enrolled**, saia sem guardar, volte a inscrever mais uma vez e depois ative o **Secure Boot** na UEFI. Noutros modelos, reinicie normalmente.

4. A maioria dos computadores ativa o Secure Boot por si só depois disto. Se o seu não o fizer, ative-o nas suas definições UEFI. Em placas ASUS, defina também **OS Type** como **Windows UEFI Mode**.

   Em placas MSI, se as suas definições UEFI tiverem uma opção **Secure Boot Preset**, certifique-se de que está definida como **Maximum Security**, mesmo que o Secure Boot se tenha ativado automaticamente. Faça isto antes de retomar o BitLocker, se o suspendeu. A predefinição **Hardware/OS Compatibility** pode permitir componentes de arranque que falham as verificações de assinatura.

5. Verifique se está a funcionar. Cada linha deve dizer `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Se suspendeu o BitLocker, arranque para o Windows e [volte a ativá-lo](#windows-and-bitlocker).

### Limpar as chaves do Secure Boot

Utilize os passos para o seu firmware para entrar no Setup Mode. Noutras marcas, escolha a opção que limpa **todas** as chaves do Secure Boot. Escolha **Restore Factory Keys** apenas quando esses passos o exigirem. Evite **Reset All Keys** e **Reset BIOS Defaults**. Os nomes dos menus variam entre modelos, por isso consulte o manual do seu computador se não conseguir encontrar a opção.

| Marca | Onde encontrar |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ative **Custom Mode** e depois **Delete All Keys**. Deixe o Custom Mode ativo. Em modelos com um menu _Security_ InsydeH2O (como o XPS 13 DX13260), defina **Secure Boot** como **Enabled**, **Select Secure Mode** como **Audit Mode** e depois, em _Expert Key Management_, ative **Custom Mode** e defina **Delete all Keys** como **YES**; aceite qualquer código de confirmação mostrado no reinício. Consulte [Resolução de problemas](#troubleshooting). Se o ecrã ficar preto no arranque depois, num computador de secretária com uma placa gráfica, ligue o monitor à motherboard. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Em alguns modelos, **Reset to Setup Mode** não as limpa todas. |
| **ASUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** como **Custom** e depois _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: defina **Secure Boot Mode** como **Custom**, desative **Provision Factory Default Keys** e depois _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** como **Custom** e depois _Key Management > Reset to Setup Mode_. Responda não se oferecer **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: defina **Secure Boot Mode** como **Custom** e depois _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ou _Boot Options_ no OmniBook): **Clear All Secure Boot Keys** e depois confirme quando reiniciar. |
| **Framework** | _Security > Secure Boot > PK Options_: elimine apenas a **Platform Key (PK)**. Deixe **Enforce Secure Boot** como está enquanto elimina a PK. Evite **Erase all Secure Boot Settings**, que pode esconder o estado do Secure Boot do Linux em firmware afetado. Se já apagou as chaves, desative **Enforce Secure Boot**, escolha **Restore Secure Boot to Factory Settings** e depois guarde e arranque o Omarchy uma vez. Volte ao firmware para eliminar a PK e deixe **Enforce Secure Boot** desativado até o Omarchy inscrever as suas chaves. Depois de inscrever e reiniciar, volte a ativar **Enforce Secure Boot** na UEFI se o Secure Boot continuar desativado. |

### Windows e BitLocker

O BitLocker é a encriptação de disco do Windows e pode exigir a sua chave de recuperação quando a configuração de arranque muda. Por isso, se também utilizar o Windows com BitLocker, suspenda-o enquanto configura o Secure Boot. (Suspender chega aqui. Instalar o Omarchy ao lado do Windows é diferente: para isso, o BitLocker tem de ser [completamente desativado](04-dual-boot-install.md#bitlocker).)

Primeiro, guarde a sua chave de recuperação de 48 dígitos em algum lugar que não este computador. Depois, antes de alterar qualquer definição UEFI, abra um terminal como administrador no Windows e execute:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quando estiver pronto para voltar a ativar o BitLocker, arranque o Windows a partir do próprio menu de arranque do seu computador e execute isto num terminal de administrador.

```powershell
manage-bde -protectors -enable C:
```

### Desativar o Secure Boot

1. Se utilizar o Windows com BitLocker, [suspenda-o](#windows-and-bitlocker) primeiro.
2. Reinicie para as suas definições UEFI com `systemctl reboot --firmware-setup` e defina **Secure Boot** como **Disabled**.
3. De volta ao Omarchy, execute:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Se suspendeu o BitLocker, arranque para o Windows e [volte a ativá-lo](#windows-and-bitlocker).

### Resolução de problemas

| Problema | Correção |
|---|---|
| A verificação menciona módulos DKMS | Os módulos DKMS são drivers que o seu computador construiu por si próprio, e o Secure Boot não pode carregar esses. Remova o pacote `-dkms` que nomeia e a sua pasta restante em `/var/lib/dkms`, ou substitua-o pela versão assinada do Omarchy, como `linux-omarchy-nvidia-open` para `nvidia-open-dkms`. Para comandos Xbox, execute `omarchy install gaming xbox-controllers`. Os drivers assinados precisam que o `linux-omarchy` seja o seu único kernel, e que não esteja retido de atualizações. |
| Falta o TPM 2.0 | Ative o **TPM 2.0** (Intel PTT ou AMD fTPM) nas suas definições UEFI. Se existir uma definição de banco PCR, escolha **SHA-256**. |
| O IOMMU está indisponível | Ative **Intel VT-d** ou **AMD-Vi** nas suas definições UEFI. |
| `iommu.passthrough=0 missing or overridden` | Execute `sudo omarchy boot rebuild` e reinicie. |
| Um erro de chave `immutable` durante a inscrição | Uma chave de firmware existente pode estar a bloquear a inscrição. Se estiver a configurar com chaves novas, siga as [instruções para o seu firmware](#clearing-secure-boot-keys) para entrar no Setup Mode. |
| A configuração continua a pedir para limpar as chaves, ou a UEFI oferece apenas **Audit Mode** | No firmware Dell afetado, limpe todas as chaves do Secure Boot e selecione **Audit Mode** na UEFI. No firmware InsydeH2O do XPS 13 DX13260 (separador _Security_), defina **Secure Boot** como **Enabled**, **Select Secure Mode** como **Audit Mode** e depois, em _Expert Key Management_, defina **Custom Mode** como **Enabled** e **Delete all Keys** como **YES**, e aceite o código de confirmação mostrado no reinício. A imposição do Secure Boot continua desativada enquanto o firmware estiver em Audit Mode. Arranque o Omarchy e abra _Setup > Security > Secure Boot_. Escolha **Re-enroll Secure Boot keys** se for oferecido, depois confirme **Enable Secure Boot now?** e siga as instruções de reinício do assistente. |
| `SecureBoot=0` depois de reiniciar | Ative **Secure Boot** nas suas definições UEFI. Em placas ASUS, defina também **OS Type** como **Windows UEFI Mode**. |
| Um erro `extra signature` | Outra ferramenta, como `sbctl sign`, voltou a assinar os ficheiros de arranque do Omarchy. Execute `sudo omarchy boot secure status` e utilize `sudo sbctl remove-file <path>` para cada caminho listado na linha `sbctl tracking`. Se o erro nomear o kernel, reinstale-o com `sudo pacman -S linux-omarchy`. Se nomear o loader, execute `sudo pacman -S systemd-boot-omarchy-signed`. Depois execute `sudo omarchy boot rebuild`. Não utilize `sbctl sign` nos ficheiros do Omarchy. |
| A reposição de fábrica ou o restauro de snapshot recusa executar | [Desative o Secure Boot](#turn-off-secure-boot) primeiro. |
