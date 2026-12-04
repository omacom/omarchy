# Segurança

O Omarchy leva a segurança extremamente a sério. Isto pretende ser um sistema operativo que pode usar para fazer _Trabalho a Sério_ no _Mundo Real_. Onde perder um portátil não pode levar a uma emergência de segurança. Por isso, eis o que fazemos:

1. *Encriptação total do disco está sempre ativa*: Este é o passo mais importante para proteger fisicamente os seus dados. Se o seu computador for perdido ou roubado, os dados estão totalmente encriptados usando o LUKS (Linux Unified Key Setup) padrão.
2. *Firewall ativada por predefinição*: Todas as comunicações que chegam são bloqueadas por predefinição, com algumas exceções: a porta 53317 para o [LocalSend](https://localsend.org/); consultas DNS para o resolvedor do próprio computador no endereço da bridge do Docker (172.17.0.1), aceites a partir dos intervalos de endereços privados que o Docker atribui aos seus contentores; e DNS multicast (porta 5353), que permite que impressoras e outros dispositivos na sua rede se encontrem uns aos outros e também anuncia o nome do seu computador aí. Para além dessas, a firewall mantém as permissões padrão do UFW para ping, para obter um endereço do seu router (DHCP) e para descoberta UPnP. Até o ssh está desligado até o ativar através de _Setup > Security > SSHD_, o que autoriza a sua chave SSH, desliga os inícios de sessão com palavra-passe e só então abre a porta 22 (com limite de ritmo contra força bruta). Até bloqueamos o acesso ao Docker usando a configuração [ufw-docker](https://github.com/chaifeng/ufw-docker) para evitar que os seus contentores sejam expostos acidentalmente ao mundo.
3. *O Arch tem sempre as atualizações mais recentes*: O Arch, a distribuição subjacente sobre a qual o Omarchy é construído, é uma distribuição rolling. Isto significa que qualquer vulnerabilidade de segurança que seja descoberta e corrigida em qualquer pacote fica rapidamente disponível para instalação usando `omarchy-update`. Dessa forma, está sempre a correr as versões mais recentes e mais seguras de tudo.
4. *O Omarchy mantém os seus próprios pacotes e mirror*: O Omarchy só depende de pacotes dos repositórios core/extra/multilib do próprio Arch (os do Arch Linux ARM em máquinas ARM) e do seu próprio Repositório de Pacotes do Omarchy por predefinição. Pode instalar software diretamente a partir da AUR, mas a instalação de base não o faz — apenas algumas instalações opcionais, como os navegadores de terceiros, vão buscar à AUR.
5. *A Cloudflare protege-nos de DDoS*: A infraestrutura de distribuição do Omarchy — os ISOs, os pacotes do Omarchy, o mirror do Arch — está protegida atrás do formidável escudo DDoS da Cloudflare e alojada na CDN deles. Isto proporciona uma disponibilidade soberba.

## Alterar as suas palavras-passe

Tem duas palavras-passe numa instalação encriptada: a que desbloqueia a unidade ao arrancar, e a que usa para iniciar sessão e para o `sudo`. A configuração inicial torna-as iguais. _Update > Password_ no menu do Omarchy altera ambas de uma só vez, para que continuem iguais: pede a palavra-passe atual da unidade, depois a nova, altera a da unidade e depois define a sua palavra-passe de início de sessão para corresponder. Sem encriptação da unidade, altera apenas a sua palavra-passe de início de sessão. Se uma alteração for interrompida, execute _Update > Password_ outra vez: pede a palavra-passe que desbloqueia a unidade agora, termina a alteração e define a sua palavra-passe de início de sessão para essa. Para alterar a palavra-passe de outra unidade encriptada, execute `omarchy-drive-password` num terminal.

## Entregar uma máquina que já utilizou

Se está a entregar a sua máquina a outra pessoa, não tem de a reinstalar. Execute _Remove > Factory Reset_ no menu do Omarchy, escreva `reset` para confirmar, introduza a palavra-passe de encriptação da unidade se lhe for pedido, e reinicie. Isso apaga todas as contas de utilizador e tudo em `/home`, deita fora todos os pacotes e alterações ao sistema que fez desde a instalação, e limpa a identidade da máquina — ligações de rede, chaves de anfitrião, e tudo. O que volta a arrancar é o assistente de configuração do primeiro arranque, pronto para o seu novo proprietário introduzir o seu próprio nome e uma palavra-passe, que também desbloqueia a unidade se estiver encriptada.

Funciona ao restaurar o snapshot de base que o instalador cria, por isso só está disponível em máquinas instaladas a partir do ISO do Omarchy. E numa unidade instalada sem encriptação, como instaladores mais antigos permitiam, uma reposição é uma eliminação em vez de um apagamento seguro, por isso, se os dados eram sensíveis, faça antes uma instalação de raiz.

## Sudo sem palavra-passe

Por vezes quer que o `sudo` deixe de pedir, na maioria das vezes quando um agente de IA está a fazer um longo período de trabalho de sistema por si. _Setup > Security > Passwordless Sudo_ pergunta durante quanto tempo permitir o acesso: **15 minutos**, **1 Hora**, **1 Dia**, ou **Permanentemente**. Aparece um ícone de aviso vermelho ao lado dos outros indicadores da barra de menus enquanto o acesso estiver ativo. Clique nele ou execute o comando outra vez para desligar o acesso. Também pode passar o seu próprio número de minutos (de 1 a 1440) com `omarchy-sudo-passwordless 30`, ou usar `omarchy-sudo-passwordless permanent`.

O acesso temporizado expira automaticamente, incluindo logo após retomar de uma suspensão que tenha ultrapassado o prazo. Reiniciar o computador termina-o mais cedo. O acesso permanente sobrevive aos reinícios e mantém-se ativado até o desativar.

Atualizar ou remover o pacote de definições do Omarchy termina qualquer concessão temporária antes de o respetivo suporte de expiração mudar. Se o comando comunicar um erro de autorização ou de limpeza, resolva-o antes de tentar ativar outra concessão; um erro não significa que o acesso sem palavra-passe esteja inativo.

Tenha os olhos bem abertos quanto a isto: enquanto estiver ativo, tudo o que estiver a correr como o seu utilizador pode fazer tudo como root sem lhe ser pedido. É exatamente esse o objetivo, e é também exatamente esse o risco.

## Início de sessão sem palavra-passe

Algumas máquinas têm de arrancar sem ninguém lá para escrever a palavra-passe do disco: uma máquina remota, um servidor em casa, ou uma que entregou a um agente. _Setup > Security > Passwordless Login_ coloca uma chave que desbloqueia o disco na imagem de arranque, para que a máquina arranque diretamente para o seu ambiente de trabalho, para o **Próximo arranque**, os **Próximos 3 arranques**, ou **Sempre**. Acordar do modo de suspensão também deixa de pedir a sua palavra-passe. Execute-o outra vez para o desligar, o que remove a chave do disco.

Enquanto estiver ativo, a encriptação já não protege a máquina contra alguém que a leve: a chave viaja com ela. Ative-o apenas durante o tempo de que precisar dele.

## Secure Boot

O Secure Boot faz o seu computador verificar que o carregador de arranque e o kernel estão assinados antes de os iniciar. Alguns jogos precisam dele, como o [Fortnite](26-gaming.md#fortnite). Funciona na maioria dos PC Intel e AMD. Os Mac, a Steam Deck e o HP ZBook Ultra G3a 16 estão excluídos. O ZBook precisa de uma solução alternativa para a suspensão que entra em conflito com o Secure Boot.

### Antes de começar

- Se também usa o Windows com o BitLocker, [suspenda o BitLocker](#windows-and-bitlocker) antes de alterar seja o que for nas suas definições UEFI.
- Execute `omarchy update` e reinicie se ele lhe pedir para o fazer.
- Nas suas definições UEFI, ative o **TPM 2.0** (muitas vezes chamado Intel PTT ou AMD fTPM) e o **IOMMU** (Intel VT-d ou AMD-Vi).
- Execute `omarchy-boot-backend`. Se ele disser `limine`, mude primeiro para o systemd-boot com _Update > Secure Bootloader_ no menu do Omarchy (`Super + Space`), e reinicie duas vezes quando lhe for pedido. Mudar apaga os seus snapshots mais antigos, e o Windows pode desaparecer do menu de arranque (ainda o pode iniciar a partir do menu de arranque do próprio computador). Se esse item do menu não estiver lá, o Secure Boot não está disponível nesta instalação.
- As suas definições UEFI têm de lhe permitir limpar as chaves do Secure Boot. Alguns portáteis, como muitos Razer Blades, não permitem, e ainda não podem usar o Secure Boot.
- A hibernação não funciona enquanto o Secure Boot estiver ativo, e alguns snapshots mais antigos não podem ser restaurados.

### Ativar o Secure Boot

1. Verifique se o seu computador está pronto.

   ```bash
   sudo omarchy boot secure --check
   ```

   Se não imprimir nada, está pronto. Se comunicar um problema, corrija-o (consulte [Resolução de problemas](#troubleshooting)) e execute a verificação outra vez.

2. Se já configurou o Secure Boot do Omarchy e manteve as suas chaves, ou se gere as suas chaves com o `sbctl`, avance para o passo 3. Se depende de outras chaves personalizadas do Secure Boot, pare aqui e verifique com quem gere essas chaves. Limpá-las pode impedir outro sistema operativo de arrancar. Caso contrário, reinicie para as suas definições UEFI com `systemctl reboot --firmware-setup`, limpe todas as chaves do Secure Boot como mostrado na tabela abaixo, depois guarde e saia.

3. De volta ao Omarchy, ative o Secure Boot e reinicie:

   ```bash
   sudo omarchy boot secure enable
   ```

4. A maioria dos computadores ativa o Secure Boot por si própria depois disto. Se o seu não o fizer, ative-o nas suas definições UEFI. Em placas ASUS, defina também o **OS Type** para **Windows UEFI Mode**.

5. Verifique que está a funcionar. Todas as linhas devem dizer `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Se suspendeu o BitLocker, arranque para o Windows e [volte a ativá-lo](#windows-and-bitlocker).

### Limpar as chaves do Secure Boot

Escolha a opção que limpa **todas** as chaves. Não escolha **Restore Factory Keys**, **Reset All Keys**, nem **Reset BIOS Defaults**. Os nomes dos menus variam entre modelos, por isso consulte o manual do seu computador se não a conseguir encontrar.

| Marca | Onde encontrar |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ative o **Custom Mode**, depois **Delete All Keys**. Mantenha o Custom Mode ativado. Se o ecrã ficar preto no arranque depois disso num computador de secretária com uma placa gráfica, ligue o monitor à placa-mãe. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Em alguns modelos, o **Reset to Setup Mode** não as limpa todas. |
| **ASUS** | _Boot > Secure Boot_: defina o **Secure Boot Mode** para **Custom**, depois _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: defina o **Secure Boot Mode** para **Custom**, desligue o **Provision Factory Default Keys**, depois _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: defina o **Secure Boot Mode** para **Custom**, depois _Key Management > Reset to Setup Mode_. Responda não se lhe for oferecido **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: defina o **Secure Boot Mode** para **Custom**, depois _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, depois confirme quando reiniciar. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Mantenha o **Enforce Secure Boot** ativado. |

### Windows e BitLocker

Se também usa o Windows com o BitLocker, guarde a sua chave de recuperação de 48 dígitos em algum lugar que não este computador. Antes de alterar quaisquer definições UEFI, abra um terminal como administrador no Windows e execute:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quando estiver pronto para voltar a ativar o BitLocker, inicie o Windows a partir do menu de arranque do próprio computador e execute isto num terminal de administrador.

```powershell
manage-bde -protectors -enable C:
```

### Desativar o Secure Boot

1. Se usa o Windows com o BitLocker, [suspenda-o](#windows-and-bitlocker) primeiro.
2. Reinicie para as suas definições UEFI com `systemctl reboot --firmware-setup` e defina o **Secure Boot** para **Disabled**.
3. De volta ao Omarchy, execute:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Se suspendeu o BitLocker, arranque para o Windows e [volte a ativá-lo](#windows-and-bitlocker).

### Resolução de problemas

| Problema | Correção |
|---|---|
| A verificação menciona módulos DKMS | O Secure Boot não consegue carregar controladores que o seu computador compilou sozinho. Remova o pacote `-dkms` que ele indica e a respetiva pasta restante em `/var/lib/dkms`, ou substitua-o pela versão assinada do Omarchy, como `linux-omarchy-nvidia-open` para `nvidia-open-dkms`. Para comandos Xbox, execute `omarchy install gaming xbox-controllers`. Os controladores assinados precisam que o `linux-omarchy` seja o seu único kernel, e que não seja retido nas atualizações. |
| Falta o TPM 2.0 | Ative o **TPM 2.0** (Intel PTT ou AMD fTPM) nas suas definições UEFI. Se houver uma definição de banco PCR, escolha **SHA-256**. |
| O IOMMU está indisponível | Ative o **Intel VT-d** ou o **AMD-Vi** nas suas definições UEFI. |
| `iommu.passthrough=0 missing or overridden` | Execute `sudo omarchy-boot-rebuild` e reinicie. |
| Um erro de chave `immutable` durante o registo | O seu firmware pode ter limpado apenas uma chave. Se está a configurar com chaves novas, use a opção que limpa **todas** as chaves do Secure Boot. |
| `SecureBoot=0` após reiniciar | Ative o **Secure Boot** nas suas definições UEFI. Em placas ASUS, defina também o **OS Type** para **Windows UEFI Mode**. |
| Um erro `extra signature` | Outra ferramenta, como o `sbctl sign`, voltou a assinar os ficheiros de arranque do Omarchy. Execute `sudo omarchy boot secure status` e use `sudo sbctl remove-file <path>` para cada caminho listado na linha `sbctl tracking`. Se o erro indicar o kernel, reinstale-o com `sudo pacman -S linux-omarchy`. Se indicar o carregador, execute `sudo pacman -S systemd-boot-omarchy-signed`. Depois execute `sudo omarchy-boot-rebuild`. Não use o `sbctl sign` nos ficheiros do Omarchy. |
| A reposição de fábrica ou o restauro de snapshot recusa-se a executar | [Desative o Secure Boot](#turn-off-secure-boot) primeiro. |

## Chaves de assinatura

A chave pública para todas as assinaturas ISO e para o pacote do repositório do Omarchy é `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verificar em openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). O pacote `omarchy/omarchy-keyring` também a contém e será usado para distribuir quaisquer potenciais atualizações sem problemas.

Pode encontrar a assinatura para qualquer lançamento ISO ao adicionar `.sig` ao seu URL, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` ou `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
