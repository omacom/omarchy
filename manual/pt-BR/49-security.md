# Segurança

O Omarchy leva a segurança extremamente a sério. Ele foi pensado para ser um sistema operacional que você pode usar para fazer _Trabalho de Verdade_ no _Mundo Real_, onde perder um laptop não pode virar uma emergência de segurança. Direto de fábrica, sem nada para você configurar:

- **A ISO atual do Omarchy criptografa seu sistema e seus arquivos.** Ela usa o LUKS, a criptografia de disco padrão do Linux. Sua senha do disco protege seus arquivos se o seu computador for perdido ou roubado. Instalações mais antigas podem ter sido feitas sem criptografia.
- **O firewall está ativado.** Todo o tráfego de entrada é bloqueado, exceto o pouco que uma rede doméstica precisa. Consulte [o firewall](#the-firewall).
- **As correções de segurança chegam rápido.** O Arch, a distribuição na qual o Omarchy se baseia, é uma distribuição rolling, então a correção para qualquer vulnerabilidade fica disponível assim que é empacotada. Execute `omarchy update` e ela é sua.
- **Seu software vem de uma lista curta de fontes.** Consulte [de onde vem seu software](#where-your-software-comes-from).

O restante deste capítulo é o que você pode mudar: suas senhas, quando a máquina as pede, como passar uma máquina adiante e o Secure Boot. Para login com impressão digital e FIDO2, consulte [autenticação de hardware](38-hardware-authentication.md).

## Como mudar suas senhas

Uma instalação criptografada tem duas senhas: uma desbloqueia a unidade na inicialização, a outra é para login e `sudo`. A configuração deixa as duas iguais, e _Atualizar > Senha_ no menu do Omarchy (`Super + Space`) altera as duas juntas, então elas continuam iguais. Ele pede a senha atual da unidade, depois a nova, altera a da unidade e então define sua senha de login para corresponder a ela.

- Em uma máquina sem criptografia de unidade, ele altera apenas sua senha de login.
- Se uma alteração for interrompida, execute _Atualizar > Senha_ de novo. Ele pede a senha que desbloqueia a unidade agora, conclui a alteração e define sua senha de login como essa senha.
- Para alterar a senha de outra unidade criptografada, execute `omarchy drive password` em um terminal.

## Sudo sem senha

Às vezes você quer que o `sudo` pare de pedir senha, na maioria das vezes quando um agente de IA está fazendo um longo trecho de trabalho no sistema para você. _Configuração > Segurança > Sudo sem senha_ ativa isso, e ele fica ativado, também entre reinicializações, até você desativar. Um ícone de aviso vermelho fica ao lado dos outros indicadores na barra superior o tempo todo. Clique nele, ou execute o comando de novo, para desativar o sudo sem senha. A partir de um terminal, é `omarchy security passwordless sudo`.

Se o comando relatar um erro de autorização ou de limpeza, resolva-o antes de tentar de novo: um erro não significa que o sudo sem senha esteja desativado.

Tenha clareza sobre este aqui: enquanto ele estiver ativado, qualquer coisa em execução como seu usuário pode fazer qualquer coisa como root sem ser questionada. Esse é exatamente o objetivo, e é também exatamente o risco.

## Bloqueio de disco

Em um computador com um chip de segurança TPM 2.0, _Configuração > Segurança > Bloqueio de disco_ vincula seu disco criptografado a este computador. Você ainda digita a mesma senha do disco na inicialização, mas ela só funciona junto com o chip, então quem tirar o disco, ou copiá-lo, não consegue abri-lo só com a senha. Uma nova instalação normalmente ativa isso por conta própria quando o computador oferece suporte, mas deixa desativado em um disco criptografado que você mesmo preparou.

Ativar isso lhe dá uma chave de recuperação, a menos que o disco já tenha uma. Salve-a no seu gerenciador de senhas: ela abre o disco se o chip um dia for redefinido ou substituído. Escolha Bloqueio de disco de novo para desativar, o que você deve fazer antes de mover o disco para outro computador ou substituir a placa-mãe. Em um terminal, `omarchy security tpm` faz o mesmo.

## Login sem senha

Algumas máquinas precisam iniciar sem ninguém lá para digitar a senha do disco: uma máquina remota, um servidor doméstico ou uma que você entregou a um agente. _Configuração > Segurança > Login sem senha_ coloca no boot image uma chave que desbloqueia o disco, então a máquina inicializa direto na sua área de trabalho. Ao despertar do modo de suspensão, ela também para de pedir sua senha. Ele fica ativado, com um ícone de aviso vermelho na barra superior, até você clicar nesse ícone ou executá-lo de novo para desativar, o que remove a chave do disco.

Enquanto ele estiver ativado, a criptografia não protege mais a máquina contra quem a pegar: a chave viaja com ela. Ative-o apenas pelo tempo que você precisar. (Para instalações sem intervenção dessas máquinas, consulte [instalações não assistidas](06-unattended-installs.md).)

## Chaves SSH

Todo computador com um TPM, o chip de segurança incorporado à maioria dos laptops desde 2016, pode ter uma chave SSH própria, vinculada a esse chip. Nada secreto é copiado entre seus computadores, e perder um laptop significa remover uma chave. Execute `omarchy security ssh key` para ver a chave pública deste computador. Na primeira vez, ele cria uma.

A chave funciona sem passphrase nem prompt, e o arquivo dela é inútil em qualquer outra máquina, então ela não pode ser copiada e usada em outro lugar. Um programa em execução como você neste computador ainda pode usá-la enquanto estiver em execução. Chaves TPM são ECDSA, não Ed25519, que tanto o GitHub quanto o OpenSSH aceitam.

Um computador sem TPM, como um Mac com Apple Silicon, não recebe uma chave do Omarchy. Traga a sua, com uma passphrase.

Para usar a chave entre seus computadores, faça login com `gh auth login` para mostrar Publicar e Revogar no menu SSH.

1. Escolha _Configuração > Segurança > SSH > Publicar chave no GitHub_ em cada computador, ou execute `omarchy security ssh publish`. Ele cria a chave se ainda não houver uma, copia a chave e abre a página do GitHub para adicioná-la. Dê a ela como título o nome do computador, para você poder diferenciá-los. É isso também que permite a você fazer `git push` via SSH.
2. Em um computador no qual você quer fazer login, escolha _Configuração > Segurança > SSH > Permitir logins_ e opte por obter suas chaves do GitHub.
3. Quando você adicionar ou aposentar um computador, escolha _Configuração > Segurança > SSH > Sincronizar chaves do GitHub_ (ou execute `omarchy security ssh sync`) naqueles nos quais você faz login. Ele adiciona as chaves publicadas desde então e remove aquelas que você excluiu do GitHub. Chaves que você adicionou manualmente são deixadas em paz. Cada conta fica vinculada ao seu ID de conta do GitHub, então, se outra pessoa um dia assumir seu nome de usuário, a sincronização se recusa a continuar em vez de deixar as chaves dela entrarem. Depois de renomear sua própria conta, sincronize o novo nome.

Para aposentar um computador, ou cortar o acesso de um que você perdeu, escolha _Configuração > Segurança > SSH > Revogar chave no GitHub_ (ou execute `omarchy security ssh revoke`). Ele abre a página do GitHub com suas chaves e mostra a fingerprint deste computador, para você poder excluir a certa, e então sincronize como no passo 3. Se você excluir a última chave da sua conta do GitHub, a sincronização se recusa a continuar em vez de deixar você sem acesso, então remova a linha `github:` dela de `~/.ssh/authorized_keys` manualmente.

Se todas as chaves de uma conta sincronizada já tiverem restrições SSH locais, a sincronização registra o ID de conta do GitHub dela em um comentário `# omarchy-ssh-sync` em `~/.ssh/authorized_keys`. Remova esse comentário para parar de sincronizar mantendo suas chaves restritas.

O GitHub remove chaves que não foram usadas com ele por um ano. Um computador que só faz login nos seus outros computadores vai sumir dessa forma, e a próxima sincronização remove o acesso dele.

## Agente SSH

Em um computador com um TPM, o Omarchy executa um agente SSH direto de fábrica: o agente TPM, que guarda a chave deste computador. Outras chaves que você adiciona com `ssh-add` vão para o próprio agente do OpenSSH por trás dele, então um único agente atende aos dois, e você digita a passphrase de uma chave uma vez por login.

Se você configurou o agente gcr mais antigo antes, o Omarchy o deixou em paz. Escolha _Configuração > Segurança > SSH > Mudar para TPM_ para fazer a mudança, e então saia e entre novamente. Ele cria a chave deste computador e, se `~/.ssh/config` envia o ssh para o gcr, ele aponta essa linha para o agente TPM e mantém o arquivo antigo como `~/.ssh/config.bak`. Execute `ssh-add path/to/private-key` depois de cada login para desbloquear uma chave que o gcr costumava desbloquear do seu keyring.

Se você usa o 1Password para SSH, a linha `IdentityAgent` dele em `~/.ssh/config` envia o ssh sem passar pela chave deste computador, e `omarchy security ssh key` avisa isso. Remova essa linha para usar a chave TPM, ou mantenha os dois: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` mostra como deixar o agente TPM alcançar as chaves do 1Password também.

## O firewall

O firewall vem ativado por padrão e bloqueia todo o tráfego de entrada, com algumas exceções:

| Permitido entrar | Por quê |
| --- | --- |
| Porta 53317 | Compartilhamento de arquivos com o [LocalSend](https://localsend.org/) |
| Multicast DNS (porta 5353) | Permite que impressoras e outros dispositivos na sua rede se encontrem. Ele também anuncia o nome do seu computador ali. |
| Ping, DHCP e descoberta UPnP | As permissões padrão do UFW, incluindo obter um endereço do seu roteador |
| Consultas DNS de contêineres Docker | Aceitas apenas no endereço da bridge do Docker (172.17.0.1), o resolvedor do próprio computador, a partir das faixas de endereços privados que o Docker dá aos seus contêineres |

Mais duas coisas estão bloqueadas que você talvez esperasse que estivessem abertas:

- **O SSH está desativado** até você ativá-lo via _Configuração > Segurança > SSH > Permitir logins_, que autoriza sua chave SSH, desativa logins com senha e só então abre a porta 22 (com limite de taxa contra força bruta). _Interromper logins_ no mesmo menu desativa de novo.
- **O Docker não consegue abrir portas para o mundo por acidente.** O Omarchy usa a configuração [ufw-docker](https://github.com/chaifeng/ufw-docker) para impedir que seus contêineres fiquem expostos.

## De onde vem seu software

Por padrão, o Omarchy só depende de pacotes dos repositórios core/extra/multilib do próprio Arch (os do Arch Linux ARM em máquinas ARM) e do seu próprio Omarchy Package Repository. Você pode instalar software do AUR, mas a instalação base não faz isso. Apenas algumas instalações opcionais, como os navegadores de terceiros, baixam do AUR.

A infraestrutura de distribuição do Omarchy (as ISOs, os pacotes do Omarchy, o mirror do Arch) fica hospedada na CDN da Cloudflare, atrás da sua proteção contra DDoS, o que a mantém disponível. Tudo é assinado, consulte [chaves de assinatura](#signing-keys).

## Como passar adiante uma máquina que você já usou

Se você vai entregar sua máquina para outra pessoa, não precisa reinstalá-la. Execute _Remover > Redefinição de fábrica_ no menu do Omarchy, digite `reset` para confirmar, insira sua senha de criptografia da unidade se ela for pedida e reinicie.

Isso apaga todas as contas de usuário e tudo em `/home`, joga fora todos os pacotes e alterações no sistema que você fez desde a instalação e limpa a identidade da máquina: conexões de rede, chaves de host e tudo mais. O que volta é o assistente de configuração da primeira inicialização, pronto para o novo dono inserir o próprio nome e uma senha, que também desbloqueia a unidade se ela for criptografada.

Três coisas para saber antes:

- Ele funciona restaurando o [snapshot](48-system-snapshots.md) de referência que o instalador cria, então só está disponível em máquinas instaladas a partir da ISO do Omarchy.
- A redefinição de fábrica não é um apagamento seguro. Em uma unidade sem criptografia, ela exclui seus arquivos e, em uma criptografada, ela altera a senha sem criptografar novamente o que estava lá. Se os dados eram sensíveis, use o procedimento de apagamento seguro do fabricante da unidade antes de reinstalar e entregar a máquina.
- Se você ativou o Secure Boot, [desative-o](#turn-off-secure-boot) antes da redefinição. Uma máquina que foi movida para o systemd-boot para o Secure Boot volta ao seu bootloader original, então o próximo dono configura o Secure Boot do início.

## Chaves de assinatura

Toda ISO e todo pacote do Omarchy são assinados, então você pode verificar se o que baixou é o que o Omarchy publicou. A chave pública para todas as assinaturas de ISO e pacotes do repositório do Omarchy é `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifique em openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). O pacote `omarchy/omarchy-keyring` também a contém, e é assim que qualquer mudança futura de chave chega à sua máquina.

Você pode encontrar a assinatura de qualquer lançamento de ISO adicionando `.sig` à URL dele, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ou `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. As ISOs da edição da China começam com `omarchy-cn`, como `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

O Secure Boot faz seu computador verificar se o bootloader (o pequeno programa que inicia o Omarchy) e o kernel estão assinados antes de iniciá-los, então nada adulterado pode ser carregado na inicialização. Você não precisa dele para o uso diário, mas alguns jogos precisam, como o [Fortnite](23-gaming.md#fortnite).

Ele funciona na maioria dos PCs Intel e AMD, e em máquinas UEFI ARM64 com TPM 2.0, ARM SMMU e o kernel ARM64 assinado (`linux-omarchy-efi-signed`, como laptops Snapdragon compatíveis). Ele não está disponível em Macs, no Raspberry Pi, no Steam Deck ou em máquinas ARM sem TPM 2.0 ou sem gerenciamento de chaves do UEFI Secure Boot.

A maneira mais fácil de configurá-lo é _Configuração > Segurança > Secure Boot_ no menu do Omarchy (`Super + Space`), que guia você pela configuração e reabre depois de cada reinicialização. Se esse item do menu não estiver lá, o Secure Boot não está disponível nesta instalação. Os passos abaixo são a mesma coisa feita manualmente. Em placas MSI, verifique também a predefinição de firmware no passo 4 de [Como ativar o Secure Boot](#turn-on-secure-boot).

Vários passos acontecem nas suas configurações UEFI, a tela de configuração do firmware que costumava ser chamada de BIOS. `systemctl reboot --firmware-setup` reinicia direto nela.

### Antes de começar

Saiba ao que você está renunciando:

- A hibernação não funciona enquanto o Secure Boot estiver ativado.
- Alguns snapshots mais antigos não podem ser restaurados.

Então verifique cada um destes itens:

- **Windows com BitLocker?** [Suspenda o BitLocker](#windows-and-bitlocker) antes de mudar qualquer coisa nas suas configurações UEFI.
- **Atualizado?** Execute `omarchy update` e reinicie se ele pedir.
- **TPM 2.0 e IOMMU ativados?** Nas suas configurações UEFI, ative o **TPM 2.0**, o chip de segurança no seu computador (muitas vezes chamado de Intel PTT ou AMD fTPM), e o **IOMMU**, que delimita o que os dispositivos podem alcançar na memória (Intel VT-d ou AMD-Vi).
- **Você consegue apagar as chaves do Secure Boot?** Suas configurações UEFI precisam permitir. Alguns laptops, como muitos Razer Blades, não permitem e ainda não podem usar o Secure Boot.
- **Ainda está no Limine com um disco MBR?** Antes que o Omarchy possa mudar para o systemd-boot para o Secure Boot, o disco que contém sua partição de sistema EFI precisa usar GPT. A mudança para antes de fazer alterações se encontrar MBR (`dos`).
- **Qual bootloader?** Execute `omarchy boot backend`. Se ele disser `limine`, você precisa usar o menu em vez dos passos abaixo, porque ele primeiro move seu computador para o systemd-boot, o bootloader de que o Secure Boot precisa. Isso leva duas reinicializações e não pode ser desfeito. A mudança exclui seus snapshots mais antigos, e o Windows pode sumir do menu de inicialização, então garanta que o menu de inicialização do próprio computador consegue iniciar o Windows antes de você começar.

### Como ativar o Secure Boot

1. Verifique se o seu computador está pronto.

   ```bash
   sudo omarchy boot secure --check
   ```

   Se ele não imprimir nada, você está pronto. Se ele relatar um problema, corrija-o (consulte [Solução de problemas](#troubleshooting)) e execute a verificação de novo.

2. Se você já configurou o Omarchy Secure Boot e manteve as chaves dele, ou se gerencia suas chaves com o `sbctl`, pule para o passo 3. Se você depende de outras chaves personalizadas do Secure Boot, pare aqui e verifique com quem gerencia essas chaves. Apagá-las pode impedir outro sistema operacional de inicializar. Caso contrário, reinicie nas suas configurações UEFI com `systemctl reboot --firmware-setup`, apague todas as chaves do Secure Boot como mostrado na tabela abaixo, e então salve e saia.

3. De volta ao Omarchy, registre as chaves do Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   No Snapdragon X2 HP OmniBook Ultra 14, reinicie direto nas configurações UEFI com `systemctl reboot --firmware-setup` e defina o **Secure Boot** como **Enabled** antes de inicializar o Omarchy. Na primeira inicialização imediatamente depois de **Clear All Secure Boot Keys**, o firmware da HP pode apagar uma vez as chaves recém-registradas (mesmo ao entrar na UEFI diretamente); se a UEFI ainda mostrar **Platform Key: Not Enrolled**, saia sem salvar, registre de novo mais uma vez e então ative o **Secure Boot** na UEFI. Em outros modelos, reinicie normalmente.

4. A maioria dos computadores ativa o Secure Boot por conta própria depois disso. Se o seu não ativar, ative-o nas suas configurações UEFI. Em placas ASUS, defina também **OS Type** como **Windows UEFI Mode**.

   Em placas MSI, se suas configurações UEFI tiverem uma opção **Secure Boot Preset**, garanta que ela esteja definida como **Maximum Security**, mesmo se o Secure Boot tiver sido ativado automaticamente. Faça isso antes de retomar o BitLocker se você o suspendeu. A predefinição **Hardware/OS Compatibility** pode permitir componentes de inicialização que falham nas verificações de assinatura.

5. Verifique se está funcionando. Todas as linhas devem dizer `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Se você suspendeu o BitLocker, inicialize no Windows e [ative-o de novo](#windows-and-bitlocker).

### Como apagar as chaves do Secure Boot

Escolha a opção que apaga **todas** as chaves. Não escolha **Restore Factory Keys**, **Reset All Keys** nem **Reset BIOS Defaults**. Os nomes dos menus variam entre modelos, então verifique o manual do seu computador se não conseguir encontrá-la.

| Marca | Onde encontrá-la |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ative o **Custom Mode**, depois **Delete All Keys**. Mantenha o Custom Mode ativado. Em modelos com um menu _Security_ InsydeH2O (como o XPS 13 DX13260), defina o **Secure Boot** como **Enabled**, **Select Secure Mode** como **Audit Mode**, e então, em _Expert Key Management_, ative o **Custom Mode** e defina **Delete all Keys** como **YES**; aceite qualquer código de confirmação mostrado na reinicialização. Consulte [Solução de problemas](#troubleshooting). Se a tela ficar preta na inicialização depois disso em um desktop com uma placa de vídeo, conecte o monitor na placa-mãe. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Em alguns modelos, **Reset to Setup Mode** não apaga todas elas. |
| **ASUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** como **Custom**, depois _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: defina **Secure Boot Mode** como **Custom**, desative **Provision Factory Default Keys**, depois _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** como **Custom**, depois _Key Management > Reset to Setup Mode_. Responda não se ele oferecer **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: defina **Secure Boot Mode** como **Custom**, depois _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ou _Boot Options_ no OmniBook): **Clear All Secure Boot Keys**, e então confirme quando reiniciar. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Mantenha o **Enforce Secure Boot** ativado. |

### Windows e BitLocker

O BitLocker é a criptografia de disco do Windows, e ele pode exigir sua chave de recuperação quando a configuração de inicialização muda. Então, se você também usa o Windows com BitLocker, suspenda-o enquanto configura o Secure Boot. (Suspender é suficiente aqui. Instalar o Omarchy ao lado do Windows é diferente: para isso, o BitLocker precisa ser [completamente desativado](04-dual-boot-install.md#bitlocker).)

Primeiro, salve sua chave de recuperação de 48 dígitos em algum lugar fora deste computador. Então, antes de mudar qualquer configuração UEFI, abra um terminal como administrador no Windows e execute:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quando você estiver pronto para ativar o BitLocker de novo, inicie o Windows a partir do menu de inicialização do seu próprio computador e execute isto em um terminal de administrador.

```powershell
manage-bde -protectors -enable C:
```

### Como desativar o Secure Boot

1. Se você usa o Windows com BitLocker, [suspenda-o](#windows-and-bitlocker) primeiro.
2. Reinicie nas suas configurações UEFI com `systemctl reboot --firmware-setup` e defina o **Secure Boot** como **Disabled**.
3. De volta ao Omarchy, execute:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Se você suspendeu o BitLocker, inicialize no Windows e [ative-o de novo](#windows-and-bitlocker).

### Solução de problemas

| Problema | Correção |
|---|---|
| A verificação menciona módulos DKMS | Módulos DKMS são drivers que seu computador criou sozinho, e o Secure Boot não consegue carregá-los. Remova o pacote `-dkms` que ele nomeia e a pasta restante dele em `/var/lib/dkms`, ou substitua-o pela versão assinada do Omarchy, como `linux-omarchy-nvidia-open` para `nvidia-open-dkms`. Para controles do Xbox, execute `omarchy install gaming xbox-controllers`. Drivers assinados precisam que o `linux-omarchy` seja seu único kernel, e que ele não fique retido sem atualizações. |
| O TPM 2.0 está faltando | Ative o **TPM 2.0** (Intel PTT ou AMD fTPM) nas suas configurações UEFI. Se houver uma configuração de banco PCR, escolha **SHA-256**. |
| O IOMMU não está disponível | Ative o **Intel VT-d** ou o **AMD-Vi** nas suas configurações UEFI. |
| `iommu.passthrough=0 missing or overridden` | Execute `sudo omarchy boot rebuild` e reinicie. |
| Um erro de chave `immutable` durante o registro | Seu firmware pode ter apagado apenas uma chave. Se você está configurando com chaves novas, use a opção que apaga **todas** as chaves do Secure Boot. |
| A configuração continua pedindo para você apagar as chaves, ou a UEFI só oferece o **Audit Mode** | Em firmwares Dell afetados, apague todas as chaves do Secure Boot e selecione **Audit Mode** na UEFI. No firmware InsydeH2O do XPS 13 DX13260 (guia _Security_), defina o **Secure Boot** como **Enabled**, **Select Secure Mode** como **Audit Mode**, e então, em _Expert Key Management_, defina **Custom Mode** como **Enabled** e **Delete all Keys** como **YES**, e aceite o código de confirmação mostrado na reinicialização. A imposição do Secure Boot continua desativada enquanto o firmware estiver no Audit Mode. Inicialize o Omarchy e abra _Configuração > Segurança > Secure Boot_. Escolha **Re-enroll Secure Boot keys** se for oferecido, e então confirme **Enable Secure Boot now?** e siga as instruções de reinicialização do assistente. |
| `SecureBoot=0` depois de reiniciar | Ative o **Secure Boot** nas suas configurações UEFI. Em placas ASUS, defina também **OS Type** como **Windows UEFI Mode**. |
| Um erro de `extra signature` | Outra ferramenta, como o `sbctl sign`, assinou de novo os arquivos de inicialização do Omarchy. Execute `sudo omarchy boot secure status` e use `sudo sbctl remove-file <path>` para cada caminho listado na linha `sbctl tracking`. Se o erro nomear o kernel, reinstale-o com `sudo pacman -S linux-omarchy`. Se ele nomear o loader, execute `sudo pacman -S systemd-boot-omarchy-signed`. Então execute `sudo omarchy boot rebuild`. Não use `sbctl sign` nos arquivos do Omarchy. |
| A redefinição de fábrica ou a restauração de snapshot se recusa a executar | [Desative o Secure Boot](#turn-off-secure-boot) primeiro. |
