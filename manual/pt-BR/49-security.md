# Segurança

Omarchy leva a segurança extremamente a sério. Isto foi feito para ser um sistema operacional que você pode usar para fazer _Trabalho de Verdade_ no _Mundo Real_, onde perder um laptop não pode levar a uma emergência de segurança. Pronto para uso, sem nada para você configurar:

- **A ISO atual do Omarchy criptografa seu sistema e seus arquivos.** Ela usa LUKS, a criptografia de disco padrão do Linux. Sua senha do disco protege seus arquivos se seu computador for perdido ou roubado. Instalações mais antigas podem ter sido feitas sem criptografia.
- **O firewall está ativado.** Todo o tráfego de entrada é bloqueado, exceto o pouco que uma rede doméstica precisa. Veja [o firewall](#the-firewall).
- **Correções de segurança chegam rápido.** O Arch, a distribuição na qual o Omarchy se baseia, é uma distribuição rolling, então uma correção para qualquer vulnerabilidade fica disponível assim que é empacotada. Execute `omarchy update` e ela é sua.
- **Seu software vem de uma lista curta de fontes.** Veja [de onde vem o seu software](#where-your-software-comes-from).

O restante deste capítulo é o que você pode mudar: suas senhas, quando a máquina as pede, como passar uma máquina adiante e o Secure Boot. Para login com impressão digital e FIDO2, veja [autenticação de hardware](38-hardware-authentication.md).

## Alterando suas senhas

Uma instalação criptografada tem duas senhas: uma desbloqueia a unidade na inicialização, a outra é para login e `sudo`. A configuração deixa as duas iguais, e _Update > Password_ no menu do Omarchy (`Super + Space`) altera as duas juntas, então elas continuam iguais. Ele pede a senha atual da unidade, depois a nova, altera a da unidade e então define sua senha de login para corresponder.

- Em uma máquina sem criptografia de unidade, ele altera apenas sua senha de login.
- Se uma alteração for interrompida, execute _Update > Password_ novamente. Ele pede a senha que desbloqueia a unidade agora, conclui a alteração e define sua senha de login para ela.
- Para alterar a senha de outra unidade criptografada, execute `omarchy drive password` em um terminal.

## sudo sem senha

Às vezes você quer que o `sudo` pare de pedir, na maioria das vezes quando um agente de IA está fazendo um longo trecho de trabalho no sistema por você. _Setup > Security > Passwordless Sudo_ pergunta por quanto tempo permitir o acesso: **15 minutos**, **1 hora**, **1 dia**, ou **Permanentemente**. Um ícone de aviso vermelho aparece ao lado dos outros indicadores na barra superior enquanto o acesso está ativo. Clique nele ou execute o comando novamente para desativar o acesso. Você também pode passar seu próprio número de minutos (de 1 a 1440) com `omarchy security passwordless sudo 30`, ou usar `omarchy security passwordless sudo permanent`.

O acesso temporizado expira automaticamente, inclusive imediatamente após retomar de uma suspensão que cruzou o prazo. Reiniciar o computador o encerra antes. O acesso permanente sobrevive a reinicializações e permanece ativado até você desativá-lo.

Uma atualização do Omarchy pode encerrar o acesso temporizado antes. E se o comando relatar um erro de autorização ou de limpeza, resolva-o antes de tentar novamente: um erro não significa que o acesso sem senha está desativado.

Esteja bem ciente quanto a este aqui: enquanto está ativado, qualquer coisa executando como seu usuário pode fazer qualquer coisa como root sem ser perguntada. É exatamente esse o objetivo, e é também exatamente esse o risco.

## Login sem senha

Algumas máquinas precisam iniciar sem ninguém lá para digitar a senha do disco: uma máquina remota, um servidor doméstico, ou uma que você entregou a um agente. _Setup > Security > Passwordless Login_ coloca uma chave que desbloqueia o disco na imagem de inicialização, então a máquina inicializa direto para sua área de trabalho, para a **Próxima inicialização**, as **Próximas 3 inicializações**, ou **Sempre**. Acordar do sono também para de pedir sua senha. Execute novamente para desativar, o que remove a chave do disco.

Enquanto está ativado, a criptografia não protege mais a máquina contra alguém que a leve: a chave viaja com ela. Ative apenas pelo tempo que precisar. (Para instalações sem supervisão dessas máquinas, veja [instalações não supervisionadas](06-unattended-installs.md).)

## Chaves SSH

Todo computador com um TPM, o chip de segurança integrado à maioria dos laptops desde 2016, pode ter uma chave SSH própria, vinculada a esse chip. Nada secreto é copiado entre seus computadores, e perder um laptop significa remover uma chave. Execute `omarchy security ssh key` para ver a chave pública deste computador. Na primeira vez, ele cria uma.

A chave funciona sem uma frase secreta ou um prompt, e seu arquivo é inútil em qualquer outra máquina, então ela não pode ser copiada e usada em outro lugar. Um programa executando como você neste computador ainda pode usá-la enquanto executa. Chaves TPM são ECDSA, não Ed25519, que tanto o GitHub quanto o OpenSSH aceitam.

Um computador sem um TPM, como um Mac com Apple Silicon, não recebe nenhuma chave do Omarchy. Traga a sua, com uma frase secreta.

Para usar a chave entre seus computadores, entre com `gh auth login` para mostrar Publish e Revoke no menu SSH.

1. Escolha _Setup > Security > SSH > Publish SSH Key to GitHub_ em cada computador, ou execute `omarchy security ssh publish`. Ele cria a chave se ainda não houver uma, copia e abre a página do GitHub para adicioná-la. Coloque como título o nome do computador, para poder diferenciá-los. É isso também que permite que você faça `git push` via SSH.
2. Em um computador no qual você quer fazer login, escolha _Setup > Security > SSH > Allow SSH Logins_ e escolha pegar suas chaves do GitHub.
3. Quando adicionar ou aposentar um computador, escolha _Setup > Security > SSH > Sync SSH Keys from GitHub_ (ou execute `omarchy security ssh sync`) nos computadores nos quais você faz login. Ele adiciona as chaves publicadas desde então e remove as que você excluiu do GitHub. Chaves que você adicionou manualmente são deixadas em paz. Cada conta é fixada ao seu ID de conta do GitHub, então se outra pessoa um dia assumir seu nome de usuário, a sincronização se recusa a deixar as chaves dela entrarem. Depois de renomear sua própria conta, sincronize o novo nome.

Para aposentar um computador, ou cortar um que você perdeu, escolha _Setup > Security > SSH > Revoke SSH Key on GitHub_ (ou execute `omarchy security ssh revoke`). Ele abre a página do GitHub das suas chaves e mostra a impressão digital deste computador, para você excluir a correta, depois sincronize como no passo 3. Se você excluir a última chave na sua conta do GitHub, a sincronização se recusa a deixar você para fora, então remova a linha `github:` dela de `~/.ssh/authorized_keys` manualmente.

Se toda chave em uma conta sincronizada já tiver restrições SSH locais, a sincronização registra seu ID de conta do GitHub em um comentário `# omarchy-ssh-sync` em `~/.ssh/authorized_keys`. Remova esse comentário para parar de sincronizar mantendo suas chaves restritas.

O GitHub remove chaves que não foram usadas com ele por um ano. Um computador que só faz login nos seus outros computadores vai sumir dessa forma, e a próxima sincronização remove o acesso dele.

## Agente SSH

Em um computador com um TPM, o Omarchy executa um agente SSH pronto para uso: o agente TPM, que mantém a chave deste computador. Outras chaves que você adiciona com `ssh-add` vão para o próprio agente do OpenSSH atrás dele, então um agente serve aos dois, e você digita a frase secreta de uma chave uma vez por login.

Se você configurou o agente gcr mais antigo antes, o Omarchy o deixou em paz. Escolha _Setup > Security > SSH > Switch SSH to TPM_ para migrar, depois saia e entre novamente. Ele cria a chave deste computador e, se `~/.ssh/config` envia o ssh para o gcr, ele aponta essa linha para o agente TPM e mantém o arquivo antigo como `~/.ssh/config.bak`. Execute `ssh-add path/to/private-key` após cada login para desbloquear uma chave que o gcr costumava desbloquear do seu chaveiro.

Se você usa o 1Password para SSH, sua linha `IdentityAgent` em `~/.ssh/config` envia o ssh para além da chave deste computador, e `omarchy security ssh key` diz isso. Remova essa linha para usar a chave TPM, ou mantenha as duas: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` mostra como deixar o agente TPM alcançar as chaves do 1Password também.

## O firewall

O firewall está ativado por padrão e bloqueia todo o tráfego de entrada, com algumas exceções:

| Permitido de entrada | Por quê |
| --- | --- |
| Porta 53317 | Compartilhamento de arquivos do [LocalSend](https://localsend.org/) |
| Multicast DNS (porta 5353) | Permite que impressoras e outros dispositivos na sua rede se encontrem. Ele também anuncia o nome do seu computador lá. |
| Ping, DHCP e descoberta UPnP | Permissões padrão do UFW, incluindo obter um endereço do seu roteador |
| Consultas DNS de contêineres Docker | Aceitas apenas no endereço da bridge do Docker (172.17.0.1), o resolvedor do próprio computador, a partir das faixas de endereços privados que o Docker dá aos seus contêineres |

Mais duas coisas estão bloqueadas que você poderia esperar que estivessem abertas:

- **SSH está desativado** até você ativá-lo via _Setup > Security > SSH > Allow SSH Logins_, que autoriza sua chave SSH, desativa logins com senha e só então abre a porta 22 (com limite de taxa contra força bruta). _Stop SSH Logins_ no mesmo menu o desativa novamente.
- **O Docker não pode abrir portas para o mundo por acidente.** O Omarchy usa a configuração [ufw-docker](https://github.com/chaifeng/ufw-docker) para impedir que seus contêineres sejam expostos.

## De onde vem o seu software

Por padrão, o Omarchy só depende de pacotes dos repositórios core/extra/multilib do próprio Arch (do Arch Linux ARM em máquinas ARM) e do seu próprio Omarchy Package Repository. Você pode instalar software da AUR, mas a instalação básica não o faz. Apenas algumas instalações opcionais, como os navegadores de terceiros, vêm da AUR.

A infraestrutura de distribuição do Omarchy (as ISOs, os pacotes do Omarchy, o mirror do Arch) está hospedada no CDN da Cloudflare, atrás da sua proteção contra DDoS, o que a mantém disponível. Tudo é assinado, veja [chaves de assinatura](#signing-keys).

## Passando adiante uma máquina que você já usou

Se você estiver entregando sua máquina para outra pessoa, não precisa reinstalá-la. Execute _Remove > Factory Reset_ no menu do Omarchy, digite `reset` para confirmar, insira sua senha de criptografia da unidade se for pedido, e reinicie.

Isso apaga todas as contas de usuário e tudo em `/home`, joga fora todos os pacotes e alterações no sistema que você fez desde a instalação, e limpa a identidade da máquina: conexões de rede, chaves de host, e tudo. O que volta é o assistente de configuração da primeira inicialização, pronto para seu novo proprietário inserir seu próprio nome e uma senha, que também desbloqueia a unidade se ela for criptografada.

Três coisas para saber antes:

- Ele funciona restaurando o [snapshot](48-system-snapshots.md) de referência que o instalador tira, então só está disponível em máquinas instaladas a partir da ISO do Omarchy.
- A restauração de fábrica não é um apagamento seguro. Em uma unidade não criptografada ele exclui seus arquivos, e em uma criptografada ele altera a senha sem criptografar novamente o que estava lá. Se os dados eram sensíveis, use o procedimento de apagamento seguro do fabricante da unidade antes de reinstalar e entregar a máquina.
- Se você ativou o Secure Boot, [desative-o](#turn-off-secure-boot) antes da restauração. Uma máquina que foi movida para systemd-boot para o Secure Boot volta ao seu bootloader original, então seu próximo proprietário configura o Secure Boot desde o início.

## Chaves de assinatura

Todo ISO e pacote do Omarchy é assinado, então você pode verificar que o que você baixou é o que o Omarchy publicou. A chave pública para todas as assinaturas de ISO e pacotes do repositório do Omarchy é `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifique em openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). O pacote `omarchy/omarchy-keyring` também a contém, e é como qualquer mudança futura de chave chega à sua máquina.

Você pode encontrar a assinatura de qualquer lançamento de ISO adicionando `.sig` à sua URL, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, ou `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. As ISOs da edição da China começam com `omarchy-cn` em vez disso, como `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

O Secure Boot faz seu computador verificar que o bootloader (o pequeno programa que inicia o Omarchy) e o kernel são assinados antes de iniciá-los, então nada adulterado pode carregar na inicialização. Você não precisa dele para o uso cotidiano, mas alguns jogos precisam, como [Fortnite](23-gaming.md#fortnite).

Ele funciona na maioria dos PCs Intel e AMD, e em máquinas UEFI ARM64 com TPM 2.0, ARM SMMU, e o kernel ARM64 assinado (`linux-omarchy-efi-signed`, como laptops Snapdragon compatíveis). Ele não está disponível em Macs, no Raspberry Pi, no Steam Deck, no HP ZBook Ultra G3a 16, ou em máquinas ARM sem TPM 2.0 ou gerenciamento de chaves do UEFI Secure Boot. O ZBook precisa de uma solução alternativa para suspensão que conflita com o Secure Boot.

A maneira mais fácil de configurá-lo é _Setup > Security > Secure Boot_ no menu do Omarchy (`Super + Space`), que guia você por tudo abaixo e reabre após cada reinicialização. Se esse item do menu não estiver lá, o Secure Boot não está disponível nesta instalação. Os passos abaixo são a mesma coisa feita manualmente.

Vários passos acontecem nas suas configurações UEFI, a tela de configuração do firmware que costumava ser chamada de BIOS. `systemctl reboot --firmware-setup` reinicia direto nela.

### Antes de começar

Saiba do que você abre mão:

- A hibernação não funciona enquanto o Secure Boot está ativado.
- Alguns snapshots mais antigos não podem ser restaurados.

Depois verifique cada um destes:

- **Windows com BitLocker?** [Suspenda o BitLocker](#windows-and-bitlocker) antes de mudar qualquer coisa nas suas configurações UEFI.
- **Atualizado?** Execute `omarchy update` e reinicie se ele pedir.
- **TPM 2.0 e IOMMU ativados?** Nas suas configurações UEFI, ative **TPM 2.0**, o chip de segurança no seu computador (muitas vezes chamado de Intel PTT ou AMD fTPM), e **IOMMU**, que delimita o que os dispositivos podem alcançar na memória (Intel VT-d ou AMD-Vi).
- **Você pode limpar as chaves do Secure Boot?** Suas configurações UEFI precisam permitir. Alguns laptops, como muitos Razer Blades, não permitem, e ainda não podem usar o Secure Boot.
- **Ainda no Limine com um disco MBR?** Antes que o Omarchy possa mudar para systemd-boot para o Secure Boot, o disco que contém sua partição de sistema EFI precisa usar GPT. A mudança para antes de fazer alterações se encontrar MBR (`dos`).
- **Qual bootloader?** Execute `omarchy boot backend`. Se disser `limine`, você precisa usar o menu em vez dos passos abaixo, porque ele primeiro move seu computador para systemd-boot, o bootloader que o Secure Boot precisa. Isso leva duas reinicializações e não pode ser desfeito. A mudança exclui seus snapshots mais antigos, e o Windows pode sumir do menu de inicialização, então garanta que o menu de inicialização do próprio computador possa iniciar o Windows antes de começar.

### Ativando o Secure Boot

1. Verifique se seu computador está pronto.

   ```bash
   sudo omarchy boot secure --check
   ```

   Se não imprimir nada, você está pronto. Se relatar um problema, corrija-o (veja [Solução de problemas](#troubleshooting)) e execute a verificação novamente.

2. Se você já configurou o Secure Boot do Omarchy e manteve suas chaves, ou gerencia suas chaves com `sbctl`, pule para o passo 3. Se você depende de outras chaves personalizadas do Secure Boot, pare aqui e verifique com quem gerencia essas chaves. Limpá-las pode impedir outro sistema operacional de inicializar. Caso contrário, reinicie nas suas configurações UEFI com `systemctl reboot --firmware-setup`, limpe todas as chaves do Secure Boot como mostrado na tabela abaixo, depois salve e saia.

3. De volta ao Omarchy, inscreva as chaves do Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   No Snapdragon X2 HP OmniBook Ultra 14, reinicie direto para as configurações UEFI com `systemctl reboot --firmware-setup` e defina **Secure Boot** como **Enabled** antes de inicializar o Omarchy. Na primeira inicialização imediatamente após **Clear All Secure Boot Keys**, o firmware HP pode apagar chaves recém-inscritas uma vez (mesmo ao entrar na UEFI diretamente); se a UEFI ainda mostrar **Platform Key: Not Enrolled**, saia sem salvar, inscreva mais uma vez, depois ative o **Secure Boot** na UEFI. Em outros modelos, reinicie normalmente.

4. A maioria dos computadores ativa o Secure Boot por conta própria depois disso. Se o seu não ativar, ative-o nas suas configurações UEFI. Em placas ASUS, defina também **OS Type** como **Windows UEFI Mode**.

5. Verifique se está funcionando. Toda linha deve dizer `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Se você suspendeu o BitLocker, inicialize no Windows e [ative-o novamente](#windows-and-bitlocker).

### Limpando as chaves do Secure Boot

Escolha a opção que limpa **todas** as chaves. Não escolha **Restore Factory Keys**, **Reset All Keys**, ou **Reset BIOS Defaults**. Nomes de menu variam entre modelos, então verifique o manual do seu computador se não conseguir encontrá-la.

| Marca | Onde encontrar |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ative **Custom Mode**, depois **Delete All Keys**. Deixe o Custom Mode ativado. Se a tela continuar preta na inicialização depois disso em um desktop com uma placa de vídeo, conecte o monitor na placa-mãe em vez disso. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Em alguns modelos, **Reset to Setup Mode** não limpa todas. |
| **ASUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** como **Custom**, depois _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: defina **Secure Boot Mode** como **Custom**, desative **Provision Factory Default Keys**, depois _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** como **Custom**, depois _Key Management > Reset to Setup Mode_. Responda não se ele oferecer **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: defina **Secure Boot Mode** como **Custom**, depois _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ou _Boot Options_ no OmniBook): **Clear All Secure Boot Keys**, depois confirme quando reiniciar. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Deixe **Enforce Secure Boot** ativado. |

### Windows e BitLocker

O BitLocker é a criptografia de disco do Windows, e ele pode exigir sua chave de recuperação quando a configuração de inicialização muda. Então se você também usa Windows com BitLocker, suspenda-o enquanto configura o Secure Boot. (Suspender é suficiente aqui. Instalar o Omarchy ao lado do Windows é diferente: para isso, o BitLocker precisa ser [desativado completamente](04-dual-boot-install.md#bitlocker).)

Primeiro, salve sua chave de recuperação de 48 dígitos em algum lugar que não seja neste computador. Depois, antes de mudar qualquer configuração UEFI, abra um terminal como administrador no Windows e execute:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quando estiver pronto para ativar o BitLocker novamente, inicie o Windows a partir do menu de inicialização do próprio computador e execute isto em um terminal de administrador.

```powershell
manage-bde -protectors -enable C:
```

### Desativando o Secure Boot

1. Se você usa Windows com BitLocker, [suspenda-o](#windows-and-bitlocker) primeiro.
2. Reinicie nas suas configurações UEFI com `systemctl reboot --firmware-setup` e defina **Secure Boot** como **Disabled**.
3. De volta ao Omarchy, execute:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Se você suspendeu o BitLocker, inicialize no Windows e [ative-o novamente](#windows-and-bitlocker).

### Solução de problemas

| Problema | Correção |
|---|---|
| A verificação menciona módulos DKMS | Módulos DKMS são drivers que seu computador construiu por conta própria, e o Secure Boot não pode carregá-los. Remova o pacote `-dkms` que ele nomeia e sua pasta restante em `/var/lib/dkms`, ou substitua-o pela versão assinada do Omarchy, como `linux-omarchy-nvidia-open` para `nvidia-open-dkms`. Para controles Xbox, execute `omarchy install gaming xbox-controllers`. Drivers assinados precisam que `linux-omarchy` seja seu único kernel, e que não seja impedido de atualizar. |
| TPM 2.0 está faltando | Ative **TPM 2.0** (Intel PTT ou AMD fTPM) nas suas configurações UEFI. Se houver uma configuração de banco PCR, escolha **SHA-256**. |
| IOMMU está indisponível | Ative **Intel VT-d** ou **AMD-Vi** nas suas configurações UEFI. |
| `iommu.passthrough=0 missing or overridden` | Execute `sudo omarchy boot rebuild` e reinicie. |
| Um erro de chave `immutable` durante a inscrição | Seu firmware pode ter limpado apenas uma chave. Se estiver configurando com chaves novas, use a opção que limpa **todas** as chaves do Secure Boot. |
| `SecureBoot=0` após reiniciar | Ative o **Secure Boot** nas suas configurações UEFI. Em placas ASUS, defina também **OS Type** como **Windows UEFI Mode**. |
| Um erro de `extra signature` | Outra ferramenta, como `sbctl sign`, assinou novamente os arquivos de inicialização do Omarchy. Execute `sudo omarchy boot secure status` e use `sudo sbctl remove-file <path>` para cada caminho listado na linha `sbctl tracking`. Se o erro nomear o kernel, reinstale-o com `sudo pacman -S linux-omarchy`. Se nomear o loader, execute `sudo pacman -S systemd-boot-omarchy-signed`. Depois execute `sudo omarchy boot rebuild`. Não use `sbctl sign` nos arquivos do Omarchy. |
| A restauração de fábrica ou de snapshot se recusa a executar | [Desative o Secure Boot](#turn-off-secure-boot) primeiro. |
