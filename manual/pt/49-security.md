# Segurança

O Omarchy leva a segurança extremamente a sério. Isto destina-se a ser um sistema operativo que pode usar para fazer _Trabalho a Sério_ no _Mundo Real_, onde perder um portátil não pode resultar numa emergência de segurança. Pronto a usar, sem nada para configurar:

- **A ISO atual do Omarchy encripta o seu sistema e os seus ficheiros.** Usa o LUKS, a encriptação de disco padrão do Linux. A sua palavra-passe do disco protege os seus ficheiros se o computador for perdido ou roubado. Instalações mais antigas podem ter sido configuradas sem encriptação.
- **A firewall está ativada.** Todo o tráfego de entrada está bloqueado, exceto o pouco de que uma rede doméstica precisa. Consulte [a firewall](#the-firewall).
- **As correções de segurança chegam rapidamente.** O Arch, a distribuição em que o Omarchy se baseia, é uma distribuição rolling, por isso uma correção para qualquer vulnerabilidade fica disponível assim que é empacotada. Execute `omarchy update` e já a tem.
- **O seu software vem de uma lista curta de fontes.** Consulte [de onde vem o seu software](#where-your-software-comes-from).

O resto deste capítulo é o que pode alterar: as suas palavras-passe, quando a máquina as pede, como entregar uma máquina a outra pessoa e o Secure Boot. Para início de sessão com impressão digital e FIDO2, consulte [autenticação por hardware](38-hardware-authentication.md).

## Alterar as suas palavras-passe

Uma instalação encriptada tem duas palavras-passe: uma desbloqueia a unidade ao arrancar, a outra serve para o início de sessão e para o `sudo`. A configuração define-as como iguais, e _Update > Password_ no menu do Omarchy (`Super + Space`) altera ambas em conjunto, para que continuem iguais. Pede a palavra-passe atual da unidade, depois a nova, altera a da unidade e depois define a sua palavra-passe de início de sessão para corresponder.

- Numa máquina sem encriptação da unidade, altera apenas a sua palavra-passe de início de sessão.
- Se uma alteração for interrompida, execute novamente _Update > Password_. Pede a palavra-passe que desbloqueia agora a unidade, conclui a alteração e define a sua palavra-passe de início de sessão como essa.
- Para alterar a palavra-passe de outra unidade encriptada, execute `omarchy drive password` num terminal.

## Sudo sem palavra-passe

Por vezes, quer que o `sudo` pare de pedir, na maioria das vezes quando um agente de IA está a fazer um longo período de trabalho no sistema por si. _Setup > Security > Passwordless Sudo_ pergunta durante quanto tempo permitir o acesso: **15 minutos**, **1 Hora**, **1 Dia** ou **Permanentemente**. Um ícone de aviso vermelho aparece ao lado dos outros indicadores na barra superior enquanto o acesso está ativo. Clique nele ou execute novamente o comando para desativar o acesso. Também pode passar o seu próprio número de minutos (de 1 a 1440) com `omarchy security passwordless sudo 30`, ou usar `omarchy security passwordless sudo permanent`.

O acesso temporizado expira automaticamente, incluindo imediatamente após retomar de uma suspensão que ultrapassou o prazo. Reiniciar o computador termina-o mais cedo. O acesso permanente sobrevive a reinícios e permanece ativado até o desativar.

Uma atualização do Omarchy pode terminar o acesso temporizado mais cedo. E se o comando reportar um erro de autorização ou de limpeza, resolva-o antes de tentar novamente: um erro não significa que o acesso sem palavra-passe esteja desativado.

Seja lúcido quanto a isto: enquanto está ativado, qualquer coisa em execução como o seu utilizador pode fazer tudo como root sem lhe ser pedido. É exatamente esse o objetivo, e é também exatamente esse o risco.

## Início de sessão sem palavra-passe

Algumas máquinas têm de arrancar sem ninguém presente para introduzir a palavra-passe do disco: uma máquina remota, um servidor doméstico ou uma que entregou a um agente. _Setup > Security > Passwordless Login_ coloca na imagem de arranque uma chave que desbloqueia o disco, para que a máquina arranque diretamente para o seu ambiente de trabalho, para o **Próximo arranque**, os **Próximos 3 arranques** ou **Sempre**. Ao acordar do modo de suspensão também deixa de pedir a sua palavra-passe. Execute-o novamente para o desativar, o que remove a chave do disco.

Enquanto está ativado, a encriptação já não protege a máquina contra alguém que a leve: a chave viaja com ela. Ative-o apenas durante o tempo de que precisa. (Para instalações sem intervenção dessas máquinas, consulte [instalações não assistidas](06-unattended-installs.md).)

## Chaves SSH

Qualquer computador com um TPM, o chip de segurança integrado na maioria dos portáteis desde 2016, pode ter uma chave SSH própria, associada a esse chip. Nunca se copia nenhum segredo entre os seus computadores, e perder um portátil significa remover uma chave. Execute `omarchy security ssh key` para ver a chave pública deste computador. Da primeira vez, cria uma.

A chave funciona sem frase-passe nem pedido, e o seu ficheiro é inútil em qualquer outra máquina, por isso não pode ser copiado e usado noutro local. Um programa em execução como o seu utilizador neste computador pode ainda usá-la enquanto está em execução. As chaves TPM são ECDSA, não Ed25519, o que tanto o GitHub como o OpenSSH aceitam.

Um computador sem um TPM, como um Mac com Apple Silicon, não recebe nenhuma chave do Omarchy. Traga a sua, com uma frase-passe.

Para usar a chave entre os seus computadores, inicie sessão com `gh auth login` para mostrar Publish e Revoke no menu SSH.

1. Escolha _Setup > Security > SSH > Publish SSH Key to GitHub_ em cada computador, ou execute `omarchy security ssh publish`. Cria a chave se ainda não existir uma, copia-a e abre a página do GitHub para a adicionar. Dê-lhe como título o nome do computador, para conseguir distingui-las. É também isso que lhe permite fazer `git push` através de SSH.
2. Num computador no qual quer iniciar sessão, escolha _Setup > Security > SSH > Allow SSH Logins_ e escolha obter as suas chaves a partir do GitHub.
3. Quando adiciona ou retira um computador, escolha _Setup > Security > SSH > Sync SSH Keys from GitHub_ (ou execute `omarchy security ssh sync`) naqueles em que inicia sessão. Adiciona as chaves publicadas desde então e remove as que eliminou do GitHub. As chaves que adicionou manualmente são deixadas intactas. Cada conta fica associada ao respetivo ID de conta do GitHub, por isso, se alguém um dia ficar com o seu nome de utilizador, a sincronização recusa, em vez de deixar entrar as chaves dessa pessoa. Depois de mudar o nome da sua própria conta, sincronize o novo nome.

Para retirar um computador, ou cortar o acesso a um que perdeu, escolha _Setup > Security > SSH > Revoke SSH Key on GitHub_ (ou execute `omarchy security ssh revoke`). Abre a página do GitHub com as suas chaves e mostra a impressão digital deste computador, para poder eliminar a certa, e depois sincronize como no passo 3. Se eliminar a última chave da sua conta do GitHub, a sincronização recusa, em vez de o deixar bloqueado fora, por isso remova manualmente a sua linha `github:` de `~/.ssh/authorized_keys`.

Se todas as chaves de uma conta sincronizada já tiverem restrições SSH locais, a sincronização regista o respetivo ID de conta do GitHub num comentário `# omarchy-ssh-sync` em `~/.ssh/authorized_keys`. Remova esse comentário para parar de sincronizar, mantendo as suas chaves restritas.

O GitHub remove chaves que não tenham sido usadas com ele durante um ano. Um computador que só alguma vez inicie sessão nos seus outros computadores vai desaparecer dessa forma, e a sincronização seguinte remove o seu acesso.

## Agente SSH

Num computador com um TPM, o Omarchy executa um agente SSH de imediato: o agente TPM, que guarda a chave deste computador. As outras chaves que adicionar com `ssh-add` vão para o próprio agente do OpenSSH por trás dele, por isso um único agente serve ambos, e introduz a frase-passe de uma chave uma vez por início de sessão.

Se configurou anteriormente o agente gcr mais antigo, o Omarchy deixou-o intacto. Escolha _Setup > Security > SSH > Switch SSH to TPM_ para mudar, e depois termine sessão e volte a iniciá-la. Cria a chave deste computador e, se `~/.ssh/config` enviar o ssh para o gcr, aponta essa linha para o agente TPM e mantém o ficheiro antigo como `~/.ssh/config.bak`. Execute `ssh-add path/to/private-key` após cada início de sessão para desbloquear uma chave que o gcr costumava desbloquear a partir do seu chaveiro.

Se usa o 1Password para SSH, a sua linha `IdentityAgent` em `~/.ssh/config` envia o ssh para além da chave deste computador, e `omarchy security ssh key` diz-lhe isso. Remova essa linha para usar a chave TPM, ou mantenha ambas: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` mostra como permitir que o agente TPM também aceda às chaves do 1Password.

## A firewall

A firewall está ativada por predefinição e bloqueia todo o tráfego de entrada, com algumas exceções:

| Permitido de entrada | Porquê |
| --- | --- |
| Porta 53317 | Partilha de ficheiros com o [LocalSend](https://localsend.org/) |
| Multicast DNS (porta 5353) | Permite que impressoras e outros dispositivos na sua rede se encontrem entre si. Também anuncia o nome do seu computador aí. |
| Ping, DHCP e descoberta UPnP | As permissões padrão do UFW, incluindo obter um endereço a partir do seu router |
| Consultas DNS a partir de contentores Docker | Aceites apenas no endereço de ponte do Docker (172.17.0.1), o resolvedor do próprio computador, a partir dos intervalos de endereços privados que o Docker atribui aos seus contentores |

Duas outras coisas estão bloqueadas que talvez esperasse que estivessem abertas:

- **O SSH está desativado** até o ativar através de _Setup > Security > SSH > Allow SSH Logins_, que autoriza a sua chave SSH, desativa os inícios de sessão por palavra-passe e só depois abre a porta 22 (com limite de ritmo contra força bruta). _Stop SSH Logins_ no mesmo menu desativa-o novamente.
- **O Docker não pode abrir portas para o mundo por acidente.** O Omarchy usa a configuração [ufw-docker](https://github.com/chaifeng/ufw-docker) para impedir que os seus contentores fiquem expostos.

## De onde vem o seu software

Por predefinição, o Omarchy depende apenas de pacotes dos repositórios core/extra/multilib do próprio Arch (os do Arch Linux ARM em máquinas ARM) e do seu próprio Omarchy Package Repository. Pode instalar software a partir do AUR, mas a instalação base não o faz. Apenas algumas instalações opcionais, como os browsers de terceiros, recorrem ao AUR.

A infraestrutura de distribuição do Omarchy (as ISO, os pacotes do Omarchy, o mirror do Arch) está alojada na CDN da Cloudflare, por trás da sua proteção contra DDoS, o que a mantém disponível. Tudo está assinado, consulte [chaves de assinatura](#signing-keys).

## Entregar uma máquina que já usou

Se vai entregar a sua máquina a outra pessoa, não tem de a reinstalar. Execute _Remove > Factory Reset_ no menu do Omarchy, escreva `reset` para confirmar, introduza a sua palavra-passe de encriptação da unidade se lhe for pedido, e reinicie.

Isso apaga todas as contas de utilizador e tudo em `/home`, descarta todos os pacotes e alterações ao sistema que fez desde a instalação, e limpa a identidade da máquina: ligações de rede, chaves de host, tudo. O que volta a arrancar é o assistente de configuração do primeiro arranque, pronto para o novo proprietário introduzir o seu próprio nome e uma palavra-passe, que também desbloqueia a unidade se esta estiver encriptada.

Três coisas a saber primeiro:

- Funciona ao restaurar o [snapshot](48-system-snapshots.md) de referência que o instalador cria, por isso só está disponível em máquinas instaladas a partir da ISO do Omarchy.
- A reposição de fábrica não é uma eliminação segura. Numa unidade não encriptada elimina os seus ficheiros e, numa encriptada, altera a palavra-passe sem voltar a encriptar o que lá estava. Se os dados eram sensíveis, use o procedimento de eliminação segura do fabricante da unidade antes de reinstalar e entregar a máquina.
- Se ativou o Secure Boot, [desative-o](#turn-off-secure-boot) antes da reposição. Uma máquina que foi mudada para systemd-boot para o Secure Boot volta ao seu bootloader original, para que o próximo proprietário configure o Secure Boot desde o início.

## Chaves de Assinatura

Todas as ISO e pacotes do Omarchy estão assinados, para poder verificar que o que descarregou é o que o Omarchy publicou. A chave pública para todas as assinaturas de ISO e pacotes do repositório do Omarchy é `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verificar em openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). O pacote `omarchy/omarchy-keyring` também a contém, e é assim que qualquer futura alteração de chave chega à sua máquina.

Pode encontrar a assinatura de qualquer lançamento de ISO ao adicionar `.sig` ao seu URL, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ou `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. As ISO da edição da China começam antes com `omarchy-cn`, como `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

O Secure Boot faz com que o seu computador verifique se o bootloader (o pequeno programa que inicia o Omarchy) e o kernel estão assinados antes de os iniciar, para que nada adulterado possa ser carregado no arranque. Não precisa dele para o uso quotidiano, mas alguns jogos precisam, como o [Fortnite](23-gaming.md#fortnite).

Funciona na maioria dos PC Intel e AMD, e em máquinas UEFI ARM64 com TPM 2.0, ARM SMMU e o kernel ARM64 assinado (`linux-omarchy-efi-signed`, como os portáteis Snapdragon suportados). Não está disponível em Macs, no Raspberry Pi, no Steam Deck, no HP ZBook Ultra G3a 16, nem em máquinas ARM sem TPM 2.0 ou sem gestão de chaves UEFI Secure Boot. O ZBook precisa de uma solução alternativa para a suspensão que entra em conflito com o Secure Boot.

A forma mais fácil de o configurar é _Setup > Security > Secure Boot_ no menu do Omarchy (`Super + Space`), que o guia ao longo da configuração e reabre após cada reinício. Se esse item de menu não estiver lá, o Secure Boot não está disponível nesta instalação. Os passos abaixo são a mesma coisa feita manualmente. Em placas MSI, verifique também a predefinição de firmware no passo 4 de [Ativar o Secure Boot](#turn-on-secure-boot).

Vários passos acontecem nas suas definições UEFI, o ecrã de configuração do firmware que antigamente se chamava BIOS. `systemctl reboot --firmware-setup` reinicia diretamente para lá.

### Antes de começar

Saiba ao que renuncia:

- A hibernação não funciona enquanto o Secure Boot está ativado.
- Alguns snapshots mais antigos não podem ser restaurados.

Depois verifique cada um destes pontos:

- **Windows com BitLocker?** [Suspenda o BitLocker](#windows-and-bitlocker) antes de alterar qualquer coisa nas suas definições UEFI.
- **Atualizado?** Execute `omarchy update` e reinicie se lhe for pedido.
- **TPM 2.0 e IOMMU ativados?** Nas suas definições UEFI, ative o **TPM 2.0**, o chip de segurança do seu computador (muitas vezes chamado Intel PTT ou AMD fTPM), e o **IOMMU**, que delimita o que os dispositivos podem alcançar na memória (Intel VT-d ou AMD-Vi).
- **Consegue limpar as chaves do Secure Boot?** As suas definições UEFI têm de o permitir. Alguns portáteis, como muitos Razer Blades, não o permitem e ainda não podem usar o Secure Boot.
- **Ainda no Limine com um disco MBR?** Antes de o Omarchy poder mudar para systemd-boot para o Secure Boot, o disco que contém a sua partição de sistema EFI tem de usar GPT. A mudança para antes de fazer alterações se encontrar MBR (`dos`).
- **Qual o bootloader?** Execute `omarchy boot backend`. Se disser `limine`, tem de usar o menu em vez dos passos abaixo, porque primeiro muda o seu computador para systemd-boot, o bootloader de que o Secure Boot precisa. Isso demora dois reinícios e não pode ser anulado. A mudança elimina os seus snapshots mais antigos e o Windows pode desaparecer do menu de arranque, por isso certifique-se de que o próprio menu de arranque do seu computador consegue iniciar o Windows antes de começar.

### Ativar o Secure Boot

1. Verifique se o seu computador está pronto.

   ```bash
   sudo omarchy boot secure --check
   ```

   Se não imprimir nada, está pronto. Se reportar um problema, corrija-o (consulte [Resolução de problemas](#troubleshooting)) e execute novamente a verificação.

2. Se já configurou o Omarchy Secure Boot e manteve as suas chaves, ou se gere as suas chaves com `sbctl`, avance para o passo 3. Se depende de outras chaves personalizadas do Secure Boot, pare aqui e confirme com quem gere essas chaves. Limpá-las pode impedir outro sistema operativo de arrancar. Caso contrário, reinicie para as suas definições UEFI com `systemctl reboot --firmware-setup`, limpe todas as chaves do Secure Boot como mostrado na tabela abaixo, depois guarde e saia.

3. De volta ao Omarchy, inscreva as chaves do Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   No Snapdragon X2 HP OmniBook Ultra 14, reinicie diretamente para as definições UEFI com `systemctl reboot --firmware-setup` e defina **Secure Boot** como **Enabled** antes de arrancar o Omarchy. No primeiro arranque imediatamente após **Clear All Secure Boot Keys**, o firmware HP pode apagar uma vez as chaves recém-inscritas (mesmo ao entrar diretamente na UEFI); se a UEFI ainda mostrar **Platform Key: Not Enrolled**, saia sem guardar, inscreva novamente mais uma vez e depois ative o **Secure Boot** na UEFI. Noutros modelos, reinicie normalmente.

4. A maioria dos computadores ativa o Secure Boot por si própria depois disto. Se o seu não o fizer, ative-o nas suas definições UEFI. Em placas ASUS, defina também **OS Type** como **Windows UEFI Mode**.

   Em placas MSI, se as suas definições UEFI tiverem uma opção **Secure Boot Preset**, certifique-se de que está definida como **Maximum Security**, mesmo que o Secure Boot se tenha ativado automaticamente. Faça isto antes de retomar o BitLocker, se o suspendeu. A predefinição **Hardware/OS Compatibility** pode permitir componentes de arranque que falham nas verificações de assinatura.

5. Verifique se está a funcionar. Todas as linhas devem indicar `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Se suspendeu o BitLocker, arranque no Windows e [volte a ativá-lo](#windows-and-bitlocker).

### Limpar as chaves do Secure Boot

Escolha a opção que limpa **todas** as chaves. Não escolha **Restore Factory Keys**, **Reset All Keys**, nem **Reset BIOS Defaults**. Os nomes dos menus variam entre modelos, por isso consulte o manual do seu computador se não a encontrar.

| Marca | Onde encontrar |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ative o **Custom Mode** e depois **Delete All Keys**. Deixe o Custom Mode ativado. Em modelos com um menu _Security_ InsydeH2O (como o XPS 13 DX13260), defina **Secure Boot** como **Enabled**, **Select Secure Mode** como **Audit Mode** e depois, em _Expert Key Management_, ative o **Custom Mode** e defina **Delete all Keys** como **YES**; aceite qualquer código de confirmação mostrado no reinício. Consulte [Resolução de problemas](#troubleshooting). Se depois o ecrã ficar preto no arranque num desktop com uma placa gráfica, ligue o monitor à placa-mãe em vez disso. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Em alguns modelos, o **Reset to Setup Mode** não as limpa todas. |
| **ASUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** como **Custom** e depois _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: defina **Secure Boot Mode** como **Custom**, desative **Provision Factory Default Keys** e depois _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** como **Custom** e depois _Key Management > Reset to Setup Mode_. Responda não se oferecer **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: defina **Secure Boot Mode** como **Custom** e depois _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ou _Boot Options_ no OmniBook): **Clear All Secure Boot Keys**, depois confirme quando reiniciar. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Deixe **Enforce Secure Boot** ativado. |

### Windows e BitLocker

O BitLocker é a encriptação de disco do Windows e pode exigir a sua chave de recuperação quando a configuração de arranque muda. Por isso, se também usa o Windows com BitLocker, suspenda-o enquanto configura o Secure Boot. (Suspender chega aqui. Instalar o Omarchy ao lado do Windows é diferente: para isso, o BitLocker tem de ser [totalmente desativado](04-dual-boot-install.md#bitlocker).)

Primeiro, guarde a sua chave de recuperação de 48 dígitos num local que não seja este computador. Depois, antes de alterar quaisquer definições UEFI, abra um terminal como administrador no Windows e execute:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quando estiver pronto para voltar a ativar o BitLocker, inicie o Windows a partir do próprio menu de arranque do seu computador e execute isto num terminal de administrador.

```powershell
manage-bde -protectors -enable C:
```

### Desativar o Secure Boot

1. Se usa o Windows com BitLocker, [suspenda-o](#windows-and-bitlocker) primeiro.
2. Reinicie para as suas definições UEFI com `systemctl reboot --firmware-setup` e defina **Secure Boot** como **Disabled**.
3. De volta ao Omarchy, execute:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Se suspendeu o BitLocker, arranque no Windows e [volte a ativá-lo](#windows-and-bitlocker).

### Resolução de problemas

| Problema | Correção |
|---|---|
| A verificação menciona módulos DKMS | Os módulos DKMS são drivers que o seu computador construiu por si próprio, e o Secure Boot não os pode carregar. Remova o pacote `-dkms` que indica e a sua pasta restante em `/var/lib/dkms`, ou substitua-o pela versão assinada do Omarchy, como `linux-omarchy-nvidia-open` para `nvidia-open-dkms`. Para comandos da Xbox, execute `omarchy install gaming xbox-controllers`. Os drivers assinados precisam de que `linux-omarchy` seja o seu único kernel e que não seja retido nas atualizações. |
| Falta o TPM 2.0 | Ative o **TPM 2.0** (Intel PTT ou AMD fTPM) nas suas definições UEFI. Se existir uma definição de banco PCR, escolha **SHA-256**. |
| O IOMMU não está disponível | Ative o **Intel VT-d** ou o **AMD-Vi** nas suas definições UEFI. |
| `iommu.passthrough=0 missing or overridden` | Execute `sudo omarchy boot rebuild` e reinicie. |
| Um erro de chave `immutable` durante a inscrição | O seu firmware pode ter limpado apenas uma chave. Se está a configurar com chaves novas, use a opção que limpa **todas** as chaves do Secure Boot. |
| A configuração continua a pedir-lhe para limpar as chaves, ou a UEFI oferece apenas o **Audit Mode** | No firmware Dell afetado, limpe todas as chaves do Secure Boot e selecione **Audit Mode** na UEFI. No firmware InsydeH2O do XPS 13 DX13260 (separador _Security_), defina **Secure Boot** como **Enabled**, **Select Secure Mode** como **Audit Mode** e depois, em _Expert Key Management_, defina **Custom Mode** como **Enabled** e **Delete all Keys** como **YES**, e aceite o código de confirmação mostrado no reinício. A imposição do Secure Boot permanece desativada enquanto o firmware está em Audit Mode. Arranque o Omarchy e abra _Setup > Security > Secure Boot_. Escolha **Re-enroll Secure Boot keys** se for oferecido, depois confirme **Enable Secure Boot now?** e siga as instruções de reinício do assistente. |
| `SecureBoot=0` após reiniciar | Ative o **Secure Boot** nas suas definições UEFI. Em placas ASUS, defina também **OS Type** como **Windows UEFI Mode**. |
| Um erro `extra signature` | Outra ferramenta, como `sbctl sign`, voltou a assinar os ficheiros de arranque do Omarchy. Execute `sudo omarchy boot secure status` e use `sudo sbctl remove-file <path>` para cada caminho listado na linha `sbctl tracking`. Se o erro indicar o kernel, reinstale-o com `sudo pacman -S linux-omarchy`. Se indicar o loader, execute `sudo pacman -S systemd-boot-omarchy-signed`. Depois execute `sudo omarchy boot rebuild`. Não use `sbctl sign` nos ficheiros do Omarchy. |
| A reposição de fábrica ou o restauro de um snapshot recusa-se a executar | [Desative o Secure Boot](#turn-off-secure-boot) primeiro. |
