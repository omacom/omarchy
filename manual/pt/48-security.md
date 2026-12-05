# Segurança

O Omarchy leva a segurança extremamente a sério. Isto pretende ser um sistema operativo que pode utilizar para fazer _Trabalho a Sério_ no _Mundo Real_. Onde perder um portátil não pode dar origem a uma emergência de segurança. Por isso, eis o que fazemos:

1. *A encriptação total do disco está sempre ativada*: Este é o passo mais importante para garantir a proteção física dos seus dados. Se o seu computador se perder ou for roubado, os dados estão totalmente encriptados com o LUKS (Linux Unified Key Setup) normal.
2. *A firewall está ativada por omissão*: Todo o tráfego de entrada está bloqueado por omissão, com algumas exceções: a porta 53317 para o [LocalSend](https://localsend.org/); os pedidos DNS para o resolvedor do próprio computador no endereço da bridge do Docker (172.17.0.1), aceites a partir dos intervalos de endereços privados que o Docker atribui aos seus contentores; e o DNS multicast (porta 5353), que permite que impressoras e outros dispositivos na sua rede se encontrem entre si e também anuncia aí o nome do seu computador. Para além dessas, a firewall mantém as permissões normais do UFW para ping, para obter um endereço do seu router (DHCP) e para a descoberta UPnP. Até o ssh está desativado até o ativar através de _Setup > Security > SSHD_, que autoriza a sua chave SSH, desativa os inícios de sessão com palavra-passe e só então abre a porta 22 (com limite de taxa contra força bruta). Até restringimos o acesso ao Docker com a configuração [ufw-docker](https://github.com/chaifeng/ufw-docker) para impedir que os seus contentores fiquem acidentalmente expostos ao mundo.
3. *O Arch tem sempre as atualizações mais recentes*: O Arch, a distribuição subjacente em que o Omarchy assenta, é uma distribuição rolling. Isto significa que qualquer vulnerabilidade de segurança descoberta e corrigida em qualquer pacote fica rapidamente disponível para instalação com `omarchy-update`. Dessa forma, está sempre a executar as versões mais recentes e mais seguras de tudo.
4. *O Omarchy mantém os seus próprios pacotes e mirror*: O Omarchy depende apenas, por omissão, de pacotes dos repositórios core/extra/multilib do próprio Arch (os do Arch Linux ARM em máquinas ARM) e do seu próprio Omarchy Package Repository. Pode instalar software diretamente a partir do AUR, mas a instalação base não o faz — apenas algumas instalações opcionais, como os browsers de terceiros, recorrem ao AUR.
5. *A Cloudflare protege-nos contra DDoS*: A infraestrutura de distribuição do Omarchy — as ISO, os pacotes do Omarchy, o mirror do Arch — está protegida atrás do formidável escudo anti-DDoS da Cloudflare e alojada na CDN da mesma. Isto proporciona uma disponibilidade soberba.

## Alterar as suas palavras-passe

Numa instalação encriptada, tem duas palavras-passe: a que desbloqueia a unidade no arranque e a que utiliza para iniciar sessão e para o `sudo`. A configuração inicial torna-as iguais. A opção _Update > Password_ no menu do Omarchy altera ambas ao mesmo tempo, para que continuem iguais: pede a palavra-passe atual da unidade, depois a nova, altera a da unidade e depois define a sua palavra-passe de início de sessão para corresponder. Sem encriptação da unidade, altera apenas a sua palavra-passe de início de sessão. Se uma alteração for interrompida, execute _Update > Password_ novamente: pede a palavra-passe que desbloqueia agora a unidade, conclui a alteração e define a sua palavra-passe de início de sessão para essa. Para alterar a palavra-passe de outra unidade encriptada, execute `omarchy-drive-password` num terminal.

## Passar uma máquina que já utilizou

Se vai entregar a sua máquina a outra pessoa, não tem de a reinstalar. Execute _Remove > Factory Reset_ no menu do Omarchy, escreva `reset` para confirmar, introduza a sua palavra-passe de encriptação da unidade se lhe for pedida e reinicie. Isso apaga todas as contas de utilizador e tudo o que está em `/home`, deita fora todos os pacotes e alterações ao sistema que fez desde a instalação e limpa a identidade da máquina — ligações de rede, chaves de host e tudo. O que volta a arrancar é o assistente de configuração do primeiro arranque, pronto para o novo proprietário introduzir o seu próprio nome e uma palavra-passe, que também desbloqueia a unidade se esta estiver encriptada.

Funciona através do restauro do snapshot de base que o instalador cria, por isso só está disponível em máquinas instaladas a partir da ISO do Omarchy. E numa unidade instalada sem encriptação, como os instaladores mais antigos permitiam, uma reposição é uma eliminação e não uma limpeza segura, pelo que, se os dados eram sensíveis, faça antes uma instalação de raiz. Se ativou o Secure Boot, [desative-o](#turn-off-secure-boot) antes da reposição. Uma máquina que foi mudada para o systemd-boot para o Secure Boot volta ao seu carregador de arranque original, para que o próximo proprietário configure o Secure Boot desde o início.

## Sudo sem palavra-passe

Por vezes, quer que o `sudo` deixe de pedir, o mais frequentemente quando um agente de IA está a fazer um longo período de trabalho no sistema por si. A opção _Setup > Security > Passwordless Sudo_ pergunta durante quanto tempo pretende permitir o acesso: **15 minutos**, **1 Hora**, **1 Dia** ou **Permanentemente**. Surge um ícone de aviso vermelho ao lado dos outros indicadores da barra de menus enquanto o acesso estiver ativo. Clique nele ou execute novamente o comando para desativar o acesso. Também pode passar o seu próprio número de minutos (de 1 a 1440) com `omarchy-sudo-passwordless 30`, ou utilizar `omarchy-sudo-passwordless permanent`.

O acesso temporizado expira automaticamente, incluindo imediatamente após retomar de uma suspensão que ultrapassou o prazo. Reiniciar o computador termina-o mais cedo. O acesso permanente sobrevive aos reinícios e mantém-se ativado até o desativar.

Atualizar ou remover o pacote de definições do Omarchy termina qualquer concessão temporária antes de o suporte de expiração da mesma mudar. Se o comando comunicar um erro de autorização ou de limpeza, resolva-o antes de tentar ativar outra concessão; um erro não significa que o acesso sem palavra-passe esteja inativo.

Tenha os olhos bem abertos quanto a isto: enquanto estiver ativado, tudo o que estiver a ser executado como o seu utilizador pode fazer qualquer coisa como root sem que lhe seja pedido nada. É exatamente esse o objetivo, e é também exatamente esse o risco.

## Início de sessão sem palavra-passe

Algumas máquinas têm de arrancar sem ninguém presente para escrever a palavra-passe do disco: uma máquina remota, um servidor doméstico ou uma que entregou a um agente. A opção _Setup > Security > Passwordless Login_ coloca uma chave que desbloqueia o disco na imagem de arranque, para que a máquina arranque diretamente para o seu ambiente de trabalho, no **Próximo arranque**, nos **Próximos 3 arranques** ou **Sempre**. Ao despertar da suspensão, também deixa de pedir a sua palavra-passe. Execute-o novamente para o desativar, o que remove a chave do disco.

Enquanto estiver ativado, a encriptação já não protege a máquina contra alguém que a leve: a chave viaja com ela. Ative-o apenas durante o tempo de que precisar.

## Secure Boot

O Secure Boot faz com que o seu computador verifique se o carregador de arranque e o kernel estão assinados antes de os iniciar. Alguns jogos precisam dele, como o [Fortnite](26-gaming.md#fortnite). Funciona na maioria dos PC Intel e AMD. Não está disponível em máquinas ARM (portáteis RTX Spark, o DGX Spark, portáteis Snapdragon, o Raspberry Pi), em Macs, na Steam Deck nem no HP ZBook Ultra G3a 16. O ZBook precisa de uma solução alternativa para a suspensão que entra em conflito com o Secure Boot.

### Antes de começar

- Se também utiliza o Windows com o BitLocker, [suspenda o BitLocker](#windows-and-bitlocker) antes de alterar seja o que for nas suas definições UEFI.
- Execute `omarchy update` e reinicie se lhe for pedido.
- Nas suas definições UEFI, ative o **TPM 2.0** (muitas vezes chamado Intel PTT ou AMD fTPM) e o **IOMMU** (Intel VT-d ou AMD-Vi).
- As suas definições UEFI têm de lhe permitir limpar as chaves do Secure Boot. Alguns portáteis, como muitos Razer Blades, não o permitem e ainda não podem utilizar o Secure Boot.
- A forma mais fácil é _Setup > Security > Secure Boot_ no menu do Omarchy (`Super + Space`), que o guia por tudo o que se segue e volta a abrir após cada reinício. Se esse item de menu não estiver lá, o Secure Boot não está disponível nesta instalação.
- Execute primeiro `omarchy-boot-backend`. Se disser `limine`, tem de utilizar o menu, porque este começa por mudar o seu computador para o systemd-boot, o carregador de arranque de que o Secure Boot precisa. Isso demora dois reinícios e não pode ser anulado. A mudança apaga os seus snapshots mais antigos e o Windows pode desaparecer do menu de arranque, por isso certifique-se de que o menu de arranque do próprio computador consegue iniciar o Windows antes de começar.
- A hibernação não funciona enquanto o Secure Boot estiver ativado e alguns snapshots mais antigos não podem ser restaurados.

### Ativar o Secure Boot

1. Verifique se o seu computador está pronto.

   ```bash
   sudo omarchy boot secure --check
   ```

   Se não imprimir nada, está pronto. Se comunicar um problema, corrija-o (consulte [Resolução de problemas](#troubleshooting)) e execute a verificação novamente.

2. Se já configurou o Omarchy Secure Boot e manteve as suas chaves, ou se gere as suas chaves com o `sbctl`, avance para o passo 3. Se depende de outras chaves personalizadas do Secure Boot, pare aqui e confirme com quem gere essas chaves. Limpá-las pode impedir outro sistema operativo de arrancar. Caso contrário, reinicie para as suas definições UEFI com `systemctl reboot --firmware-setup`, limpe todas as chaves do Secure Boot como mostrado na tabela abaixo e depois guarde e saia.

3. De volta ao Omarchy, ative o Secure Boot e reinicie:

   ```bash
   sudo omarchy boot secure enable
   ```

4. A maioria dos computadores ativa o Secure Boot automaticamente depois disto. Se o seu não o fizer, ative-o nas suas definições UEFI. Nas placas ASUS, defina também **OS Type** para **Windows UEFI Mode**.

5. Verifique se está a funcionar. Todas as linhas devem dizer `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Se suspendeu o BitLocker, arranque no Windows e [volte a ativá-lo](#windows-and-bitlocker).

### Limpar as chaves do Secure Boot

Escolha a opção que limpa **todas** as chaves. Não escolha **Restore Factory Keys**, **Reset All Keys** nem **Reset BIOS Defaults**. Os nomes dos menus variam entre modelos, por isso consulte o manual do seu computador se não a encontrar.

| Marca | Onde encontrar |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ative o **Custom Mode** e depois **Delete All Keys**. Deixe o Custom Mode ativado. Se, depois disto, o ecrã ficar preto no arranque num computador de secretária com uma placa gráfica, ligue antes o monitor à placa principal. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Em alguns modelos, o **Reset to Setup Mode** não as limpa todas. |
| **ASUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** para **Custom** e depois _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: defina **Secure Boot Mode** para **Custom**, desative **Provision Factory Default Keys** e depois _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** para **Custom** e depois _Key Management > Reset to Setup Mode_. Responda não se lhe for oferecido **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: defina **Secure Boot Mode** para **Custom** e depois _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys** e depois confirme quando reiniciar. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Deixe **Enforce Secure Boot** ativado. |

### Windows e BitLocker

Se também utiliza o Windows com o BitLocker, guarde a sua chave de recuperação de 48 dígitos num local que não seja este computador. Antes de alterar quaisquer definições UEFI, abra um terminal como administrador no Windows e execute:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quando estiver pronto para voltar a ativar o BitLocker, inicie o Windows a partir do menu de arranque do próprio computador e execute isto num terminal de administrador.

```powershell
manage-bde -protectors -enable C:
```

### Desativar o Secure Boot

1. Se utiliza o Windows com o BitLocker, [suspenda-o](#windows-and-bitlocker) primeiro.
2. Reinicie para as suas definições UEFI com `systemctl reboot --firmware-setup` e defina **Secure Boot** para **Disabled**.
3. De volta ao Omarchy, execute:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Se suspendeu o BitLocker, arranque no Windows e [volte a ativá-lo](#windows-and-bitlocker).

### Resolução de problemas

| Problema | Correção |
|---|---|
| A verificação menciona módulos DKMS | O Secure Boot não consegue carregar controladores que o seu computador compilou sozinho. Remova o pacote `-dkms` que é mencionado e a sua pasta restante em `/var/lib/dkms`, ou substitua-o pela versão assinada do Omarchy, como `linux-omarchy-nvidia-open` para `nvidia-open-dkms`. Para comandos Xbox, execute `omarchy install gaming xbox-controllers`. Os controladores assinados precisam que o `linux-omarchy` seja o seu único kernel e que não esteja impedido de receber atualizações. |
| Falta o TPM 2.0 | Ative o **TPM 2.0** (Intel PTT ou AMD fTPM) nas suas definições UEFI. Se houver uma definição de banco PCR, escolha **SHA-256**. |
| O IOMMU não está disponível | Ative o **Intel VT-d** ou o **AMD-Vi** nas suas definições UEFI. |
| `iommu.passthrough=0 missing or overridden` | Execute `sudo omarchy-boot-rebuild` e reinicie. |
| Um erro de chave `immutable` durante o registo | O seu firmware pode ter limpo apenas uma chave. Se estiver a configurar com chaves novas, utilize a opção que limpa **todas** as chaves do Secure Boot. |
| `SecureBoot=0` após reiniciar | Ative o **Secure Boot** nas suas definições UEFI. Nas placas ASUS, defina também **OS Type** para **Windows UEFI Mode**. |
| Um erro `extra signature` | Outra ferramenta, como o `sbctl sign`, voltou a assinar os ficheiros de arranque do Omarchy. Execute `sudo omarchy boot secure status` e utilize `sudo sbctl remove-file <path>` para cada caminho listado na linha `sbctl tracking`. Se o erro mencionar o kernel, reinstale-o com `sudo pacman -S linux-omarchy`. Se mencionar o carregador, execute `sudo pacman -S systemd-boot-omarchy-signed`. Depois execute `sudo omarchy-boot-rebuild`. Não utilize o `sbctl sign` nos ficheiros do Omarchy. |
| A reposição de fábrica ou o restauro de um snapshot recusa-se a executar | [Desative primeiro o Secure Boot](#turn-off-secure-boot). |

## Chaves de assinatura

A chave pública para todas as assinaturas das ISO e para o pacote do repositório do Omarchy é `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verificar em openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). O pacote `omarchy/omarchy-keyring` também a contém e será utilizado para distribuir quaisquer potenciais atualizações sem problemas.

Pode encontrar a assinatura de qualquer lançamento ISO ao adicionar `.sig` ao seu URL, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ou `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. As ISO da edição da China começam, em vez disso, com `omarchy-cn`, como `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.
