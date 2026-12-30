# Segurança

O Omarchy leva a segurança extremamente a sério. Isto foi feito para ser um sistema operativo que pode usar para fazer _Real Work_ no _Real World_, onde perder um portátil não pode levar a uma emergência de segurança. Pronto a usar, sem nada para configurar:

- **A ISO atual do Omarchy encripta o seu sistema e os seus ficheiros.** Usa o LUKS, a encriptação de disco normal do Linux. A palavra-passe do seu disco protege os seus ficheiros se o seu computador for perdido ou roubado. Instalações mais antigas podem ter sido configuradas sem encriptação.
- **A firewall está ligada.** Todo o tráfego de entrada é bloqueado, exceto o pouco de que uma rede doméstica precisa. Consulte [a firewall](#the-firewall).
- **As correções de segurança chegam rapidamente.** O Arch, a distribuição na qual o Omarchy se baseia, é uma distribuição rolling, por isso uma correção para qualquer vulnerabilidade fica disponível assim que é empacotada. Execute `omarchy update` e já a tem.
- **O seu software vem de uma lista curta de origens.** Consulte [de onde vem o seu software](#where-your-software-comes-from).

O resto deste capítulo é o que pode alterar: as suas palavras-passe, quando a máquina as pede, como entregar uma máquina a outra pessoa, e o Secure Boot. Para o início de sessão por impressão digital e FIDO2, consulte [autenticação por hardware](38-hardware-authentication.md).

## Alterar as suas palavras-passe

Uma instalação encriptada tem duas palavras-passe: uma desbloqueia a unidade no arranque, a outra é para o início de sessão e para o `sudo`. A configuração inicial torna-as iguais, e _Update > Password_ no menu do Omarchy (`Super + Space`) altera ambas em conjunto, para que continuem iguais. Pede-lhe a palavra-passe atual do disco, depois a nova, altera a do disco, e depois define a sua palavra-passe de início de sessão para corresponder.

- Numa máquina sem encriptação de disco, altera apenas a sua palavra-passe de início de sessão.
- Se uma alteração for interrompida, execute novamente _Update > Password_. Pede-lhe a palavra-passe que desbloqueia o disco agora, conclui a alteração, e define a sua palavra-passe de início de sessão para essa.
- Para alterar a palavra-passe de outra unidade encriptada, execute `omarchy drive password` num terminal.

## Sudo sem palavra-passe

Por vezes quer que o `sudo` pare de pedir, na maioria das vezes quando um agente de IA está a fazer um longo período de trabalho de sistema por si. _Setup > Security > Passwordless Sudo_ ativa isso, e mantém-se ativo, também entre reinícios, até o desligar. Um ícone de aviso, vermelho na maioria dos temas, fica ao lado dos outros indicadores na barra superior durante todo esse tempo. Clique nele, ou execute novamente o comando, para desligar o sudo sem palavra-passe. A partir de um terminal, é `omarchy security passwordless sudo`.

Se o comando indicar um erro de autorização ou de limpeza, resolva-o antes de tentar novamente: um erro não significa que o sudo sem palavra-passe esteja desligado.

Tenha os olhos bem abertos quanto a isto: enquanto estiver ativo, qualquer coisa que esteja a ser executada como o seu utilizador pode fazer tudo como root sem lhe ser pedido nada. É exatamente esse o objetivo, e é também exatamente esse o risco.

## Bloqueio do disco

Num computador com um chip de segurança TPM 2.0, _Setup > Security > Disk Lock_ associa o seu disco encriptado a este computador. Continua a escrever a mesma palavra-passe do disco no arranque, mas esta só funciona em conjunto com o chip, por isso alguém que retire o disco, ou o copie, não consegue abri-lo só com a palavra-passe. Uma nova instalação normalmente ativa isto por si só quando o computador o suporta, mas deixa-o desligado num disco encriptado que tenha preparado.

Ao ativá-lo, recebe uma chave de recuperação, a menos que o disco já tenha uma. Guarde-a no seu gestor de palavras-passe: abre o disco se o chip alguma vez for reposto ou substituído. Escolha novamente Disk Lock para o desligar, o que deve fazer antes de mover o disco para outro computador ou de substituir a placa principal. Num terminal, `omarchy security tpm` faz o mesmo.

## Início de sessão sem palavra-passe

Algumas máquinas têm de arrancar sem ninguém presente para escrever a palavra-passe do disco: uma máquina remota, um servidor doméstico, ou uma que entregou a um agente. _Setup > Security > Passwordless Login_ coloca uma chave que desbloqueia o disco na imagem de arranque, para que a máquina arranque diretamente para o seu ambiente de trabalho. Ao acordar da suspensão, também deixa de lhe pedir a palavra-passe. Mantém-se ativo, com um ícone de aviso na barra superior, até clicar nesse ícone ou o executar novamente para o desligar, o que remove a chave do disco.

Enquanto estiver ativo, a encriptação deixa de proteger a máquina contra alguém que a leve: a chave viaja com ela. Ative-o apenas durante o tempo de que precisar. (Para instalações sem intervenção dessas máquinas, consulte [instalações não assistidas](06-unattended-installs.md).)

## Chaves SSH

Cada computador com um TPM, o chip de segurança incorporado na maioria dos portáteis desde 2016, pode ter uma chave SSH própria, associada a esse chip. Nunca se copia nada secreto entre os seus computadores, e perder um portátil significa remover uma chave. Execute `omarchy security ssh key` para ver a chave pública deste computador. Na primeira vez, cria uma.

A chave funciona sem frase-passe nem pedido, e o seu ficheiro é inútil em qualquer outra máquina, por isso não pode ser copiada e usada noutro local. Um programa que esteja a ser executado como o seu utilizador neste computador continua a poder usá-la enquanto estiver a ser executado. As chaves TPM são ECDSA, não Ed25519, o que tanto o GitHub como o OpenSSH aceitam.

Um computador sem um TPM, como um Mac Apple Silicon, não recebe nenhuma chave do Omarchy. Traga a sua própria, com uma frase-passe.

Para usar a chave entre os seus computadores, inicie sessão com `gh auth login` para mostrar Publish e Revoke no menu SSH.

1. Escolha _Setup > Security > SSH > Publish Key to GitHub_ em cada computador, ou execute `omarchy security ssh publish`. Cria a chave se ainda não existir uma, copia-a, e abre a página do GitHub para a adicionar. Dê-lhe como título o nome do computador, para conseguir distingui-los. É também isso que lhe permite fazer `git push` por SSH.
2. Num computador onde quer iniciar sessão, escolha _Setup > Security > SSH > Allow Logins_ e opte por ir buscar as suas chaves ao GitHub.
3. Quando adicionar ou retirar um computador, escolha _Setup > Security > SSH > Sync Keys from GitHub_ (ou execute `omarchy security ssh sync`) nos computadores onde inicia sessão. Adiciona as chaves publicadas desde então e remove as que apagou do GitHub. As chaves que adicionou manualmente são deixadas em paz. Cada conta está fixada ao respetivo ID de conta do GitHub, por isso, se outra pessoa alguma vez ficar com o seu nome de utilizador, a sincronização recusa-se a deixar entrar as chaves dessa pessoa. Depois de mudar o nome da sua própria conta, sincronize o novo nome.

Para retirar um computador, ou cortar o acesso a um que perdeu, escolha _Setup > Security > SSH > Revoke Key on GitHub_ (ou execute `omarchy security ssh revoke`). Abre a página das suas chaves no GitHub e mostra a impressão digital deste computador, para poder apagar a chave certa, e depois sincronize como no passo 3. Se apagar a última chave da sua conta do GitHub, a sincronização recusa-se a bloquear-lhe o acesso, por isso remova manualmente a respetiva linha `github:` de `~/.ssh/authorized_keys`.

Se todas as chaves de uma conta sincronizada já tiverem restrições SSH locais, a sincronização regista o ID de conta do GitHub num comentário `# omarchy-ssh-sync` em `~/.ssh/authorized_keys`. Remova esse comentário para parar a sincronização mantendo as suas chaves restritas.

O GitHub remove chaves que não tenham sido usadas com ele durante um ano. Um computador que só inicia sessão nos seus outros computadores desaparece dessa forma, e a sincronização seguinte remove-lhe o acesso.

## Agente SSH

Num computador com um TPM, o Omarchy executa um agente SSH pronto a usar: o agente TPM, que guarda a chave deste computador. Outras chaves que adicionar com `ssh-add` passam para o agente próprio do OpenSSH por trás dele, por isso um único agente serve ambos, e escreve a frase-passe de uma chave uma vez por início de sessão.

Se já tinha configurado antes o agente gcr mais antigo, o Omarchy deixou-o em paz. Escolha _Setup > Security > SSH > Switch to TPM_ para mudar, e depois termine a sessão e volte a iniciá-la. Cria a chave deste computador e, se `~/.ssh/config` enviar o ssh para o gcr, aponta essa linha para o agente TPM e guarda o ficheiro antigo como `~/.ssh/config.bak`. Execute `ssh-add path/to/private-key` depois de cada início de sessão para desbloquear uma chave que o gcr costumava desbloquear a partir do seu porta-chaves.

Se usar o 1Password para SSH, a sua linha `IdentityAgent` em `~/.ssh/config` faz o ssh passar ao lado da chave deste computador, e `omarchy security ssh key` diz-lhe isso. Remova essa linha para usar a chave TPM, ou mantenha ambas: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` mostra como permitir que o agente TPM também aceda às chaves do 1Password.

## A firewall

A firewall está ligada por predefinição e bloqueia todo o tráfego de entrada, com algumas exceções:

| Permitido de entrada | Porquê |
| --- | --- |
| Porta 53317 | Partilha de ficheiros [LocalSend](https://localsend.org/) |
| DNS multicast (porta 5353) | Permite que impressoras e outros dispositivos na sua rede se encontrem uns aos outros. Também anuncia o nome do seu computador nessa rede. |
| Ping, DHCP e descoberta UPnP | Permissões normais do UFW, incluindo obter um endereço do seu router |
| Consultas DNS de contentores Docker | Aceites apenas no endereço da bridge Docker (172.17.0.1), o resolvedor do próprio computador, a partir dos intervalos de endereços privados que o Docker atribui aos seus contentores |

Duas coisas adicionais estão fechadas, embora pudesse esperar que estivessem abertas:

- **O SSH está desligado** até o ativar através de _Setup > Security > SSH > Allow Logins_, que autoriza a sua chave SSH, desliga os inícios de sessão com palavra-passe, e só depois abre a porta 22 (com limite de ritmo contra força bruta). _Stop Logins_ no mesmo menu volta a desligá-lo.
- **O Docker não consegue abrir portas para o mundo por acidente.** O Omarchy usa a configuração [ufw-docker](https://github.com/chaifeng/ufw-docker) para impedir que os seus contentores fiquem expostos.

## De onde vem o seu software

Por predefinição, o Omarchy baseia-se apenas em pacotes dos repositórios core/extra/multilib do próprio Arch (os do Arch Linux ARM em máquinas ARM) e no seu próprio Omarchy Package Repository. Pode instalar software da AUR, mas a instalação base não o faz. Apenas algumas instalações opcionais, como os navegadores de terceiros, vão buscar pacotes à AUR.

A infraestrutura de distribuição do Omarchy (as ISO, os pacotes Omarchy, o mirror do Arch) está alojada na CDN da Cloudflare, por trás da sua proteção contra DDoS, o que a mantém disponível. Tudo está assinado, consulte [chaves de assinatura](#signing-keys).

## Entregar uma máquina que já utilizou

Se for entregar a sua máquina a outra pessoa, não tem de a reinstalar. Execute _Remove > Factory Reset_ no menu do Omarchy, escreva `reset` para confirmar, introduza a palavra-passe de encriptação do disco se lhe for pedido, e reinicie.

Isso apaga todas as contas de utilizador e tudo o que está em `/home`, deita fora todos os pacotes e alterações ao sistema que fez desde a instalação, e limpa a identidade da máquina: ligações de rede, chaves de host, e tudo. O que volta a aparecer é o assistente de configuração do primeiro arranque, pronto para o novo proprietário introduzir o seu próprio nome e uma palavra-passe, que também desbloqueia o disco se este estiver encriptado.

Três coisas que deve saber primeiro:

- Funciona ao restaurar o [instantâneo](48-system-snapshots.md) de base que o instalador cria, por isso só está disponível em máquinas instaladas a partir da ISO do Omarchy.
- A reposição de fábrica não é um apagamento seguro. Num disco não encriptado apaga os seus ficheiros, e num disco encriptado altera a palavra-passe sem voltar a encriptar o que lá estava. Se os dados forem sensíveis, use o procedimento de apagamento seguro do fabricante do disco antes de reinstalar e entregar a máquina.
- Se ativou o Secure Boot, [desligue-o](#turn-off-secure-boot) antes da reposição. Uma máquina que foi movida para o systemd-boot por causa do Secure Boot volta ao seu bootloader original, por isso o próximo proprietário configura o Secure Boot desde o início.

## Chaves de assinatura

Cada ISO e pacote Omarchy está assinado, para poder verificar se o que transferiu é o que o Omarchy publicou. A chave pública para todas as assinaturas das ISO e pacotes do repositório Omarchy é `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verificar em openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). O pacote `omarchy/omarchy-keyring` também a contém, e é assim que qualquer alteração futura da chave chega à sua máquina.

Pode encontrar a assinatura de qualquer versão ISO adicionando `.sig` ao seu URL, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, ou `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. As ISO da edição da China começam antes com `omarchy-cn`, como `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

O Secure Boot faz o seu computador verificar se o bootloader (o pequeno programa que arranca o Omarchy) e o kernel estão assinados antes de os iniciar, para que nada adulterado possa ser carregado no arranque. Não precisa dele para o uso diário, mas alguns jogos precisam, como [Fortnite](23-gaming.md#fortnite).

Funciona na maioria dos PC Intel e AMD, e em máquinas UEFI ARM64 com TPM 2.0, ARM SMMU e o kernel ARM64 assinado (`linux-omarchy-efi-signed`, como os portáteis Snapdragon suportados). Não está disponível em Macs, no Raspberry Pi, na Steam Deck, nem em máquinas ARM sem TPM 2.0 ou sem gestão de chaves UEFI Secure Boot.

A forma mais fácil de o configurar é _Setup > Security > Secure Boot_ no menu do Omarchy (`Super + Space`), que o guia pela configuração e reabre após cada reinício. Se esse item de menu não estiver lá, o Secure Boot não está disponível nesta instalação. Os passos abaixo são a mesma coisa feita manualmente. Em placas MSI, verifique também a predefinição de firmware no passo 4 de [Ativar o Secure Boot](#turn-on-secure-boot).

Vários passos acontecem nas suas definições UEFI, o ecrã de configuração do firmware a que antigamente se chamava BIOS. `systemctl reboot --firmware-setup` reinicia diretamente para lá.

### Antes de começar

Saiba o que perde:

- A hibernação não funciona enquanto o Secure Boot estiver ativo.
- Alguns instantâneos mais antigos não podem ser restaurados.

Depois verifique cada um destes pontos:

- **Windows com BitLocker?** [Suspenda o BitLocker](#windows-and-bitlocker) antes de alterar qualquer coisa nas suas definições UEFI.
- **Está atualizado?** Execute `omarchy update` e reinicie se lhe for pedido.
- **TPM 2.0 e IOMMU ativados?** Nas suas definições UEFI, ative o **TPM 2.0**, o chip de segurança do seu computador (muitas vezes chamado Intel PTT ou AMD fTPM), e o **IOMMU**, que limita o que os dispositivos podem alcançar na memória (Intel VT-d ou AMD-Vi).
- **Consegue limpar as chaves do Secure Boot?** As suas definições UEFI têm de o permitir. Alguns portáteis, como muitos Razer Blades, não permitem, e ainda não conseguem usar o Secure Boot.
- **Ainda está no Limine com um disco MBR?** Antes de o Omarchy poder mudar para o systemd-boot para o Secure Boot, o disco que contém a sua partição de sistema EFI tem de usar GPT. A mudança para antes de fazer alterações se encontrar MBR (`dos`).
- **Qual é o bootloader?** Execute `omarchy boot backend`. Se disser `limine`, tem de usar o menu em vez dos passos abaixo, porque primeiro move o seu computador para o systemd-boot, o bootloader de que o Secure Boot precisa. Isso demora dois reinícios e não pode ser anulado. A mudança apaga os seus instantâneos mais antigos, e o Windows pode desaparecer do menu de arranque, por isso certifique-se de que o menu de arranque do próprio computador consegue iniciar o Windows antes de começar.

### Ativar o Secure Boot

1. Verifique se o seu computador está pronto.

   ```bash
   sudo omarchy boot secure --check
   ```

   Se não imprimir nada, está pronto. Se indicar um problema, corrija-o (consulte [Resolução de problemas](#troubleshooting)) e execute novamente a verificação.

2. Se já configurou o Omarchy Secure Boot e manteve as suas chaves, ou se gere as suas chaves com `sbctl`, salte para o passo 3. Se depender de outras chaves personalizadas do Secure Boot, pare aqui e confirme com quem gere essas chaves. Alterá-las pode impedir outro sistema operativo de arrancar. Caso contrário, reinicie para as suas definições UEFI com `systemctl reboot --firmware-setup` e siga os passos para o seu firmware abaixo para entrar no Setup Mode. Guarde as alterações finais e arranque o Omarchy.

3. De volta ao Omarchy, registe as chaves do Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   No Snapdragon X2 HP OmniBook Ultra 14, reinicie diretamente para as definições UEFI com `systemctl reboot --firmware-setup` e defina **Secure Boot** como **Enabled** antes de arrancar o Omarchy. No primeiro arranque imediatamente após **Clear All Secure Boot Keys**, o firmware HP pode apagar uma vez as chaves recém-registadas (mesmo ao entrar diretamente na UEFI); se a UEFI ainda mostrar **Platform Key: Not Enrolled**, saia sem guardar, registe-as mais uma vez, e depois ative o **Secure Boot** na UEFI. Noutros modelos, reinicie normalmente.

4. A maioria dos computadores ativa o Secure Boot por si só depois disto. Se o seu não ativar, ative-o nas suas definições UEFI. Em placas ASUS, defina também **OS Type** como **Windows UEFI Mode**.

   Em placas MSI, se as suas definições UEFI tiverem uma opção **Secure Boot Preset**, certifique-se de que está definida como **Maximum Security**, mesmo que o Secure Boot tenha sido ativado automaticamente. Faça isto antes de retomar o BitLocker se o tiver suspendido. A predefinição **Hardware/OS Compatibility** pode permitir componentes de arranque que falham nas verificações de assinatura.

5. Verifique se está a funcionar. Cada linha deve dizer `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Se suspendeu o BitLocker, arranque no Windows e [volte a ativá-lo](#windows-and-bitlocker).

### Limpar as chaves do Secure Boot

Use os passos para o seu firmware para entrar no Setup Mode. Noutras marcas, escolha a opção que limpa **todas** as chaves do Secure Boot. Escolha **Restore Factory Keys** apenas quando esses passos o indicarem. Evite **Reset All Keys** e **Reset BIOS Defaults**. Os nomes dos menus variam entre modelos, por isso consulte o manual do seu computador se não encontrar a opção.

| Marca | Onde encontrar |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ative o **Custom Mode**, e depois **Delete All Keys**. Deixe o Custom Mode ativado. Em modelos com um menu _Security_ InsydeH2O (como o XPS 13 DX13260), defina **Secure Boot** como **Enabled**, **Select Secure Mode** como **Audit Mode**, e depois, em _Expert Key Management_, ative o **Custom Mode** e defina **Delete all Keys** como **YES**; aceite qualquer código de confirmação mostrado no reinício. Consulte [Resolução de problemas](#troubleshooting). Se depois disso o ecrã ficar preto no arranque num computador de secretária com uma placa gráfica, ligue o monitor à placa principal em vez disso. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Em alguns modelos, **Reset to Setup Mode** não limpa todas. |
| **ASUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** como **Custom**, e depois _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: defina **Secure Boot Mode** como **Custom**, desligue **Provision Factory Default Keys**, e depois _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** como **Custom**, e depois _Key Management > Reset to Setup Mode_. Responda não se oferecer **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: defina **Secure Boot Mode** como **Custom**, e depois _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ou _Boot Options_ no OmniBook): **Clear All Secure Boot Keys**, e depois confirme quando reiniciar. |
| **Framework** | _Security > Secure Boot > PK Options_: apague apenas a **Platform Key (PK)**. Deixe **Enforce Secure Boot** como está enquanto apaga a PK. Evite **Erase all Secure Boot Settings**, que pode esconder o estado do Secure Boot ao Linux no firmware afetado. Se já apagou as chaves, desligue **Enforce Secure Boot**, escolha **Restore Secure Boot to Factory Settings**, e depois guarde e arranque o Omarchy uma vez. Volte ao firmware para apagar a PK e deixe **Enforce Secure Boot** desligado até o Omarchy registar as suas chaves. Depois de registar e reiniciar, volte a ligar **Enforce Secure Boot** na UEFI se o Secure Boot continuar desligado. |

### Windows e BitLocker

O BitLocker é a encriptação de disco do Windows, e pode exigir a sua chave de recuperação quando a configuração de arranque muda. Por isso, se também usar o Windows com BitLocker, suspenda-o enquanto configura o Secure Boot. (Suspender chega aqui. Instalar o Omarchy ao lado do Windows é diferente: para isso, o BitLocker tem de ser [desligado por completo](04-dual-boot-install.md#bitlocker).)

Primeiro, guarde a sua chave de recuperação de 48 dígitos num sítio que não seja este computador. Depois, antes de alterar qualquer definição UEFI, abra um terminal como administrador no Windows e execute:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quando estiver pronto para voltar a ativar o BitLocker, inicie o Windows a partir do menu de arranque do próprio computador e execute isto num terminal de administrador.

```powershell
manage-bde -protectors -enable C:
```

### Desligar o Secure Boot

1. Se usar o Windows com BitLocker, [suspenda-o](#windows-and-bitlocker) primeiro.
2. Reinicie para as suas definições UEFI com `systemctl reboot --firmware-setup` e defina **Secure Boot** como **Disabled**.
3. De volta ao Omarchy, execute:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Se suspendeu o BitLocker, arranque no Windows e [volte a ativá-lo](#windows-and-bitlocker).

### Resolução de problemas

| Problema | Solução |
|---|---|
| A verificação menciona módulos DKMS | Os módulos DKMS são drivers que o seu computador compilou sozinho, e o Secure Boot não consegue carregá-los. Remova o pacote `-dkms` que é indicado e a sua pasta restante em `/var/lib/dkms`, ou substitua-o pela versão assinada do Omarchy, como `linux-omarchy-nvidia-open` para `nvidia-open-dkms`. Para comandos Xbox, execute `omarchy install gaming xbox-controllers`. Os drivers assinados precisam que `linux-omarchy` seja o seu único kernel, e que não esteja impedido de receber atualizações. |
| Falta o TPM 2.0 | Ative o **TPM 2.0** (Intel PTT ou AMD fTPM) nas suas definições UEFI. Se houver uma definição de banco PCR, escolha **SHA-256**. |
| O IOMMU não está disponível | Ative **Intel VT-d** ou **AMD-Vi** nas suas definições UEFI. |
| `iommu.passthrough=0 missing or overridden` | Execute `sudo omarchy boot rebuild` e reinicie. |
| Um erro de chave `immutable` durante o registo | Uma chave de firmware existente pode estar a bloquear o registo. Se estiver a configurar com chaves novas, siga as [instruções para o seu firmware](#clearing-secure-boot-keys) para entrar no Setup Mode. |
| A configuração continua a pedir-lhe para limpar as chaves, ou a UEFI oferece apenas **Audit Mode** | No firmware Dell afetado, limpe todas as chaves do Secure Boot e selecione **Audit Mode** na UEFI. No firmware InsydeH2O do XPS 13 DX13260 (separador _Security_), defina **Secure Boot** como **Enabled**, **Select Secure Mode** como **Audit Mode**, e depois, em _Expert Key Management_, defina **Custom Mode** como **Enabled** e **Delete all Keys** como **YES**, e aceite o código de confirmação mostrado no reinício. A imposição do Secure Boot mantém-se desligada enquanto o firmware estiver em Audit Mode. Arranque o Omarchy e abra _Setup > Security > Secure Boot_. Escolha **Re-enroll Secure Boot keys** se for oferecido, e depois confirme **Enable Secure Boot now?** e siga as instruções de reinício do assistente. |
| `SecureBoot=0` depois de reiniciar | Ative **Secure Boot** nas suas definições UEFI. Em placas ASUS, defina também **OS Type** como **Windows UEFI Mode**. |
| Um erro `extra signature` | Outra ferramenta, como `sbctl sign`, voltou a assinar os ficheiros de arranque do Omarchy. Execute `sudo omarchy boot secure status` e use `sudo sbctl remove-file <path>` para cada caminho indicado na linha `sbctl tracking`. Se o erro indicar o kernel, reinstale-o com `sudo pacman -S linux-omarchy`. Se indicar o loader, execute `sudo pacman -S systemd-boot-omarchy-signed`. Depois execute `sudo omarchy boot rebuild`. Não use `sbctl sign` nos ficheiros do Omarchy. |
| A reposição de fábrica ou o restauro de um instantâneo recusa-se a ser executado | [Desligue o Secure Boot](#turn-off-secure-boot) primeiro. |
