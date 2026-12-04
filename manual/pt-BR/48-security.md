# Segurança

O Omarchy leva a segurança extremamente a sério. Este foi feito para ser um sistema operacional que você pode usar para fazer _Trabalho de Verdade_ no _Mundo Real_. Onde perder um laptop não pode levar a uma emergência de segurança. Então aqui está o que fazemos:

1. *A criptografia de disco completo está sempre ativada*: Esta é a etapa mais importante para garantir a proteção física dos seus dados. Se seu computador for perdido ou roubado, os dados estão totalmente criptografados usando o LUKS padrão (Linux Unified Key Setup).
2. *O firewall vem ativado por padrão*: Todo o tráfego de entrada é bloqueado por padrão, com algumas exceções: a porta 53317 para o [LocalSend](https://localsend.org/); consultas DNS ao próprio resolvedor do computador no endereço da bridge do Docker (172.17.0.1), aceitas a partir das faixas de endereços privados que o Docker atribui aos seus contêineres; e DNS multicast (porta 5353), que permite que impressoras e outros dispositivos na sua rede se encontrem e também anuncia o nome do seu computador ali. Além dessas, o firewall mantém as permissões padrão do UFW para ping, para obter um endereço do seu roteador (DHCP) e para descoberta UPnP. Até o ssh fica desativado até você ativá-lo em _Setup > Security > SSHD_, que autoriza sua chave SSH, desativa logins com senha e só então abre a porta 22 (com limite de taxa contra força bruta). Nós até restringimos o acesso ao Docker usando a configuração do [ufw-docker](https://github.com/chaifeng/ufw-docker) para impedir que seus contêineres sejam expostos acidentalmente ao mundo.
3. *O Arch sempre tem as atualizações mais recentes*: O Arch, a distribuição subjacente sobre a qual o Omarchy foi construído, é uma distribuição rolling. Isso significa que qualquer vulnerabilidade de segurança descoberta e corrigida em qualquer pacote fica rapidamente disponível para instalação usando `omarchy-update`. Desse jeito, você está sempre executando as versões mais recentes e mais seguras de tudo.
4. *O Omarchy mantém seus próprios pacotes e espelho*: O Omarchy depende apenas de pacotes dos repositórios core/extra/multilib do próprio Arch (os do Arch Linux ARM em máquinas ARM) e do seu próprio Repositório de Pacotes do Omarchy por padrão. Você pode instalar software diretamente do AUR, mas a instalação base não faz isso — apenas algumas instalações opcionais, como os navegadores de terceiros, baixam do AUR.
5. *A Cloudflare nos protege contra DDoS*: A infraestrutura de distribuição do Omarchy — as ISOs, os pacotes do Omarchy, o espelho do Arch — está protegida atrás do formidável escudo contra DDoS da Cloudflare e hospedada na CDN deles. Isso proporciona uma disponibilidade excelente.

## Alterando suas senhas

Você tem duas senhas em uma instalação criptografada: a que desbloqueia a unidade na inicialização e a que você usa para fazer login e `sudo`. A configuração inicial faz com que elas sejam iguais. _Update > Password_ no menu do Omarchy altera as duas de uma vez, então elas continuam iguais: ele pede a senha atual da unidade, depois a nova, altera a da unidade e em seguida define sua senha de login para corresponder. Sem criptografia de unidade, ele altera apenas sua senha de login. Se uma alteração for interrompida, execute _Update > Password_ novamente: ele pede a senha que desbloqueia a unidade agora, conclui a alteração e define sua senha de login para ela. Para alterar a senha de outra unidade criptografada, execute `omarchy-drive-password` em um terminal.

## Repassando uma máquina que você já usou

Se você está entregando sua máquina para outra pessoa, não precisa reinstalá-la. Execute _Remove > Factory Reset_ no menu do Omarchy, digite `reset` para confirmar, insira sua senha de criptografia da unidade se for solicitado e reinicie. Isso apaga todas as contas de usuário e tudo em `/home`, descarta todos os pacotes e alterações do sistema que você fez desde a instalação e limpa a identidade da máquina — conexões de rede, chaves de host e tudo. O que volta a subir é o assistente de configuração da primeira inicialização, pronto para o novo proprietário inserir seu próprio nome e uma senha, que também desbloqueia a unidade se ela estiver criptografada.

Ele funciona restaurando o snapshot de referência que o instalador cria, então só está disponível em máquinas instaladas a partir da ISO do Omarchy. E em uma unidade instalada sem criptografia, como instaladores mais antigos permitiam, uma redefinição é uma exclusão, e não um apagamento seguro, então, se os dados eram confidenciais, faça uma instalação nova em vez disso.

## sudo sem senha

Às vezes você quer que o `sudo` pare de pedir senha, na maioria das vezes quando um agente de IA está fazendo um longo trecho de trabalho no sistema para você. _Setup > Security > Passwordless Sudo_ pergunta por quanto tempo permitir o acesso: **15 minutos**, **1 Hora**, **1 Dia** ou **Permanentemente**. Um ícone de aviso vermelho aparece ao lado dos outros indicadores da barra de menus enquanto o acesso estiver ativo. Clique nele ou execute o comando novamente para desativar o acesso. Você também pode passar seu próprio número de minutos (de 1 a 1440) com `omarchy-sudo-passwordless 30`, ou usar `omarchy-sudo-passwordless permanent`.

O acesso temporizado expira automaticamente, inclusive imediatamente após retomar de uma suspensão que ultrapassou o prazo. Reiniciar o computador o encerra antes da hora. O acesso permanente sobrevive a reinicializações e permanece ativado até você desativá-lo.

Atualizar ou remover o pacote de configurações do Omarchy encerra qualquer concessão temporária antes que seu suporte à expiração mude. Se o comando relatar um erro de autorização ou de limpeza, resolva-o antes de tentar ativar outra concessão; um erro não significa que o acesso sem senha esteja inativo.

Seja bem consciente sobre este aqui: enquanto ele estiver ativado, qualquer coisa executada como seu usuário pode fazer qualquer coisa como root sem ser questionada. É exatamente esse o objetivo, e é também exatamente esse o risco.

## Login sem senha

Algumas máquinas precisam iniciar sem ninguém lá para digitar a senha do disco: uma máquina remota, um servidor doméstico ou uma que você entregou a um agente. _Setup > Security > Passwordless Login_ coloca uma chave que desbloqueia o disco na imagem de inicialização, então a máquina inicializa direto para sua área de trabalho, para a **Próxima inicialização**, as **Próximas 3 inicializações** ou **Sempre**. Ao despertar do sono, ele também para de pedir sua senha. Execute-o novamente para desativá-lo, o que remove a chave do disco.

Enquanto ele estiver ativado, a criptografia não protege mais a máquina contra alguém que a tome: a chave viaja com ela. Ative-o apenas pelo tempo que você precisar.

## Secure Boot

O Secure Boot faz seu computador verificar se o bootloader e o kernel estão assinados antes de iniciá-los. Alguns jogos precisam dele, como o [Fortnite](26-gaming.md#fortnite). Ele funciona na maioria dos PCs Intel e AMD. Macs, o Steam Deck e o HP ZBook Ultra G3a 16 estão excluídos. O ZBook precisa de uma solução alternativa para suspensão que entra em conflito com o Secure Boot.

### Antes de começar

- Se você também usa Windows com BitLocker, [suspenda o BitLocker](#windows-and-bitlocker) antes de alterar qualquer coisa nas configurações da UEFI.
- Execute `omarchy update` e reinicie se ele pedir.
- Nas configurações da UEFI, ative **TPM 2.0** (geralmente chamado de Intel PTT ou AMD fTPM) e **IOMMU** (Intel VT-d ou AMD-Vi).
- Execute `omarchy-boot-backend`. Se ele disser `limine`, mude primeiro para o systemd-boot com _Update > Secure Bootloader_ no menu do Omarchy (`Super + Space`) e reinicie duas vezes quando solicitado. A mudança apaga seus snapshots mais antigos, e o Windows pode sumir do menu de inicialização (você ainda pode iniciá-lo pelo menu de inicialização do próprio computador). Se esse item do menu não estiver lá, o Secure Boot não está disponível nesta instalação.
- Suas configurações da UEFI precisam permitir que você limpe as chaves do Secure Boot. Alguns laptops, como muitos Razer Blades, não permitem, e ainda não podem usar o Secure Boot.
- A hibernação não funciona enquanto o Secure Boot estiver ativado, e alguns snapshots mais antigos não podem ser restaurados.

### Ativar o Secure Boot

1. Verifique se seu computador está pronto.

   ```bash
   sudo omarchy boot secure --check
   ```

   Se ele não imprimir nada, você está pronto. Se ele relatar um problema, corrija-o (veja [Solução de problemas](#troubleshooting)) e execute a verificação novamente.

2. Se você já configurou o Omarchy Secure Boot e manteve suas chaves, ou gerencia suas chaves com `sbctl`, pule para a etapa 3. Se você depende de outras chaves personalizadas do Secure Boot, pare aqui e verifique com quem gerencia essas chaves. Limpá-las pode impedir outro sistema operacional de inicializar. Caso contrário, reinicie nas configurações da UEFI com `systemctl reboot --firmware-setup`, limpe todas as chaves do Secure Boot como mostrado na tabela abaixo, depois salve e saia.

3. De volta ao Omarchy, ative o Secure Boot e reinicie:

   ```bash
   sudo omarchy boot secure enable
   ```

4. A maioria dos computadores ativa o Secure Boot sozinha depois disso. Se o seu não ativar, ative-o nas configurações da UEFI. Em placas ASUS, defina também **OS Type** como **Windows UEFI Mode**.

5. Verifique se está funcionando. Todas as linhas devem dizer `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Se você suspendeu o BitLocker, inicialize no Windows e [ative-o novamente](#windows-and-bitlocker).

### Limpando as chaves do Secure Boot

Escolha a opção que limpa **todas** as chaves. Não escolha **Restore Factory Keys**, **Reset All Keys** ou **Reset BIOS Defaults**. Os nomes dos menus variam entre modelos, então consulte o manual do seu computador se não conseguir encontrá-la.

| Marca | Onde encontrar |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ative o **Custom Mode** e depois **Delete All Keys**. Deixe o Custom Mode ativado. Se a tela continuar preta na inicialização depois disso em um desktop com placa de vídeo, conecte o monitor à placa-mãe em vez disso. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Em alguns modelos, **Reset to Setup Mode** não limpa todas elas. |
| **ASUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** como **Custom**, depois _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: defina **Secure Boot Mode** como **Custom**, desative **Provision Factory Default Keys**, depois _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** como **Custom**, depois _Key Management > Reset to Setup Mode_. Responda não se ele oferecer **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: defina **Secure Boot Mode** como **Custom**, depois _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, depois confirme quando você reiniciar. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Deixe **Enforce Secure Boot** ativado. |

### Windows e BitLocker

Se você também usa Windows com BitLocker, salve sua chave de recuperação de 48 dígitos em algum lugar fora deste computador. Antes de alterar qualquer configuração da UEFI, abra um terminal como administrador no Windows e execute:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quando estiver pronto para ativar o BitLocker novamente, inicie o Windows pelo menu de inicialização do próprio computador e execute isto em um terminal de administrador.

```powershell
manage-bde -protectors -enable C:
```

### Desativar o Secure Boot

1. Se você usa Windows com BitLocker, [suspenda-o](#windows-and-bitlocker) primeiro.
2. Reinicie nas configurações da UEFI com `systemctl reboot --firmware-setup` e defina **Secure Boot** como **Disabled**.
3. De volta ao Omarchy, execute:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Se você suspendeu o BitLocker, inicialize no Windows e [ative-o novamente](#windows-and-bitlocker).

### Solução de problemas

| Problema | Correção |
|---|---|
| A verificação menciona módulos DKMS | O Secure Boot não pode carregar drivers que seu computador compilou sozinho. Remova o pacote `-dkms` que ele nomeia e sua pasta restante em `/var/lib/dkms`, ou substitua-o pela versão assinada do Omarchy, como `linux-omarchy-nvidia-open` para `nvidia-open-dkms`. Para controles Xbox, execute `omarchy install gaming xbox-controllers`. Drivers assinados precisam que `linux-omarchy` seja seu único kernel, e que ele não esteja impedido de receber atualizações. |
| TPM 2.0 está faltando | Ative **TPM 2.0** (Intel PTT ou AMD fTPM) nas configurações da UEFI. Se houver uma configuração de banco PCR, escolha **SHA-256**. |
| IOMMU está indisponível | Ative **Intel VT-d** ou **AMD-Vi** nas configurações da UEFI. |
| `iommu.passthrough=0 missing or overridden` | Execute `sudo omarchy-boot-rebuild` e reinicie. |
| Um erro de chave `immutable` durante a inscrição | Seu firmware pode ter limpado apenas uma chave. Se você está configurando com chaves novas, use a opção que limpa **todas** as chaves do Secure Boot. |
| `SecureBoot=0` após reiniciar | Ative **Secure Boot** nas configurações da UEFI. Em placas ASUS, defina também **OS Type** como **Windows UEFI Mode**. |
| Um erro de `extra signature` | Outra ferramenta, como `sbctl sign`, assinou novamente os arquivos de inicialização do Omarchy. Execute `sudo omarchy boot secure status` e use `sudo sbctl remove-file <path>` para cada caminho listado na linha `sbctl tracking`. Se o erro nomear o kernel, reinstale-o com `sudo pacman -S linux-omarchy`. Se ele nomear o loader, execute `sudo pacman -S systemd-boot-omarchy-signed`. Depois execute `sudo omarchy-boot-rebuild`. Não use `sbctl sign` nos arquivos do Omarchy. |
| A redefinição de fábrica ou a restauração de snapshot se recusa a executar | [Desative o Secure Boot](#turn-off-secure-boot) primeiro. |

## Chaves de Assinatura

A chave pública para todas as assinaturas de ISO e para o pacote do repositório do Omarchy é `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifique em openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). O pacote `omarchy/omarchy-keyring` também contém esta chave e será usado para distribuir quaisquer possíveis atualizações de forma transparente.

Você pode encontrar a assinatura de qualquer lançamento de ISO adicionando `.sig` à sua URL, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` ou `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
