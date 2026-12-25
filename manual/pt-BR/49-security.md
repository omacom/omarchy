# Segurança

Omarchy leva segurança extremamente a sério. Isso foi feito para ser um sistema operacional que você pode usar para fazer _Trabalho de Verdade_ no _Mundo Real_, onde perder um laptop não pode levar a uma emergência de segurança. Pronto para usar, sem nada para você configurar:

- **O ISO atual do Omarchy criptografa seu sistema e seus arquivos.** Ele usa LUKS, a criptografia de disco padrão do Linux. Sua senha do disco protege seus arquivos se seu computador for perdido ou roubado. Instalações mais antigas podem ter sido configuradas sem criptografia.
- **O firewall está ativado.** Todo o tráfego de entrada é bloqueado, exceto o pouco que uma rede doméstica precisa. Veja [o firewall](#the-firewall).
- **Correções de segurança chegam rapidamente.** Arch, a distribuição na qual o Omarchy é baseado, é uma distribuição rolling, então uma correção para qualquer vulnerabilidade fica disponível assim que é empacotada. Execute `omarchy update` e você a tem.
- **Seu software vem de uma lista curta de fontes.** Veja [de onde vem seu software](#where-your-software-comes-from).

O restante deste capítulo é o que você pode mudar: suas senhas, quando a máquina as pede, como passar uma máquina adiante e o Secure Boot. Para login com impressão digital e FIDO2, veja [autenticação de hardware](38-hardware-authentication.md).

## Alterando suas senhas

Uma instalação criptografada tem duas senhas: uma desbloqueia a unidade na inicialização, a outra é para login e `sudo`. A configuração faz com que elas sejam iguais, e _Update > Password_ no menu do Omarchy (`Super + Space`) altera as duas juntas, então elas continuam iguais. Ele pede a senha atual da unidade, depois a nova, altera a da unidade e então define sua senha de login para corresponder.

- Em uma máquina sem criptografia de unidade, ele altera apenas sua senha de login.
- Se uma alteração for interrompida, execute _Update > Password_ novamente. Ele pede a senha que desbloqueia a unidade agora, conclui a alteração e define sua senha de login como ela.
- Para alterar a senha de outra unidade criptografada, execute `omarchy drive password` em um terminal.

## sudo sem senha

Às vezes você quer que o `sudo` pare de pedir, na maioria das vezes quando um agente de IA está fazendo um longo trecho de trabalho no sistema para você. _Setup > Security > Passwordless Sudo_ ativa isso, e ele continua ativado, também após reinicializações, até você desativá-lo. Um ícone de aviso vermelho fica ao lado dos outros indicadores na barra superior o tempo todo. Clique nele, ou execute o comando novamente, para desativar o sudo sem senha. Em um terminal, é `omarchy security passwordless sudo`.

Se o comando relatar um erro de autorização ou de limpeza, resolva-o antes de tentar novamente: um erro não significa que o sudo sem senha está desativado.

Tenha os olhos bem abertos quanto a isso: enquanto ele está ativado, qualquer coisa executada como seu usuário pode fazer qualquer coisa como root sem ser perguntada. Esse é todo o objetivo, e esse também é todo o risco.

## Bloqueio de disco

Em um computador com um chip de segurança TPM 2.0, _Setup > Security > Disk Lock_ vincula seu disco criptografado a este computador. Você ainda digita a mesma senha do disco na inicialização, mas ela só funciona junto com o chip, então alguém que retire o disco, ou o copie, não pode abri-lo só com a senha. Uma nova instalação normalmente ativa isso por conta própria quando o computador suporta, mas deixa desativado em um disco criptografado que você mesmo preparou.

Ativá-lo fornece uma chave de recuperação, a menos que o disco já tenha uma. Salve-a no seu gerenciador de senhas: ela abre o disco se o chip for redefinido ou substituído. Escolha Disk Lock novamente para desativá-lo, o que você deve fazer antes de mover o disco para outro computador ou substituir a placa-mãe. Em um terminal, `omarchy security tpm` faz o mesmo.

## Login sem senha

Algumas máquinas precisam iniciar sem ninguém lá para digitar a senha do disco: uma máquina remota, um servidor doméstico ou uma que você entregou a um agente. _Setup > Security > Passwordless Login_ coloca uma chave que desbloqueia o disco na imagem de inicialização, então a máquina inicializa direto para sua área de trabalho. Acordar do modo de suspensão também para de pedir sua senha. Ele continua ativado, com um ícone de aviso vermelho na barra superior, até você clicar nesse ícone ou executá-lo novamente para desativá-lo, o que remove a chave do disco.

Enquanto está ativado, a criptografia não protege mais a máquina contra quem a levar: a chave viaja com ela. Ative-o apenas pelo tempo que precisar. (Para instalações sem supervisão dessas máquinas, veja [instalações não assistidas](06-unattended-installs.md).)

## Chaves SSH

Todo computador com um TPM, o chip de segurança integrado à maioria dos laptops desde 2016, pode ter sua própria chave SSH, vinculada a esse chip. Nada secreto é copiado entre seus computadores, e perder um laptop significa remover uma chave. Execute `omarchy security ssh key` para ver a chave pública deste computador. Na primeira vez, ele cria uma.

A chave funciona sem uma frase secreta ou um prompt, e seu arquivo é inútil em qualquer outra máquina, então ela não pode ser copiada e usada em outro lugar. Um programa executado como você neste computador ainda pode usá-la enquanto está em execução. Chaves TPM são ECDSA, não Ed25519, o que tanto o GitHub quanto o OpenSSH aceitam.

Um computador sem um TPM, como um Mac com Apple Silicon, não recebe uma chave do Omarchy. Traga a sua própria, com uma frase secreta.

Para usar a chave entre seus computadores, faça login com `gh auth login` para mostrar Publish e Revoke no menu SSH.

1. Escolha _Setup > Security > SSH > Publish Key to GitHub_ em cada computador, ou execute `omarchy security ssh publish`. Ele cria a chave se ainda não houver uma, copia-a e abre a página do GitHub para adicioná-la. Dê a ela o título do nome do computador, para que você possa diferenciá-los. Isso também é o que permite que você faça `git push` via SSH.
2. Em um computador no qual você quer fazer login, escolha _Setup > Security > SSH > Allow Logins_ e escolha pegar suas chaves do GitHub.
3. Quando você adicionar ou aposentar um computador, escolha _Setup > Security > SSH > Sync Keys from GitHub_ (ou execute `omarchy security ssh sync`) naqueles nos quais você faz login. Ele adiciona as chaves publicadas desde então e remove aquelas que você excluiu do GitHub. Chaves que você adicionou manualmente são deixadas em paz. Cada conta é fixada ao seu ID de conta do GitHub, então se outra pessoa assumir seu nome de usuário, a sincronização se recusa, em vez de deixar as chaves dela entrarem. Depois de renomear sua própria conta, sincronize o novo nome.

Para aposentar um computador, ou cortar o acesso de um que você perdeu, escolha _Setup > Security > SSH > Revoke Key on GitHub_ (ou execute `omarchy security ssh revoke`). Ele abre a página do GitHub com suas chaves e mostra a impressão digital deste computador, para que você possa excluir a correta, depois sincronize como na etapa 3. Se você excluir a última chave da sua conta do GitHub, a sincronização se recusa, em vez de bloquear seu acesso, então remova a linha `github:` dela de `~/.ssh/authorized_keys` manualmente.

Se toda chave em uma conta sincronizada já tiver restrições locais de SSH, a sincronização registra seu ID de conta do GitHub em um comentário `# omarchy-ssh-sync` em `~/.ssh/authorized_keys`. Remova esse comentário para parar de sincronizar mantendo suas chaves restritas.

O GitHub remove chaves que não foram usadas com ele por um ano. Um computador que só faz login nos seus outros computadores vai sumir dessa forma, e a próxima sincronização remove seu acesso.

## Agente SSH

Em um computador com um TPM, o Omarchy executa um agente SSH pronto para uso: o agente TPM, que mantém a chave deste computador. Outras chaves que você adiciona com `ssh-add` vão para o próprio agente do OpenSSH atrás dele, então um agente atende aos dois, e você digita a frase secreta de uma chave uma vez por login.

Se você configurou o agente gcr mais antigo antes, o Omarchy o deixou em paz. Escolha _Setup > Security > SSH > Switch to TPM_ para mudar, depois faça logout e login novamente. Ele cria a chave deste computador e, se `~/.ssh/config` envia o ssh para o gcr, aponta essa linha para o agente TPM e mantém o arquivo antigo como `~/.ssh/config.bak`. Execute `ssh-add path/to/private-key` depois de cada login para desbloquear uma chave que o gcr costumava desbloquear do seu chaveiro.

Se você usa o 1Password para SSH, sua linha `IdentityAgent` em `~/.ssh/config` envia o ssh além da chave deste computador, e `omarchy security ssh key` avisa isso. Remova essa linha para usar a chave TPM, ou mantenha ambas: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` mostra como deixar o agente TPM alcançar as chaves do 1Password também.

## O firewall

O firewall está ativado por padrão e bloqueia todo o tráfego de entrada, com algumas exceções:

| Entrada permitida | Por quê |
| --- | --- |
| Porta 53317 | Compartilhamento de arquivos com o [LocalSend](https://localsend.org/) |
| DNS Multicast (porta 5353) | Permite que impressoras e outros dispositivos na sua rede se encontrem. Ele também anuncia o nome do seu computador lá. |
| Ping, DHCP e descoberta UPnP | Permissões padrão do UFW, incluindo obter um endereço do seu roteador |
| Consultas DNS de contêineres Docker | Aceitas apenas no endereço da ponte Docker (172.17.0.1), o resolvedor do próprio computador, a partir dos intervalos de endereços privados que o Docker fornece aos seus contêineres |

Mais duas coisas estão bloqueadas que você talvez esperasse que estivessem abertas:

- **O SSH está desativado** até você ativá-lo via _Setup > Security > SSH > Allow Logins_, que autoriza sua chave SSH, desativa logins por senha e só então abre a porta 22 (com limite de taxa contra força bruta). _Stop Logins_ no mesmo menu o desativa novamente.
- **O Docker não pode abrir portas para o mundo por acidente.** O Omarchy usa a configuração [ufw-docker](https://github.com/chaifeng/ufw-docker) para impedir que seus contêineres sejam expostos.

## De onde vem seu software

Por padrão, o Omarchy confia apenas em pacotes dos repositórios core/extra/multilib do próprio Arch (os do Arch Linux ARM em máquinas ARM) e do seu próprio Repositório de Pacotes do Omarchy. Você pode instalar software da AUR, mas a instalação base não faz isso. Apenas algumas instalações opcionais, como os navegadores de terceiros, vêm da AUR.

A infraestrutura de distribuição do Omarchy (os ISOs, os pacotes do Omarchy, o espelho do Arch) está hospedada na CDN da Cloudflare, atrás da sua proteção contra DDoS, o que a mantém disponível. Tudo é assinado, veja [chaves de assinatura](#signing-keys).

## Passando adiante uma máquina que você já usou

Se você vai entregar sua máquina para outra pessoa, não precisa reinstalá-la. Execute _Remove > Factory Reset_ no menu do Omarchy, digite `reset` para confirmar, insira sua senha de criptografia da unidade se solicitado e reinicie.

Isso apaga todas as contas de usuário e tudo em `/home`, descarta todos os pacotes e alterações do sistema que você fez desde a instalação e limpa a identidade da máquina: conexões de rede, chaves de host e tudo mais. O que volta é o assistente de configuração da primeira inicialização, pronto para seu novo proprietário inserir seu próprio nome e uma senha, que também desbloqueia a unidade se ela estiver criptografada.

Três coisas para saber primeiro:

- Ele funciona restaurando o [instantâneo](48-system-snapshots.md) de referência que o instalador cria, então só está disponível em máquinas instaladas a partir do ISO do Omarchy.
- A redefinição de fábrica não é uma limpeza segura. Em uma unidade não criptografada, ela exclui seus arquivos, e em uma criptografada, ela altera a senha sem criptografar novamente o que estava lá. Se os dados eram confidenciais, use o procedimento de limpeza segura do fabricante da unidade antes de reinstalar e entregar a máquina.
- Se você ativou o Secure Boot, [desative-o](#turn-off-secure-boot) antes da redefinição. Uma máquina que foi movida para o systemd-boot para o Secure Boot volta ao seu bootloader original, então seu próximo proprietário configura o Secure Boot do zero.

## Chaves de Assinatura

Todo ISO e pacote do Omarchy é assinado, então você pode verificar se o que você baixou é o que o Omarchy publicou. A chave pública para todas as assinaturas de ISO e pacotes do repositório do Omarchy é `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifique em openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). O pacote `omarchy/omarchy-keyring` também a contém, e é como qualquer mudança futura de chave chega à sua máquina.

Você pode encontrar a assinatura de qualquer lançamento de ISO adicionando `.sig` ao seu URL, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ou `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Os ISOs da edição da China começam com `omarchy-cn` em vez disso, como `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

O Secure Boot faz seu computador verificar se o bootloader (o pequeno programa que inicia o Omarchy) e o kernel estão assinados antes de iniciá-los, então nada adulterado pode ser carregado na inicialização. Você não precisa dele para uso diário, mas alguns jogos precisam, como o [Fortnite](23-gaming.md#fortnite).

Ele funciona na maioria dos PCs Intel e AMD, e em máquinas ARM64 com UEFI com TPM 2.0, ARM SMMU e o kernel ARM64 assinado (`linux-omarchy-efi-signed`, como laptops Snapdragon suportados). Ele não está disponível em Macs, no Raspberry Pi, no Steam Deck, no HP ZBook Ultra G3a 16, ou em máquinas ARM sem TPM 2.0 ou gerenciamento de chaves do Secure Boot UEFI. O ZBook precisa de uma solução alternativa para suspensão que entra em conflito com o Secure Boot.

A maneira mais fácil de configurá-lo é _Setup > Security > Secure Boot_ no menu do Omarchy (`Super + Space`), que guia você pela configuração e reabre após cada reinicialização. Se esse item de menu não estiver lá, o Secure Boot não está disponível nesta instalação. As etapas abaixo são a mesma coisa feita manualmente. Em placas MSI, verifique também a predefinição de firmware na etapa 4 de [Ativar o Secure Boot](#turn-on-secure-boot).

Várias etapas acontecem nas suas configurações UEFI, a tela de configuração de firmware que costumava ser chamada de BIOS. `systemctl reboot --firmware-setup` reinicia direto nela.

### Antes de começar

Saiba o que você abre mão:

- A hibernação não funciona enquanto o Secure Boot está ativado.
- Alguns instantâneos mais antigos não podem ser restaurados.

Depois verifique cada um destes:

- **Windows com BitLocker?** [Suspenda o BitLocker](#windows-and-bitlocker) antes de alterar qualquer coisa nas suas configurações UEFI.
- **Atualizado?** Execute `omarchy update` e reinicie se ele pedir.
- **TPM 2.0 e IOMMU ativados?** Nas suas configurações UEFI, ative o **TPM 2.0**, o chip de segurança do seu computador (frequentemente chamado de Intel PTT ou AMD fTPM), e o **IOMMU**, que delimita o que os dispositivos podem alcançar na memória (Intel VT-d ou AMD-Vi).
- **Você pode limpar as chaves do Secure Boot?** Suas configurações UEFI precisam permitir. Alguns laptops, como muitos Razer Blades, não permitem, e ainda não podem usar o Secure Boot.
- **Ainda no Limine com um disco MBR?** Antes que o Omarchy possa mudar para o systemd-boot para o Secure Boot, o disco que contém sua partição de sistema EFI precisa usar GPT. A mudança para antes de fazer alterações se encontrar MBR (`dos`).
- **Qual bootloader?** Execute `omarchy boot backend`. Se ele disser `limine`, você precisa usar o menu em vez das etapas abaixo, porque ele primeiro move seu computador para o systemd-boot, o bootloader de que o Secure Boot precisa. Isso leva duas reinicializações e não pode ser desfeito. A mudança exclui seus instantâneos mais antigos, e o Windows pode sair do menu de inicialização, então certifique-se de que o menu de inicialização do seu próprio computador pode iniciar o Windows antes de começar.

### Ativar o Secure Boot

1. Verifique se seu computador está pronto.

   ```bash
   sudo omarchy boot secure --check
   ```

   Se ele não imprimir nada, você está pronto. Se ele relatar um problema, corrija-o (veja [Solução de problemas](#troubleshooting)) e execute a verificação novamente.

2. Se você já configurou o Secure Boot do Omarchy e manteve suas chaves, ou gerencia suas chaves com `sbctl`, pule para a etapa 3. Se você depende de outras chaves personalizadas do Secure Boot, pare aqui e verifique com quem gerencia essas chaves. Limpá-las pode impedir outro sistema operacional de inicializar. Caso contrário, reinicie nas suas configurações UEFI com `systemctl reboot --firmware-setup`, limpe todas as chaves do Secure Boot como mostrado na tabela abaixo, depois salve e saia.

3. De volta ao Omarchy, inscreva as chaves do Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   No Snapdragon X2 HP OmniBook Ultra 14, reinicie direto nas configurações UEFI com `systemctl reboot --firmware-setup` e defina **Secure Boot** como **Enabled** antes de inicializar o Omarchy. Na primeira inicialização imediatamente após **Clear All Secure Boot Keys**, o firmware da HP pode apagar chaves recém-inscritas uma vez (mesmo ao entrar na UEFI diretamente); se a UEFI ainda mostrar **Platform Key: Not Enrolled**, saia sem salvar, inscreva mais uma vez, depois ative o **Secure Boot** na UEFI. Em outros modelos, reinicie normalmente.

4. A maioria dos computadores ativa o Secure Boot por conta própria depois disso. Se o seu não ativar, ative-o nas suas configurações UEFI. Em placas ASUS, defina também **OS Type** como **Windows UEFI Mode**.

   Em placas MSI, se suas configurações UEFI tiverem uma opção **Secure Boot Preset**, certifique-se de que ela está definida como **Maximum Security**, mesmo se o Secure Boot foi ativado automaticamente. Faça isso antes de retomar o BitLocker se você o suspendeu. A predefinição **Hardware/OS Compatibility** pode permitir componentes de inicialização que falham nas verificações de assinatura.

5. Verifique se está funcionando. Toda linha deve dizer `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Se você suspendeu o BitLocker, inicialize no Windows e [ative-o novamente](#windows-and-bitlocker).

### Limpando as chaves do Secure Boot

Escolha a opção que limpa **todas** as chaves. Não escolha **Restore Factory Keys**, **Reset All Keys** ou **Reset BIOS Defaults**. Os nomes dos menus variam entre modelos, então verifique o manual do seu computador se não conseguir encontrá-la.

| Marca | Onde encontrar |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ative o **Custom Mode**, depois **Delete All Keys**. Deixe o Custom Mode ativado. Em modelos com um menu _Security_ InsydeH2O (como o XPS 13 DX13260), defina **Secure Boot** como **Enabled**, **Select Secure Mode** como **Audit Mode**, depois em _Expert Key Management_ ative o **Custom Mode** e defina **Delete all Keys** como **YES**; aceite qualquer código de confirmação mostrado na reinicialização. Veja [Solução de problemas](#troubleshooting). Se a tela ficar preta na inicialização depois disso em um desktop com uma placa de vídeo, conecte o monitor na placa-mãe em vez disso. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Em alguns modelos, **Reset to Setup Mode** não limpa todas. |
| **ASUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** como **Custom**, depois _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: defina **Secure Boot Mode** como **Custom**, desative **Provision Factory Default Keys**, depois _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** como **Custom**, depois _Key Management > Reset to Setup Mode_. Responda não se ele oferecer **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: defina **Secure Boot Mode** como **Custom**, depois _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ou _Boot Options_ no OmniBook): **Clear All Secure Boot Keys**, depois confirme quando reiniciar. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Deixe **Enforce Secure Boot** ativado. |

### Windows e BitLocker

O BitLocker é a criptografia de disco do Windows, e ele pode exigir sua chave de recuperação quando a configuração de inicialização muda. Então, se você também usa o Windows com BitLocker, suspenda-o enquanto configura o Secure Boot. (Suspender é suficiente aqui. Instalar o Omarchy ao lado do Windows é diferente: para isso, o BitLocker precisa ser [desativado completamente](04-dual-boot-install.md#bitlocker).)

Primeiro, salve sua chave de recuperação de 48 dígitos em algum lugar fora deste computador. Depois, antes de alterar qualquer configuração UEFI, abra um terminal como administrador no Windows e execute:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quando você estiver pronto para ativar o BitLocker novamente, inicie o Windows a partir do menu de inicialização do seu próprio computador e execute isto em um terminal de administrador.

```powershell
manage-bde -protectors -enable C:
```

### Desativar o Secure Boot

1. Se você usa o Windows com BitLocker, [suspenda-o](#windows-and-bitlocker) primeiro.
2. Reinicie nas suas configurações UEFI com `systemctl reboot --firmware-setup` e defina **Secure Boot** como **Disabled**.
3. De volta ao Omarchy, execute:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Se você suspendeu o BitLocker, inicialize no Windows e [ative-o novamente](#windows-and-bitlocker).

### Solução de problemas

| Problema | Correção |
|---|---|
| A verificação menciona módulos DKMS | Módulos DKMS são drivers que seu computador compilou sozinho, e o Secure Boot não pode carregá-los. Remova o pacote `-dkms` que ele nomeia e sua pasta restante em `/var/lib/dkms`, ou substitua-o pela versão assinada do Omarchy, como `linux-omarchy-nvidia-open` para `nvidia-open-dkms`. Para controles do Xbox, execute `omarchy install gaming xbox-controllers`. Drivers assinados precisam que `linux-omarchy` seja seu único kernel, e que não seja impedido de receber atualizações. |
| O TPM 2.0 está faltando | Ative o **TPM 2.0** (Intel PTT ou AMD fTPM) nas suas configurações UEFI. Se houver uma configuração de banco PCR, escolha **SHA-256**. |
| O IOMMU está indisponível | Ative o **Intel VT-d** ou **AMD-Vi** nas suas configurações UEFI. |
| `iommu.passthrough=0 missing or overridden` | Execute `sudo omarchy boot rebuild` e reinicie. |
| Um erro de chave `immutable` durante a inscrição | Seu firmware pode ter limpado apenas uma chave. Se você está configurando com chaves novas, use a opção que limpa **todas** as chaves do Secure Boot. |
| A configuração continua pedindo para você limpar as chaves, ou a UEFI oferece apenas o **Audit Mode** | Em firmware Dell afetado, limpe todas as chaves do Secure Boot e selecione o **Audit Mode** na UEFI. No firmware InsydeH2O do XPS 13 DX13260 (aba _Security_), defina **Secure Boot** como **Enabled**, **Select Secure Mode** como **Audit Mode**, depois em _Expert Key Management_ defina **Custom Mode** como **Enabled** e **Delete all Keys** como **YES**, e aceite o código de confirmação mostrado na reinicialização. A imposição do Secure Boot continua desativada enquanto o firmware está no Audit Mode. Inicialize o Omarchy e abra _Setup > Security > Secure Boot_. Escolha **Re-enroll Secure Boot keys** se oferecido, depois confirme **Enable Secure Boot now?** e siga as instruções de reinicialização do assistente. |
| `SecureBoot=0` depois de reiniciar | Ative o **Secure Boot** nas suas configurações UEFI. Em placas ASUS, defina também **OS Type** como **Windows UEFI Mode**. |
| Um erro `extra signature` | Outra ferramenta, como o `sbctl sign`, assinou novamente os arquivos de inicialização do Omarchy. Execute `sudo omarchy boot secure status` e use `sudo sbctl remove-file <path>` para cada caminho listado na linha `sbctl tracking`. Se o erro nomear o kernel, reinstale-o com `sudo pacman -S linux-omarchy`. Se ele nomear o carregador, execute `sudo pacman -S systemd-boot-omarchy-signed`. Depois execute `sudo omarchy boot rebuild`. Não use `sbctl sign` nos arquivos do Omarchy. |
| A redefinição de fábrica ou a restauração de instantâneo se recusa a executar | [Desative o Secure Boot](#turn-off-secure-boot) primeiro. |
