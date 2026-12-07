# Segurança

O Omarchy leva a segurança extremamente a sério. Este foi feito para ser um sistema operacional que você pode usar para fazer _Real Work_ no _Real World_, onde perder um laptop não pode levar a uma emergência de segurança. Logo de cara, sem nada para você configurar:

- **A ISO atual do Omarchy criptografa seu sistema e seus arquivos.** Ela usa o LUKS, a criptografia de disco padrão do Linux. Sua senha do disco protege seus arquivos se o seu computador for perdido ou roubado. Instalações mais antigas podem ter sido feitas sem criptografia.
- **O firewall está ativado.** Todo o tráfego de entrada é bloqueado, exceto o pouco que uma rede doméstica precisa. Veja [o firewall](#the-firewall).
- **As correções de segurança chegam rapidamente.** O Arch, a distribuição na qual o Omarchy é baseado, é uma distribuição rolling, então uma correção para qualquer vulnerabilidade fica disponível assim que é empacotada. Execute `omarchy update` e você já a tem.
- **Seu software vem de uma lista curta de fontes.** Veja [de onde vem o seu software](#where-your-software-comes-from).

O restante deste capítulo é o que você pode mudar: suas senhas, quando a máquina as pede, como passar uma máquina adiante e o Secure Boot. Para login por impressão digital e FIDO2, veja [autenticação de hardware](38-hardware-authentication.md).

## Alterando suas senhas

Uma instalação criptografada tem duas senhas: uma desbloqueia a unidade na inicialização, a outra é para login e `sudo`. A configuração faz com que elas sejam a mesma, e _Update > Password_ no menu do Omarchy (`Super + Space`) altera as duas juntas, para que continuem iguais. Ele pede a senha atual da unidade, depois a nova, altera a da unidade e então define sua senha de login para corresponder a ela.

- Em uma máquina sem criptografia de unidade, ele altera apenas sua senha de login.
- Se uma alteração for interrompida, execute _Update > Password_ novamente. Ele pede a senha que desbloqueia a unidade agora, conclui a alteração e define sua senha de login como ela.
- Para alterar a senha de outra unidade criptografada, execute `omarchy drive password` em um terminal.

## sudo sem senha

Às vezes você quer que o `sudo` pare de pedir, na maioria das vezes quando um agente de IA está fazendo um longo trecho de trabalho no sistema para você. _Setup > Security > Passwordless Sudo_ pergunta por quanto tempo permitir o acesso: **15 minutes**, **1 Hour**, **1 Day** ou **Permanently**. Um ícone de aviso vermelho aparece ao lado dos outros indicadores na barra superior enquanto o acesso está ativo. Clique nele ou execute o comando novamente para desativar o acesso. Você também pode passar seu próprio número de minutos (de 1 a 1440) com `omarchy security passwordless sudo 30`, ou usar `omarchy security passwordless sudo permanent`.

O acesso temporizado expira automaticamente, inclusive imediatamente após retomar de uma suspensão que ultrapassou o prazo. Reiniciar o computador o encerra antes. O acesso permanente sobrevive a reinicializações e permanece ativado até você desativá-lo.

Uma atualização do Omarchy pode encerrar o acesso temporizado antes. E se o comando relatar um erro de autorização ou de limpeza, resolva-o antes de tentar novamente: um erro não significa que o acesso sem senha está desativado.

Tenha os olhos bem abertos quanto a isso: enquanto está ativado, qualquer coisa em execução como seu usuário pode fazer qualquer coisa como root sem que lhe seja pedido. Esse é todo o objetivo, e também é todo o risco.

## Login sem senha

Algumas máquinas precisam iniciar sem ninguém lá para digitar a senha do disco: uma máquina remota, um servidor doméstico ou uma que você entregou a um agente. _Setup > Security > Passwordless Login_ coloca uma chave que desbloqueia o disco na imagem de inicialização, para que a máquina inicialize direto na sua área de trabalho, para a **Next boot**, as **Next 3 boots** ou **Always**. Acordar do modo de suspensão também para de pedir sua senha. Execute-o novamente para desativá-lo, o que remove a chave do disco.

Enquanto está ativado, a criptografia não protege mais a máquina contra alguém que a pegue: a chave viaja com ela. Ative-o apenas pelo tempo que você precisar. (Para instalações sem intervenção dessas máquinas, veja [instalações não assistidas](06-unattended-installs.md).)

## Agente SSH

Se sua chave SSH tem uma frase secreta, ela lhe é pedida toda vez que você usa `ssh` ou `git push`. Um agente SSH guarda a chave desbloqueada para você, então você digita a frase secreta uma vez. O Omarchy não executa um logo de cara, mas é um passo para ativar:

1. Escolha _Setup > Security > SSH Agent_ no menu do Omarchy.
2. Saia e entre novamente, para que todos os aplicativos saibam disso.

Na primeira vez que você usa uma chave com uma frase secreta, uma caixa de diálogo a pede, com a opção de lembrá-la no seu chaveiro para que não lhe seja pedida novamente.

Para desativá-lo, escolha _Remove > Services > SSH Agent_ e saia e entre novamente.

Se você usa o 1Password para suas chaves SSH, você não precisa disso. O 1Password tem seu próprio agente.

## O firewall

O firewall está ativado por padrão e bloqueia todo o tráfego de entrada, com algumas exceções:

| Permitido de entrada | Por quê |
| --- | --- |
| Porta 53317 | Compartilhamento de arquivos do [LocalSend](https://localsend.org/) |
| Multicast DNS (porta 5353) | Permite que impressoras e outros dispositivos na sua rede se encontrem. Também anuncia o nome do seu computador ali. |
| Ping, DHCP e descoberta UPnP | As permissões padrão do UFW, incluindo obter um endereço do seu roteador |
| Consultas DNS de contêineres Docker | Aceitas apenas no endereço da bridge do Docker (172.17.0.1), o resolvedor do próprio computador, a partir das faixas de endereços privados que o Docker atribui aos seus contêineres |

Duas outras coisas estão bloqueadas que você poderia esperar que estivessem abertas:

- **O SSH está desligado** até você ativá-lo via _Setup > Security > SSHD_, que autoriza sua chave SSH, desativa logins por senha e só então abre a porta 22 (com limite de taxa contra força bruta).
- **O Docker não consegue abrir portas para o mundo por acidente.** O Omarchy usa a configuração do [ufw-docker](https://github.com/chaifeng/ufw-docker) para impedir que seus contêineres fiquem expostos.

## De onde vem o seu software

Por padrão, o Omarchy depende apenas de pacotes dos repositórios core/extra/multilib do próprio Arch (os do Arch Linux ARM em máquinas ARM) e do seu próprio Omarchy Package Repository. Você pode instalar software da AUR, mas a instalação base não faz isso. Apenas algumas instalações opcionais, como os navegadores de terceiros, vêm da AUR.

A infraestrutura de distribuição do Omarchy (as ISOs, os pacotes do Omarchy, o mirror do Arch) está hospedada na CDN da Cloudflare, atrás da sua proteção contra DDoS, que a mantém disponível. Tudo é assinado; veja [chaves de assinatura](#signing-keys).

## Passando adiante uma máquina que você já usou

Se você está entregando sua máquina para outra pessoa, você não precisa reinstalá-la. Execute _Remove > Factory Reset_ no menu do Omarchy, digite `reset` para confirmar, insira sua senha de criptografia da unidade se for pedido e reinicie.

Isso apaga todas as contas de usuário e tudo em `/home`, joga fora todos os pacotes e alterações no sistema que você fez desde a instalação e limpa a identidade da máquina: conexões de rede, chaves de host e tudo. O que volta a subir é o assistente de configuração da primeira inicialização, pronto para seu novo proprietário inserir o próprio nome e uma senha, que também desbloqueia a unidade se ela for criptografada.

Três coisas para saber antes:

- Ele funciona restaurando o [snapshot](48-system-snapshots.md) de referência que o instalador tira, então só está disponível em máquinas instaladas a partir da ISO do Omarchy.
- A redefinição de fábrica não é um apagamento seguro. Em uma unidade não criptografada, ele exclui seus arquivos, e em uma criptografada, ele altera a senha sem criptografar novamente o que estava lá. Se os dados eram sensíveis, use o procedimento de apagamento seguro do fabricante da unidade antes de reinstalar e entregar a máquina.
- Se você ativou o Secure Boot, [desative-o](#turn-off-secure-boot) antes da redefinição. Uma máquina que foi movida para o systemd-boot para o Secure Boot volta ao seu bootloader original, então seu próximo proprietário configura o Secure Boot do zero.

## Chaves de assinatura

Toda ISO e todo pacote do Omarchy é assinado, então você pode verificar se o que baixou é o que o Omarchy publicou. A chave pública para todas as assinaturas de ISO e pacotes do repositório do Omarchy é `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verificar em openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). O pacote `omarchy/omarchy-keyring` também a contém, e é como qualquer mudança futura de chave chega à sua máquina.

Você pode encontrar a assinatura de qualquer versão de ISO adicionando `.sig` à sua URL, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ou `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. As ISOs da edição da China começam com `omarchy-cn`, em vez disso, como `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

O Secure Boot faz seu computador verificar se o bootloader (o pequeno programa que inicia o Omarchy) e o kernel são assinados antes de iniciá-los, para que nada adulterado possa carregar na inicialização. Você não precisa dele para o uso cotidiano, mas alguns jogos precisam, como o [Fortnite](23-gaming.md#fortnite).

Ele funciona na maioria dos PCs Intel e AMD, e em máquinas ARM64 com UEFI com TPM 2.0, ARM SMMU e o kernel ARM64 assinado (`linux-omarchy-efi-signed`, como os laptops Snapdragon suportados). Não está disponível em Macs, no Raspberry Pi, no Steam Deck, no HP ZBook Ultra G3a 16 ou em máquinas ARM sem TPM 2.0 ou sem gerenciamento de chaves do UEFI Secure Boot. O ZBook precisa de uma solução alternativa para suspensão que entra em conflito com o Secure Boot.

A maneira mais fácil de configurá-lo é _Setup > Security > Secure Boot_ no menu do Omarchy (`Super + Space`), que guia você por tudo abaixo e reabre após cada reinicialização. Se esse item do menu não estiver lá, o Secure Boot não está disponível nesta instalação. Os passos abaixo são a mesma coisa feita à mão.

Vários passos acontecem nas suas configurações UEFI, a tela de configuração do firmware que costumava ser chamada de BIOS. `systemctl reboot --firmware-setup` reinicia direto nela.

### Antes de começar

Saiba do que você abre mão:

- A hibernação não funciona enquanto o Secure Boot está ativado.
- Alguns snapshots mais antigos não podem ser restaurados.

Então verifique cada um destes itens:

- **Windows com BitLocker?** [Suspenda o BitLocker](#windows-and-bitlocker) antes de mudar qualquer coisa nas suas configurações UEFI.
- **Atualizado?** Execute `omarchy update` e reinicie se ele pedir.
- **TPM 2.0 e IOMMU ativados?** Nas suas configurações UEFI, ative o **TPM 2.0**, o chip de segurança no seu computador (muitas vezes chamado de Intel PTT ou AMD fTPM), e o **IOMMU**, que delimita o que os dispositivos podem alcançar na memória (Intel VT-d ou AMD-Vi).
- **Você consegue limpar as chaves do Secure Boot?** Suas configurações UEFI precisam permitir. Alguns laptops, como muitos Razer Blades, não permitem e ainda não podem usar o Secure Boot.
- **Ainda no Limine com um disco MBR?** Antes que o Omarchy possa mudar para o systemd-boot para o Secure Boot, o disco que contém sua partição de sistema EFI precisa usar GPT. A mudança para antes de fazer alterações se encontrar MBR (`dos`).
- **Qual bootloader?** Execute `omarchy boot backend`. Se disser `limine`, você precisa usar o menu em vez dos passos abaixo, porque ele primeiro move seu computador para o systemd-boot, o bootloader de que o Secure Boot precisa. Isso leva duas reinicializações e não pode ser desfeito. A mudança exclui seus snapshots mais antigos, e o Windows pode sair do menu de inicialização, então certifique-se de que o próprio menu de inicialização do seu computador pode iniciar o Windows antes de começar.

### Ativando o Secure Boot

1. Verifique se o seu computador está pronto.

   ```bash
   sudo omarchy boot secure --check
   ```

   Se não imprimir nada, você está pronto. Se relatar um problema, corrija-o (veja [Solução de problemas](#troubleshooting)) e execute a verificação novamente.

2. Se você já configurou o Secure Boot do Omarchy e manteve suas chaves, ou gerencia suas chaves com `sbctl`, pule para o passo 3. Se você depende de outras chaves personalizadas do Secure Boot, pare aqui e consulte quem gerencia essas chaves. Limpá-las pode impedir outro sistema operacional de inicializar. Caso contrário, reinicie nas suas configurações UEFI com `systemctl reboot --firmware-setup`, limpe todas as chaves do Secure Boot conforme mostrado na tabela abaixo, depois salve e saia.

3. De volta ao Omarchy, inscreva as chaves do Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   No Snapdragon X2 HP OmniBook Ultra 14, reinicie direto nas configurações UEFI com `systemctl reboot --firmware-setup` e defina **Secure Boot** como **Enabled** antes de inicializar o Omarchy. Na primeira inicialização imediatamente após **Clear All Secure Boot Keys**, o firmware da HP pode apagar uma vez as chaves recém-inscritas (mesmo ao entrar na UEFI diretamente); se a UEFI ainda mostrar **Platform Key: Not Enrolled**, saia sem salvar, inscreva mais uma vez e depois ative o **Secure Boot** na UEFI. Em outros modelos, reinicie normalmente.

4. A maioria dos computadores ativa o Secure Boot sozinha depois disso. Se o seu não ativar, ative-o nas suas configurações UEFI. Em placas ASUS, defina também **OS Type** como **Windows UEFI Mode**.

5. Verifique se está funcionando. Todas as linhas devem dizer `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Se você suspendeu o BitLocker, inicialize no Windows e [ative-o novamente](#windows-and-bitlocker).

### Limpando as chaves do Secure Boot

Escolha a opção que limpa **todas** as chaves. Não escolha **Restore Factory Keys**, **Reset All Keys** ou **Reset BIOS Defaults**. Os nomes dos menus variam entre modelos, então consulte o manual do seu computador se não conseguir encontrar.

| Marca | Onde encontrar |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ative o **Custom Mode** e depois **Delete All Keys**. Deixe o Custom Mode ativado. Se a tela ficar preta na inicialização depois disso em um desktop com uma placa de vídeo, conecte o monitor à placa-mãe. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Em alguns modelos, **Reset to Setup Mode** não limpa todas elas. |
| **ASUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** como **Custom** e depois _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: defina **Secure Boot Mode** como **Custom**, desative **Provision Factory Default Keys** e depois _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** como **Custom** e depois _Key Management > Reset to Setup Mode_. Responda não se ele oferecer **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: defina **Secure Boot Mode** como **Custom** e depois _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ou _Boot Options_ no OmniBook): **Clear All Secure Boot Keys** e depois confirme ao reiniciar. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Deixe **Enforce Secure Boot** ativado. |

### Windows e BitLocker

O BitLocker é a criptografia de disco do Windows, e pode exigir sua chave de recuperação quando a configuração de inicialização muda. Então, se você também usa o Windows com BitLocker, suspenda-o enquanto configura o Secure Boot. (Suspender é suficiente aqui. Instalar o Omarchy ao lado do Windows é diferente: para isso, o BitLocker precisa ser [desativado completamente](04-dual-boot-install.md#bitlocker).)

Primeiro, salve sua chave de recuperação de 48 dígitos em algum lugar que não seja este computador. Depois, antes de mudar qualquer configuração UEFI, abra um terminal como administrador no Windows e execute:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quando estiver pronto para ativar o BitLocker novamente, inicie o Windows a partir do próprio menu de inicialização do seu computador e execute isto em um terminal de administrador.

```powershell
manage-bde -protectors -enable C:
```

### Desativando o Secure Boot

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
| A verificação menciona módulos DKMS | Módulos DKMS são drivers que seu computador compilou por conta própria, e o Secure Boot não pode carregá-los. Remova o pacote `-dkms` que ele nomeia e sua pasta restante em `/var/lib/dkms`, ou substitua-o pela versão assinada do Omarchy, como `linux-omarchy-nvidia-open` para `nvidia-open-dkms`. Para controles Xbox, execute `omarchy install gaming xbox-controllers`. Drivers assinados precisam que `linux-omarchy` seja seu único kernel, e que não seja impedido de receber atualizações. |
| O TPM 2.0 está faltando | Ative o **TPM 2.0** (Intel PTT ou AMD fTPM) nas suas configurações UEFI. Se houver uma configuração de banco PCR, escolha **SHA-256**. |
| O IOMMU está indisponível | Ative **Intel VT-d** ou **AMD-Vi** nas suas configurações UEFI. |
| `iommu.passthrough=0 missing or overridden` | Execute `sudo omarchy boot rebuild` e reinicie. |
| Um erro de chave `immutable` durante a inscrição | Seu firmware pode ter limpado apenas uma chave. Se você está configurando com chaves novas, use a opção que limpa **todas** as chaves do Secure Boot. |
| `SecureBoot=0` após reiniciar | Ative o **Secure Boot** nas suas configurações UEFI. Em placas ASUS, defina também **OS Type** como **Windows UEFI Mode**. |
| Um erro `extra signature` | Outra ferramenta, como `sbctl sign`, assinou novamente os arquivos de inicialização do Omarchy. Execute `sudo omarchy boot secure status` e use `sudo sbctl remove-file <path>` para cada caminho listado na linha `sbctl tracking`. Se o erro nomear o kernel, reinstale-o com `sudo pacman -S linux-omarchy`. Se nomear o loader, execute `sudo pacman -S systemd-boot-omarchy-signed`. Depois execute `sudo omarchy boot rebuild`. Não use `sbctl sign` nos arquivos do Omarchy. |
| A redefinição de fábrica ou a restauração de snapshot se recusa a executar | [Desative o Secure Boot](#turn-off-secure-boot) primeiro. |
