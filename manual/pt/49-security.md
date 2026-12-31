# Segurança

A Omarchy leva a segurança extremamente a sério. Isto destina-se a ser um sistema operativo que pode utilizar para fazer _Real Work_ no _Real World_, onde perder um portátil não pode levar a uma emergência de segurança. De imediato, sem nada para configurar:

- **A ISO atual da Omarchy encripta o sistema e os ficheiros.** Utiliza LUKS, a encriptação de disco padrão do Linux. A palavra-passe do disco protege os ficheiros se o computador for perdido ou roubado. Instalações mais antigas podem ter sido configuradas sem encriptação.
- **A firewall está ligada.** Todo o tráfego de entrada está bloqueado, exceto o pouco de que uma rede doméstica precisa. Consulte [a firewall](#the-firewall).
- **As correções de segurança chegam rapidamente.** A Arch, a distribuição na qual a Omarchy se baseia, é uma distribuição rolling, por isso uma correção para qualquer vulnerabilidade fica disponível assim que é empacotada. Execute `omarchy update` e já a tem.
- **O software vem de uma lista curta de fontes.** Consulte [de onde vem o software](#where-your-software-comes-from).

O resto deste capítulo é o que pode alterar: as palavras-passe, quando a máquina as pede, como entregar uma máquina a outra pessoa, e o Secure Boot. Para início de sessão com impressão digital e FIDO2, consulte [autenticação por hardware](38-hardware-authentication.md).

## Alterar as palavras-passe

Uma instalação encriptada tem duas palavras-passe: uma desbloqueia a unidade no arranque, a outra serve para iniciar sessão e para `sudo`. A configuração torna-as iguais, e _Update > Password_ no menu da Omarchy (`Super + Space`) altera ambas em conjunto, para que continuem iguais. Pede a palavra-passe atual da unidade, depois a nova, altera a da unidade e, em seguida, define a palavra-passe de início de sessão para corresponder.

- Numa máquina sem encriptação da unidade, altera apenas a palavra-passe de início de sessão.
- Se uma alteração for interrompida, execute _Update > Password_ novamente. Pede a palavra-passe que desbloqueia a unidade neste momento, conclui a alteração e define a palavra-passe de início de sessão para essa.
- Para alterar a palavra-passe de outra unidade encriptada, execute `omarchy drive password` num terminal.

## Sudo sem palavra-passe

Por vezes, pode querer que o `sudo` deixe de pedir, na maioria das vezes quando um agente de IA está a fazer um longo período de trabalho de sistema por si. _Setup > Security > Passwordless Sudo_ ativa isso, e mantém-se ativo, também após reinícios, até o desativar. Um ícone de aviso, vermelho na maioria dos temas, fica ao lado dos outros indicadores na barra superior durante todo o tempo. Clique nele, ou execute o comando novamente, para desativar o sudo sem palavra-passe. A partir de um terminal, é `omarchy security passwordless sudo`.

Se o comando reportar um erro de autorização ou de limpeza, resolva-o antes de tentar novamente: um erro não significa que o sudo sem palavra-passe esteja desativado.

Tenha os olhos bem abertos quanto a isto: enquanto estiver ativo, tudo o que estiver a ser executado como o seu utilizador pode fazer qualquer coisa como root sem que lhe seja pedido. É exatamente esse o objetivo, e é também exatamente esse o risco.

## Bloqueio do disco

Num computador com um chip de segurança TPM 2.0, _Setup > Security > Disk Lock_ liga o disco encriptado a este computador. Continua a escrever a mesma palavra-passe do disco no arranque, mas esta só funciona em conjunto com o chip, por isso alguém que retire o disco, ou o copie, não consegue abri-lo só com a palavra-passe. Uma instalação nova normalmente ativa isto por si só quando o computador o suporta, mas deixa-o desativado num disco encriptado que tenha preparado por si.

Ao ativá-lo, recebe uma chave de recuperação, a menos que o disco já tenha uma. Guarde-a no gestor de palavras-passe: ela abre o disco se o chip for reposto ou substituído. Escolha Disk Lock novamente para o desativar, o que deve fazer antes de mover o disco para outro computador ou de substituir a placa principal. Num terminal, `omarchy security tpm` faz o mesmo.

## Início de sessão sem palavra-passe

Algumas máquinas têm de arrancar sem ninguém presente para escrever a palavra-passe do disco: uma máquina remota, um servidor doméstico, ou uma que tenha entregue a um agente. _Setup > Security > Passwordless Login_ coloca uma chave que desbloqueia o disco na imagem de arranque, para que a máquina arranque diretamente para o ambiente de trabalho. Ao acordar da suspensão ou de um ecrã inativo, deixa de pedir a palavra-passe também, por isso só lhe é pedido quando bloqueou o ecrã por si. Mantém-se ativo, com um ícone de aviso na barra superior, até clicar nesse ícone ou executá-lo novamente para o desativar, o que remove a chave do disco.

Enquanto estiver ativo, a encriptação já não protege a máquina contra alguém que a leve: a chave viaja com ela. Ative-o apenas durante o tempo de que precisar. (Para instalações sem intervenção dessas máquinas, consulte [instalações não assistidas](06-unattended-installs.md).)

## Chaves SSH

Todos os computadores com um TPM, o chip de segurança integrado na maioria dos portáteis desde 2016, podem ter uma chave SSH própria, ligada a esse chip. Nada de secreto é alguma vez copiado entre os computadores, e perder um portátil significa remover uma chave. Execute `omarchy security ssh key` para ver a chave pública deste computador. Na primeira vez, cria uma.

A chave funciona sem frase-passe ou pedido, e o seu ficheiro é inútil em qualquer outra máquina, por isso não pode ser copiada e utilizada noutro local. Um programa que esteja a ser executado como o seu utilizador neste computador pode ainda utilizá-la enquanto estiver a ser executado. As chaves TPM são ECDSA, não Ed25519, o que tanto o GitHub como o OpenSSH aceitam.

Um computador sem TPM, como um Mac Apple Silicon, não recebe nenhuma chave da Omarchy. Traga a sua, com uma frase-passe.

Para utilizar a chave entre os computadores, inicie sessão com `gh auth login` para mostrar Publish e Revoke no menu SSH.

1. Escolha _Setup > Security > SSH > Publish Key to GitHub_ em cada computador, ou execute `omarchy security ssh publish`. Cria a chave se ainda não existir uma, copia-a e abre a página do GitHub para a adicionar. Dê-lhe o nome do computador como título, para poder distingui-las. É também isso que permite fazer `git push` por SSH.
2. Num computador no qual queira iniciar sessão, escolha _Setup > Security > SSH > Allow Logins_ e opte por obter as chaves a partir do GitHub.
3. Quando adicionar ou retirar um computador, escolha _Setup > Security > SSH > Sync Keys from GitHub_ (ou execute `omarchy security ssh sync`) naqueles em que inicia sessão. Adiciona as chaves publicadas entretanto e remove as que eliminou do GitHub. As chaves que adicionou manualmente são deixadas em paz. Cada conta está associada ao respetivo ID de conta do GitHub, por isso, se outra pessoa alguma vez se apropriar do seu nome de utilizador, a sincronização recusa, em vez de deixar entrar as chaves dessa pessoa. Depois de mudar o nome da sua própria conta, sincronize o novo nome.

Para retirar um computador, ou cortar o acesso a um que perdeu, escolha _Setup > Security > SSH > Revoke Key on GitHub_ (ou execute `omarchy security ssh revoke`). Abre a página do GitHub com as suas chaves e mostra a impressão digital deste computador, para poder eliminar a certa, e depois sincroniza como no passo 3. Se eliminar a última chave da conta do GitHub, a sincronização recusa, em vez de o deixar bloqueado no exterior, por isso remova manualmente a sua linha `github:` de `~/.ssh/authorized_keys`.

Se todas as chaves de uma conta sincronizada já tiverem restrições SSH locais, a sincronização regista o ID da conta do GitHub num comentário `# omarchy-ssh-sync` em `~/.ssh/authorized_keys`. Remova esse comentário para parar a sincronização mantendo as chaves restritas.

O GitHub remove chaves que não tenham sido utilizadas com ele durante um ano. Um computador que só inicie sessão nos seus outros computadores desaparecerá dessa forma, e a sincronização seguinte remove o seu acesso.

## Agente SSH

Num computador com um TPM, a Omarchy executa um agente SSH de imediato: o agente TPM, que guarda a chave deste computador. Outras chaves que adicione com `ssh-add` passam para o próprio agente do OpenSSH por trás dele, por isso um único agente serve ambos, e escreve a frase-passe de uma chave uma vez por início de sessão.

Se configurou anteriormente o agente gcr mais antigo, a Omarchy deixou-o em paz. Escolha _Setup > Security > SSH > Switch to TPM_ para mudar, depois termine sessão e volte a iniciá-la. Cria a chave deste computador e, se `~/.ssh/config` enviar o ssh para o gcr, aponta essa linha para o agente TPM e guarda o ficheiro antigo como `~/.ssh/config.bak`. Execute `ssh-add path/to/private-key` após cada início de sessão para desbloquear uma chave que o gcr costumava desbloquear a partir do porta-chaves.

Se utilizar o 1Password para SSH, a sua linha `IdentityAgent` em `~/.ssh/config` faz o ssh passar ao lado da chave deste computador, e `omarchy security ssh key` indica-o. Remova essa linha para utilizar a chave TPM, ou mantenha ambas: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` mostra como permitir que o agente TPM também aceda às chaves do 1Password.

## A firewall

A firewall está ligada por predefinição e bloqueia todo o tráfego de entrada, com algumas exceções:

| Permitido de entrada | Porquê |
| --- | --- |
| Porta 53317 | Partilha de ficheiros com [LocalSend](https://localsend.org/) |
| Multicast DNS (porta 5353) | Permite que impressoras e outros dispositivos na rede se encontrem uns aos outros. Também anuncia o nome do computador nessa rede. |
| Ping, DHCP e descoberta UPnP | Permissões padrão do UFW, incluindo obter um endereço a partir do router |
| Consultas DNS de contentores Docker | Aceites apenas no endereço da bridge Docker (172.17.0.1), o resolvedor do próprio computador, a partir dos intervalos de endereços privados que o Docker atribui aos seus contentores |

Há mais duas coisas bloqueadas que talvez esperasse encontrar abertas:

- **O SSH está desligado** até o ativar através de _Setup > Security > SSH > Allow Logins_, que autoriza a chave SSH, desativa os inícios de sessão por palavra-passe e só depois abre a porta 22 (com limite de taxa contra força bruta). _Stop Logins_ no mesmo menu volta a desligá-lo.
- **O Docker não consegue abrir portas para o mundo por acidente.** A Omarchy utiliza a configuração [ufw-docker](https://github.com/chaifeng/ufw-docker) para impedir que os contentores fiquem expostos.

## De onde vem o software

Por predefinição, a Omarchy só depende de pacotes dos repositórios core/extra/multilib da própria Arch (os da Arch Linux ARM em máquinas ARM) e do seu próprio Omarchy Package Repository. Os instaladores integrados do navegador e do editor também utilizam estes repositórios. Ainda pode instalar software a partir do AUR utilizando _Install > AUR_.

A infraestrutura de distribuição da Omarchy (as ISO, os pacotes da Omarchy, o mirror da Arch) está alojada na CDN da Cloudflare, por trás da sua proteção DDoS, o que a mantém disponível. Tudo está assinado, consulte [chaves de assinatura](#signing-keys).

## Entregar uma máquina que já utilizou

Se vai entregar a sua máquina a outra pessoa, não tem de a reinstalar. Execute _Remove > Factory Reset_ no menu da Omarchy, escreva `reset` para confirmar, introduza a palavra-passe de encriptação da unidade se lhe for pedida, e reinicie.

Isso apaga todas as contas de utilizador e tudo o que está em `/home`, deita fora todos os pacotes e alterações ao sistema que fez desde a instalação, e limpa a identidade da máquina: ligações de rede, chaves de anfitrião e tudo. O que volta a aparecer é o assistente de configuração do primeiro arranque, pronto para o novo proprietário introduzir o seu próprio nome e uma palavra-passe, que também desbloqueia a unidade se estiver encriptada.

Três coisas a saber antes:

- Funciona ao restaurar o [snapshot](48-system-snapshots.md) de base que o instalador cria, por isso só está disponível em máquinas instaladas a partir da ISO da Omarchy.
- A reposição de fábrica não é uma eliminação segura. Numa unidade não encriptada, elimina os ficheiros, e numa encriptada, altera a palavra-passe sem voltar a encriptar o que lá estava. Se os dados eram sensíveis, utilize o procedimento de eliminação segura do fabricante da unidade antes de reinstalar e entregar a máquina.
- Se ativou o Secure Boot, [desative-o](#turn-off-secure-boot) antes da reposição. Uma máquina que foi passada para systemd-boot para o Secure Boot volta ao seu bootloader original, por isso o próximo proprietário configura o Secure Boot desde o início.

## Chaves de assinatura

Todas as ISO e pacotes da Omarchy estão assinados, por isso pode verificar que aquilo que descarregou é o que a Omarchy publicou. A chave pública para todas as assinaturas das ISO e pacotes do repositório da Omarchy é `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verificar em openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). O pacote `omarchy/omarchy-keyring` também a contém, e é assim que qualquer alteração futura da chave chega à sua máquina.

Pode encontrar a assinatura de qualquer lançamento de ISO ao adicionar `.sig` ao seu URL, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ou `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. As ISO da edição da China começam antes com `omarchy-cn`, como `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

O Secure Boot faz com que o computador verifique que o bootloader (o pequeno programa que inicia a Omarchy) e o kernel estão assinados antes de os iniciar, para que nada adulterado possa ser carregado no arranque. Não precisa dele para a utilização diária, mas alguns jogos precisam, como o [Fortnite](23-gaming.md#fortnite).

Funciona na maioria dos PC Intel e AMD, e em máquinas UEFI ARM64 com TPM 2.0, ARM SMMU e o kernel ARM64 assinado (`linux-omarchy-efi-signed`, como os portáteis Snapdragon suportados). Não está disponível em Macs, no Raspberry Pi, na Steam Deck, nem em máquinas ARM sem TPM 2.0 ou sem gestão de chaves UEFI Secure Boot.

A forma mais fácil de o configurar é _Setup > Security > Secure Boot_ no menu da Omarchy (`Super + Space`), que o guia pela configuração e volta a abrir após cada reinício. Se esse item de menu não estiver lá, o Secure Boot não está disponível nesta instalação. Os passos abaixo são a mesma coisa feita manualmente. Em placas MSI, verifique também a predefinição de firmware no passo 4 de [Ativar o Secure Boot](#turn-on-secure-boot).

Vários passos acontecem nas definições UEFI, o ecrã de configuração do firmware que antigamente se chamava BIOS. `systemctl reboot --firmware-setup` reinicia diretamente para lá.

### Antes de começar

Saiba ao que está a renunciar:

- A hibernação não funciona enquanto o Secure Boot estiver ativo.
- Alguns snapshots mais antigos não podem ser restaurados.

Depois verifique cada um destes pontos:

- **Windows com BitLocker?** [Suspenda o BitLocker](#windows-and-bitlocker) antes de alterar qualquer coisa nas definições UEFI.
- **Atualizado?** Execute `omarchy update` e reinicie se lhe for pedido.
- **TPM 2.0 e IOMMU ativos?** Nas definições UEFI, ative o **TPM 2.0**, o chip de segurança do computador (muitas vezes chamado Intel PTT ou AMD fTPM), e o **IOMMU**, que delimita aquilo a que os dispositivos podem aceder na memória (Intel VT-d ou AMD-Vi).
- **Consegue limpar as chaves do Secure Boot?** As definições UEFI têm de o permitir. Alguns portáteis, como muitos Razer Blades, não permitem, e ainda não conseguem utilizar o Secure Boot.
- **Ainda está no Limine com um disco MBR?** Antes de a Omarchy poder mudar para systemd-boot para o Secure Boot, o disco que contém a partição de sistema EFI tem de utilizar GPT. A mudança para antes de fazer alterações se encontrar MBR (`dos`).
- **Qual é o bootloader?** Execute `omarchy boot backend`. Se disser `limine`, tem de utilizar o menu em vez dos passos abaixo, porque primeiro passa o computador para systemd-boot, o bootloader de que o Secure Boot precisa. Isso demora dois reinícios e não pode ser anulado. A mudança elimina os snapshots mais antigos, e o Windows pode desaparecer do menu de arranque, por isso certifique-se de que o próprio menu de arranque do computador consegue iniciar o Windows antes de começar.

### Ativar o Secure Boot

1. Verifique se o computador está pronto.

   ```bash
   sudo omarchy boot secure --check
   ```

   Se não imprimir nada, está pronto. Se reportar um problema, corrija-o (consulte [Resolução de problemas](#troubleshooting)) e execute a verificação novamente.

2. Se já configurou o Omarchy Secure Boot e manteve as suas chaves, ou gere as chaves com `sbctl`, avance para o passo 3. Se depender de outras chaves personalizadas do Secure Boot, pare aqui e verifique com quem gere essas chaves. Alterá-las pode impedir outro sistema operativo de arrancar. Caso contrário, reinicie para as definições UEFI com `systemctl reboot --firmware-setup` e siga os passos para o seu firmware abaixo para entrar no Setup Mode. Guarde as alterações finais e arranque a Omarchy.

3. De volta à Omarchy, registe as chaves do Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   No Snapdragon X2 HP OmniBook Ultra 14, reinicie diretamente para as definições UEFI com `systemctl reboot --firmware-setup` e defina **Secure Boot** como **Enabled** antes de arrancar a Omarchy. No primeiro arranque imediatamente após **Clear All Secure Boot Keys**, o firmware HP pode apagar uma vez as chaves recém-registadas (mesmo ao entrar diretamente na UEFI); se a UEFI ainda mostrar **Platform Key: Not Enrolled**, saia sem guardar, registe novamente mais uma vez e, depois, ative o **Secure Boot** na UEFI. Nos outros modelos, reinicie normalmente.

4. A maioria dos computadores ativa o Secure Boot por si só depois disto. Se o seu não ativar, ative-o nas definições UEFI. Em placas ASUS, defina também o **OS Type** como **Windows UEFI Mode**.

   Em placas MSI, se as definições UEFI tiverem uma opção **Secure Boot Preset**, certifique-se de que está definida como **Maximum Security**, mesmo que o Secure Boot se tenha ativado automaticamente. Faça-o antes de retomar o BitLocker, se o suspendeu. A predefinição **Hardware/OS Compatibility** pode permitir componentes de arranque que falham nas verificações de assinatura.

5. Verifique se está a funcionar. Todas as linhas devem dizer `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Se suspendeu o BitLocker, arranque no Windows e [volte a ativá-lo](#windows-and-bitlocker).

### Limpar as chaves do Secure Boot

Utilize os passos para o seu firmware para entrar no Setup Mode. Noutras marcas, escolha a opção que limpa **todas** as chaves do Secure Boot. Escolha **Restore Factory Keys** apenas quando esses passos o indicarem. Evite **Reset All Keys** e **Reset BIOS Defaults**. Os nomes dos menus variam entre modelos, por isso consulte o manual do computador se não conseguir encontrar a opção.

| Marca | Onde encontrar |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ative **Custom Mode**, depois **Delete All Keys**. Deixe o Custom Mode ativado. Nos modelos com um menu _Security_ InsydeH2O (como o XPS 13 DX13260), defina **Secure Boot** como **Enabled**, **Select Secure Mode** como **Audit Mode**, depois, em _Expert Key Management_, ative o **Custom Mode** e defina **Delete all Keys** como **YES**; aceite qualquer código de confirmação mostrado no reinício. Consulte [Resolução de problemas](#troubleshooting). Se o ecrã ficar preto no arranque depois disso num computador de secretária com uma placa gráfica, ligue o monitor à placa principal. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Em alguns modelos, o **Reset to Setup Mode** não as limpa todas. |
| **ASUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** como **Custom**, depois _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: defina **Secure Boot Mode** como **Custom**, desative **Provision Factory Default Keys**, depois _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** como **Custom**, depois _Key Management > Reset to Setup Mode_. Responda não se oferecer **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: defina **Secure Boot Mode** como **Custom**, depois _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ou _Boot Options_ no OmniBook): **Clear All Secure Boot Keys**, depois confirme quando reiniciar. |
| **Framework** | _Security > Secure Boot > PK Options_: elimine apenas a **Platform Key (PK)**. Deixe **Enforce Secure Boot** como está enquanto elimina a PK. Evite **Erase all Secure Boot Settings**, que pode ocultar o estado do Secure Boot ao Linux em firmware afetado. Se já apagou as chaves, desative **Enforce Secure Boot**, escolha **Restore Secure Boot to Factory Settings**, depois guarde e arranque a Omarchy uma vez. Volte ao firmware para eliminar a PK e deixe **Enforce Secure Boot** desativado até a Omarchy registar as suas chaves. Depois de registar e reiniciar, volte a ativar **Enforce Secure Boot** na UEFI se o Secure Boot continuar desativado. |

### Windows e BitLocker

O BitLocker é a encriptação de disco do Windows, e pode exigir a sua chave de recuperação quando a configuração de arranque muda. Por isso, se também utilizar o Windows com BitLocker, suspenda-o enquanto configura o Secure Boot. (Suspender é suficiente aqui. Instalar a Omarchy ao lado do Windows é diferente: para isso, o BitLocker tem de ser [totalmente desativado](04-dual-boot-install.md#bitlocker).)

Primeiro, guarde a chave de recuperação de 48 dígitos algures que não neste computador. Depois, antes de alterar qualquer definição UEFI, abra um terminal como administrador no Windows e execute:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quando estiver pronto para voltar a ativar o BitLocker, inicie o Windows a partir do próprio menu de arranque do computador e execute isto num terminal de administrador.

```powershell
manage-bde -protectors -enable C:
```

### Desativar o Secure Boot

1. Se utilizar o Windows com BitLocker, [suspenda-o](#windows-and-bitlocker) primeiro.
2. Reinicie para as definições UEFI com `systemctl reboot --firmware-setup` e defina **Secure Boot** como **Disabled**.
3. De volta à Omarchy, execute:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Se suspendeu o BitLocker, arranque no Windows e [volte a ativá-lo](#windows-and-bitlocker).

### Resolução de problemas

| Problema | Correção |
|---|---|
| A verificação menciona módulos DKMS | Os módulos DKMS são drivers que o computador compilou por si só, e o Secure Boot não consegue carregá-los. Remova o pacote `-dkms` indicado e a sua pasta restante em `/var/lib/dkms`, ou substitua-o pela versão assinada da Omarchy, como `linux-omarchy-nvidia-open` para `nvidia-open-dkms`. Para comandos Xbox, execute `omarchy install gaming xbox-controllers`. Os drivers assinados precisam que `linux-omarchy` seja o único kernel, e que não esteja impedido de receber atualizações. |
| Falta o TPM 2.0 | Ative o **TPM 2.0** (Intel PTT ou AMD fTPM) nas definições UEFI. Se existir uma definição de banco PCR, escolha **SHA-256**. |
| O IOMMU não está disponível | Ative **Intel VT-d** ou **AMD-Vi** nas definições UEFI. |
| `iommu.passthrough=0 missing or overridden` | Execute `sudo omarchy boot rebuild` e reinicie. |
| Um erro de chave `immutable` durante o registo | Uma chave de firmware existente pode estar a bloquear o registo. Se estiver a configurar com chaves novas, siga as [instruções para o seu firmware](#clearing-secure-boot-keys) para entrar no Setup Mode. |
| A configuração continua a pedir para limpar as chaves, ou a UEFI só oferece **Audit Mode** | Em firmware Dell afetado, limpe todas as chaves do Secure Boot e selecione **Audit Mode** na UEFI. No firmware InsydeH2O do XPS 13 DX13260 (separador _Security_), defina **Secure Boot** como **Enabled**, **Select Secure Mode** como **Audit Mode**, depois, em _Expert Key Management_, defina **Custom Mode** como **Enabled** e **Delete all Keys** como **YES**, e aceite o código de confirmação mostrado no reinício. A aplicação do Secure Boot mantém-se desativada enquanto o firmware estiver em Audit Mode. Arranque a Omarchy e abra _Setup > Security > Secure Boot_. Escolha **Re-enroll Secure Boot keys** se for oferecido, depois confirme **Enable Secure Boot now?** e siga as instruções de reinício do assistente. |
| `SecureBoot=0` após reiniciar | Ative o **Secure Boot** nas definições UEFI. Em placas ASUS, defina também **OS Type** como **Windows UEFI Mode**. |
| Um erro `extra signature` | Outra ferramenta, como `sbctl sign`, voltou a assinar os ficheiros de arranque da Omarchy. Execute `sudo omarchy boot secure status` e utilize `sudo sbctl remove-file <path>` para cada caminho listado na linha `sbctl tracking`. Se o erro indicar o kernel, reinstale-o com `sudo pacman -S linux-omarchy`. Se indicar o loader, execute `sudo pacman -S systemd-boot-omarchy-signed`. Depois execute `sudo omarchy boot rebuild`. Não utilize `sbctl sign` nos ficheiros da Omarchy. |
| A reposição de fábrica ou o restauro de um snapshot recusa-se a executar | [Desative o Secure Boot](#turn-off-secure-boot) primeiro. |
