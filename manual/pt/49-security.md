# Segurança

O Omarchy leva a segurança extremamente a sério. Destina-se a ser um sistema operativo que pode usar para fazer _Trabalho a Sério_ no _Mundo Real_, onde perder um portátil não pode dar origem a uma emergência de segurança. Logo à partida, sem nada para configurar:

- **A ISO atual do Omarchy encripta o sistema e os ficheiros.** Usa LUKS, a encriptação de disco padrão do Linux. A palavra-passe do disco protege os ficheiros se o computador for perdido ou roubado. As instalações mais antigas podem ter sido configuradas sem encriptação.
- **A firewall está ligada.** Todo o tráfego de entrada está bloqueado, exceto o pouco de que uma rede doméstica precisa. Ver [a firewall](#the-firewall).
- **As correções de segurança chegam rapidamente.** O Arch, a distribuição em que o Omarchy se baseia, é uma distribuição rolling, por isso uma correção para qualquer vulnerabilidade fica disponível assim que é empacotada. Execute `omarchy update` e já a tem.
- **O software vem de uma lista curta de fontes.** Ver [de onde vem o software](#where-your-software-comes-from).

O resto deste capítulo é o que pode alterar: as palavras-passe, quando a máquina as pede, como entregar uma máquina a outra pessoa e o Secure Boot. Para início de sessão com impressão digital e FIDO2, ver [autenticação por hardware](38-hardware-authentication.md).

## Alterar as palavras-passe

Uma instalação encriptada tem duas palavras-passe: uma desbloqueia a unidade no arranque, a outra serve para o início de sessão e para `sudo`. A configuração torna-as iguais, e _Update > Password_ no menu do Omarchy (`Super + Space`) altera ambas em conjunto, para que continuem iguais. Pede a palavra-passe atual da unidade, depois a nova, altera a da unidade e, em seguida, define a palavra-passe de início de sessão para corresponder.

- Numa máquina sem encriptação da unidade, altera apenas a palavra-passe de início de sessão.
- Se uma alteração for interrompida, execute _Update > Password_ outra vez. Pede a palavra-passe que desbloqueia a unidade agora, termina a alteração e define a palavra-passe de início de sessão para essa.
- Para alterar a palavra-passe de outra unidade encriptada, execute `omarchy drive password` num terminal.

## Sudo sem palavra-passe

Por vezes quer que o `sudo` deixe de pedir a palavra-passe, sobretudo quando um agente de IA está a fazer um longo período de trabalho de sistema por si. _Setup > Security > Passwordless Sudo_ liga isso, e fica ligado, também entre reinícios, até o desligar. Um ícone de aviso vermelho fica ao lado dos outros indicadores na barra superior durante todo esse tempo. Clique nele, ou execute o comando outra vez, para desligar o sudo sem palavra-passe. A partir de um terminal, é `omarchy security passwordless sudo`.

Se o comando indicar um erro de autorização ou de limpeza, resolva-o antes de tentar outra vez: um erro não significa que o sudo sem palavra-passe esteja desligado.

Tenha os olhos bem abertos quanto a isto: enquanto estiver ligado, tudo o que estiver a correr como o seu utilizador pode fazer qualquer coisa como root sem que lhe seja pedido nada. É exatamente esse o objetivo, e é também exatamente esse o risco.

## Início de sessão sem palavra-passe

Algumas máquinas têm de arrancar sem ninguém presente para escrever a palavra-passe do disco: uma máquina remota, um servidor doméstico ou uma que entregou a um agente. _Setup > Security > Passwordless Login_ coloca na imagem de arranque uma chave que desbloqueia o disco, para a máquina arrancar diretamente para o ambiente de trabalho. Ao acordar da suspensão, também deixa de pedir a palavra-passe. Fica ligado, com um ícone de aviso vermelho na barra superior, até clicar nesse ícone ou o executar outra vez para o desligar, o que remove a chave do disco.

Enquanto estiver ligado, a encriptação já não protege a máquina contra alguém que a leve: a chave viaja com ela. Ligue-o apenas durante o tempo de que precisa. (Para instalações sem intervenção dessas máquinas, ver [instalações não assistidas](06-unattended-installs.md).)

## Chaves SSH

Todos os computadores com um TPM, o chip de segurança integrado na maioria dos portáteis desde 2016, podem ter uma chave SSH própria, ligada a esse chip. Nunca é copiado nada secreto entre os seus computadores, e perder um portátil significa remover uma chave. Execute `omarchy security ssh key` para ver a chave pública deste computador. Da primeira vez, cria uma.

A chave funciona sem frase-passe nem pedido, e o ficheiro é inútil em qualquer outra máquina, por isso não pode ser copiado para fora e usado noutro lugar. Um programa que esteja a correr como o seu utilizador neste computador pode, ainda assim, usá-la enquanto estiver a correr. As chaves TPM são ECDSA, não Ed25519, o que tanto o GitHub como o OpenSSH aceitam.

Um computador sem TPM, como um Mac com Apple Silicon, não recebe nenhuma chave do Omarchy. Traga a sua, com uma frase-passe.

Para usar a chave entre os seus computadores, inicie sessão com `gh auth login` para mostrar Publish e Revoke no menu SSH.

1. Escolha _Setup > Security > SSH > Publish SSH Key to GitHub_ em cada computador, ou execute `omarchy security ssh publish`. Cria a chave se ainda não existir uma, copia-a e abre a página do GitHub para a adicionar. Dê-lhe como título o nome do computador, para os conseguir distinguir. É também isso que lhe permite fazer `git push` por SSH.
2. Num computador onde quer iniciar sessão, escolha _Setup > Security > SSH > Allow SSH Logins_ e opte por ir buscar as suas chaves ao GitHub.
3. Quando adicionar ou retirar um computador, escolha _Setup > Security > SSH > Sync SSH Keys from GitHub_ (ou execute `omarchy security ssh sync`) naqueles onde inicia sessão. Adiciona as chaves publicadas entretanto e remove as que apagou do GitHub. As chaves que adicionou à mão são deixadas em paz. Cada conta está fixada ao respetivo ID de conta do GitHub, por isso, se outra pessoa ficar um dia com o seu nome de utilizador, a sincronização recusa-se a avançar em vez de deixar entrar as chaves dessa pessoa. Depois de mudar o nome da sua própria conta, sincronize o novo nome.

Para retirar um computador, ou cortar o acesso a um que perdeu, escolha _Setup > Security > SSH > Revoke SSH Key on GitHub_ (ou execute `omarchy security ssh revoke`). Abre a página do GitHub com as suas chaves e mostra a impressão digital deste computador, para poder apagar a correta, e depois sincronize como no passo 3. Se apagar a última chave da sua conta do GitHub, a sincronização recusa-se a avançar em vez de o deixar bloqueado no exterior, por isso remova à mão a linha `github:` correspondente de `~/.ssh/authorized_keys`.

Se todas as chaves de uma conta sincronizada já tiverem restrições SSH locais, a sincronização regista o ID de conta do GitHub num comentário `# omarchy-ssh-sync` em `~/.ssh/authorized_keys`. Remova esse comentário para parar a sincronização, mantendo as chaves com restrições.

O GitHub remove chaves que não tenham sido usadas com ele durante um ano. Um computador que só inicie sessão nos seus outros computadores desaparece dessa forma, e a sincronização seguinte remove-lhe o acesso.

## Agente SSH

Num computador com um TPM, o Omarchy corre um agente SSH logo à partida: o agente TPM, que guarda a chave deste computador. As outras chaves que adicionar com `ssh-add` vão para o próprio agente do OpenSSH, atrás dele, por isso um único agente serve ambos, e escreve a frase-passe de uma chave uma vez por início de sessão.

Se configurou antes o agente gcr mais antigo, o Omarchy deixou-o em paz. Escolha _Setup > Security > SSH > Switch SSH to TPM_ para fazer a mudança, e depois termine sessão e volte a iniciá-la. Cria a chave deste computador e, se `~/.ssh/config` enviar o ssh para o gcr, aponta essa linha para o agente TPM e guarda o ficheiro antigo como `~/.ssh/config.bak`. Execute `ssh-add path/to/private-key` após cada início de sessão para desbloquear uma chave que o gcr desbloqueava a partir do seu porta-chaves.

Se usar o 1Password para SSH, a linha `IdentityAgent` em `~/.ssh/config` envia o ssh para além da chave deste computador, e `omarchy security ssh key` diz-lhe isso. Remova essa linha para usar a chave TPM, ou mantenha ambas: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` mostra como deixar o agente TPM chegar também às chaves do 1Password.

## A firewall

A firewall está ligada por predefinição e bloqueia todo o tráfego de entrada, com algumas exceções:

| Permitido na entrada | Motivo |
| --- | --- |
| Port 53317 | Partilha de ficheiros do [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Permite que impressoras e outros dispositivos na sua rede se encontrem uns aos outros. Também anuncia aí o nome do seu computador. |
| Ping, DHCP, and UPnP discovery | As permissões padrão do UFW, incluindo obter um endereço do router |
| DNS queries from Docker containers | Aceites apenas no endereço da bridge do Docker (172.17.0.1), o resolvedor do próprio computador, a partir dos intervalos de endereços privados que o Docker atribui aos seus contentores |

Há mais duas coisas bloqueadas que talvez esperasse encontrar abertas:

- **O SSH está desligado** até o ligar através de _Setup > Security > SSH > Allow SSH Logins_, que autoriza a sua chave SSH, desliga os inícios de sessão com palavra-passe e só então abre a port 22 (com limitação de ritmo contra força bruta). _Stop SSH Logins_ no mesmo menu volta a desligá-lo.
- **O Docker não consegue abrir portas para o mundo por acidente.** O Omarchy usa a configuração [ufw-docker](https://github.com/chaifeng/ufw-docker) para impedir que os seus contentores fiquem expostos.

## De onde vem o software

Por predefinição, o Omarchy depende apenas de pacotes dos repositórios core/extra/multilib do próprio Arch (os do Arch Linux ARM nas máquinas ARM) e do seu próprio Omarchy Package Repository. Pode instalar software a partir do AUR, mas a instalação de base não o faz. Apenas algumas instalações opcionais, como os browsers de terceiros, vão buscar pacotes ao AUR.

A infraestrutura de distribuição do Omarchy (as ISOs, os pacotes do Omarchy, o mirror do Arch) está alojada na CDN da Cloudflare, atrás da sua proteção contra DDoS, o que a mantém disponível. Está tudo assinado, ver [chaves de assinatura](#signing-keys).

## Entregar uma máquina que já usou

Se vai entregar a sua máquina a outra pessoa, não tem de a reinstalar. Execute _Remove > Factory Reset_ no menu do Omarchy, escreva `reset` para confirmar, introduza a palavra-passe de encriptação da unidade se lhe for pedida, e reinicie.

Isso apaga todas as contas de utilizador e tudo o que está em `/home`, deita fora todos os pacotes e alterações ao sistema que fez desde a instalação, e limpa a identidade da máquina: ligações de rede, chaves do anfitrião e tudo. O que volta a arrancar é o assistente de configuração do primeiro arranque, pronto para o novo proprietário introduzir o seu próprio nome e uma palavra-passe, que também desbloqueia a unidade se esta estiver encriptada.

Três coisas a saber primeiro:

- Funciona ao restaurar o [snapshot](48-system-snapshots.md) de base que o instalador cria, por isso só está disponível em máquinas instaladas a partir da ISO do Omarchy.
- A reposição de fábrica não é uma eliminação segura. Numa unidade não encriptada, apaga os ficheiros e, numa encriptada, altera a palavra-passe sem voltar a encriptar o que lá estava. Se os dados eram sensíveis, use o procedimento de eliminação segura do fabricante da unidade antes de reinstalar e entregar a máquina.
- Se ligou o Secure Boot, [desligue-o](#turn-off-secure-boot) antes da reposição. Uma máquina que foi movida para o systemd-boot por causa do Secure Boot volta ao seu bootloader original, por isso o próximo proprietário configura o Secure Boot desde o início.

## Chaves de assinatura

Todas as ISOs e pacotes do Omarchy estão assinados, para poder verificar que aquilo que transferiu é o que o Omarchy publicou. A chave pública para todas as assinaturas das ISOs e para os pacotes do repositório do Omarchy é `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verificar em openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). O pacote `omarchy/omarchy-keyring` também a contém, e é assim que qualquer futura alteração de chave chega à sua máquina.

Pode encontrar a assinatura de qualquer lançamento de ISO ao adicionar `.sig` ao seu URL, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, ou `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. As ISOs da edição da China começam antes com `omarchy-cn`, como `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

O Secure Boot faz o computador verificar se o bootloader (o pequeno programa que inicia o Omarchy) e o kernel estão assinados antes de os iniciar, para que nada adulterado possa ser carregado no arranque. Não precisa dele para o uso do dia a dia, mas alguns jogos precisam, como o [Fortnite](23-gaming.md#fortnite).

Funciona na maioria dos PCs Intel e AMD, e em máquinas UEFI ARM64 com TPM 2.0, ARM SMMU e o kernel ARM64 assinado (`linux-omarchy-efi-signed`, como os portáteis Snapdragon suportados). Não está disponível em Macs, no Raspberry Pi, na Steam Deck, no HP ZBook Ultra G3a 16, nem em máquinas ARM sem TPM 2.0 ou sem gestão de chaves do UEFI Secure Boot. O ZBook precisa de uma solução alternativa para a suspensão que entra em conflito com o Secure Boot.

A forma mais fácil de o configurar é _Setup > Security > Secure Boot_ no menu do Omarchy (`Super + Space`), que o guia ao longo da configuração e volta a abrir após cada reinício. Se esse item de menu não estiver lá, o Secure Boot não está disponível nesta instalação. Os passos abaixo são a mesma coisa feita à mão. Nas placas MSI, verifique também a predefinição do firmware no passo 4 de [Ligar o Secure Boot](#turn-on-secure-boot).

Vários passos acontecem nas definições UEFI, o ecrã de configuração do firmware que antes se chamava BIOS. `systemctl reboot --firmware-setup` reinicia diretamente para esse ecrã.

### Antes de começar

Saiba aquilo de que abdica:

- A hibernação não funciona enquanto o Secure Boot estiver ligado.
- Alguns snapshots mais antigos não podem ser restaurados.

Depois verifique cada um destes pontos:

- **Windows com BitLocker?** [Suspenda o BitLocker](#windows-and-bitlocker) antes de alterar o que quer que seja nas definições UEFI.
- **Está atualizado?** Execute `omarchy update` e reinicie se este lhe pedir.
- **TPM 2.0 e IOMMU ligados?** Nas definições UEFI, ligue o **TPM 2.0**, o chip de segurança do computador (muitas vezes chamado Intel PTT ou AMD fTPM), e o **IOMMU**, que delimita o que os dispositivos podem alcançar na memória (Intel VT-d ou AMD-Vi).
- **Consegue limpar as chaves do Secure Boot?** As definições UEFI têm de o permitir. Alguns portáteis, como muitos Razer Blades, não o permitem, e ainda não conseguem usar o Secure Boot.
- **Ainda está em Limine com um disco MBR?** Antes de o Omarchy poder mudar para o systemd-boot para o Secure Boot, o disco que contém a partição de sistema EFI tem de usar GPT. A mudança para antes de fazer alterações se encontrar MBR (`dos`).
- **Qual é o bootloader?** Execute `omarchy boot backend`. Se disser `limine`, tem de usar o menu em vez dos passos abaixo, porque primeiro move o computador para o systemd-boot, o bootloader de que o Secure Boot precisa. Isso demora dois reinícios e não pode ser anulado. A mudança apaga os snapshots mais antigos, e o Windows pode desaparecer do menu de arranque, por isso certifique-se de que o menu de arranque do próprio computador consegue iniciar o Windows antes de começar.

### Ligar o Secure Boot

1. Verifique se o computador está pronto.

   ```bash
   sudo omarchy boot secure --check
   ```

   Se não imprimir nada, está pronto. Se indicar um problema, corrija-o (ver [Resolução de problemas](#troubleshooting)) e execute a verificação outra vez.

2. Se já configurou o Omarchy Secure Boot e manteve as suas chaves, ou se gere as chaves com `sbctl`, avance para o passo 3. Se depender de outras chaves personalizadas do Secure Boot, pare aqui e confirme com quem gere essas chaves. Limpá-las pode impedir outro sistema operativo de arrancar. Caso contrário, reinicie para as definições UEFI com `systemctl reboot --firmware-setup`, limpe todas as chaves do Secure Boot como mostra a tabela abaixo, e depois guarde e saia.

3. De volta ao Omarchy, registe as chaves do Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   No Snapdragon X2 HP OmniBook Ultra 14, reinicie diretamente para as definições UEFI com `systemctl reboot --firmware-setup` e defina **Secure Boot** como **Enabled** antes de arrancar o Omarchy. No primeiro arranque imediatamente a seguir a **Clear All Secure Boot Keys**, o firmware da HP pode apagar uma vez as chaves acabadas de registar (mesmo quando entra diretamente na UEFI); se a UEFI continuar a mostrar **Platform Key: Not Enrolled**, saia sem guardar, registe outra vez, e depois ative o **Secure Boot** na UEFI. Nos outros modelos, reinicie normalmente.

4. A maioria dos computadores liga o Secure Boot sozinha depois disto. Se o seu não o fizer, ligue-o nas definições UEFI. Nas placas ASUS, defina também **OS Type** como **Windows UEFI Mode**.

   Nas placas MSI, se as definições UEFI tiverem uma opção **Secure Boot Preset**, certifique-se de que está definida como **Maximum Security**, mesmo que o Secure Boot se tenha ligado automaticamente. Faça isto antes de retomar o BitLocker, se o suspendeu. A predefinição **Hardware/OS Compatibility** pode permitir componentes de arranque que falham nas verificações de assinatura.

5. Verifique se está a funcionar. Todas as linhas devem dizer `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Se suspendeu o BitLocker, arranque no Windows e [volte a ligá-lo](#windows-and-bitlocker).

### Limpar as chaves do Secure Boot

Escolha a opção que limpa **todas** as chaves. Não escolha **Restore Factory Keys**, **Reset All Keys**, nem **Reset BIOS Defaults**. Os nomes dos menus variam entre modelos, por isso consulte o manual do computador se não a encontrar.

| Marca | Onde encontrar |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ative o **Custom Mode** e depois **Delete All Keys**. Deixe o Custom Mode ligado. Nos modelos com um menu _Security_ InsydeH2O (como o XPS 13 DX13260), defina **Secure Boot** como **Enabled**, **Select Secure Mode** como **Audit Mode** e depois, em _Expert Key Management_, ative o **Custom Mode** e defina **Delete all Keys** como **YES**; aceite qualquer código de confirmação mostrado no reinício. Ver [Resolução de problemas](#troubleshooting). Se depois disso o ecrã ficar preto no arranque, num computador de secretária com uma placa gráfica, ligue o monitor à placa-mãe. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Em alguns modelos, **Reset to Setup Mode** não as limpa todas. |
| **ASUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** como **Custom** e depois _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: defina **Secure Boot Mode** como **Custom**, desligue **Provision Factory Default Keys** e depois _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** como **Custom** e depois _Key Management > Reset to Setup Mode_. Responda não se lhe for oferecido **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: defina **Secure Boot Mode** como **Custom** e depois _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ou _Boot Options_ no OmniBook): **Clear All Secure Boot Keys**, e depois confirme quando reiniciar. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Deixe **Enforce Secure Boot** ligado. |

### Windows e BitLocker

O BitLocker é a encriptação de disco do Windows, e pode exigir a chave de recuperação quando a configuração de arranque muda. Por isso, se também usar o Windows com BitLocker, suspenda-o enquanto configura o Secure Boot. (Suspender chega aqui. Instalar o Omarchy ao lado do Windows é diferente: para isso, o BitLocker tem de ser [completamente desligado](04-dual-boot-install.md#bitlocker).)

Primeiro, guarde a chave de recuperação de 48 dígitos algures que não seja neste computador. Depois, antes de alterar quaisquer definições UEFI, abra um terminal como administrador no Windows e execute:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quando estiver pronto para voltar a ligar o BitLocker, inicie o Windows a partir do menu de arranque do próprio computador e execute isto num terminal de administrador.

```powershell
manage-bde -protectors -enable C:
```

### Desligar o Secure Boot

1. Se usar o Windows com BitLocker, [suspenda-o](#windows-and-bitlocker) primeiro.
2. Reinicie para as definições UEFI com `systemctl reboot --firmware-setup` e defina **Secure Boot** como **Disabled**.
3. De volta ao Omarchy, execute:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Se suspendeu o BitLocker, arranque no Windows e [volte a ligá-lo](#windows-and-bitlocker).

### Resolução de problemas

| Problema | Solução |
|---|---|
| A verificação menciona módulos DKMS | Os módulos DKMS são controladores que o próprio computador compilou, e o Secure Boot não os consegue carregar. Remova o pacote `-dkms` que é indicado e a pasta restante em `/var/lib/dkms`, ou substitua-o pela versão assinada do Omarchy, como `linux-omarchy-nvidia-open` em vez de `nvidia-open-dkms`. Para comandos Xbox, execute `omarchy install gaming xbox-controllers`. Os controladores assinados precisam de que o `linux-omarchy` seja o seu único kernel, e de que não esteja impedido de receber atualizações. |
| Falta o TPM 2.0 | Ligue o **TPM 2.0** (Intel PTT ou AMD fTPM) nas definições UEFI. Se existir uma definição de banco PCR, escolha **SHA-256**. |
| O IOMMU não está disponível | Ligue o **Intel VT-d** ou o **AMD-Vi** nas definições UEFI. |
| `iommu.passthrough=0 missing or overridden` | Execute `sudo omarchy boot rebuild` e reinicie. |
| Um erro de chave `immutable` durante o registo | O firmware pode ter limpado apenas uma chave. Se estiver a configurar com chaves novas, use a opção que limpa **todas** as chaves do Secure Boot. |
| A configuração continua a pedir para limpar as chaves, ou a UEFI oferece apenas **Audit Mode** | No firmware Dell afetado, limpe todas as chaves do Secure Boot e selecione **Audit Mode** na UEFI. No firmware InsydeH2O do XPS 13 DX13260 (separador _Security_), defina **Secure Boot** como **Enabled**, **Select Secure Mode** como **Audit Mode** e depois, em _Expert Key Management_, defina **Custom Mode** como **Enabled** e **Delete all Keys** como **YES**, e aceite o código de confirmação mostrado no reinício. A imposição do Secure Boot continua desligada enquanto o firmware estiver em Audit Mode. Arranque o Omarchy e abra _Setup > Security > Secure Boot_. Escolha **Re-enroll Secure Boot keys** se for oferecido, depois confirme **Enable Secure Boot now?** e siga as instruções de reinício do assistente. |
| `SecureBoot=0` após reiniciar | Ligue o **Secure Boot** nas definições UEFI. Nas placas ASUS, defina também **OS Type** como **Windows UEFI Mode**. |
| Um erro `extra signature` | Outra ferramenta, como `sbctl sign`, voltou a assinar os ficheiros de arranque do Omarchy. Execute `sudo omarchy boot secure status` e use `sudo sbctl remove-file <path>` para cada caminho listado na linha `sbctl tracking`. Se o erro indicar o kernel, reinstale-o com `sudo pacman -S linux-omarchy`. Se indicar o loader, execute `sudo pacman -S systemd-boot-omarchy-signed`. Depois execute `sudo omarchy boot rebuild`. Não use `sbctl sign` nos ficheiros do Omarchy. |
| A reposição de fábrica ou o restauro de um snapshot recusa-se a executar | [Desligue o Secure Boot](#turn-off-secure-boot) primeiro. |
