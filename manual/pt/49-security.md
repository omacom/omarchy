# Segurança

O Omarchy leva a segurança extremamente a sério. Isto foi feito para ser um sistema operativo que pode usar para fazer _Trabalho a Sério_ no _Mundo Real_, onde perder um portátil não pode dar origem a uma emergência de segurança. De fábrica, sem nada para configurar:

- **O ISO atual do Omarchy encripta o sistema e os ficheiros.** Utiliza o LUKS, a encriptação de disco padrão do Linux. A palavra-passe do disco protege os ficheiros se o computador se perder ou for roubado. Instalações mais antigas podem ter sido configuradas sem encriptação.
- **O firewall está ativo.** Todo o tráfego de entrada está bloqueado, exceto o pouco de que uma rede doméstica precisa. Consulte [o firewall](#the-firewall).
- **As correções de segurança chegam rapidamente.** O Arch, a distribuição na qual o Omarchy assenta, é uma distribuição rolling, por isso uma correção para qualquer vulnerabilidade fica disponível assim que é empacotada. Execute `omarchy update` e já a tem.
- **O software vem de uma lista curta de fontes.** Consulte [de onde vem o software](#where-your-software-comes-from).

O resto deste capítulo trata do que pode alterar: as palavras-passe, quando a máquina as pede, como entregar uma máquina a outra pessoa e o Secure Boot. Para início de sessão por impressão digital e FIDO2, consulte [autenticação por hardware](38-hardware-authentication.md).

## Alterar as palavras-passe

Uma instalação encriptada tem duas palavras-passe: uma desbloqueia a unidade no arranque, a outra serve para iniciar sessão e para o `sudo`. A configuração inicial define-as como iguais, e _Update > Password_ no menu do Omarchy (`Super + Space`) altera as duas em conjunto, para continuarem iguais. Pede a palavra-passe atual da unidade, depois a nova, altera a da unidade e, em seguida, define a palavra-passe de início de sessão para corresponder.

- Numa máquina sem encriptação de unidade, altera apenas a palavra-passe de início de sessão.
- Se uma alteração for interrompida, execute _Update > Password_ outra vez. Pede a palavra-passe que atualmente desbloqueia a unidade, conclui a alteração e define a palavra-passe de início de sessão com esse valor.
- Para alterar a palavra-passe de outra unidade encriptada, execute `omarchy drive password` num terminal.

## Sudo sem palavra-passe

Por vezes, quer que o `sudo` deixe de pedir, sobretudo quando um agente de IA está a fazer um longo trecho de trabalho de sistema por si. _Setup > Security > Passwordless Sudo_ ativa essa opção, e ela mantém-se ativa, também entre reinícios, até a desativar. Um ícone de aviso vermelho fica junto aos outros indicadores na barra superior durante todo esse tempo. Clique nele, ou execute o comando outra vez, para desativar o sudo sem palavra-passe. Num terminal, é `omarchy security passwordless sudo`.

Se o comando comunicar um erro de autorização ou de limpeza, resolva-o antes de tentar outra vez: um erro não significa que o sudo sem palavra-passe esteja desativado.

Tenha bem presente isto: enquanto estiver ativo, qualquer coisa que esteja a ser executada como o seu utilizador pode fazer tudo como root sem lhe ser pedido nada. É exatamente esse o objetivo, e é também exatamente esse o risco.

## Bloqueio de disco

Num computador com um chip de segurança TPM 2.0, _Setup > Security > Disk Lock_ liga o disco encriptado a este computador. Continua a escrever a mesma palavra-passe do disco no arranque, mas ela só funciona em conjunto com o chip, por isso alguém que retire o disco, ou o copie, não o consegue abrir só com a palavra-passe. Uma instalação nova normalmente ativa isto por si só quando o computador o suporta, mas mantém-no desativado num disco encriptado que tenha preparado por si próprio.

Ao ativá-lo, recebe uma chave de recuperação, a menos que o disco já tenha uma. Guarde-a no gestor de palavras-passe: ela abre o disco se o chip for alguma vez reposto ou substituído. Escolha Disk Lock outra vez para o desativar, o que deve fazer antes de mover o disco para outro computador ou substituir a placa principal. Num terminal, `omarchy security tpm` faz o mesmo.

## Início de sessão sem palavra-passe

Algumas máquinas têm de arrancar sem ninguém presente para escrever a palavra-passe do disco: uma máquina remota, um servidor doméstico ou uma que entregou a um agente. _Setup > Security > Passwordless Login_ coloca na imagem de arranque uma chave que desbloqueia o disco, por isso a máquina arranca diretamente para o ambiente de trabalho. Ao sair do modo de suspensão, também deixa de lhe pedir a palavra-passe. Mantém-se ativo, com um ícone de aviso vermelho na barra superior, até clicar nesse ícone ou executá-lo outra vez para o desativar, o que remove a chave do disco.

Enquanto estiver ativo, a encriptação deixa de proteger a máquina contra alguém que a leve: a chave viaja com ela. Ative-o apenas durante o tempo de que precisar. (Para instalações sem intervenção dessas máquinas, consulte [instalações não assistidas](06-unattended-installs.md).)

## Chaves SSH

Cada computador com um TPM, o chip de segurança integrado na maioria dos portáteis desde 2016, pode ter uma chave SSH própria, ligada a esse chip. Nunca se copia nada secreto entre os computadores, e perder um portátil significa remover uma chave. Execute `omarchy security ssh key` para ver a chave pública deste computador. Da primeira vez, cria uma.

A chave funciona sem frase-passe nem pedido, e o seu ficheiro é inútil em qualquer outra máquina, por isso não pode ser copiado e usado noutro sítio. Um programa que esteja a ser executado como o seu utilizador neste computador continua, ainda assim, a poder usá-la enquanto estiver em execução. As chaves TPM são ECDSA, não Ed25519, e tanto o GitHub como o OpenSSH as aceitam.

Um computador sem TPM, como um Mac com Apple Silicon, não recebe nenhuma chave do Omarchy. Traga a sua, com uma frase-passe.

Para usar a chave entre os seus computadores, inicie sessão com `gh auth login` para mostrar Publish e Revoke no menu SSH.

1. Escolha _Setup > Security > SSH > Publish Key to GitHub_ em cada computador, ou execute `omarchy security ssh publish`. Cria a chave se ainda não existir uma, copia-a e abre a página do GitHub para a adicionar. Dê-lhe como título o nome do computador, para os conseguir distinguir. É também isso que lhe permite fazer `git push` por SSH.
2. Num computador no qual queira iniciar sessão, escolha _Setup > Security > SSH > Allow Logins_ e opte por obter as suas chaves do GitHub.
3. Quando adicionar ou retirar um computador, escolha _Setup > Security > SSH > Sync Keys from GitHub_ (ou execute `omarchy security ssh sync`) naqueles em que inicia sessão. Adiciona as chaves publicadas desde então e remove as que eliminou do GitHub. As chaves que adicionou manualmente são deixadas em paz. Cada conta está fixada ao ID da sua conta do GitHub, por isso, se outra pessoa alguma vez ficar com o seu nome de utilizador, a sincronização recusa-se a avançar em vez de deixar entrar as chaves dessa pessoa. Depois de mudar o nome da sua própria conta, faça a sincronização com o novo nome.

Para retirar um computador, ou cortar o acesso a um que perdeu, escolha _Setup > Security > SSH > Revoke Key on GitHub_ (ou execute `omarchy security ssh revoke`). Abre a página das suas chaves no GitHub e mostra a impressão digital deste computador, para poder eliminar a chave certa, e depois sincronize como no passo 3. Se eliminar a última chave da sua conta do GitHub, a sincronização recusa-se a avançar em vez de o deixar sem acesso, por isso remova manualmente a respetiva linha `github:` de `~/.ssh/authorized_keys`.

Se todas as chaves de uma conta sincronizada já tiverem restrições SSH locais, a sincronização regista o ID da sua conta do GitHub num comentário `# omarchy-ssh-sync` em `~/.ssh/authorized_keys`. Remova esse comentário para deixar de sincronizar, mantendo as chaves com restrições.

O GitHub remove chaves que não tenham sido usadas com ele durante um ano. Um computador que só inicie sessão nos seus outros computadores desaparece dessa forma, e a sincronização seguinte remove-lhe o acesso.

## Agente SSH

Num computador com um TPM, o Omarchy executa um agente SSH de fábrica: o agente TPM, que guarda a chave deste computador. As outras chaves que adicionar com `ssh-add` vão para o agente próprio do OpenSSH por trás dele, por isso um único agente serve os dois, e escreve a frase-passe de uma chave uma vez por início de sessão.

Se configurou antes o agente gcr mais antigo, o Omarchy deixou-o em paz. Escolha _Setup > Security > SSH > Switch to TPM_ para mudar, e depois termine sessão e volte a iniciar sessão. Cria a chave deste computador e, se `~/.ssh/config` enviar o ssh para o gcr, aponta essa linha para o agente TPM e guarda o ficheiro antigo como `~/.ssh/config.bak`. Execute `ssh-add path/to/private-key` depois de cada início de sessão para desbloquear uma chave que o gcr costumava desbloquear a partir do seu porta-chaves.

Se usa o 1Password para SSH, a linha `IdentityAgent` em `~/.ssh/config` faz o ssh passar ao lado da chave deste computador, e `omarchy security ssh key` indica-o. Remova essa linha para usar a chave TPM, ou mantenha as duas: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` mostra como deixar o agente TPM também aceder às chaves do 1Password.

## O firewall

O firewall está ativo por predefinição e bloqueia todo o tráfego de entrada, com algumas exceções:

| Permitido de entrada | Porquê |
| --- | --- |
| Porta 53317 | Partilha de ficheiros [LocalSend](https://localsend.org/) |
| Multicast DNS (porta 5353) | Permite que impressoras e outros dispositivos na sua rede se encontrem uns aos outros. Também anuncia o nome do computador nessa rede. |
| Ping, DHCP e descoberta UPnP | As permissões padrão do UFW, incluindo obter um endereço do router |
| Consultas DNS de contentores Docker | Aceites apenas no endereço da bridge Docker (172.17.0.1), o resolvedor próprio do computador, a partir dos intervalos de endereços privados que o Docker atribui aos seus contentores |

Há mais duas coisas bloqueadas que talvez esperasse encontrar abertas:

- **O SSH está desativado** até o ativar através de _Setup > Security > SSH > Allow Logins_, que autoriza a sua chave SSH, desativa os inícios de sessão por palavra-passe e só então abre a porta 22 (com limite de taxa contra força bruta). _Stop Logins_ no mesmo menu volta a desativá-lo.
- **O Docker não consegue abrir portas para o mundo por acidente.** O Omarchy usa a configuração [ufw-docker](https://github.com/chaifeng/ufw-docker) para impedir que os contentores fiquem expostos.

## De onde vem o software

Por predefinição, o Omarchy só depende de pacotes dos repositórios core/extra/multilib do próprio Arch (os do Arch Linux ARM em máquinas ARM) e do seu próprio Repositório de Pacotes do Omarchy. Pode instalar software a partir do AUR, mas a instalação de base não o faz. Apenas algumas instalações opcionais, como os browsers de terceiros, vão buscar pacotes ao AUR.

A infraestrutura de distribuição do Omarchy (os ISO, os pacotes do Omarchy, o mirror do Arch) está alojada na CDN da Cloudflare, por trás da sua proteção contra DDoS, que a mantém disponível. Tudo está assinado, consulte [chaves de assinatura](#signing-keys).

## Entregar uma máquina que já utilizou

Se vai entregar a máquina a outra pessoa, não tem de a reinstalar. Execute _Remove > Factory Reset_ no menu do Omarchy, escreva `reset` para confirmar, introduza a palavra-passe de encriptação da unidade se lhe for pedida e reinicie.

Isso apaga todas as contas de utilizador e tudo o que está em `/home`, descarta todos os pacotes e alterações ao sistema que fez desde a instalação e limpa a identidade da máquina: ligações de rede, chaves de anfitrião e tudo o resto. O que arranca a seguir é o assistente de configuração do primeiro arranque, pronto para o novo proprietário introduzir o seu próprio nome e uma palavra-passe, que também desbloqueia a unidade se estiver encriptada.

Três coisas que deve saber primeiro:

- Funciona ao restaurar o [snapshot](48-system-snapshots.md) de referência que o instalador cria, por isso só está disponível em máquinas instaladas a partir do ISO do Omarchy.
- A reposição de fábrica não é uma eliminação segura. Numa unidade não encriptada, elimina os ficheiros e, numa encriptada, altera a palavra-passe sem voltar a encriptar o que lá estava. Se os dados eram sensíveis, use o procedimento de eliminação segura do fabricante da unidade antes de reinstalar e entregar a máquina.
- Se ativou o Secure Boot, [desative-o](#turn-off-secure-boot) antes da reposição. Uma máquina que foi mudada para systemd-boot para o Secure Boot volta ao seu bootloader original, por isso o próximo proprietário configura o Secure Boot desde o início.

## Chaves de assinatura

Cada ISO e pacote do Omarchy está assinado, por isso pode verificar se o que transferiu é o que o Omarchy publicou. A chave pública para todas as assinaturas de ISO e pacotes do repositório do Omarchy é `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verificar em openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). O pacote `omarchy/omarchy-keyring` também a contém, e é assim que qualquer futura alteração de chave chega à sua máquina.

Pode encontrar a assinatura de qualquer lançamento ISO adicionando `.sig` ao seu URL, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ou `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Os ISO da edição da China começam, em vez disso, por `omarchy-cn`, como `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

O Secure Boot faz o computador verificar se o bootloader (o pequeno programa que arranca o Omarchy) e o kernel estão assinados antes de os iniciar, por isso nada adulterado consegue carregar no arranque. Não precisa dele para o uso do dia a dia, mas alguns jogos precisam, como o [Fortnite](23-gaming.md#fortnite).

Funciona na maioria dos PC Intel e AMD e em máquinas ARM64 UEFI com TPM 2.0, ARM SMMU e o kernel ARM64 assinado (`linux-omarchy-efi-signed`, como os portáteis Snapdragon suportados). Não está disponível em Macs, no Raspberry Pi, na Steam Deck, no HP ZBook Ultra G3a 16, nem em máquinas ARM sem TPM 2.0 ou sem gestão de chaves do UEFI Secure Boot. O ZBook precisa de uma solução alternativa para a suspensão que entra em conflito com o Secure Boot.

A forma mais fácil de o configurar é _Setup > Security > Secure Boot_ no menu do Omarchy (`Super + Space`), que o guia ao longo da configuração e volta a abrir depois de cada reinício. Se esse item de menu não estiver lá, o Secure Boot não está disponível nesta instalação. Os passos abaixo são a mesma coisa feita manualmente. Em placas MSI, verifique também a predefinição de firmware no passo 4 de [Ativar o Secure Boot](#turn-on-secure-boot).

Vários passos acontecem nas definições UEFI, o ecrã de configuração do firmware que antes se chamava BIOS. `systemctl reboot --firmware-setup` reinicia diretamente para esse ecrã.

### Antes de começar

Saiba do que abdica:

- A hibernação não funciona enquanto o Secure Boot estiver ativo.
- Alguns snapshots mais antigos não podem ser restaurados.

Depois, verifique cada um destes pontos:

- **Windows com BitLocker?** [Suspenda o BitLocker](#windows-and-bitlocker) antes de alterar qualquer coisa nas definições UEFI.
- **Está atualizado?** Execute `omarchy update` e reinicie se ele lhe pedir.
- **TPM 2.0 e IOMMU ativos?** Nas definições UEFI, ative o **TPM 2.0**, o chip de segurança do computador (muitas vezes chamado Intel PTT ou AMD fTPM), e o **IOMMU**, que limita o que os dispositivos podem alcançar na memória (Intel VT-d ou AMD-Vi).
- **Consegue limpar as chaves do Secure Boot?** As definições UEFI têm de o permitir. Alguns portáteis, como muitos Razer Blades, não permitem, e ainda não conseguem usar o Secure Boot.
- **Ainda está no Limine com um disco MBR?** Antes de o Omarchy poder mudar para systemd-boot para o Secure Boot, o disco que contém a partição de sistema EFI tem de usar GPT. A mudança interrompe-se antes de fazer alterações se encontrar MBR (`dos`).
- **Qual é o bootloader?** Execute `omarchy boot backend`. Se disser `limine`, tem de usar o menu em vez dos passos abaixo, porque ele primeiro muda o computador para systemd-boot, o bootloader de que o Secure Boot precisa. Isso demora dois reinícios e não pode ser anulado. A mudança elimina os snapshots mais antigos, e o Windows pode desaparecer do menu de arranque, por isso certifique-se de que o menu de arranque próprio do computador consegue arrancar o Windows antes de começar.

### Ativar o Secure Boot

1. Verifique se o computador está pronto.

   ```bash
   sudo omarchy boot secure --check
   ```

   Se não imprimir nada, está pronto. Se comunicar um problema, corrija-o (consulte [Resolução de problemas](#troubleshooting)) e execute a verificação outra vez.

2. Se já configurou o Omarchy Secure Boot e manteve as suas chaves, ou se gere as suas chaves com `sbctl`, avance para o passo 3. Se depende de outras chaves personalizadas do Secure Boot, pare aqui e verifique com quem gere essas chaves. Limpá-las pode impedir outro sistema operativo de arrancar. Caso contrário, reinicie para as definições UEFI com `systemctl reboot --firmware-setup`, limpe todas as chaves do Secure Boot como mostrado na tabela abaixo, e depois guarde e saia.

3. De volta ao Omarchy, inscreva as chaves do Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   No HP OmniBook Ultra 14 com Snapdragon X2, reinicie diretamente para as definições UEFI com `systemctl reboot --firmware-setup` e defina **Secure Boot** como **Enabled** antes de arrancar o Omarchy. No primeiro arranque imediatamente depois de **Clear All Secure Boot Keys**, o firmware HP pode apagar uma vez as chaves recém-inscritas (mesmo ao entrar diretamente no UEFI); se o UEFI ainda mostrar **Platform Key: Not Enrolled**, saia sem guardar, inscreva outra vez e, em seguida, ative o **Secure Boot** no UEFI. Nos outros modelos, reinicie normalmente.

4. A maioria dos computadores ativa o Secure Boot por si só depois disto. Se o seu não ativar, ative-o nas definições UEFI. Em placas ASUS, defina também **OS Type** como **Windows UEFI Mode**.

   Em placas MSI, se as definições UEFI tiverem uma opção **Secure Boot Preset**, certifique-se de que está definida como **Maximum Security**, mesmo que o Secure Boot tenha sido ativado automaticamente. Faça isto antes de retomar o BitLocker, se o suspendeu. A predefinição **Hardware/OS Compatibility** pode permitir componentes de arranque que falham nas verificações de assinatura.

5. Verifique se está a funcionar. Todas as linhas devem dizer `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Se suspendeu o BitLocker, arranque no Windows e [volte a ativá-lo](#windows-and-bitlocker).

### Limpar as chaves do Secure Boot

Escolha a opção que limpa **todas** as chaves. Não escolha **Restore Factory Keys**, **Reset All Keys** nem **Reset BIOS Defaults**. Os nomes dos menus variam entre modelos, por isso consulte o manual do computador se não a encontrar.

| Marca | Onde encontrar |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ative o **Custom Mode** e depois **Delete All Keys**. Deixe o Custom Mode ativo. Em modelos com um menu _Security_ InsydeH2O (como o XPS 13 DX13260), defina **Secure Boot** como **Enabled**, **Select Secure Mode** como **Audit Mode** e, em _Expert Key Management_, ative o **Custom Mode** e defina **Delete all Keys** como **YES**; aceite qualquer código de confirmação mostrado no reinício. Consulte [Resolução de problemas](#troubleshooting). Se depois disso o ecrã ficar preto no arranque num computador de secretária com uma placa gráfica, ligue o monitor à placa principal. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Em alguns modelos, **Reset to Setup Mode** não as limpa todas. |
| **ASUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** como **Custom** e depois _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: defina **Secure Boot Mode** como **Custom**, desative **Provision Factory Default Keys** e depois _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** como **Custom** e depois _Key Management > Reset to Setup Mode_. Responda que não se lhe oferecer **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: defina **Secure Boot Mode** como **Custom** e depois _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ou _Boot Options_ no OmniBook): **Clear All Secure Boot Keys** e depois confirme quando reiniciar. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Deixe **Enforce Secure Boot** ativo. |

### Windows e BitLocker

O BitLocker é a encriptação de disco do Windows, e pode exigir a sua chave de recuperação quando a configuração de arranque muda. Por isso, se também usa o Windows com BitLocker, suspenda-o enquanto configura o Secure Boot. (Suspender chega aqui. Instalar o Omarchy ao lado do Windows é diferente: para isso, o BitLocker tem de ser [desativado por completo](04-dual-boot-install.md#bitlocker).)

Primeiro, guarde a chave de recuperação de 48 dígitos num sítio que não seja este computador. Depois, antes de alterar quaisquer definições UEFI, abra um terminal como administrador no Windows e execute:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quando estiver pronto para voltar a ativar o BitLocker, arranque o Windows a partir do menu de arranque próprio do computador e execute isto num terminal de administrador.

```powershell
manage-bde -protectors -enable C:
```

### Desativar o Secure Boot

1. Se usa o Windows com BitLocker, [suspenda-o](#windows-and-bitlocker) primeiro.
2. Reinicie para as definições UEFI com `systemctl reboot --firmware-setup` e defina **Secure Boot** como **Disabled**.
3. De volta ao Omarchy, execute:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Se suspendeu o BitLocker, arranque no Windows e [volte a ativá-lo](#windows-and-bitlocker).

### Resolução de problemas

| Problema | Correção |
|---|---|
| A verificação menciona módulos DKMS | Os módulos DKMS são controladores que o próprio computador compilou, e o Secure Boot não os consegue carregar. Remova o pacote `-dkms` que ele indica e a pasta restante em `/var/lib/dkms`, ou substitua-o pela versão assinada do Omarchy, como `linux-omarchy-nvidia-open` para `nvidia-open-dkms`. Para comandos Xbox, execute `omarchy install gaming xbox-controllers`. Os controladores assinados precisam que `linux-omarchy` seja o seu único kernel, e que não esteja retido nas atualizações. |
| Falta o TPM 2.0 | Ative o **TPM 2.0** (Intel PTT ou AMD fTPM) nas definições UEFI. Se houver uma definição de banco PCR, escolha **SHA-256**. |
| O IOMMU não está disponível | Ative o **Intel VT-d** ou o **AMD-Vi** nas definições UEFI. |
| `iommu.passthrough=0 missing or overridden` | Execute `sudo omarchy boot rebuild` e reinicie. |
| Um erro de chave `immutable` durante a inscrição | O firmware pode ter limpo apenas uma chave. Se estiver a configurar com chaves novas, use a opção que limpa **todas** as chaves do Secure Boot. |
| A configuração continua a pedir-lhe para limpar as chaves, ou o UEFI só oferece o **Audit Mode** | No firmware Dell afetado, limpe todas as chaves do Secure Boot e selecione **Audit Mode** no UEFI. No firmware InsydeH2O do XPS 13 DX13260 (separador _Security_), defina **Secure Boot** como **Enabled**, **Select Secure Mode** como **Audit Mode** e, em _Expert Key Management_, defina **Custom Mode** como **Enabled** e **Delete all Keys** como **YES**, e aceite o código de confirmação mostrado no reinício. A imposição do Secure Boot mantém-se desativada enquanto o firmware estiver em Audit Mode. Arranque o Omarchy e abra _Setup > Security > Secure Boot_. Escolha **Re-enroll Secure Boot keys** se for oferecido, depois confirme **Enable Secure Boot now?** e siga as instruções de reinício do assistente. |
| `SecureBoot=0` depois de reiniciar | Ative o **Secure Boot** nas definições UEFI. Em placas ASUS, defina também **OS Type** como **Windows UEFI Mode**. |
| Um erro `extra signature` | Outra ferramenta, como `sbctl sign`, voltou a assinar os ficheiros de arranque do Omarchy. Execute `sudo omarchy boot secure status` e use `sudo sbctl remove-file <path>` para cada caminho indicado na linha `sbctl tracking`. Se o erro indicar o kernel, reinstale-o com `sudo pacman -S linux-omarchy`. Se indicar o loader, execute `sudo pacman -S systemd-boot-omarchy-signed`. Depois execute `sudo omarchy boot rebuild`. Não use `sbctl sign` nos ficheiros do Omarchy. |
| A reposição de fábrica ou o restauro de um snapshot recusa-se a executar | [Desative o Secure Boot](#turn-off-secure-boot) primeiro. |
