# Segurança

O Omarchy leva a segurança extremamente a sério. Isto destina-se a ser um sistema operativo que pode utilizar para fazer _Trabalho a Sério_ no _Mundo Real_, onde perder um portátil não pode transformar-se numa emergência de segurança. De origem, sem nada para configurar:

- **A ISO atual do Omarchy encripta o sistema e os seus ficheiros.** Utiliza o LUKS, a encriptação de disco padrão do Linux. A palavra-passe do disco protege os seus ficheiros se o computador for perdido ou roubado. As instalações mais antigas podem ter sido configuradas sem encriptação.
- **A firewall está ativada.** Todo o tráfego de entrada é bloqueado, exceto o pouco de que uma rede doméstica precisa. Consulte [a firewall](#the-firewall).
- **As correções de segurança chegam rapidamente.** O Arch, a distribuição em que o Omarchy assenta, é uma distribuição de atualização contínua, por isso uma correção para qualquer vulnerabilidade fica disponível assim que é empacotada. Execute `omarchy update` e já a tem.
- **O seu software vem de uma lista curta de fontes.** Consulte [de onde vem o seu software](#where-your-software-comes-from).

O resto deste capítulo trata do que pode alterar: as suas palavras-passe, quando a máquina as pede, como entregar uma máquina a outra pessoa e o Secure Boot. Para início de sessão com impressão digital e FIDO2, consulte [autenticação por hardware](38-hardware-authentication.md).

## Alterar as suas palavras-passe

Uma instalação encriptada tem duas palavras-passe: uma desbloqueia a unidade no arranque e a outra serve para o início de sessão e para o `sudo`. A configuração define-as como iguais, e _Update > Password_ no menu do Omarchy (`Super + Space`) altera as duas em conjunto, para que continuem iguais. Pede a palavra-passe atual da unidade, depois a nova, altera a da unidade e, em seguida, define a sua palavra-passe de início de sessão para corresponder.

- Numa máquina sem encriptação de unidade, altera apenas a sua palavra-passe de início de sessão.
- Se uma alteração for interrompida, execute _Update > Password_ novamente. Pede a palavra-passe que desbloqueia agora a unidade, conclui a alteração e define a sua palavra-passe de início de sessão para essa.
- Para alterar a palavra-passe de outra unidade encriptada, execute `omarchy drive password` num terminal.

## Sudo sem palavra-passe

Por vezes, quer que o `sudo` pare de pedir a palavra-passe, na maioria dos casos quando um agente de IA está a fazer um trabalho de sistema prolongado por si. _Setup > Security > Passwordless Sudo_ ativa essa opção, e ela mantém-se ativa, também entre reinícios, até a desativar. Um ícone de aviso, vermelho na maioria dos temas, fica junto aos outros indicadores na barra superior durante todo esse tempo. Clique nele, ou execute o comando novamente, para desativar o sudo sem palavra-passe. A partir de um terminal, é `omarchy security passwordless sudo`.

Se o comando indicar um erro de autorização ou de limpeza, resolva-o antes de tentar novamente: um erro não significa que o sudo sem palavra-passe esteja desativado.

Seja claro quanto a isto: enquanto estiver ativado, qualquer coisa em execução como o seu utilizador pode fazer qualquer coisa como root sem que lhe seja pedido nada. É exatamente esse o objetivo, e é também exatamente esse o risco.

## Bloqueio do disco

Num computador com um chip de segurança TPM 2.0, _Setup > Security > Disk Lock_ associa o seu disco encriptado a este computador. Continua a escrever a mesma palavra-passe do disco no arranque, mas ela só funciona em conjunto com o chip, por isso alguém que retire o disco, ou o copie, não o consegue abrir apenas com a palavra-passe. Uma nova instalação ativa normalmente isto por si só quando o computador o suporta, mas deixa-o desativado num disco encriptado que tenha preparado você mesmo.

Ao ativá-lo, recebe uma chave de recuperação, a menos que o disco já tenha uma. Guarde-a no seu gestor de palavras-passe: ela abre o disco se o chip for alguma vez reposto ou substituído. Escolha Disk Lock novamente para o desativar, o que deve fazer antes de mover o disco para outro computador ou substituir a placa-mãe. Num terminal, `omarchy security tpm` faz o mesmo.

## Início de sessão sem palavra-passe

Algumas máquinas têm de arrancar sem ninguém presente para escrever a palavra-passe do disco: uma máquina remota, um servidor doméstico ou uma que tenha entregue a um agente. _Setup > Security > Passwordless Login_ coloca no imagem de arranque uma chave que desbloqueia o disco, para que a máquina arranque diretamente para o seu ambiente de trabalho. Ao despertar da suspensão, também deixa de pedir a sua palavra-passe. Mantém-se ativado, com um ícone de aviso na barra superior, até clicar nesse ícone ou executá-lo novamente para o desativar, o que remove a chave do disco.

Enquanto estiver ativado, a encriptação já não protege a máquina contra alguém que a leve: a chave viaja com ela. Ative-o apenas durante o tempo de que precisar. (Para instalações sem intervenção dessas máquinas, consulte [instalações não assistidas](06-unattended-installs.md).)

## Chaves SSH

Todos os computadores com um TPM, o chip de segurança integrado na maioria dos portáteis desde 2016, podem ter uma chave SSH própria, associada a esse chip. Nunca é copiado nenhum segredo entre os seus computadores, e perder um portátil significa remover uma chave. Execute `omarchy security ssh key` para ver a chave pública deste computador. Da primeira vez, cria uma.

A chave funciona sem frase-passe nem pedido de confirmação, e o seu ficheiro é inútil em qualquer outra máquina, por isso não pode ser copiado e utilizado noutro local. Um programa em execução como o seu utilizador neste computador pode ainda assim utilizá-la enquanto estiver em execução. As chaves TPM são ECDSA, e não Ed25519, que tanto o GitHub como o OpenSSH aceitam.

Um computador sem TPM, como um Mac com Apple Silicon, não recebe nenhuma chave do Omarchy. Traga a sua, com uma frase-passe.

Para utilizar a chave entre os seus computadores, inicie sessão com `gh auth login` para mostrar Publish e Revoke no menu SSH.

1. Escolha _Setup > Security > SSH > Publish Key to GitHub_ em cada computador, ou execute `omarchy security ssh publish`. Isto cria a chave se ainda não existir uma, copia-a e abre a página do GitHub para a adicionar. Dê-lhe como título o nome do computador, para os conseguir distinguir. É também isso que lhe permite fazer `git push` por SSH.
2. Num computador onde quer iniciar sessão, escolha _Setup > Security > SSH > Allow Logins_ e escolha obter as suas chaves a partir do GitHub.
3. Quando adicionar ou retirar um computador, escolha _Setup > Security > SSH > Sync Keys from GitHub_ (ou execute `omarchy security ssh sync`) naqueles onde inicia sessão. Isto adiciona as chaves publicadas entretanto e remove as que apagou do GitHub. As chaves que adicionou manualmente são deixadas em paz. Cada conta fica associada ao respetivo ID de conta do GitHub, por isso, se outra pessoa alguma vez se apropriar do seu nome de utilizador, a sincronização recusa-se a fazê-lo em vez de deixar entrar as chaves dessa pessoa. Depois de mudar o nome da sua própria conta, sincronize o novo nome.

Para retirar um computador, ou cortar o acesso a um que tenha perdido, escolha _Setup > Security > SSH > Revoke Key on GitHub_ (ou execute `omarchy security ssh revoke`). Isto abre a página do GitHub com as suas chaves e mostra a impressão digital deste computador, para poder apagar a correta, e depois sincronize como no passo 3. Se apagar a última chave da sua conta do GitHub, a sincronização recusa-se a fazê-lo em vez de o deixar bloqueado no exterior, por isso remova manualmente a sua linha `github:` de `~/.ssh/authorized_keys`.

Se todas as chaves de uma conta sincronizada já tiverem restrições SSH locais, a sincronização regista o respetivo ID de conta do GitHub num comentário `# omarchy-ssh-sync` em `~/.ssh/authorized_keys`. Remova esse comentário para parar a sincronização mantendo as suas chaves com restrições.

O GitHub remove chaves que não tenham sido utilizadas com ele durante um ano. Um computador que só inicie sessão nos seus outros computadores vai desaparecer dessa forma, e a sincronização seguinte remove o seu acesso.

## Agente SSH

Num computador com um TPM, o Omarchy executa de origem um agente SSH: o agente TPM, que guarda a chave deste computador. Outras chaves que adicione com `ssh-add` vão para o próprio agente do OpenSSH por trás dele, por isso um único agente serve ambos, e escreve a frase-passe de uma chave uma vez por início de sessão.

Se configurou anteriormente o agente gcr mais antigo, o Omarchy deixou-o em paz. Escolha _Setup > Security > SSH > Switch to TPM_ para fazer a mudança, e depois termine sessão e volte a iniciá-la. Isto cria a chave deste computador, e se `~/.ssh/config` enviar o ssh para o gcr, aponta essa linha para o agente TPM e mantém o ficheiro antigo como `~/.ssh/config.bak`. Execute `ssh-add path/to/private-key` depois de cada início de sessão para desbloquear uma chave que o gcr costumava desbloquear a partir do seu chaveiro.

Se utilizar o 1Password para SSH, a sua linha `IdentityAgent` em `~/.ssh/config` envia o ssh para além da chave deste computador, e `omarchy security ssh key` diz-lhe isso. Remova essa linha para utilizar a chave TPM, ou mantenha ambas: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` mostra como deixar o agente TPM aceder também às chaves do 1Password.

## A firewall

A firewall está ativada por predefinição e bloqueia todo o tráfego de entrada, com algumas exceções:

| Permitido de entrada | Motivo |
| --- | --- |
| Porta 53317 | Partilha de ficheiros [LocalSend](https://localsend.org/) |
| Multicast DNS (porta 5353) | Permite que impressoras e outros dispositivos na sua rede se encontrem uns aos outros. Também anuncia aí o nome do seu computador. |
| Ping, DHCP e descoberta UPnP | As permissões padrão da UFW, incluindo obter um endereço a partir do seu router |
| Consultas DNS a partir de contentores Docker | Aceites apenas no endereço da bridge Docker (172.17.0.1), o resolver do próprio computador, a partir dos intervalos de endereços privados que o Docker atribui aos seus contentores |

Mais duas coisas estão bloqueadas, embora possa esperar que estejam abertas:

- **O SSH está desativado** até o ativar através de _Setup > Security > SSH > Allow Logins_, que autoriza a sua chave SSH, desativa os inícios de sessão com palavra-passe e só então abre a porta 22 (com limite de taxa contra força bruta). _Stop Logins_ no mesmo menu desativa-o novamente.
- **O Docker não pode abrir portas para o mundo por acidente.** O Omarchy utiliza a configuração [ufw-docker](https://github.com/chaifeng/ufw-docker) para impedir que os seus contentores fiquem expostos.

## De onde vem o seu software

Por predefinição, o Omarchy depende apenas de pacotes dos repositórios core/extra/multilib do próprio Arch (os do Arch Linux ARM em máquinas ARM) e do seu próprio Repositório de Pacotes do Omarchy. Pode instalar software a partir do AUR, mas a instalação de base não o faz. Apenas algumas instalações opcionais, como os navegadores de terceiros, recorrem ao AUR.

A infraestrutura de distribuição do Omarchy (as ISO, os pacotes do Omarchy, o espelho do Arch) está alojada na CDN da Cloudflare, protegida pela sua proteção contra DDoS, que a mantém disponível. Tudo está assinado, consulte [chaves de assinatura](#signing-keys).

## Entregar uma máquina que já utilizou

Se vai entregar a sua máquina a outra pessoa, não tem de a reinstalar. Execute _Remove > Factory Reset_ no menu do Omarchy, escreva `reset` para confirmar, introduza a sua palavra-passe de encriptação da unidade se lhe for pedida e reinicie.

Isso apaga todas as contas de utilizador e tudo o que está em `/home`, elimina todos os pacotes e alterações ao sistema que fez desde a instalação e limpa a identidade da máquina: ligações de rede, chaves de anfitrião e tudo o resto. O que volta a arrancar é o assistente de configuração do primeiro arranque, pronto para o novo proprietário introduzir o seu próprio nome e uma palavra-passe, que também desbloqueia a unidade se esta estiver encriptada.

Três coisas que deve saber primeiro:

- Funciona ao restaurar o [instantâneo](48-system-snapshots.md) de base que o instalador cria, por isso só está disponível em máquinas instaladas a partir da ISO do Omarchy.
- A reposição de fábrica não é uma eliminação segura. Num disco não encriptado, apaga os seus ficheiros, e num disco encriptado altera a palavra-passe sem voltar a encriptar o que lá estava. Se os dados eram sensíveis, utilize o procedimento de eliminação segura do fabricante da unidade antes de reinstalar e entregar a máquina.
- Se ativou o Secure Boot, [desative-o](#turn-off-secure-boot) antes da reposição. Uma máquina que foi mudada para o systemd-boot para o Secure Boot volta ao seu carregador de arranque original, por isso o próximo proprietário configura o Secure Boot desde o início.

## Chaves de assinatura

Todas as ISO e pacotes do Omarchy estão assinados, para poder verificar que aquilo que transferiu é o que o Omarchy publicou. A chave pública para todas as assinaturas de ISO e pacotes do repositório do Omarchy é `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verificar em openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). O pacote `omarchy/omarchy-keyring` também a contém, e é assim que qualquer futura alteração de chave chega à sua máquina.

Pode encontrar a assinatura de qualquer lançamento de ISO ao adicionar `.sig` ao seu URL, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ou `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. As ISO da edição para a China começam antes com `omarchy-cn`, como `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

O Secure Boot faz com que o seu computador verifique se o carregador de arranque (o pequeno programa que inicia o Omarchy) e o kernel estão assinados antes de os iniciar, para que nada adulterado possa ser carregado no arranque. Não precisa dele para a utilização do dia a dia, mas alguns jogos precisam, como o [Fortnite](23-gaming.md#fortnite).

Funciona na maioria dos PC Intel e AMD, e em máquinas ARM64 com UEFI com TPM 2.0, ARM SMMU e o kernel ARM64 assinado (`linux-omarchy-efi-signed`, como os portáteis Snapdragon suportados). Não está disponível em Macs, no Raspberry Pi, na Steam Deck nem em máquinas ARM sem TPM 2.0 ou sem gestão de chaves UEFI Secure Boot.

A forma mais fácil de o configurar é _Setup > Security > Secure Boot_ no menu do Omarchy (`Super + Space`), que o guia através da configuração e reabre depois de cada reinício. Se esse item de menu não estiver lá, o Secure Boot não está disponível nesta instalação. Os passos abaixo são a mesma coisa feita manualmente. Em placas MSI, verifique também a predefinição de firmware no passo 4 de [Ativar o Secure Boot](#turn-on-secure-boot).

Vários passos acontecem nas definições UEFI, o ecrã de configuração do firmware que antigamente era chamado BIOS. `systemctl reboot --firmware-setup` reinicia diretamente para esse ecrã.

### Antes de começar

Saiba aquilo de que abdica:

- A hibernação não funciona enquanto o Secure Boot estiver ativado.
- Alguns instantâneos mais antigos não podem ser restaurados.

Depois, verifique cada um destes pontos:

- **Windows com BitLocker?** [Suspenda o BitLocker](#windows-and-bitlocker) antes de alterar qualquer coisa nas definições UEFI.
- **Atualizado?** Execute `omarchy update` e reinicie se lhe for pedido.
- **TPM 2.0 e IOMMU ativados?** Nas definições UEFI, ative o **TPM 2.0**, o chip de segurança do seu computador (muitas vezes chamado Intel PTT ou AMD fTPM), e o **IOMMU**, que limita aquilo a que os dispositivos podem aceder na memória (Intel VT-d ou AMD-Vi).
- **Consegue limpar as chaves do Secure Boot?** As definições UEFI têm de o permitir. Alguns portáteis, como muitos Razer Blades, não permitem, e ainda não podem utilizar o Secure Boot.
- **Ainda está no Limine com um disco MBR?** Antes de o Omarchy poder mudar para o systemd-boot para o Secure Boot, o disco que contém a sua partição de sistema EFI tem de utilizar GPT. A mudança para antes de fazer alterações se encontrar MBR (`dos`).
- **Qual é o carregador de arranque?** Execute `omarchy boot backend`. Se disser `limine`, tem de utilizar o menu em vez dos passos abaixo, porque primeiro muda o seu computador para o systemd-boot, o carregador de arranque de que o Secure Boot precisa. Isso demora dois reinícios e não pode ser anulado. A mudança apaga os seus instantâneos mais antigos, e o Windows pode desaparecer do menu de arranque, por isso certifique-se de que o próprio menu de arranque do seu computador consegue iniciar o Windows antes de começar.

### Ativar o Secure Boot

1. Verifique se o seu computador está pronto.

   ```bash
   sudo omarchy boot secure --check
   ```

   Se não imprimir nada, está pronto. Se indicar um problema, corrija-o (consulte [Resolução de problemas](#troubleshooting)) e execute a verificação novamente.

2. Se já configurou o Secure Boot do Omarchy e manteve as suas chaves, ou se gere as suas chaves com o `sbctl`, avance para o passo 3. Se depender de outras chaves personalizadas do Secure Boot, pare aqui e verifique com quem gere essas chaves. Limpá-las pode impedir outro sistema operativo de arrancar. Caso contrário, reinicie para as definições UEFI com `systemctl reboot --firmware-setup`, limpe todas as chaves do Secure Boot como mostrado na tabela abaixo, e depois guarde e saia.

3. De volta ao Omarchy, registe as chaves do Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   No Snapdragon X2 HP OmniBook Ultra 14, reinicie diretamente para as definições UEFI com `systemctl reboot --firmware-setup` e defina **Secure Boot** como **Enabled** antes de arrancar o Omarchy. No primeiro arranque imediatamente após **Clear All Secure Boot Keys**, o firmware da HP pode apagar uma vez as chaves recém-registadas (mesmo ao entrar diretamente na UEFI); se a UEFI ainda mostrar **Platform Key: Not Enrolled**, saia sem guardar, registe novamente mais uma vez e depois ative o **Secure Boot** na UEFI. Noutros modelos, reinicie normalmente.

4. A maioria dos computadores ativa o Secure Boot por si só depois disto. Se o seu não o fizer, ative-o nas definições UEFI. Em placas ASUS, defina também **OS Type** como **Windows UEFI Mode**.

   Em placas MSI, se as definições UEFI tiverem uma opção **Secure Boot Preset**, certifique-se de que está definida como **Maximum Security**, mesmo que o Secure Boot se tenha ativado automaticamente. Faça isto antes de retomar o BitLocker, se o tiver suspendido. A predefinição **Hardware/OS Compatibility** pode permitir componentes de arranque que falham nas verificações de assinatura.

5. Verifique se está a funcionar. Todas as linhas devem dizer `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Se suspendeu o BitLocker, arranque no Windows e [volte a ativá-lo](#windows-and-bitlocker).

### Limpar as chaves do Secure Boot

Escolha a opção que limpa **todas** as chaves. Não escolha **Restore Factory Keys**, **Reset All Keys** nem **Reset BIOS Defaults**. Os nomes dos menus variam entre modelos, por isso consulte o manual do seu computador se não a conseguir encontrar.

| Marca | Onde encontrar |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ative o **Custom Mode** e depois **Delete All Keys**. Deixe o Custom Mode ativado. Em modelos com um menu _Security_ InsydeH2O (como o XPS 13 DX13260), defina **Secure Boot** como **Enabled**, **Select Secure Mode** como **Audit Mode**, depois, em _Expert Key Management_, ative o **Custom Mode** e defina **Delete all Keys** como **YES**; aceite qualquer código de confirmação mostrado no reinício. Consulte [Resolução de problemas](#troubleshooting). Se o ecrã ficar preto no arranque depois disso num computador de secretária com uma placa gráfica, ligue o monitor à placa-mãe. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Em alguns modelos, **Reset to Setup Mode** não as limpa todas. |
| **ASUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** como **Custom**, depois _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: defina **Secure Boot Mode** como **Custom**, desative **Provision Factory Default Keys**, depois _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** como **Custom**, depois _Key Management > Reset to Setup Mode_. Responda não se lhe for oferecido **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: defina **Secure Boot Mode** como **Custom**, depois _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ou _Boot Options_ no OmniBook): **Clear All Secure Boot Keys**, depois confirme quando reiniciar. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Deixe **Enforce Secure Boot** ativado. |

### Windows e BitLocker

O BitLocker é a encriptação de disco do Windows, e pode exigir a sua chave de recuperação quando a configuração de arranque muda. Por isso, se também utilizar o Windows com BitLocker, suspenda-o enquanto configura o Secure Boot. (Suspender chega aqui. Instalar o Omarchy ao lado do Windows é diferente: para isso, o BitLocker tem de ser [completamente desativado](04-dual-boot-install.md#bitlocker).)

Primeiro, guarde a sua chave de recuperação de 48 dígitos noutro local que não este computador. Depois, antes de alterar qualquer definição UEFI, abra um terminal como administrador no Windows e execute:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quando estiver pronto para voltar a ativar o BitLocker, inicie o Windows a partir do próprio menu de arranque do seu computador e execute isto num terminal de administrador.

```powershell
manage-bde -protectors -enable C:
```

### Desativar o Secure Boot

1. Se utilizar o Windows com BitLocker, [suspenda-o](#windows-and-bitlocker) primeiro.
2. Reinicie para as definições UEFI com `systemctl reboot --firmware-setup` e defina **Secure Boot** como **Disabled**.
3. De volta ao Omarchy, execute:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Se suspendeu o BitLocker, arranque no Windows e [volte a ativá-lo](#windows-and-bitlocker).

### Resolução de problemas

| Problema | Correção |
|---|---|
| A verificação menciona módulos DKMS | Os módulos DKMS são controladores que o seu computador compilou sozinho, e o Secure Boot não os consegue carregar. Remova o pacote `-dkms` que é indicado e a sua pasta restante em `/var/lib/dkms`, ou substitua-o pela versão assinada do Omarchy, como `linux-omarchy-nvidia-open` para `nvidia-open-dkms`. Para comandos Xbox, execute `omarchy install gaming xbox-controllers`. Os controladores assinados precisam que o `linux-omarchy` seja o seu único kernel, e que não esteja impedido de receber atualizações. |
| O TPM 2.0 está em falta | Ative o **TPM 2.0** (Intel PTT ou AMD fTPM) nas definições UEFI. Se existir uma definição de banco PCR, escolha **SHA-256**. |
| O IOMMU não está disponível | Ative o **Intel VT-d** ou o **AMD-Vi** nas definições UEFI. |
| `iommu.passthrough=0 missing or overridden` | Execute `sudo omarchy boot rebuild` e reinicie. |
| Um erro de chave `immutable` durante o registo | O seu firmware pode ter limpado apenas uma chave. Se estiver a configurar com novas chaves, utilize a opção que limpa **todas** as chaves do Secure Boot. |
| A configuração continua a pedir-lhe para limpar as chaves, ou a UEFI só oferece o **Audit Mode** | No firmware Dell afetado, limpe todas as chaves do Secure Boot e selecione **Audit Mode** na UEFI. No firmware InsydeH2O do XPS 13 DX13260 (separador _Security_), defina **Secure Boot** como **Enabled**, **Select Secure Mode** como **Audit Mode**, depois, em _Expert Key Management_, defina **Custom Mode** como **Enabled** e **Delete all Keys** como **YES**, e aceite o código de confirmação mostrado no reinício. A imposição do Secure Boot mantém-se desativada enquanto o firmware estiver em Audit Mode. Arranque o Omarchy e abra _Setup > Security > Secure Boot_. Escolha **Re-enroll Secure Boot keys** se lhe for oferecido, depois confirme **Enable Secure Boot now?** e siga as instruções de reinício do assistente. |
| `SecureBoot=0` depois de reiniciar | Ative o **Secure Boot** nas definições UEFI. Em placas ASUS, defina também **OS Type** como **Windows UEFI Mode**. |
| Um erro `extra signature` | Outra ferramenta, como o `sbctl sign`, voltou a assinar os ficheiros de arranque do Omarchy. Execute `sudo omarchy boot secure status` e utilize `sudo sbctl remove-file <path>` para cada caminho indicado na linha `sbctl tracking`. Se o erro indicar o kernel, reinstale-o com `sudo pacman -S linux-omarchy`. Se indicar o carregador, execute `sudo pacman -S systemd-boot-omarchy-signed`. Depois execute `sudo omarchy boot rebuild`. Não utilize o `sbctl sign` nos ficheiros do Omarchy. |
| A reposição de fábrica ou o restauro de um instantâneo recusa-se a executar | [Desative o Secure Boot](#turn-off-secure-boot) primeiro. |
