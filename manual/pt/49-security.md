# Segurança

O Omarchy leva a segurança extremamente a sério. Foi feito para ser um sistema operativo que pode usar para fazer _Trabalho a Sério_ no _Mundo Real_, onde perder um portátil não pode levar a uma emergência de segurança. Pronto a usar, sem nada para configurar:

- **A atual ISO do Omarchy encripta o seu sistema e os seus ficheiros.** Usa LUKS, a encriptação de disco padrão do Linux. A sua palavra-passe do disco protege os seus ficheiros se o computador se perder ou for roubado. Instalações mais antigas podem ter sido configuradas sem encriptação.
- **O firewall está ativo.** Todo o tráfego de entrada está bloqueado, exceto o pouco de que uma rede doméstica precisa. Veja [o firewall](#the-firewall).
- **As correções de segurança chegam rapidamente.** O Arch, a distribuição em que o Omarchy assenta, é uma distribuição rolling, por isso uma correção para qualquer vulnerabilidade fica disponível assim que é empacotada. Execute `omarchy update` e já a tem.
- **O seu software vem de uma lista curta de fontes.** Veja [de onde vem o seu software](#where-your-software-comes-from).

O resto deste capítulo é o que pode alterar: as suas palavras-passe, quando a máquina as pede, como entregar uma máquina e o Secure Boot. Para início de sessão com impressão digital e FIDO2, veja [autenticação de hardware](38-hardware-authentication.md).

## Alterar as suas palavras-passe

Uma instalação encriptada tem duas palavras-passe: uma desbloqueia a unidade no arranque, a outra serve para iniciar sessão e para o `sudo`. A configuração torna-as iguais, e _Atualizar > Palavra-passe_ no menu do Omarchy (`Super + Space`) altera ambas em conjunto, para continuarem iguais. Pede-lhe a palavra-passe atual da unidade e depois a nova, altera a da unidade e depois define a sua palavra-passe de início de sessão para corresponder.

- Numa máquina sem encriptação de unidade, altera apenas a sua palavra-passe de início de sessão.
- Se uma alteração for interrompida, execute _Atualizar > Palavra-passe_ outra vez. Pede-lhe a palavra-passe que desbloqueia agora a unidade, termina a alteração e define a sua palavra-passe de início de sessão para essa.
- Para alterar a palavra-passe de outra unidade encriptada, execute `omarchy drive password` num terminal.

## Sudo sem palavra-passe

Por vezes quer que o `sudo` deixe de perguntar, mais frequentemente quando um agente de IA está a fazer um longo período de trabalho de sistema por si. _Configuração > Segurança > Sudo sem Palavra-passe_ ativa isso, e fica ativo, também entre reinícios, até o desativar. Um ícone de aviso vermelho fica ao lado dos outros indicadores na barra superior durante todo esse tempo. Clique nele, ou execute o comando outra vez, para desativar o sudo sem palavra-passe. A partir de um terminal, é `omarchy security passwordless sudo`.

Se o comando comunicar um erro de autorização ou de limpeza, resolva-o antes de tentar outra vez: um erro não significa que o sudo sem palavra-passe esteja desativado.

Seja claro quanto a isto: enquanto estiver ativo, qualquer coisa que esteja a ser executada como o seu utilizador pode fazer tudo como root sem que lhe seja pedido nada. É exatamente esse o objetivo, e é também exatamente esse o risco.

## Bloqueio do disco

Num computador com um chip de segurança TPM 2.0, _Configuração > Segurança > Bloqueio do Disco_ associa o seu disco encriptado a este computador. Continua a escrever a mesma palavra-passe do disco no arranque, mas ela só funciona em conjunto com o chip, por isso alguém que retire o disco, ou o copie, não o consegue abrir só com a palavra-passe. Uma instalação nova normalmente ativa isto por si quando o computador o suporta, mas deixa-o desativado num disco encriptado que tenha preparado você mesmo.

Ao ativá-lo recebe uma chave de recuperação, a menos que o disco já tenha uma. Guarde-a no seu gestor de palavras-passe: ela abre o disco se o chip for reposto ou substituído alguma vez. Escolha Bloqueio do Disco outra vez para o desativar, o que deve fazer antes de mover o disco para outro computador ou substituir a placa-mãe. Num terminal, `omarchy security tpm` faz o mesmo.

## Início de sessão sem palavra-passe

Algumas máquinas têm de arrancar sem ninguém presente para escrever a palavra-passe do disco: uma máquina remota, um servidor doméstico, ou uma que tenha entregue a um agente. _Configuração > Segurança > Início de Sessão sem Palavra-passe_ coloca uma chave que desbloqueia o disco na imagem de arranque, por isso a máquina arranca diretamente para o seu ambiente de trabalho. Ao acordar da suspensão também deixa de pedir a sua palavra-passe. Fica ativo, com um ícone de aviso vermelho na barra superior, até clicar nesse ícone ou o executar outra vez para o desativar, o que remove a chave do disco.

Enquanto estiver ativo, a encriptação já não protege a máquina contra alguém que a leve: a chave viaja com ela. Ative-o apenas durante o tempo de que precisar. (Para instalações sem intervenção dessas máquinas, veja [instalações não assistidas](06-unattended-installs.md).)

## Chaves SSH

Todos os computadores com um TPM, o chip de segurança incorporado na maioria dos portáteis desde 2016, podem ter uma chave SSH própria, associada a esse chip. Nada secreto é alguma vez copiado entre os seus computadores, e perder um portátil significa remover uma chave. Execute `omarchy security ssh key` para ver a chave pública deste computador. Da primeira vez, cria uma.

A chave funciona sem frase-passe nem pedido, e o seu ficheiro é inútil em qualquer outra máquina, por isso não pode ser copiada e usada noutro sítio. Um programa que esteja a ser executado como si neste computador pode ainda assim usá-la enquanto estiver a ser executado. As chaves TPM são ECDSA, não Ed25519, o que tanto o GitHub como o OpenSSH aceitam.

Um computador sem TPM, como um Mac com Apple Silicon, não recebe nenhuma chave do Omarchy. Traga a sua, com uma frase-passe.

Para usar a chave entre os seus computadores, inicie sessão com `gh auth login` para mostrar Publicar e Revogar no menu SSH.

1. Escolha _Configuração > Segurança > SSH > Publicar Chave SSH no GitHub_ em cada computador, ou execute `omarchy security ssh publish`. Cria a chave se ainda não existir uma, copia-a e abre a página do GitHub para a adicionar. Dê-lhe como título o nome do computador, para os conseguir distinguir. É também isso que lhe permite fazer `git push` por SSH.
2. Num computador em que queira iniciar sessão, escolha _Configuração > Segurança > SSH > Permitir Inícios de Sessão SSH_ e escolha ir buscar as suas chaves ao GitHub.
3. Quando adicionar ou retirar um computador, escolha _Configuração > Segurança > SSH > Sincronizar Chaves SSH a partir do GitHub_ (ou execute `omarchy security ssh sync`) naqueles em que inicia sessão. Adiciona as chaves publicadas desde então e remove as que apagou do GitHub. As chaves que adicionou à mão ficam intactas. Cada conta fica fixada ao seu ID de conta do GitHub, por isso, se outra pessoa alguma vez se apropriar do seu nome de utilizador, a sincronização recusa, em vez de deixar entrar as chaves dessa pessoa. Depois de mudar o nome da sua própria conta, sincronize o novo nome.

Para retirar um computador, ou cortar o acesso a um que perdeu, escolha _Configuração > Segurança > SSH > Revogar Chave SSH no GitHub_ (ou execute `omarchy security ssh revoke`). Abre a página do GitHub com as suas chaves e mostra a impressão digital deste computador, para poder apagar a certa, e depois sincronize como no passo 3. Se apagar a última chave da sua conta do GitHub, a sincronização recusa, em vez de o deixar bloqueado fora, por isso remova à mão a sua linha `github:` de `~/.ssh/authorized_keys`.

Se todas as chaves de uma conta sincronizada já tiverem restrições SSH locais, a sincronização regista o seu ID de conta do GitHub num comentário `# omarchy-ssh-sync` em `~/.ssh/authorized_keys`. Remova esse comentário para parar de sincronizar, mantendo ao mesmo tempo as suas chaves restritas.

O GitHub remove chaves que não tenham sido usadas com ele durante um ano. Um computador que só inicie sessão nos seus outros computadores vai desaparecer dessa forma, e a próxima sincronização remove o seu acesso.

## Agente SSH

Num computador com um TPM, o Omarchy executa um agente SSH pronto a usar: o agente TPM, que guarda a chave deste computador. Outras chaves que adicione com `ssh-add` passam para o próprio agente do OpenSSH atrás dele, por isso um só agente serve ambos, e escreve a frase-passe de uma chave uma vez por início de sessão.

Se configurou antes o agente gcr mais antigo, o Omarchy deixou-o intacto. Escolha _Configuração > Segurança > SSH > Mudar SSH para TPM_ para fazer a mudança, e depois termine sessão e volte a iniciá-la. Cria a chave deste computador e, se `~/.ssh/config` enviar o ssh para o gcr, aponta essa linha para o agente TPM e mantém o ficheiro antigo como `~/.ssh/config.bak`. Execute `ssh-add path/to/private-key` depois de cada início de sessão para desbloquear uma chave que o gcr costumava desbloquear a partir do seu porta-chaves.

Se usar o 1Password para SSH, a sua linha `IdentityAgent` em `~/.ssh/config` envia o ssh para além da chave deste computador, e `omarchy security ssh key` diz-lhe isso. Remova essa linha para usar a chave TPM, ou mantenha ambas: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` mostra como deixar o agente TPM também aceder às chaves do 1Password.

## O firewall

O firewall está ativo por omissão e bloqueia todo o tráfego de entrada, com algumas exceções:

| Permitido | Porquê |
| --- | --- |
| Porta 53317 | Partilha de ficheiros [LocalSend](https://localsend.org/) |
| Multicast DNS (porta 5353) | Permite que impressoras e outros dispositivos na sua rede se encontrem uns aos outros. Também anuncia o nome do seu computador aí. |
| Ping, DHCP e descoberta UPnP | As permissões padrão do UFW, incluindo obter um endereço do seu router |
| Consultas DNS de contentores Docker | Aceites apenas no endereço da bridge Docker (172.17.0.1), o resolver do próprio computador, a partir dos intervalos de endereços privados que o Docker dá aos seus contentores |

Mais duas coisas estão bloqueadas que talvez esperasse que estivessem abertas:

- **O SSH está desativado** até o ativar através de _Configuração > Segurança > SSH > Permitir Inícios de Sessão SSH_, o que autoriza a sua chave SSH, desativa os inícios de sessão com palavra-passe, e só então abre a porta 22 (com limite de frequência contra força bruta). _Parar Inícios de Sessão SSH_ no mesmo menu volta a desativá-lo.
- **O Docker não pode abrir portas para o mundo por acidente.** O Omarchy usa a configuração [ufw-docker](https://github.com/chaifeng/ufw-docker) para impedir que os seus contentores fiquem expostos.

## De onde vem o seu software

Por omissão, o Omarchy depende apenas de pacotes dos repositórios core/extra/multilib do próprio Arch (os do Arch Linux ARM em máquinas ARM) e do seu próprio Omarchy Package Repository. Pode instalar software a partir da AUR, mas a instalação base não o faz. Apenas algumas instalações opcionais, como os navegadores de terceiros, vão buscar pacotes à AUR.

A infraestrutura de distribuição do Omarchy (as ISOs, os pacotes Omarchy, o mirror do Arch) está alojada na CDN da Cloudflare, atrás da sua proteção contra DDoS, o que a mantém disponível. Tudo está assinado, veja [chaves de assinatura](#signing-keys).

## Entregar uma máquina que já utilizou

Se vai entregar a sua máquina a outra pessoa, não tem de a reinstalar. Execute _Remover > Repor de Fábrica_ no menu do Omarchy, escreva `reset` para confirmar, introduza a sua palavra-passe de encriptação da unidade se lhe for pedido, e reinicie.

Isso apaga todas as contas de utilizador e tudo o que está em `/home`, deita fora todos os pacotes e alterações ao sistema que fez desde a instalação, e limpa a identidade da máquina: ligações de rede, chaves de anfitrião e tudo. O que volta a arrancar é o assistente de configuração do primeiro arranque, pronto para o seu novo proprietário introduzir o seu próprio nome e uma palavra-passe, que também desbloqueia a unidade se esta estiver encriptada.

Três coisas que deve saber primeiro:

- Funciona ao restaurar o [instantâneo](48-system-snapshots.md) de base que o instalador tira, por isso só está disponível em máquinas instaladas a partir da ISO do Omarchy.
- A reposição de fábrica não é um apagamento seguro. Numa unidade não encriptada apaga os seus ficheiros, e numa encriptada altera a palavra-passe sem voltar a encriptar o que lá estava. Se os dados eram sensíveis, use o procedimento de apagamento seguro do fabricante da unidade antes de reinstalar e entregar a máquina.
- Se ativou o Secure Boot, [desative-o](#turn-off-secure-boot) antes da reposição. Uma máquina que tenha sido mudada para systemd-boot para o Secure Boot volta ao seu bootloader original, por isso o seu próximo proprietário configura o Secure Boot desde o início.

## Chaves de assinatura

Todas as ISOs e pacotes do Omarchy estão assinados, por isso pode verificar que o que transferiu é o que o Omarchy publicou. A chave pública para todas as assinaturas de ISOs e pacotes do repositório Omarchy é `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verificar em openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). O pacote `omarchy/omarchy-keyring` também a contém, e é assim que qualquer futura alteração de chave chega à sua máquina.

Pode encontrar a assinatura de qualquer lançamento de ISO ao acrescentar `.sig` ao seu URL, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ou `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. As ISOs da edição da China começam antes com `omarchy-cn`, como `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

O Secure Boot faz com que o seu computador verifique que o bootloader (o pequeno programa que inicia o Omarchy) e o kernel estão assinados antes de os iniciar, por isso nada adulterado pode ser carregado no arranque. Não precisa dele para o uso do dia a dia, mas alguns jogos precisam, como [Fortnite](23-gaming.md#fortnite).

Funciona na maioria dos PCs Intel e AMD, e em máquinas UEFI ARM64 com TPM 2.0, ARM SMMU e o kernel ARM64 assinado (`linux-omarchy-efi-signed`, como os portáteis Snapdragon suportados). Não está disponível em Macs, no Raspberry Pi, na Steam Deck, no HP ZBook Ultra G3a 16, nem em máquinas ARM sem TPM 2.0 ou sem gestão de chaves do UEFI Secure Boot. O ZBook precisa de uma solução alternativa para a suspensão que entra em conflito com o Secure Boot.

A forma mais fácil de o configurar é _Configuração > Segurança > Secure Boot_ no menu do Omarchy (`Super + Space`), que o guia através da configuração e volta a abrir depois de cada reinício. Se esse item de menu não estiver lá, o Secure Boot não está disponível nesta instalação. Os passos abaixo são a mesma coisa feita à mão. Em placas MSI, verifique também a predefinição de firmware no passo 4 de [Ativar o Secure Boot](#turn-on-secure-boot).

Vários passos acontecem nas suas definições UEFI, o ecrã de configuração do firmware que antes se chamava BIOS. `systemctl reboot --firmware-setup` reinicia diretamente para lá.

### Antes de começar

Saiba aquilo de que abdica:

- A hibernação não funciona enquanto o Secure Boot estiver ativo.
- Alguns instantâneos mais antigos não podem ser restaurados.

Depois verifique cada um destes pontos:

- **Windows com BitLocker?** [Suspenda o BitLocker](#windows-and-bitlocker) antes de alterar qualquer coisa nas suas definições UEFI.
- **Está atualizado?** Execute `omarchy update` e reinicie se ele lhe pedir.
- **TPM 2.0 e IOMMU ativos?** Nas suas definições UEFI, ative o **TPM 2.0**, o chip de segurança no seu computador (muitas vezes chamado Intel PTT ou AMD fTPM), e o **IOMMU**, que delimita o que os dispositivos podem alcançar na memória (Intel VT-d ou AMD-Vi).
- **Consegue limpar as chaves do Secure Boot?** As suas definições UEFI têm de o permitir. Alguns portáteis, como muitos Razer Blades, não permitem, e ainda não podem usar Secure Boot.
- **Ainda está em Limine com um disco MBR?** Antes de o Omarchy poder mudar para systemd-boot para o Secure Boot, o disco que contém a sua partição de sistema EFI tem de usar GPT. A mudança para antes de fazer alterações se encontrar MBR (`dos`).
- **Qual é o bootloader?** Execute `omarchy boot backend`. Se disser `limine`, tem de usar o menu em vez dos passos abaixo, porque ele primeiro move o seu computador para systemd-boot, o bootloader de que o Secure Boot precisa. Isso demora dois reinícios e não pode ser anulado. A mudança apaga os seus instantâneos mais antigos, e o Windows pode desaparecer do menu de arranque, por isso certifique-se de que o menu de arranque do próprio computador consegue iniciar o Windows antes de começar.

### Ativar o Secure Boot

1. Verifique se o seu computador está pronto.

   ```bash
   sudo omarchy boot secure --check
   ```

   Se não imprimir nada, está pronto. Se comunicar um problema, corrija-o (veja [Resolução de problemas](#troubleshooting)) e execute a verificação outra vez.

2. Se já configurou o Secure Boot do Omarchy e manteve as suas chaves, ou gere as suas chaves com `sbctl`, avance para o passo 3. Se depender de outras chaves personalizadas do Secure Boot, pare aqui e verifique com quem gere essas chaves. Ao limpá-las pode impedir outro sistema operativo de arrancar. Caso contrário, reinicie para as suas definições UEFI com `systemctl reboot --firmware-setup`, limpe todas as chaves do Secure Boot como mostrado na tabela abaixo, e depois guarde e saia.

3. De volta ao Omarchy, inscreva as chaves do Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   No Snapdragon X2 HP OmniBook Ultra 14, reinicie diretamente para as definições UEFI com `systemctl reboot --firmware-setup` e defina **Secure Boot** para **Enabled** antes de arrancar o Omarchy. No primeiro arranque imediatamente após **Clear All Secure Boot Keys**, o firmware HP pode apagar uma vez as chaves recém-inscritas (mesmo ao entrar diretamente no UEFI); se o UEFI continuar a mostrar **Platform Key: Not Enrolled**, saia sem guardar, volte a inscrever mais uma vez, e depois ative o **Secure Boot** no UEFI. Noutros modelos, reinicie normalmente.

4. A maioria dos computadores ativa o Secure Boot por si própria depois disto. Se o seu não o fizer, ative-o nas suas definições UEFI. Em placas ASUS, defina também **OS Type** para **Windows UEFI Mode**.

   Em placas MSI, se as suas definições UEFI tiverem uma opção **Secure Boot Preset**, certifique-se de que está definida para **Maximum Security**, mesmo que o Secure Boot se tenha ativado automaticamente. Faça isto antes de retomar o BitLocker, se o suspendeu. A predefinição **Hardware/OS Compatibility** pode permitir componentes de arranque que falham nas verificações de assinatura.

5. Verifique se está a funcionar. Todas as linhas devem dizer `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Se suspendeu o BitLocker, arranque para o Windows e [volte a ativá-lo](#windows-and-bitlocker).

### Limpar as chaves do Secure Boot

Escolha a opção que limpa **todas** as chaves. Não escolha **Restore Factory Keys**, **Reset All Keys** nem **Reset BIOS Defaults**. Os nomes dos menus variam entre modelos, por isso consulte o manual do seu computador se não a encontrar.

| Marca | Onde encontrar |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ative **Custom Mode** e depois **Delete All Keys**. Deixe o Custom Mode ativo. Em modelos com um menu _Security_ InsydeH2O (como o XPS 13 DX13260), defina **Secure Boot** para **Enabled**, **Select Secure Mode** para **Audit Mode**, e depois, em _Expert Key Management_, ative **Custom Mode** e defina **Delete all Keys** para **YES**; aceite qualquer código de confirmação mostrado no reinício. Veja [Resolução de problemas](#troubleshooting). Se o ecrã ficar preto no arranque depois disso num computador de secretária com uma placa gráfica, ligue o monitor à placa-mãe. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Em alguns modelos, **Reset to Setup Mode** não as limpa todas. |
| **ASUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** para **Custom** e depois _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: defina **Secure Boot Mode** para **Custom**, desative **Provision Factory Default Keys** e depois _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** para **Custom** e depois _Key Management > Reset to Setup Mode_. Responda não se ele oferecer **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: defina **Secure Boot Mode** para **Custom** e depois _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ou _Boot Options_ no OmniBook): **Clear All Secure Boot Keys** e depois confirme quando reiniciar. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Deixe **Enforce Secure Boot** ativo. |

### Windows e BitLocker

O BitLocker é a encriptação de disco do Windows, e pode exigir a sua chave de recuperação quando a configuração de arranque muda. Por isso, se também usar o Windows com BitLocker, suspenda-o enquanto configura o Secure Boot. (Suspender chega aqui. Instalar o Omarchy ao lado do Windows é diferente: para isso, o BitLocker tem de ser [desativado por completo](04-dual-boot-install.md#bitlocker).)

Primeiro, guarde a sua chave de recuperação de 48 dígitos noutro sítio que não este computador. Depois, antes de alterar quaisquer definições UEFI, abra um terminal como administrador no Windows e execute:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quando estiver pronto para voltar a ativar o BitLocker, inicie o Windows a partir do menu de arranque do próprio computador e execute isto num terminal de administrador.

```powershell
manage-bde -protectors -enable C:
```

### Desativar o Secure Boot

1. Se usar o Windows com BitLocker, [suspenda-o](#windows-and-bitlocker) primeiro.
2. Reinicie para as suas definições UEFI com `systemctl reboot --firmware-setup` e defina **Secure Boot** para **Disabled**.
3. De volta ao Omarchy, execute:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Se suspendeu o BitLocker, arranque para o Windows e [volte a ativá-lo](#windows-and-bitlocker).

### Resolução de problemas

| Problema | Solução |
|---|---|
| A verificação menciona módulos DKMS | Os módulos DKMS são controladores que o seu computador construiu sozinho, e o Secure Boot não os consegue carregar. Remova o pacote `-dkms` que ele indica e a sua pasta restante em `/var/lib/dkms`, ou substitua-o pela versão assinada do Omarchy, como `linux-omarchy-nvidia-open` para `nvidia-open-dkms`. Para comandos Xbox, execute `omarchy install gaming xbox-controllers`. Os controladores assinados precisam de que `linux-omarchy` seja o seu único kernel, e que não esteja retido nas atualizações. |
| Falta o TPM 2.0 | Ative o **TPM 2.0** (Intel PTT ou AMD fTPM) nas suas definições UEFI. Se houver uma definição de banco PCR, escolha **SHA-256**. |
| O IOMMU está indisponível | Ative o **Intel VT-d** ou o **AMD-Vi** nas suas definições UEFI. |
| `iommu.passthrough=0 missing or overridden` | Execute `sudo omarchy boot rebuild` e reinicie. |
| Um erro de chave `immutable` durante a inscrição | O seu firmware pode ter limpado apenas uma chave. Se estiver a configurar com chaves novas, use a opção que limpa **todas** as chaves do Secure Boot. |
| A configuração continua a pedir-lhe para limpar as chaves, ou o UEFI só oferece **Audit Mode** | No firmware Dell afetado, limpe todas as chaves do Secure Boot e selecione **Audit Mode** no UEFI. No firmware InsydeH2O do XPS 13 DX13260 (separador _Security_), defina **Secure Boot** para **Enabled**, **Select Secure Mode** para **Audit Mode**, e depois, em _Expert Key Management_, defina **Custom Mode** para **Enabled** e **Delete all Keys** para **YES**, e aceite o código de confirmação mostrado no reinício. A imposição do Secure Boot continua desativada enquanto o firmware estiver em Audit Mode. Arranque o Omarchy e abra _Configuração > Segurança > Secure Boot_. Escolha **Voltar a inscrever chaves do Secure Boot** se for oferecido, e depois confirme **Ativar o Secure Boot agora?** e siga as instruções de reinício do assistente. |
| `SecureBoot=0` depois de reiniciar | Ative o **Secure Boot** nas suas definições UEFI. Em placas ASUS, defina também **OS Type** para **Windows UEFI Mode**. |
| Um erro `extra signature` | Outra ferramenta, como `sbctl sign`, voltou a assinar os ficheiros de arranque do Omarchy. Execute `sudo omarchy boot secure status` e use `sudo sbctl remove-file <path>` para cada caminho indicado na linha `sbctl tracking`. Se o erro indicar o kernel, reinstale-o com `sudo pacman -S linux-omarchy`. Se indicar o carregador, execute `sudo pacman -S systemd-boot-omarchy-signed`. Depois execute `sudo omarchy boot rebuild`. Não use `sbctl sign` nos ficheiros do Omarchy. |
| A reposição de fábrica ou o restauro de instantâneo recusa-se a executar | [Desative o Secure Boot](#turn-off-secure-boot) primeiro. |
