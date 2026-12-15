# Segurança

O Omarchy leva a segurança extremamente a sério. Isto destina-se a ser um sistema operativo que pode utilizar para fazer _Trabalho a Sério_ no _Mundo Real_, onde perder um portátil não pode levar a uma emergência de segurança. Pronto a utilizar, sem nada para configurar:

- **A ISO atual do Omarchy encripta o seu sistema e os seus ficheiros.** Utiliza o LUKS, a encriptação de disco padrão do Linux. A palavra-passe do disco protege os seus ficheiros se o computador for perdido ou roubado. Instalações mais antigas podem ter sido configuradas sem encriptação.
- **A firewall está ligada.** Todo o tráfego de entrada está bloqueado, exceto o pouco de que uma rede doméstica precisa. Consulte [a firewall](#the-firewall).
- **As correções de segurança chegam rapidamente.** O Arch, a distribuição em que o Omarchy assenta, é uma distribuição rolling, por isso uma correção para qualquer vulnerabilidade fica disponível assim que é empacotada. Execute `omarchy update` e já a tem.
- **O seu software vem de uma lista curta de fontes.** Consulte [de onde vem o seu software](#where-your-software-comes-from).

O resto deste capítulo é o que pode alterar: as suas palavras-passe, quando a máquina as pede, como entregar uma máquina a outra pessoa e o Secure Boot. Para início de sessão com impressão digital e FIDO2, consulte [autenticação por hardware](38-hardware-authentication.md).

## Alterar as suas palavras-passe

Uma instalação encriptada tem duas palavras-passe: uma desbloqueia a unidade no arranque, a outra é para o início de sessão e para o `sudo`. A configuração faz com que sejam iguais, e o _Update > Password_ no menu Omarchy (`Super + Space`) altera as duas em conjunto, por isso continuam iguais. Ele pede a palavra-passe atual da unidade, depois a nova, altera a da unidade e depois define a sua palavra-passe de início de sessão para corresponder.

- Numa máquina sem encriptação de unidade, ele altera apenas a sua palavra-passe de início de sessão.
- Se uma alteração for interrompida, execute _Update > Password_ novamente. Ele pede a palavra-passe que desbloqueia a unidade agora, conclui a alteração e define a sua palavra-passe de início de sessão para essa.
- Para alterar a palavra-passe de outra unidade encriptada, execute `omarchy drive password` num terminal.

## Sudo sem palavra-passe

Por vezes, quer que o `sudo` deixe de pedir, na maioria das vezes quando um agente de IA está a fazer um longo período de trabalho de sistema por si. O _Setup > Security > Passwordless Sudo_ pergunta durante quanto tempo pretende permitir o acesso: **15 minutes**, **1 Hour**, **1 Day** ou **Permanently**. Um ícone de aviso vermelho aparece ao lado dos outros indicadores na barra superior enquanto o acesso estiver ativo. Clique nele ou execute o comando novamente para desativar o acesso. Também pode passar o seu próprio número de minutos (de 1 a 1440) com `omarchy security passwordless sudo 30`, ou utilizar `omarchy security passwordless sudo permanent`.

O acesso temporizado expira automaticamente, incluindo imediatamente após retomar de uma suspensão que ultrapassou o prazo. Reiniciar o computador termina-o mais cedo. O acesso permanente sobrevive aos reinícios e permanece ativado até o desativar.

Uma atualização do Omarchy pode terminar o acesso temporizado mais cedo. E se o comando reportar um erro de autorização ou de limpeza, resolva-o antes de tentar novamente: um erro não significa que o acesso sem palavra-passe esteja desligado.

Tenha os olhos bem abertos quanto a isto: enquanto estiver ligado, qualquer coisa que esteja a ser executada como o seu utilizador pode fazer tudo como root sem que lhe seja pedido nada. É exatamente esse o objetivo, e é também exatamente esse o risco.

## Início de sessão sem palavra-passe

Algumas máquinas têm de arrancar sem ninguém lá para escrever a palavra-passe do disco: uma máquina remota, um servidor em casa ou uma que entregou a um agente. O _Setup > Security > Passwordless Login_ coloca uma chave que desbloqueia o disco na imagem de arranque, por isso a máquina arranca diretamente para o seu ambiente de trabalho, para o **Next boot**, os **Next 3 boots** ou **Always**. Acordar do modo de suspensão também deixa de lhe pedir a palavra-passe. Execute-o novamente para o desativar, o que remove a chave do disco.

Enquanto estiver ligado, a encriptação já não protege a máquina contra alguém que a leve: a chave viaja com ela. Ligue-o apenas durante o tempo de que precisa. (Para instalações sem intervenção dessas máquinas, consulte [instalações não assistidas](06-unattended-installs.md).)

## Chaves SSH

Cada computador com um TPM, o chip de segurança incorporado na maioria dos portáteis desde 2016, pode ter uma chave SSH própria, ligada a esse chip. Nada secreto é alguma vez copiado entre os seus computadores, e perder um portátil significa remover uma chave. Execute `omarchy security ssh key` para ver a chave pública deste computador. Da primeira vez, ele cria uma.

A chave funciona sem uma frase-passe nem um pedido de introdução, e o seu ficheiro é inútil em qualquer outra máquina, por isso não pode ser copiada e utilizada noutro local. Um programa que esteja a ser executado como o seu utilizador neste computador pode ainda assim utilizá-la enquanto estiver a ser executado. As chaves TPM são ECDSA, não Ed25519, o que tanto o GitHub como o OpenSSH aceitam.

Um computador sem um TPM, como um Mac com Apple Silicon, não recebe nenhuma chave do Omarchy. Traga a sua própria, com uma frase-passe.

Para utilizar a chave entre os seus computadores, inicie sessão com `gh auth login` para mostrar Publish e Revoke no menu SSH.

1. Escolha _Setup > Security > SSH > Publish SSH Key to GitHub_ em cada computador, ou execute `omarchy security ssh publish`. Ele cria a chave se ainda não houver uma, copia-a e abre a página do GitHub para a adicionar. Dê-lhe um título com o nome do computador, para os conseguir distinguir. É também isso que lhe permite fazer `git push` por SSH.
2. Num computador onde quer iniciar sessão, escolha _Setup > Security > SSH > Allow SSH Logins_ e escolha ir buscar as suas chaves ao GitHub.
3. Quando adicionar ou retirar um computador, escolha _Setup > Security > SSH > Sync SSH Keys from GitHub_ (ou execute `omarchy security ssh sync`) naqueles onde inicia sessão. Ele adiciona as chaves publicadas desde então e remove as que eliminou do GitHub. As chaves que adicionou à mão ficam intocadas. Cada conta está fixa ao seu ID de conta GitHub, por isso, se outra pessoa alguma vez se apropriar do seu nome de utilizador, a sincronização recusa-se em vez de deixar entrar as chaves dessa pessoa. Depois de mudar o nome da sua própria conta, sincronize o novo nome.

Para retirar um computador, ou cortar o acesso a um que perdeu, escolha _Setup > Security > SSH > Revoke SSH Key on GitHub_ (ou execute `omarchy security ssh revoke`). Ele abre a página do GitHub com as suas chaves e mostra a impressão digital deste computador, para poder eliminar a certa, e depois sincronize como no passo 3. Se eliminar a última chave da sua conta GitHub, a sincronização recusa-se em vez de o deixar bloqueado no exterior, por isso remova a sua linha `github:` de `~/.ssh/authorized_keys` à mão.

Se todas as chaves de uma conta sincronizada já tiverem restrições SSH locais, a sincronização regista o seu ID de conta GitHub num comentário `# omarchy-ssh-sync` em `~/.ssh/authorized_keys`. Remova esse comentário para parar a sincronização e manter as suas chaves restringidas.

O GitHub remove chaves que não tenham sido utilizadas com ele durante um ano. Um computador que só inicia sessão nos seus outros computadores vai desaparecer dessa forma, e a próxima sincronização remove o seu acesso.

## Agente SSH

Num computador com um TPM, o Omarchy executa um agente SSH de imediato: o agente TPM, que guarda a chave deste computador. Outras chaves que adicionar com `ssh-add` vão para o agente próprio do OpenSSH atrás dele, por isso um único agente serve os dois, e escreve a frase-passe de uma chave uma vez por início de sessão.

Se antes configurou o agente gcr mais antigo, o Omarchy deixou-o intocado. Escolha _Setup > Security > SSH > Switch SSH to TPM_ para fazer a mudança, depois termine a sessão e inicie-a novamente. Ele cria a chave deste computador e, se `~/.ssh/config` enviar o ssh para o gcr, aponta essa linha para o agente TPM e mantém o ficheiro antigo como `~/.ssh/config.bak`. Execute `ssh-add path/to/private-key` após cada início de sessão para desbloquear uma chave que o gcr costumava desbloquear a partir do seu porta-chaves.

Se utiliza o 1Password para SSH, a sua linha `IdentityAgent` em `~/.ssh/config` faz o ssh passar ao lado da chave deste computador, e o `omarchy security ssh key` diz-lhe isso. Remova essa linha para utilizar a chave TPM, ou mantenha as duas: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` mostra como deixar o agente TPM aceder também às chaves do 1Password.

## A firewall

A firewall está ligada por predefinição e bloqueia todo o tráfego de entrada, com algumas exceções:

| Permitido na entrada | Porquê |
| --- | --- |
| Port 53317 | Partilha de ficheiros [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Permite que impressoras e outros dispositivos na sua rede se encontrem uns aos outros. Também anuncia o nome do seu computador nessa rede. |
| Ping, DHCP, and UPnP discovery | As permissões padrão do UFW, incluindo obter um endereço do seu router |
| DNS queries from Docker containers | Aceites apenas no endereço da bridge Docker (172.17.0.1), o resolvedor do próprio computador, a partir dos intervalos de endereços privados que o Docker atribui aos seus contentores |

Mais duas coisas estão fechadas que talvez esperasse que estivessem abertas:

- **O SSH está desligado** até o ligar através de _Setup > Security > SSH > Allow SSH Logins_, que autoriza a sua chave SSH, desliga os inícios de sessão com palavra-passe, e só depois abre a porta 22 (com limite de ritmo contra força bruta). O _Stop SSH Logins_ no mesmo menu volta a desligá-lo.
- **O Docker não consegue abrir portas para o mundo por acidente.** O Omarchy utiliza a configuração [ufw-docker](https://github.com/chaifeng/ufw-docker) para impedir que os seus contentores fiquem expostos.

## De onde vem o seu software

Por predefinição, o Omarchy depende apenas de pacotes dos repositórios core/extra/multilib do próprio Arch (os do Arch Linux ARM em máquinas ARM) e do seu próprio Omarchy Package Repository. Pode instalar software a partir do AUR, mas a instalação de base não o faz. Apenas algumas instalações opcionais, como os navegadores de terceiros, vão buscar pacotes ao AUR.

A infraestrutura de distribuição do Omarchy (as ISOs, os pacotes Omarchy, o mirror do Arch) está alojada na CDN da Cloudflare, atrás da sua proteção contra DDoS, o que a mantém disponível. Tudo está assinado; consulte [chaves de assinatura](#signing-keys).

## Entregar uma máquina que já utilizou

Se vai entregar a sua máquina a outra pessoa, não tem de a reinstalar. Execute _Remove > Factory Reset_ no menu Omarchy, escreva `reset` para confirmar, introduza a palavra-passe de encriptação da unidade se lhe for pedida e reinicie.

Isso apaga todas as contas de utilizador e tudo o que está em `/home`, elimina todos os pacotes e alterações ao sistema que fez desde a instalação e limpa a identidade da máquina: ligações de rede, chaves de anfitrião e tudo o resto. O que volta a arrancar é o assistente de configuração do primeiro arranque, pronto para o novo proprietário introduzir o seu próprio nome e uma palavra-passe, que também desbloqueia a unidade se esta estiver encriptada.

Três coisas que deve saber antes:

- Funciona ao restaurar o [snapshot](48-system-snapshots.md) de base que o instalador cria, por isso só está disponível em máquinas instaladas a partir da ISO do Omarchy.
- A reposição de fábrica não é uma eliminação segura. Numa unidade não encriptada, elimina os seus ficheiros e, numa unidade encriptada, altera a palavra-passe sem voltar a encriptar o que lá estava. Se os dados eram sensíveis, utilize o procedimento de eliminação segura do fabricante da unidade antes de reinstalar e entregar a máquina.
- Se ativou o Secure Boot, [desative-o](#turn-off-secure-boot) antes da reposição. Uma máquina que foi migrada para o systemd-boot por causa do Secure Boot volta ao seu bootloader original, por isso o próximo proprietário configura o Secure Boot desde o início.

## Chaves de assinatura

Todas as ISOs e pacotes do Omarchy estão assinados, por isso pode verificar se o que descarregou é o que o Omarchy publicou. A chave pública para todas as assinaturas de ISOs e pacotes do repositório Omarchy é `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verificar em openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). O pacote `omarchy/omarchy-keyring` também a contém e é assim que qualquer futura alteração de chave chega à sua máquina.

Pode encontrar a assinatura de qualquer versão ISO ao adicionar `.sig` ao seu URL, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ou `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. As ISOs da edição da China começam antes com `omarchy-cn`, como `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

O Secure Boot faz com que o seu computador verifique se o bootloader (o pequeno programa que inicia o Omarchy) e o kernel estão assinados antes de os iniciar, por isso nada que tenha sido adulterado pode ser carregado no arranque. Não precisa dele para a utilização do dia a dia, mas alguns jogos precisam, como o [Fortnite](23-gaming.md#fortnite).

Funciona na maioria dos PCs Intel e AMD e em máquinas UEFI ARM64 com TPM 2.0, ARM SMMU e o kernel ARM64 assinado (`linux-omarchy-efi-signed`, como os portáteis Snapdragon suportados). Não está disponível em Macs, no Raspberry Pi, na Steam Deck, no HP ZBook Ultra G3a 16 nem em máquinas ARM sem TPM 2.0 ou sem gestão de chaves UEFI Secure Boot. O ZBook precisa de uma solução alternativa para a suspensão que entra em conflito com o Secure Boot.

A forma mais fácil de o configurar é _Setup > Security > Secure Boot_ no menu Omarchy (`Super + Space`), que o guia por tudo o que se segue e volta a abrir após cada reinício. Se esse item de menu não estiver lá, o Secure Boot não está disponível nesta instalação. Os passos abaixo são a mesma coisa feita à mão.

Vários passos acontecem nas definições UEFI, o ecrã de configuração do firmware que antigamente tinha o nome de BIOS. `systemctl reboot --firmware-setup` reinicia diretamente para esse ecrã.

### Antes de começar

Saiba do que abdica:

- A hibernação não funciona enquanto o Secure Boot estiver ligado.
- Alguns snapshots mais antigos não podem ser restaurados.

Depois verifique cada um destes pontos:

- **Windows com BitLocker?** [Suspenda o BitLocker](#windows-and-bitlocker) antes de alterar o que quer que seja nas definições UEFI.
- **Está atualizado?** Execute `omarchy update` e reinicie se ele lhe pedir para o fazer.
- **TPM 2.0 e IOMMU ligados?** Nas definições UEFI, ative o **TPM 2.0**, o chip de segurança do seu computador (muitas vezes designado Intel PTT ou AMD fTPM), e o **IOMMU**, que limita o que os dispositivos podem alcançar na memória (Intel VT-d ou AMD-Vi).
- **Consegue limpar as chaves do Secure Boot?** As suas definições UEFI têm de o permitir. Alguns portáteis, como muitos Razer Blades, não o permitem e ainda não podem utilizar o Secure Boot.
- **Ainda está no Limine com um disco MBR?** Antes de o Omarchy poder mudar para o systemd-boot para o Secure Boot, o disco que contém a sua partição de sistema EFI tem de utilizar GPT. A mudança para antes de fazer alterações se encontrar MBR (`dos`).
- **Qual é o bootloader?** Execute `omarchy boot backend`. Se disser `limine`, tem de utilizar o menu em vez dos passos abaixo, porque ele primeiro migra o seu computador para o systemd-boot, o bootloader de que o Secure Boot precisa. Isso demora dois reinícios e não pode ser anulado. A migração elimina os seus snapshots mais antigos e o Windows pode sair do menu de arranque, por isso certifique-se de que o menu de arranque do próprio computador consegue iniciar o Windows antes de começar.

### Ativar o Secure Boot

1. Verifique se o seu computador está pronto.

   ```bash
   sudo omarchy boot secure --check
   ```

   Se não imprimir nada, está pronto. Se reportar um problema, corrija-o (consulte [Resolução de problemas](#troubleshooting)) e execute a verificação novamente.

2. Se já configurou o Omarchy Secure Boot e manteve as suas chaves, ou se gere as suas chaves com `sbctl`, salte para o passo 3. Se depende de outras chaves Secure Boot personalizadas, pare aqui e confirme com quem gere essas chaves. Limpá-las pode impedir outro sistema operativo de arrancar. Caso contrário, reinicie para as definições UEFI com `systemctl reboot --firmware-setup`, limpe todas as chaves do Secure Boot como mostrado na tabela abaixo, depois guarde e saia.

3. De volta ao Omarchy, registe as chaves do Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   No Snapdragon X2 HP OmniBook Ultra 14, reinicie diretamente para as definições UEFI com `systemctl reboot --firmware-setup` e defina **Secure Boot** como **Enabled** antes de arrancar o Omarchy. No primeiro arranque imediatamente após **Clear All Secure Boot Keys**, o firmware HP pode apagar uma vez as chaves acabadas de registar (mesmo quando entra diretamente na UEFI); se a UEFI ainda mostrar **Platform Key: Not Enrolled**, saia sem guardar, volte a registar mais uma vez, depois ative o **Secure Boot** na UEFI. Nos outros modelos, reinicie normalmente.

4. A maioria dos computadores liga o Secure Boot por si própria depois disto. Se o seu não o fizer, ligue-o nas definições UEFI. Nas placas ASUS, defina também **OS Type** como **Windows UEFI Mode**.

5. Verifique se está a funcionar. Todas as linhas devem dizer `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Se suspendeu o BitLocker, arranque para o Windows e [volte a ligá-lo](#windows-and-bitlocker).

### Limpar as chaves do Secure Boot

Escolha a opção que limpa **todas** as chaves. Não escolha **Restore Factory Keys**, **Reset All Keys** ou **Reset BIOS Defaults**. Os nomes dos menus variam entre modelos, por isso consulte o manual do seu computador se não a encontrar.

| Marca | Onde encontrar |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ative **Custom Mode**, depois **Delete All Keys**. Deixe o Custom Mode ligado. Nos modelos com um menu _Security_ InsydeH2O (como o XPS 13 DX13260), defina **Secure Boot** como **Enabled**, **Select Secure Mode** como **Audit Mode**, depois em _Expert Key Management_ ative **Custom Mode** e defina **Delete all Keys** como **YES**; aceite qualquer código de confirmação mostrado no reinício. Consulte [Resolução de problemas](#troubleshooting). Se depois disso o ecrã ficar preto no arranque num computador de secretária com uma placa gráfica, ligue o monitor à placa principal. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Em alguns modelos, **Reset to Setup Mode** não as limpa todas. |
| **ASUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** como **Custom**, depois _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: defina **Secure Boot Mode** como **Custom**, desligue **Provision Factory Default Keys**, depois _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** como **Custom**, depois _Key Management > Reset to Setup Mode_. Responda não se ele lhe propuser **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: defina **Secure Boot Mode** como **Custom**, depois _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ou _Boot Options_ no OmniBook): **Clear All Secure Boot Keys**, depois confirme quando reiniciar. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Deixe **Enforce Secure Boot** ligado. |

### Windows e BitLocker

O BitLocker é a encriptação de disco do Windows e pode exigir a sua chave de recuperação quando a configuração de arranque muda. Por isso, se também utiliza o Windows com BitLocker, suspenda-o enquanto configura o Secure Boot. (Suspender chega aqui. Instalar o Omarchy ao lado do Windows é diferente: para isso, o BitLocker tem de ser [totalmente desativado](04-dual-boot-install.md#bitlocker).)

Primeiro, guarde a sua chave de recuperação de 48 dígitos noutro local que não este computador. Depois, antes de alterar quaisquer definições UEFI, abra um terminal como administrador no Windows e execute:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quando estiver pronto para voltar a ligar o BitLocker, inicie o Windows a partir do menu de arranque do próprio computador e execute isto num terminal de administrador.

```powershell
manage-bde -protectors -enable C:
```

### Desativar o Secure Boot

1. Se utiliza o Windows com BitLocker, [suspenda-o](#windows-and-bitlocker) primeiro.
2. Reinicie para as definições UEFI com `systemctl reboot --firmware-setup` e defina **Secure Boot** como **Disabled**.
3. De volta ao Omarchy, execute:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Se suspendeu o BitLocker, arranque para o Windows e [volte a ligá-lo](#windows-and-bitlocker).

### Resolução de problemas

| Problema | Correção |
|---|---|
| A verificação menciona módulos DKMS | Os módulos DKMS são controladores que o seu computador compilou por si próprio, e o Secure Boot não consegue carregá-los. Remova o pacote `-dkms` que ele indica e a pasta restante em `/var/lib/dkms`, ou substitua-o pela versão assinada do Omarchy, como `linux-omarchy-nvidia-open` em vez de `nvidia-open-dkms`. Para comandos Xbox, execute `omarchy install gaming xbox-controllers`. Os controladores assinados precisam de que o `linux-omarchy` seja o seu único kernel e que não esteja impedido de receber atualizações. |
| Falta o TPM 2.0 | Ative o **TPM 2.0** (Intel PTT ou AMD fTPM) nas definições UEFI. Se houver uma definição de banco PCR, escolha **SHA-256**. |
| O IOMMU não está disponível | Ative o **Intel VT-d** ou o **AMD-Vi** nas definições UEFI. |
| `iommu.passthrough=0 missing or overridden` | Execute `sudo omarchy boot rebuild` e reinicie. |
| Um erro de chave `immutable` durante o registo | O seu firmware pode ter limpado apenas uma chave. Se está a configurar com chaves novas, utilize a opção que limpa **todas** as chaves do Secure Boot. |
| A configuração continua a pedir-lhe para limpar as chaves, ou a UEFI só oferece o **Audit Mode** | No firmware Dell afetado, limpe todas as chaves do Secure Boot e selecione **Audit Mode** na UEFI. No firmware XPS 13 DX13260 InsydeH2O (separador _Security_), defina **Secure Boot** como **Enabled**, **Select Secure Mode** como **Audit Mode**, depois em _Expert Key Management_ defina **Custom Mode** como **Enabled** e **Delete all Keys** como **YES**, e aceite o código de confirmação mostrado no reinício. A imposição do Secure Boot permanece desligada enquanto o firmware estiver em Audit Mode. Arranque o Omarchy e abra _Setup > Security > Secure Boot_. Escolha **Re-enroll Secure Boot keys** se lhe for oferecido, depois confirme **Enable Secure Boot now?** e siga as instruções de reinício do assistente. |
| `SecureBoot=0` depois de reiniciar | Ative o **Secure Boot** nas definições UEFI. Nas placas ASUS, defina também **OS Type** como **Windows UEFI Mode**. |
| Um erro `extra signature` | Outra ferramenta, como `sbctl sign`, voltou a assinar os ficheiros de arranque do Omarchy. Execute `sudo omarchy boot secure status` e utilize `sudo sbctl remove-file <path>` para cada caminho listado na linha `sbctl tracking`. Se o erro indicar o kernel, reinstale-o com `sudo pacman -S linux-omarchy`. Se indicar o loader, execute `sudo pacman -S systemd-boot-omarchy-signed`. Depois execute `sudo omarchy boot rebuild`. Não utilize `sbctl sign` nos ficheiros do Omarchy. |
| A reposição de fábrica ou o restauro de um snapshot recusa-se a executar | [Desative o Secure Boot](#turn-off-secure-boot) primeiro. |
