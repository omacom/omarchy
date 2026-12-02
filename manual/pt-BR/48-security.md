# Segurança

O Omarchy leva a segurança extremamente a sério. Este foi feito para ser um sistema operacional que você pode usar para fazer _Real Work_ no _Real World_. Em que perder um laptop não pode levar a uma emergência de segurança. Então aqui está o que nós fazemos:

1. *A criptografia de disco completo está sempre ativada*: Esta é a etapa mais importante para proteger fisicamente seus dados. Se seu computador for perdido ou roubado, os dados ficam totalmente criptografados usando o LUKS padrão (Linux Unified Key Setup).
2. *O firewall é ativado por padrão*: Todo o tráfego de entrada é bloqueado por padrão, com algumas exceções: a porta 53317 para o [LocalSend](https://localsend.org/); consultas DNS para o próprio resolvedor do computador no endereço da bridge do Docker (172.17.0.1), aceitas a partir das faixas de endereços privados que o Docker atribui aos seus contêineres; e DNS multicast (porta 5353), que permite que impressoras e outros dispositivos na sua rede se encontrem e também anuncia o nome do seu computador nela. Além dessas, o firewall mantém as permissões padrão do UFW para ping, obtenção de um endereço do seu roteador (DHCP) e descoberta UPnP. Até o ssh fica desligado até você ativá-lo em _Setup > Security > SSHD_, que autoriza sua chave SSH, desativa logins por senha e só então abre a porta 22 (com limite de taxa contra força bruta). Nós até restringimos o acesso ao Docker usando a configuração do [ufw-docker](https://github.com/chaifeng/ufw-docker) para impedir que seus contêineres sejam expostos acidentalmente ao mundo.
3. *O Arch sempre tem as atualizações mais recentes*: O Arch, a distribuição subjacente na qual o Omarchy é construído, é uma distribuição rolling. Isso significa que qualquer vulnerabilidade de segurança descoberta e corrigida em qualquer pacote fica rapidamente disponível para instalação usando `omarchy-update`. Dessa forma, você está sempre executando as versões mais recentes e mais seguras de tudo.
4. *O Omarchy mantém seus próprios pacotes e espelho*: O Omarchy depende apenas de pacotes dos repositórios core/extra/multilib do próprio Arch (os do Arch Linux ARM em máquinas ARM) e do seu próprio Omarchy Package Repository por padrão. Você pode instalar software diretamente do AUR, mas a instalação básica não faz isso — apenas algumas instalações opcionais, como os navegadores de terceiros, baixam do AUR.
5. *A Cloudflare nos protege contra DDoS*: A infraestrutura de distribuição do Omarchy — as ISOs, os pacotes do Omarchy, o espelho do Arch — é protegida por trás do formidável escudo contra DDoS da Cloudflare e hospedada na CDN dela. Isso proporciona uma disponibilidade excelente.

## Alterando suas senhas

Você tem duas senhas em uma instalação criptografada: a que desbloqueia a unidade na inicialização e a que você usa para fazer login e `sudo`. A configuração as define como iguais. _Update > Password_ no menu do Omarchy altera ambas de uma vez, para que continuem iguais: ele pede a senha atual da unidade, depois a nova, altera a da unidade e então define sua senha de login para corresponder. Sem criptografia de unidade, ele altera apenas sua senha de login. Se uma alteração for interrompida, execute _Update > Password_ novamente: ele pede a senha que desbloqueia a unidade agora, conclui a alteração e define sua senha de login como ela. Para alterar a senha de outra unidade criptografada, execute `omarchy-drive-password` em um terminal.

## Passando adiante uma máquina que você já usou

Se você for passar sua máquina para outra pessoa, não precisa reinstalá-la. Execute _Remove > Factory Reset_ no menu do Omarchy, digite `reset` para confirmar, insira sua senha de criptografia da unidade, se solicitado, e reinicie. Isso apaga todas as contas de usuário e tudo em `/home`, descarta todos os pacotes e alterações do sistema que você fez desde a instalação e limpa a identidade da máquina — conexões de rede, chaves de host e tudo. O que volta é o assistente de configuração da primeira inicialização, pronto para o novo proprietário inserir seu próprio nome e uma senha, que também desbloqueia a unidade se ela estiver criptografada.

Ele funciona restaurando o snapshot de referência que o instalador cria, portanto só está disponível em máquinas instaladas a partir da ISO do Omarchy. E em uma unidade instalada sem criptografia, como instaladores mais antigos permitiam, uma redefinição é uma exclusão, e não uma limpeza segura, então, se os dados eram confidenciais, faça uma instalação limpa.

## Sudo sem senha

Às vezes, você quer que o `sudo` pare de pedir, com mais frequência quando um agente de IA está fazendo um longo trecho de trabalho no sistema para você. _Setup > Security > Passwordless Sudo_ pergunta por quanto tempo permitir o acesso: **15 minutos**, **1 hora**, **1 dia** ou **Permanentemente**. Um ícone de aviso vermelho aparece ao lado dos outros indicadores da barra de menu enquanto o acesso está ativo. Clique nele ou execute o comando novamente para desativar o acesso. Você também pode passar seu próprio número de minutos (de 1 a 1440) com `omarchy-sudo-passwordless 30`, ou usar `omarchy-sudo-passwordless permanent`.

O acesso temporizado expira automaticamente, inclusive imediatamente após retomar de uma suspensão que ultrapassou o prazo. Reiniciar o computador o encerra antecipadamente. O acesso permanente sobrevive às reinicializações e permanece ativado até você desativá-lo.

Atualizar ou remover o pacote de configurações do Omarchy encerra qualquer concessão temporária antes que seu suporte à expiração mude. Se o comando relatar um erro de autorização ou de limpeza, resolva-o antes de tentar ativar outra concessão; um erro não significa que o acesso sem senha está inativo.

Tenha clareza sobre este aqui: enquanto ele estiver ativado, qualquer coisa executada como seu usuário pode fazer qualquer coisa como root sem ser questionada. Esse é todo o objetivo, e esse também é todo o risco.

## Login sem senha

Algumas máquinas precisam iniciar sem ninguém lá para digitar a senha do disco: uma máquina remota, um servidor doméstico ou uma que você entregou a um agente. _Setup > Security > Passwordless Login_ coloca uma chave que desbloqueia o disco na imagem de inicialização, para que a máquina inicialize direto para sua área de trabalho, para a **Próxima inicialização**, as **Próximas 3 inicializações** ou **Sempre**. Ao despertar do sono, ele também para de pedir sua senha. Execute-o novamente para desativá-lo, o que remove a chave do disco.

Enquanto ele estiver ativado, a criptografia não protege mais a máquina contra alguém que a tome: a chave viaja com ela. Ative-o apenas pelo tempo que você precisar.

## Secure Boot

O Omarchy oferece UEFI Secure Boot opcional em x86_64 com bootloaders e kernels assinados pelo Omarchy. Você não gera, armazena nem rotaciona chaves de assinatura de kernel na sua máquina: o Omarchy assina o bootloader e o kernel centralmente, e `omarchy-boot-secure` registra a Root CA pública do Omarchy junto com as chaves da Microsoft.

Antes de ativar o Secure Boot, confirme que sua máquina atende a estes requisitos:

- **Firmware UEFI x86_64** com **TPM 2.0** e **IOMMU de hardware** (Intel VT-d ou AMD-Vi) ativados nas configurações UEFI. Inicialização BIOS/legacy, Macs Intel e T2, Steam Deck, HP ZBook Ultra G3a 16 e ARM (`aarch64`) não são suportados hoje.
- **`systemd-boot` ativo:** verifique com `omarchy-boot-backend`. Se sua máquina usa Limine, mude primeiro com _Update > Secure Bootloader_ (`omarchy-update-secure-bootloader`), o que exige duas inicializações bem-sucedidas para ser concluído, e confirme `Switch: active` com `omarchy-boot-switch status`. A mudança remove os snapshots do Limine e pode retirar outras entradas de SO do menu de inicialização.
- **Nenhum módulo DKMS ativo:** sob o lockdown do kernel, módulos DKMS sem assinatura compilados localmente não podem ser carregados. Remova quaisquer pacotes `*-dkms` e árvores restantes em `/var/lib/dkms`, ou mude para pacotes de driver pré-compilados do Omarchy (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`).
- **UEFI Setup Mode (ou chaves `sbctl` existentes):** seu firmware deve permitir que você limpe as chaves do Secure Boot para o Setup Mode, para que o `omarchy-boot-secure` possa registrar a Root CA do Omarchy. Laptops cujo firmware oculta o gerenciamento de chaves do Secure Boot (como muitos modelos Razer Blade) não podem registrar CAs personalizadas até que o Omarchy lance um shim assinado pela Microsoft.
- **Compensação da hibernação:** o lockdown do kernel bloqueia a retomada de imagens de hibernação não verificadas, portanto a hibernação fica indisponível enquanto o Secure Boot está ativado.

### Ativando o Secure Boot

1. Execute `omarchy update` e reinicie se um novo kernel tiver sido instalado.

2. Instale a ferramenta de configuração e verifique sua máquina antes de mexer nas configurações UEFI:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. Se você faz dual-boot com o Windows com o **BitLocker**, suspenda o BitLocker em um Windows PowerShell elevado **antes** de alterar qualquer chave ou configuração do Secure Boot (incluindo atualizações de chaves do User Mode) e mantenha sua chave de recuperação do BitLocker de 48 dígitos à mão:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **Entre no UEFI Setup Mode (etapa única no BIOS).** Ignore esta etapa se você já gerencia chaves com o `sbctl` no User Mode ou se a Root CA do Omarchy já está registrada. Faça backup de quaisquer chaves personalizadas que você deseja manter, reinicie nas configurações UEFI com `systemctl reboot --firmware-setup` e limpe **todas** as chaves do Secure Boot (não escolha _Restore Factory Keys_, o _Reset All Keys_ da Dell ou _Reset BIOS Defaults_):

   | Firmware / Fornecedor | Onde entrar no Setup Mode |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (mantenha _Enforce Secure Boot_ ativado). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. Deixe _Custom Mode_ ativado e evite _Reset All Keys_. Em desktops Dell XPS com GPUs discretas (como XPS 8950/8960), mude o monitor para a saída de vídeo integrada se a tela POST ficar em branco depois de excluir as chaves. |
   | **ThinkPad / Lenovo** | Use a opção específica do modelo em _Security > Secure Boot_ que limpa **todas** as chaves do Secure Boot. Limpar apenas `PK` pode deixar `KEK` e `db` imutáveis. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, desktops)** | _Security_ ou _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (ou _Delete all Secure Boot variables_). |

5. Inicialize de volta no Omarchy e ative o Secure Boot:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. Reinicie. Muitas placas ativam o Secure Boot automaticamente após o registro; se a sua deixar ele desligado, abra as configurações UEFI e defina **Secure Boot** como **Enabled**. Depois de inicializar de volta no Omarchy, verifique se todas as 14 verificações passam:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. Se você faz dual-boot com o Windows, inicialize o Windows pelo menu de inicialização do seu firmware para confirmar que ele inicia limpo. Se o BitLocker foi suspenso na etapa 3, verifique se `Confirm-SecureBootUEFI` retorna `True` em um PowerShell elevado e retome o BitLocker para que ele seja selado novamente com o banco de dados atualizado do Secure Boot:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Nunca execute `sbctl sign` no kernel do Omarchy ou no `systemd-boot` — ambos chegam pré-assinados pelo Omarchy, e o `omarchy-boot-secure` rejeita cópias reassinadas localmente.

### Desativando o Secure Boot

1. Se você faz dual-boot com o Windows com o BitLocker, suspenda o BitLocker (`Suspend-BitLocker -MountPoint C: -RebootCount 0`) antes de alterar as configurações UEFI do Secure Boot ou restaurar as chaves de fábrica.
2. Reinicie nas configurações do firmware UEFI e defina **Secure Boot** como **Disabled**.
3. Inicialize de volta no Omarchy e execute:

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable` recusa enquanto o firmware ainda relata o Secure Boot ativado, para que você não deixe sua máquina sem inicialização acidentalmente. Depois de desativado, você pode, opcionalmente, restaurar as chaves de fábrica no BIOS e depois inicializar o Windows para retomar o BitLocker.

### Solução de problemas

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** Remova o pacote `*-dkms` listado e o diretório restante em `/var/lib/dkms`, ou mude para um pacote pré-compilado assinado, como `linux-omarchy-nvidia-open` ou `linux-omarchy-nvidia-580xx`, e então execute novamente `sudo omarchy-boot-secure --check`.
- **`File is immutable: .../KEK-...` ou `db-...`:** Apenas `PK` foi limpo. Use a opção do firmware que limpa **todas** as chaves do Secure Boot, reinicie e tente novamente `sudo omarchy-boot-secure enable`.
- **`Stored kernel image has an extra signature` ou `Signed systemd-boot loader has an extra signature`:** Cancele o rastreamento do caminho relatado com `sudo sbctl remove-file <path>`, reinstale `linux-omarchy` ou `systemd-boot-omarchy-signed`, execute `sudo omarchy-boot-rebuild` e tente novamente.
- **`Omarchy Secure Boot is enabled` durante a redefinição de fábrica ou restauração de snapshot antigo:** Desative o Secure Boot no firmware e execute `sudo omarchy-boot-secure disable` primeiro.

## Chaves de assinatura

A chave pública para todas as assinaturas de ISO e pacotes do repositório do Omarchy é `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifique em openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). O pacote `omarchy/omarchy-keyring` também contém isso e será usado para distribuir quaisquer possíveis atualizações sem problemas.

Você pode encontrar a assinatura de qualquer versão ISO adicionando `.sig` à sua URL, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` ou `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
