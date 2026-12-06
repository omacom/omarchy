# Segurança

O Omarchy leva a segurança extremamente a sério. Isto foi feito para ser um sistema operativo que pode usar para fazer _Trabalho a Sério_ no _Mundo Real_, onde perder um portátil não pode transformar-se numa emergência de segurança. Logo à partida, sem nada para configurar:

- **O ISO atual do Omarchy encripta o seu sistema e os seus ficheiros.** Usa o LUKS, a encriptação de disco padrão do Linux. A sua palavra-passe do disco protege os seus ficheiros se o seu computador se perder ou for roubado. Instalações mais antigas podem ter sido configuradas sem encriptação.
- **A firewall está ativada.** Todo o tráfego de entrada está bloqueado, exceto o pouco de que uma rede doméstica precisa. Veja [a firewall](#the-firewall).
- **As correções de segurança chegam rapidamente.** O Arch, a distribuição em que o Omarchy assenta, é uma distribuição rolling, por isso uma correção para qualquer vulnerabilidade fica disponível assim que é empacotada. Execute `omarchy update` e já a tem.
- **O seu software vem de uma lista curta de fontes.** Veja [de onde vem o seu software](#where-your-software-comes-from).

O resto deste capítulo é o que pode alterar: as suas palavras-passe, quando a máquina as pede, como entregar uma máquina a outra pessoa e o Secure Boot. Para início de sessão com impressão digital e FIDO2, veja [autenticação por hardware](38-hardware-authentication.md).

## Alterar as suas palavras-passe

Uma instalação encriptada tem duas palavras-passe: uma desbloqueia a unidade no arranque, a outra é para o início de sessão e para o `sudo`. A configuração torna-as iguais, e _Update > Password_ no menu do Omarchy (`Super + Space`) altera ambas em conjunto, para se manterem iguais. Pede a palavra-passe atual da unidade, depois a nova, altera a da unidade e, em seguida, define a sua palavra-passe de início de sessão para corresponder.

- Numa máquina sem encriptação de unidade, altera apenas a sua palavra-passe de início de sessão.
- Se uma alteração for interrompida, execute novamente _Update > Password_. Pede a palavra-passe que desbloqueia agora a unidade, termina a alteração e define a sua palavra-passe de início de sessão para essa.
- Para alterar a palavra-passe de outra unidade encriptada, execute `omarchy drive password` num terminal.

## Sudo sem palavra-passe

Por vezes quer que o `sudo` deixe de pedir, na maioria das vezes quando um agente de IA está a fazer um longo trecho de trabalho de sistema por si. _Setup > Security > Passwordless Sudo_ pergunta durante quanto tempo permitir o acesso: **15 minutos**, **1 Hora**, **1 Dia** ou **Permanentemente**. Aparece um ícone de aviso vermelho junto aos outros indicadores na barra superior enquanto o acesso estiver ativo. Clique nele ou execute novamente o comando para desativar o acesso. Também pode passar o seu próprio número de minutos (de 1 a 1440) com `omarchy sudo passwordless 30`, ou usar `omarchy sudo passwordless permanent`.

O acesso temporizado expira automaticamente, incluindo imediatamente após retomar de uma suspensão que tenha ultrapassado o prazo. Reiniciar o computador termina-o mais cedo. O acesso permanente sobrevive a reinícios e permanece ativado até o desativar.

Uma atualização do Omarchy pode terminar mais cedo o acesso temporizado. E se o comando comunicar um erro de autorização ou de limpeza, resolva-o antes de tentar novamente: um erro não significa que o acesso sem palavra-passe esteja desativado.

Tenha os olhos bem abertos quanto a isto: enquanto estiver ativado, qualquer coisa que esteja a ser executada como o seu utilizador pode fazer qualquer coisa como root sem que lhe seja pedido nada. É esse todo o objetivo, e é também todo o risco.

## Início de sessão sem palavra-passe

Algumas máquinas têm de arrancar sem ninguém presente para escrever a palavra-passe do disco: uma máquina remota, um servidor doméstico ou uma que entregou a um agente. _Setup > Security > Passwordless Login_ coloca na imagem de arranque uma chave que desbloqueia o disco, para a máquina arrancar diretamente para o seu ambiente de trabalho, no **Próximo arranque**, nos **Próximos 3 arranques** ou **Sempre**. Ao acordar da suspensão, também deixa de pedir a sua palavra-passe. Execute-o novamente para o desativar, o que remove a chave do disco.

Enquanto estiver ativado, a encriptação já não protege a máquina contra alguém que a leve: a chave viaja com ela. Ative-o apenas durante o tempo de que precisar. (Para instalações sem intervenção manual dessas máquinas, veja [instalações não assistidas](06-unattended-installs.md).)

## Agente SSH

Se a sua chave SSH tiver uma frase-passe, é-lhe pedida sempre que faz `ssh` ou `git push`. Um agente SSH mantém a chave desbloqueada por si, para escrever a frase-passe apenas uma vez. O Omarchy não executa nenhum por predefinição, mas ativá-lo é um único passo:

1. Escolha _Setup > Security > SSH Agent_ no menu do Omarchy.
2. Termine a sessão e volte a iniciá-la, para todas as aplicações ficarem a saber dele.

Na primeira vez que usar uma chave com frase-passe, uma caixa de diálogo pede-lha, com a opção de a memorizar no seu chaveiro para não lhe voltar a ser pedida.

Para o desativar, escolha _Remove > Services > SSH Agent_ e termine a sessão e volte a iniciá-la.

Se usar o 1Password para as suas chaves SSH, não precisa disto. O 1Password tem o seu próprio agente.

## A firewall

A firewall está ativada por predefinição e bloqueia todo o tráfego de entrada, com algumas exceções:

| Entrada permitida | Porquê |
| --- | --- |
| Porta 53317 | Partilha de ficheiros [LocalSend](https://localsend.org/) |
| Multicast DNS (porta 5353) | Permite que impressoras e outros dispositivos na sua rede se encontrem uns aos outros. Também anuncia lá o nome do seu computador. |
| Ping, DHCP e descoberta UPnP | As permissões por predefinição do UFW, incluindo obter um endereço do seu router |
| Consultas DNS de contentores Docker | Aceites apenas no endereço da bridge do Docker (172.17.0.1), o resolvedor do próprio computador, a partir dos intervalos de endereços privados que o Docker atribui aos seus contentores |

Mais duas coisas estão bloqueadas que talvez esperasse que estivessem abertas:

- **O SSH está desativado** até o ativar através de _Setup > Security > SSHD_, que autoriza a sua chave SSH, desativa os inícios de sessão com palavra-passe e só então abre a porta 22 (com limite de taxa contra força bruta).
- **O Docker não consegue abrir portas para o mundo por acidente.** O Omarchy usa a configuração [ufw-docker](https://github.com/chaifeng/ufw-docker) para impedir que os seus contentores fiquem expostos.

## De onde vem o seu software

Por predefinição, o Omarchy depende apenas de pacotes dos repositórios core/extra/multilib do próprio Arch (os do Arch Linux ARM em máquinas ARM) e do seu próprio Omarchy Package Repository. Pode instalar software a partir do AUR, mas a instalação de base não o faz. Apenas algumas instalações opcionais, como os navegadores de terceiros, vão buscar pacotes ao AUR.

A infraestrutura de distribuição do Omarchy (os ISOs, os pacotes do Omarchy, o mirror do Arch) está alojada na CDN da Cloudflare, atrás da sua proteção contra DDoS, o que a mantém disponível. Tudo está assinado; veja [chaves de assinatura](#signing-keys).

## Entregar uma máquina que já usou

Se for entregar a sua máquina a outra pessoa, não tem de a reinstalar. Execute _Remove > Factory Reset_ no menu do Omarchy, escreva `reset` para confirmar, introduza a sua palavra-passe de encriptação da unidade se lhe for pedida e reinicie.

Isso apaga todas as contas de utilizador e tudo o que está em `/home`, deita fora todos os pacotes e alterações ao sistema que fez desde a instalação e limpa a identidade da máquina: ligações de rede, chaves de anfitrião e tudo. O que volta a arrancar é o assistente de configuração do primeiro arranque, pronto para o novo proprietário introduzir o seu próprio nome e uma palavra-passe, que também desbloqueia a unidade se estiver encriptada.

Três coisas que deve saber antes:

- Funciona ao restaurar o [instantâneo](48-system-snapshots.md) de base que o instalador cria, por isso só está disponível em máquinas instaladas a partir do ISO do Omarchy.
- A reposição de fábrica não é uma eliminação segura. Numa unidade não encriptada, apaga os seus ficheiros e, numa unidade encriptada, altera a palavra-passe sem voltar a encriptar o que lá estava. Se os dados eram sensíveis, use o procedimento de eliminação segura do fabricante da unidade antes de reinstalar e entregar a máquina.
- Se ativou o Secure Boot, [desative-o](#turn-off-secure-boot) antes da reposição. Uma máquina que foi mudada para o systemd-boot para o Secure Boot volta ao seu bootloader original, para o próximo proprietário configurar o Secure Boot desde o início.

## Chaves de assinatura

Todos os ISOs e pacotes do Omarchy estão assinados, para poder verificar que aquilo que descarregou é o que o Omarchy publicou. A chave pública para todas as assinaturas de ISOs e pacotes do repositório do Omarchy é `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verificar em openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). O pacote `omarchy/omarchy-keyring` também a contém, e é assim que qualquer futura alteração de chave chega à sua máquina.

Pode encontrar a assinatura de qualquer lançamento de ISO ao acrescentar `.sig` ao seu URL, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ou `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Os ISOs da edição da China começam antes com `omarchy-cn`, como `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

O Secure Boot faz o seu computador verificar se o bootloader (o pequeno programa que inicia o Omarchy) e o kernel estão assinados antes de os iniciar, para nada que tenha sido adulterado poder ser carregado no arranque. Não precisa dele para a utilização do dia a dia, mas alguns jogos precisam, como o [Fortnite](23-gaming.md#fortnite).

Funciona na maioria dos PCs Intel e AMD, e em máquinas UEFI ARM64 com TPM 2.0, ARM SMMU e o kernel ARM64 assinado (`linux-omarchy-efi-signed`, como os portáteis Snapdragon suportados). Não está disponível em Macs, no Raspberry Pi, na Steam Deck, no HP ZBook Ultra G3a 16, nem em máquinas ARM sem TPM 2.0 ou sem gestão de chaves do UEFI Secure Boot. O ZBook precisa de uma solução alternativa para a suspensão que entra em conflito com o Secure Boot.

A forma mais fácil de o configurar é _Setup > Security > Secure Boot_ no menu do Omarchy (`Super + Space`), que o guia por tudo o que se segue e volta a abrir após cada reinício. Se esse item de menu não estiver lá, o Secure Boot não está disponível nesta instalação. Os passos abaixo são a mesma coisa feita à mão.

Vários passos acontecem nas suas definições UEFI, o ecrã de configuração do firmware que antes se chamava BIOS. `systemctl reboot --firmware-setup` reinicia diretamente para lá.

### Antes de começar

Saiba do que abdica:

- A hibernação não funciona enquanto o Secure Boot estiver ativado.
- Alguns instantâneos mais antigos não podem ser restaurados.

Depois verifique cada um destes pontos:

- **Windows com BitLocker?** [Suspenda o BitLocker](#windows-and-bitlocker) antes de alterar qualquer coisa nas suas definições UEFI.
- **Atualizado?** Execute `omarchy update` e reinicie se lhe for pedido.
- **TPM 2.0 e IOMMU ativados?** Nas suas definições UEFI, ative o **TPM 2.0**, o chip de segurança no seu computador (muitas vezes chamado Intel PTT ou AMD fTPM), e o **IOMMU**, que limita aquilo a que os dispositivos podem aceder na memória (Intel VT-d ou AMD-Vi).
- **Consegue limpar as chaves do Secure Boot?** As suas definições UEFI têm de o permitir. Alguns portáteis, como muitos Razer Blades, não o permitem e ainda não conseguem usar o Secure Boot.
- **Qual é o bootloader?** Execute `omarchy boot backend`. Se disser `limine`, tem de usar o menu em vez dos passos abaixo, porque primeiro muda o seu computador para o systemd-boot, o bootloader de que o Secure Boot precisa. Isso demora dois reinícios e não pode ser anulado. A mudança apaga os seus instantâneos mais antigos e o Windows pode desaparecer do menu de arranque, por isso certifique-se de que o próprio menu de arranque do seu computador consegue iniciar o Windows antes de começar.

### Ativar o Secure Boot

1. Verifique se o seu computador está pronto.

   ```bash
   sudo omarchy boot secure --check
   ```

   Se não imprimir nada, está pronto. Se comunicar um problema, corrija-o (veja [Resolução de problemas](#troubleshooting)) e execute novamente a verificação.

2. Se já configurou o Secure Boot do Omarchy e manteve as suas chaves, ou se gere as suas chaves com o `sbctl`, salte para o passo 3. Se depender de outras chaves personalizadas do Secure Boot, pare aqui e confirme com quem gere essas chaves. Limpá-las pode impedir outro sistema operativo de arrancar. Caso contrário, reinicie para as definições UEFI com `systemctl reboot --firmware-setup`, limpe todas as chaves do Secure Boot como mostrado na tabela abaixo e, depois, guarde e saia.

3. De volta ao Omarchy, registe as chaves do Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   No Snapdragon X2 HP OmniBook Ultra 14, reinicie diretamente para as definições UEFI com `systemctl reboot --firmware-setup` e defina **Secure Boot** como **Enabled** antes de arrancar o Omarchy. No primeiro arranque imediatamente após **Clear All Secure Boot Keys**, o firmware da HP pode apagar uma vez as chaves recém-registadas (mesmo quando entra diretamente no UEFI); se o UEFI ainda mostrar **Platform Key: Not Enrolled**, saia sem guardar, registe novamente mais uma vez e, depois, ative o **Secure Boot** no UEFI. Noutros modelos, reinicie normalmente.

4. A maioria dos computadores ativa o Secure Boot por si própria depois disto. Se o seu não o fizer, ative-o nas suas definições UEFI. Nas placas ASUS, defina também **OS Type** como **Windows UEFI Mode**.

5. Verifique se está a funcionar. Todas as linhas devem dizer `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Se suspendeu o BitLocker, arranque no Windows e [volte a ativá-lo](#windows-and-bitlocker).

### Limpar as chaves do Secure Boot

Escolha a opção que limpa **todas** as chaves. Não escolha **Restore Factory Keys**, **Reset All Keys** nem **Reset BIOS Defaults**. Os nomes dos menus variam entre modelos, por isso consulte o manual do seu computador se não a encontrar.

| Marca | Onde encontrar |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ative o **Custom Mode** e, depois, **Delete All Keys**. Deixe o Custom Mode ativado. Se depois disso o ecrã continuar preto no arranque num computador de secretária com uma placa gráfica, ligue o monitor à placa-mãe. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Em alguns modelos, **Reset to Setup Mode** não as limpa todas. |
| **ASUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** como **Custom** e, depois, _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: defina **Secure Boot Mode** como **Custom**, desative **Provision Factory Default Keys** e, depois, _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** como **Custom** e, depois, _Key Management > Reset to Setup Mode_. Responda não se lhe for oferecido **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: defina **Secure Boot Mode** como **Custom** e, depois, _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ou _Boot Options_ no OmniBook): **Clear All Secure Boot Keys** e, depois, confirme quando reiniciar. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Deixe **Enforce Secure Boot** ativado. |

### Windows e BitLocker

O BitLocker é a encriptação de disco do Windows e pode exigir a sua chave de recuperação quando a configuração de arranque muda. Por isso, se também usar o Windows com BitLocker, suspenda-o enquanto configura o Secure Boot. (Suspender chega aqui. Instalar o Omarchy ao lado do Windows é diferente: para isso, o BitLocker tem de ser [totalmente desativado](04-dual-boot-install.md#bitlocker).)

Primeiro, guarde a sua chave de recuperação de 48 dígitos noutro lugar que não este computador. Depois, antes de alterar quaisquer definições UEFI, abra um terminal como administrador no Windows e execute:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quando estiver pronto para voltar a ativar o BitLocker, inicie o Windows a partir do próprio menu de arranque do seu computador e execute isto num terminal de administrador.

```powershell
manage-bde -protectors -enable C:
```

### Desativar o Secure Boot

1. Se usar o Windows com BitLocker, [suspenda-o](#windows-and-bitlocker) primeiro.
2. Reinicie para as definições UEFI com `systemctl reboot --firmware-setup` e defina **Secure Boot** como **Disabled**.
3. De volta ao Omarchy, execute:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Se suspendeu o BitLocker, arranque no Windows e [volte a ativá-lo](#windows-and-bitlocker).

### Resolução de problemas

| Problema | Correção |
|---|---|
| A verificação menciona módulos DKMS | Os módulos DKMS são controladores que o seu computador construiu por si próprio, e o Secure Boot não os consegue carregar. Remova o pacote `-dkms` que ela indicar e a sua pasta restante em `/var/lib/dkms`, ou substitua-o pela versão assinada do Omarchy, como `linux-omarchy-nvidia-open` para `nvidia-open-dkms`. Para comandos Xbox, execute `omarchy install gaming xbox-controllers`. Os controladores assinados precisam que o `linux-omarchy` seja o seu único kernel e que não seja impedido de receber atualizações. |
| O TPM 2.0 está em falta | Ative o **TPM 2.0** (Intel PTT ou AMD fTPM) nas suas definições UEFI. Se houver uma definição de banco PCR, escolha **SHA-256**. |
| O IOMMU não está disponível | Ative o **Intel VT-d** ou **AMD-Vi** nas suas definições UEFI. |
| `iommu.passthrough=0 missing or overridden` | Execute `sudo omarchy boot rebuild` e reinicie. |
| Um erro de chave `immutable` durante o registo | O seu firmware pode ter limpado apenas uma chave. Se estiver a configurar com chaves novas, use a opção que limpa **todas** as chaves do Secure Boot. |
| `SecureBoot=0` após reiniciar | Ative o **Secure Boot** nas suas definições UEFI. Nas placas ASUS, defina também **OS Type** como **Windows UEFI Mode**. |
| Um erro `extra signature` | Outra ferramenta, como `sbctl sign`, voltou a assinar os ficheiros de arranque do Omarchy. Execute `sudo omarchy boot secure status` e use `sudo sbctl remove-file <path>` para cada caminho indicado na linha `sbctl tracking`. Se o erro indicar o kernel, reinstale-o com `sudo pacman -S linux-omarchy`. Se indicar o loader, execute `sudo pacman -S systemd-boot-omarchy-signed`. Depois execute `sudo omarchy boot rebuild`. Não use `sbctl sign` nos ficheiros do Omarchy. |
| A reposição de fábrica ou o restauro de um instantâneo recusa-se a executar | [Desative primeiro o Secure Boot](#turn-off-secure-boot). |
