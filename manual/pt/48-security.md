# Segurança

O Omarchy leva a segurança extremamente a sério. Isto destina-se a ser um sistema operativo que podes usar para fazer _Trabalho a Sério_ no _Mundo Real_. Onde perder um portátil não pode levar a uma emergência de segurança. Por isso, eis o que fazemos:

1. *Encriptação total do disco sempre ativada*: Este é o passo mais importante para garantir a proteção física dos teus dados. Se o teu computador for perdido ou roubado, os dados estão totalmente encriptados com o LUKS (Linux Unified Key Setup) padrão.
2. *Firewall ativada por omissão*: Todo o tráfego de entrada está bloqueado por omissão, com algumas exceções: a porta 53317 para o [LocalSend](https://localsend.org/); consultas DNS para o próprio resolver do computador no endereço da bridge Docker (172.17.0.1), aceites a partir dos intervalos de endereços privados que o Docker atribui aos seus contentores; e DNS multicast (porta 5353), que permite que impressoras e outros dispositivos na tua rede se encontrem uns aos outros e também anuncia o nome do teu computador nessa rede. Para além dessas, a firewall mantém as permissões padrão do UFW para ping, para obter um endereço do teu router (DHCP) e para descoberta UPnP. Até o ssh está desligado até o ativares através de _Setup > Security > SSHD_, que autoriza a tua chave SSH, desliga os inícios de sessão com palavra-passe e só depois abre a porta 22 (com limite de taxa contra força bruta). Até bloqueamos o acesso ao Docker com a configuração [ufw-docker](https://github.com/chaifeng/ufw-docker) para impedir que os teus contentores fiquem acidentalmente expostos ao mundo.
3. *O Arch tem sempre as atualizações mais recentes*: O Arch, a distro subjacente em que o Omarchy assenta, é uma distribuição rolling. Isto significa que qualquer vulnerabilidade de segurança que seja descoberta e corrigida em qualquer pacote fica rapidamente disponível para instalação com `omarchy-update`. Dessa forma, estás sempre a executar as versões mais recentes e mais seguras de tudo.
4. *O Omarchy mantém os seus próprios pacotes e mirror*: Por omissão, o Omarchy depende apenas de pacotes dos repositórios core/extra/multilib do próprio Arch (os do Arch Linux ARM em máquinas ARM) e do seu próprio Omarchy Package Repository. Podes instalar software diretamente a partir do AUR, mas a instalação base não o faz — apenas algumas instalações opcionais, como os browsers de terceiros, vão buscar ao AUR.
5. *A Cloudflare protege-nos de DDoS*: A infraestrutura de distribuição do Omarchy — os ISOs, os pacotes Omarchy, o mirror Arch — está protegida atrás do formidável escudo DDoS da Cloudflare e alojada na CDN deles. Isto proporciona uma disponibilidade soberba.

## Alterar as tuas palavras-passe

Tens duas palavras-passe numa instalação encriptada: a que desbloqueia a unidade no arranque e a que usas para iniciar sessão e para `sudo`. A configuração faz com que sejam a mesma. _Update > Password_ no menu Omarchy altera ambas ao mesmo tempo, para que continuem a ser a mesma: pede a palavra-passe atual da unidade, depois a nova, altera a da unidade e depois define a tua palavra-passe de início de sessão para corresponder. Sem encriptação da unidade, altera apenas a tua palavra-passe de início de sessão. Se uma alteração for interrompida, executa _Update > Password_ novamente: pede a palavra-passe que desbloqueia agora a unidade, termina a alteração e define a tua palavra-passe de início de sessão para essa. Para alterar a palavra-passe de outra unidade encriptada, executa `omarchy-drive-password` num terminal.

## Passar um computador que já usaste para outra pessoa

Se vais entregar o teu computador a outra pessoa, não tens de o reinstalar. Executa _Remove > Factory Reset_ no menu Omarchy, escreve `reset` para confirmar, introduz a tua palavra-passe de encriptação da unidade se for pedido e reinicia. Isto apaga todas as contas de utilizador e tudo em `/home`, deita fora todos os pacotes e alterações ao sistema que fizeste desde a instalação e limpa a identidade do computador — ligações de rede, chaves de anfitrião e tudo. O que volta a arrancar é o assistente de configuração do primeiro arranque, pronto para o novo proprietário introduzir o seu próprio nome e uma palavra-passe, que também desbloqueia a unidade se estiver encriptada.

Funciona ao restaurar o snapshot de base que o instalador cria, por isso só está disponível em computadores instalados a partir do ISO Omarchy. E numa unidade instalada sem encriptação, como os instaladores mais antigos permitiam, uma reposição é uma eliminação e não um apagamento seguro, por isso, se os dados eram sensíveis, faz antes uma instalação de raiz.

## Sudo sem palavra-passe

Às vezes queres que o `sudo` deixe de pedir, mais frequentemente quando um agente de IA está a fazer um longo período de trabalho de sistema por ti. _Setup > Security > Passwordless Sudo_ pergunta durante quanto tempo queres permitir o acesso: **15 minutos**, **1 Hora**, **1 Dia** ou **Permanentemente**. Aparece um ícone de aviso vermelho ao lado dos outros indicadores da barra de menus enquanto o acesso estiver ativo. Clica nele ou executa o comando novamente para desligar o acesso. Também podes passar o teu próprio número de minutos (de 1 a 1440) com `omarchy-sudo-passwordless 30`, ou usar `omarchy-sudo-passwordless permanent`.

O acesso temporizado expira automaticamente, incluindo imediatamente após retomar de uma suspensão que ultrapassou o prazo. Reiniciar o computador termina-o mais cedo. O acesso permanente sobrevive a reinícios e mantém-se ativado até o desativares.

Atualizar ou remover o pacote de definições do Omarchy termina qualquer concessão temporária antes de o suporte à sua expiração mudar. Se o comando reportar um erro de autorização ou de limpeza, resolve-o antes de tentares ativar outra concessão; um erro não significa que o acesso sem palavra-passe esteja inativo.

Tem bem presente isto: enquanto estiver ligado, qualquer coisa a correr como o teu utilizador pode fazer qualquer coisa como root sem lhe ser pedido. É exatamente esse o objetivo, e é também exatamente esse o risco.

## Início de sessão sem palavra-passe

Alguns computadores têm de arrancar sem ninguém lá para escrever a palavra-passe do disco: um computador remoto, um servidor doméstico ou um que entregaste a um agente. _Setup > Security > Passwordless Login_ coloca uma chave que desbloqueia o disco na imagem de arranque, para que o computador arranque diretamente para o teu ambiente de trabalho, para o **Próximo arranque**, os **Próximos 3 arranques** ou **Sempre**. Ao acordar do modo de suspensão, também deixa de pedir a tua palavra-passe. Executa-o novamente para o desligar, o que remove a chave do disco.

Enquanto estiver ligado, a encriptação já não protege o computador contra alguém que o leve: a chave viaja com ele. Liga-o apenas durante o tempo de que precisas.

## Secure Boot

O Omarchy oferece UEFI Secure Boot opcional em x86_64 com bootloaders e kernels assinados pelo Omarchy. Não geras, não guardas nem fazes rotação de chaves de assinatura do kernel no teu computador: o Omarchy assina o bootloader e o kernel centralmente, e `omarchy-boot-secure` inscreve a Root CA pública do Omarchy juntamente com as chaves da Microsoft.

Antes de ativares o Secure Boot, confirma que o teu computador cumpre estes requisitos:

- **Firmware UEFI x86_64** com **TPM 2.0** e **IOMMU de hardware** (Intel VT-d ou AMD-Vi) ativado nas definições UEFI. BIOS/arranque legado, Macs Intel e T2, Steam Deck, HP ZBook Ultra G3a 16 e ARM (`aarch64`) não são suportados atualmente.
- **`systemd-boot` ativo:** verifica com `omarchy-boot-backend`. Se o teu computador usa Limine, muda primeiro com _Update > Secure Bootloader_ (`omarchy-update-secure-bootloader`), que requer dois arranques bem-sucedidos para ficar concluído, e confirma `Switch: active` com `omarchy-boot-switch status`. Mudar remove os snapshots do Limine e pode retirar outras entradas de SO do menu de arranque.
- **Nenhum módulo DKMS ativo:** sob kernel lockdown, os módulos DKMS não assinados compilados localmente não podem ser carregados. Remove quaisquer pacotes `*-dkms` e árvores restantes em `/var/lib/dkms`, ou muda para pacotes de drivers pré-compilados do Omarchy (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`).
- **UEFI Setup Mode (ou chaves `sbctl` existentes):** o teu firmware tem de te permitir limpar as chaves Secure Boot para o Setup Mode, para que `omarchy-boot-secure` possa inscrever a Root CA do Omarchy. Os portáteis cujo firmware esconde a gestão de chaves Secure Boot (como muitos modelos Razer Blade) não podem inscrever CAs personalizadas até o Omarchy disponibilizar um shim assinado pela Microsoft.
- **Compromisso da hibernação:** o kernel lockdown bloqueia o retomar de imagens de hibernação não verificadas, por isso a hibernação fica indisponível enquanto o Secure Boot estiver ativado.

### Ativar o Secure Boot

1. Executa `omarchy update` e reinicia se tiver sido instalado um novo kernel.

2. Instala a ferramenta de configuração e verifica o teu computador antes de tocares nas definições UEFI:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. Se fazes dual-boot com Windows com **BitLocker**, suspende o BitLocker numa PowerShell do Windows com privilégios elevados **antes** de alterares quaisquer chaves ou definições Secure Boot (incluindo atualizações de chaves em User Mode), e mantém à mão a tua chave de recuperação BitLocker de 48 dígitos:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **Entra no UEFI Setup Mode (passo único na BIOS).** Salta este passo se já geres chaves com `sbctl` em User Mode ou se a Root CA do Omarchy já estiver inscrita. Faz uma cópia de segurança de quaisquer chaves personalizadas que queiras manter, reinicia para as definições UEFI com `systemctl reboot --firmware-setup` e limpa **todas** as chaves Secure Boot (não escolhas _Restore Factory Keys_, o _Reset All Keys_ da Dell ou _Reset BIOS Defaults_):

   | Firmware / Fabricante | Onde entrar no Setup Mode |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (mantém _Enforce Secure Boot_ ativado). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. Deixa o _Custom Mode_ ativado e evita _Reset All Keys_. Em computadores de secretária Dell XPS com GPUs dedicadas (como o XPS 8950/8960), muda o monitor para a saída de ecrã integrada se o POST ficar em branco depois de apagares as chaves. |
   | **ThinkPad / Lenovo** | Usa a opção específica do modelo em _Security > Secure Boot_ que limpa **todas** as chaves Secure Boot. Limpar apenas `PK` pode deixar `KEK` e `db` imutáveis. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, computadores de secretária)** | _Security_ ou _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (ou _Delete all Secure Boot variables_). |

5. Volta a arrancar no Omarchy e ativa o Secure Boot:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. Reinicia. Muitas placas ligam o Secure Boot automaticamente depois da inscrição; se a tua o deixar desligado, abre as definições UEFI e define **Secure Boot** como **Enabled**. Depois de voltares a arrancar no Omarchy, verifica que todas as 14 verificações passam:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. Se fazes dual-boot com Windows, arranca o Windows através do menu de arranque do teu firmware para confirmar que arranca sem problemas. Se o BitLocker foi suspenso no passo 3, verifica que `Confirm-SecureBootUEFI` devolve `True` numa PowerShell com privilégios elevados e retoma o BitLocker para que volte a selar contra a base de dados Secure Boot atualizada:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Nunca executes `sbctl sign` no kernel do Omarchy nem no `systemd-boot` — ambos chegam pré-assinados pelo Omarchy, e `omarchy-boot-secure` rejeita cópias reassinadas localmente.

### Desativar o Secure Boot

1. Se fazes dual-boot com Windows com BitLocker, suspende o BitLocker (`Suspend-BitLocker -MountPoint C: -RebootCount 0`) antes de alterares as definições UEFI Secure Boot ou de restaurares as chaves de fábrica.
2. Reinicia para as definições de firmware UEFI e define **Secure Boot** como **Disabled**.
3. Volta a arrancar no Omarchy e executa:

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable` recusa-se enquanto o firmware ainda indicar que o Secure Boot está ativado, para que não possas deixar acidentalmente o teu computador sem conseguir arrancar. Depois de desativado, podes opcionalmente restaurar as chaves de fábrica na BIOS e depois arrancar o Windows para retomar o BitLocker.

### Resolução de problemas

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** Remove o pacote `*-dkms` indicado e o diretório restante em `/var/lib/dkms`, ou muda para um pacote pré-compilado assinado como `linux-omarchy-nvidia-open` ou `linux-omarchy-nvidia-580xx`, depois volta a executar `sudo omarchy-boot-secure --check`.
- **`File is immutable: .../KEK-...` ou `db-...`:** Apenas `PK` foi limpa. Usa a opção do firmware que limpa **todas** as chaves Secure Boot, reinicia e tenta novamente `sudo omarchy-boot-secure enable`.
- **`Stored kernel image has an extra signature` ou `Signed systemd-boot loader has an extra signature`:** Remove o caminho indicado do registo com `sudo sbctl remove-file <path>`, reinstala `linux-omarchy` ou `systemd-boot-omarchy-signed`, executa `sudo omarchy-boot-rebuild` e tenta novamente.
- **`Omarchy Secure Boot is enabled` durante uma reposição de fábrica ou o restauro de um snapshot antigo:** Desliga o Secure Boot no firmware e executa primeiro `sudo omarchy-boot-secure disable`.

## Chaves de assinatura

A chave pública para todas as assinaturas de ISO e para o pacote do repositório Omarchy é `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verificar em openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). O pacote `omarchy/omarchy-keyring` também a contém e será usado para distribuir quaisquer potenciais atualizações de forma transparente.

Podes encontrar a assinatura de qualquer lançamento ISO ao adicionar `.sig` ao seu URL, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` ou `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
