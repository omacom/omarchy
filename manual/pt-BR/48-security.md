# Segurança

O Omarchy leva a segurança extremamente a sério. Ele foi feito para ser um sistema operacional que você pode usar para fazer _Trabalho de Verdade_ no _Mundo Real_. Onde perder um laptop não pode levar a uma emergência de segurança. Então, aqui está o que fazemos:

1. *Criptografia de disco completo está sempre ativada*: Esta é a etapa mais importante para garantir a proteção física dos seus dados. Se o seu computador for perdido ou roubado, os dados estarão totalmente criptografados usando o LUKS (Linux Unified Key Setup) padrão.
2. *O firewall é ativado por padrão*: Todo o tráfego de entrada é bloqueado por padrão, com algumas exceções: a porta 53317 para o [LocalSend](https://localsend.org/); consultas DNS ao próprio resolvedor do computador no endereço da bridge do Docker (172.17.0.1), aceitas a partir dos intervalos de endereços privados que o Docker atribui aos seus contêineres; e o DNS multicast (porta 5353), que permite que impressoras e outros dispositivos na sua rede se encontrem e também anuncia o nome do seu computador ali. Além dessas, o firewall mantém as permissões padrão do UFW para ping, obtenção de um endereço do seu roteador (DHCP) e descoberta UPnP. Até o ssh fica desativado até você ativá-lo em _Configuração > Segurança > SSHD_, que autoriza sua chave SSH, desativa logins por senha e só então abre a porta 22 (com limite de taxa contra força bruta). Nós até restringimos o acesso ao Docker usando a configuração do [ufw-docker](https://github.com/chaifeng/ufw-docker) para impedir que seus contêineres sejam expostos acidentalmente ao mundo.
3. *O Arch sempre tem as atualizações mais recentes*: O Arch, a distro subjacente sobre a qual o Omarchy foi construído, é uma distribuição rolling. Isso significa que qualquer vulnerabilidade de segurança descoberta e corrigida em qualquer pacote fica rapidamente disponível para instalação usando `omarchy-update`. Dessa forma, você está sempre executando as versões mais recentes e mais seguras de tudo.
4. *O Omarchy mantém seus próprios pacotes e espelho*: O Omarchy depende apenas de pacotes dos repositórios core/extra/multilib do próprio Arch (os do Arch Linux ARM em máquinas ARM) e do seu próprio Repositório de Pacotes do Omarchy por padrão. Você pode instalar software diretamente do AUR, mas a instalação base não faz isso — apenas algumas instalações opcionais, como os navegadores de terceiros, vêm do AUR.
5. *A Cloudflare nos protege contra DDoS*: A infraestrutura de distribuição do Omarchy — as ISOs, os pacotes do Omarchy, o espelho do Arch — é protegida por trás do formidável escudo contra DDoS da Cloudflare e hospedada na CDN dela. Isso proporciona uma disponibilidade excelente.

## Alterando suas senhas

Você tem duas senhas em uma instalação criptografada: a que desbloqueia a unidade na inicialização e a que você usa para fazer login e `sudo`. A configuração as deixa iguais. _Atualização > Senha_ no menu do Omarchy altera as duas de uma vez, para que continuem iguais: ele pede a senha atual da unidade, depois a nova, altera a da unidade e então define sua senha de login para corresponder. Sem criptografia de unidade, ele altera apenas sua senha de login. Se uma alteração for interrompida, execute _Atualização > Senha_ novamente: ele pede a senha que desbloqueia a unidade agora, conclui a alteração e define sua senha de login como ela. Para alterar a senha de outra unidade criptografada, execute `omarchy-drive-password` em um terminal.

## Passando adiante uma máquina que você já usou

Se você está entregando sua máquina para outra pessoa, não precisa reinstalá-la. Execute _Remover > Restauração de Fábrica_ no menu do Omarchy, digite `reset` para confirmar, insira a senha de criptografia da unidade se solicitado e reinicie. Isso apaga todas as contas de usuário e tudo em `/home`, descarta todos os pacotes e alterações do sistema que você fez desde a instalação e limpa a identidade da máquina — conexões de rede, chaves de host e tudo mais. O que volta é o assistente de configuração da primeira inicialização, pronto para o novo proprietário inserir seu próprio nome e uma senha, que também desbloqueia a unidade se ela estiver criptografada.

Ele funciona restaurando o snapshot de referência que o instalador cria, por isso só está disponível em máquinas instaladas a partir da ISO do Omarchy. E em uma unidade instalada sem criptografia, como instaladores mais antigos permitiam, uma restauração é uma exclusão, e não um apagamento seguro, então, se os dados eram confidenciais, faça uma instalação limpa. Se você ativou o Secure Boot, [desative-o](#turn-off-secure-boot) antes da restauração. Uma máquina que foi migrada para o systemd-boot para o Secure Boot volta ao seu carregador de inicialização original, então seu próximo proprietário configura o Secure Boot desde o início.

## sudo sem senha

Às vezes, você quer que o `sudo` pare de pedir, na maioria das vezes quando um agente de IA está fazendo um longo trecho de trabalho no sistema para você. _Configuração > Segurança > Sudo sem Senha_ pergunta por quanto tempo permitir o acesso: **15 minutos**, **1 hora**, **1 dia** ou **Permanentemente**. Um ícone de aviso vermelho aparece ao lado dos outros indicadores da barra de menus enquanto o acesso está ativo. Clique nele ou execute o comando novamente para desativar o acesso. Você também pode passar seu próprio número de minutos (de 1 a 1440) com `omarchy-sudo-passwordless 30`, ou usar `omarchy-sudo-passwordless permanent`.

O acesso temporizado expira automaticamente, inclusive imediatamente após retornar de uma suspensão que ultrapassou o prazo. Reiniciar o computador o encerra antecipadamente. O acesso permanente sobrevive a reinicializações e permanece ativado até você desativá-lo.

Atualizar ou remover o pacote de configurações do Omarchy encerra qualquer concessão temporária antes que o suporte ao seu vencimento mude. Se o comando relatar um erro de autorização ou de limpeza, resolva-o antes de tentar ativar outra concessão; um erro não significa que o acesso sem senha está inativo.

Tenha plena consciência deste ponto: enquanto estiver ativado, qualquer coisa em execução como seu usuário pode fazer qualquer coisa como root sem ser questionada. Esse é todo o objetivo, e também todo o risco.

## Login sem senha

Algumas máquinas precisam iniciar sem ninguém lá para digitar a senha do disco: uma máquina remota, um servidor doméstico ou uma que você entregou a um agente. _Configuração > Segurança > Login sem Senha_ coloca uma chave que desbloqueia o disco na imagem de inicialização, para que a máquina inicialize direto para sua área de trabalho, para a **Próxima inicialização**, as **Próximas 3 inicializações** ou **Sempre**. Acordar do modo de suspensão também para de pedir sua senha. Execute-o novamente para desativá-lo, o que remove a chave do disco.

Enquanto estiver ativado, a criptografia não protege mais a máquina contra alguém que a tome: a chave viaja com ela. Ative-o apenas pelo tempo que você precisar.

## Secure Boot

O Secure Boot faz seu computador verificar se o carregador de inicialização e o kernel estão assinados antes de iniciá-los. Alguns jogos precisam dele, como o [Fortnite](26-gaming.md#fortnite). Ele funciona na maioria dos PCs Intel e AMD. Ele não está disponível em máquinas ARM (laptops RTX Spark, o DGX Spark, laptops Snapdragon, o Raspberry Pi), Macs, o Steam Deck ou o HP ZBook Ultra G3a 16. O ZBook precisa de uma solução alternativa para suspensão que entra em conflito com o Secure Boot.

### Antes de começar

- Se você também usa Windows com BitLocker, [suspenda o BitLocker](#windows-and-bitlocker) antes de alterar qualquer coisa nas configurações UEFI.
- Execute `omarchy update` e reinicie se ele pedir.
- Nas configurações UEFI, ative o **TPM 2.0** (frequentemente chamado de Intel PTT ou AMD fTPM) e o **IOMMU** (Intel VT-d ou AMD-Vi).
- Suas configurações UEFI devem permitir que você apague as chaves do Secure Boot. Alguns laptops, como muitos Razer Blades, não permitem e ainda não podem usar o Secure Boot.
- A maneira mais fácil é _Configuração > Segurança > Secure Boot_ no menu do Omarchy (`Super + Space`), que orienta você por tudo abaixo e reabre após cada reinicialização. Se esse item de menu não estiver lá, o Secure Boot não está disponível nesta instalação.
- Execute `omarchy-boot-backend` primeiro. Se ele disser `limine`, você precisa usar o menu, porque ele primeiro migra seu computador para o systemd-boot, o carregador de inicialização de que o Secure Boot precisa. Isso leva duas reinicializações e não pode ser desfeito. A migração exclui seus snapshots mais antigos, e o Windows pode sair do menu de inicialização, então certifique-se de que o próprio menu de inicialização do seu computador pode iniciar o Windows antes de começar.
- A hibernação não funciona enquanto o Secure Boot está ativado, e alguns snapshots mais antigos não podem ser restaurados.

### Ativando o Secure Boot

1. Verifique se seu computador está pronto.

   ```bash
   sudo omarchy boot secure --check
   ```

   Se não imprimir nada, você está pronto. Se relatar um problema, corrija-o (consulte [Solução de problemas](#troubleshooting)) e execute a verificação novamente.

2. Se você já configurou o Secure Boot do Omarchy e manteve suas chaves, ou gerencia suas chaves com `sbctl`, pule para a etapa 3. Se você depende de outras chaves personalizadas do Secure Boot, pare aqui e consulte quem gerencia essas chaves. Apagá-las pode impedir que outro sistema operacional inicialize. Caso contrário, reinicie nas configurações UEFI com `systemctl reboot --firmware-setup`, apague todas as chaves do Secure Boot conforme mostrado na tabela abaixo, depois salve e saia.

3. De volta ao Omarchy, ative o Secure Boot e reinicie:

   ```bash
   sudo omarchy boot secure enable
   ```

4. A maioria dos computadores ativa o Secure Boot por conta própria depois disso. Se o seu não ativar, ative-o nas configurações UEFI. Em placas ASUS, também defina **OS Type** como **Windows UEFI Mode**.

5. Verifique se está funcionando. Todas as linhas devem dizer `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Se você suspendeu o BitLocker, inicialize no Windows e [ative-o de volta](#windows-and-bitlocker).

### Apagando as chaves do Secure Boot

Escolha a opção que apaga **todas** as chaves. Não escolha **Restore Factory Keys**, **Reset All Keys** ou **Reset BIOS Defaults**. Os nomes dos menus variam entre modelos, então consulte o manual do seu computador se não conseguir encontrar.

| Marca | Onde encontrar |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ative o **Custom Mode** e depois **Delete All Keys**. Mantenha o Custom Mode ativado. Se a tela continuar preta na inicialização depois disso em um desktop com placa de vídeo, conecte o monitor à placa-mãe. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Em alguns modelos, **Reset to Setup Mode** não apaga todas. |
| **ASUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** como **Custom** e depois _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: defina **Secure Boot Mode** como **Custom**, desative **Provision Factory Default Keys** e depois _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** como **Custom** e depois _Key Management > Reset to Setup Mode_. Responda não se ele oferecer **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: defina **Secure Boot Mode** como **Custom** e depois _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys** e depois confirme quando reiniciar. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Mantenha **Enforce Secure Boot** ativado. |

### Windows e BitLocker

Se você também usa Windows com BitLocker, salve sua chave de recuperação de 48 dígitos em algum lugar que não seja este computador. Antes de alterar qualquer configuração UEFI, abra um terminal como administrador no Windows e execute:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quando estiver pronto para ativar o BitLocker de volta, inicie o Windows a partir do próprio menu de inicialização do seu computador e execute isto em um terminal de administrador.

```powershell
manage-bde -protectors -enable C:
```

### Desativando o Secure Boot

1. Se você usa Windows com BitLocker, [suspenda-o](#windows-and-bitlocker) primeiro.
2. Reinicie nas configurações UEFI com `systemctl reboot --firmware-setup` e defina **Secure Boot** como **Disabled**.
3. De volta ao Omarchy, execute:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Se você suspendeu o BitLocker, inicialize no Windows e [ative-o de volta](#windows-and-bitlocker).

### Solução de problemas

| Problema | Correção |
|---|---|
| A verificação menciona módulos DKMS | O Secure Boot não pode carregar drivers que seu computador compilou por conta própria. Remova o pacote `-dkms` que ela nomeia e sua pasta restante em `/var/lib/dkms`, ou substitua-o pela versão assinada do Omarchy, como `linux-omarchy-nvidia-open` para `nvidia-open-dkms`. Para controles Xbox, execute `omarchy install gaming xbox-controllers`. Drivers assinados precisam que `linux-omarchy` seja seu único kernel e que não seja impedido de receber atualizações. |
| TPM 2.0 está ausente | Ative o **TPM 2.0** (Intel PTT ou AMD fTPM) nas configurações UEFI. Se houver uma configuração de banco PCR, escolha **SHA-256**. |
| IOMMU está indisponível | Ative o **Intel VT-d** ou o **AMD-Vi** nas configurações UEFI. |
| `iommu.passthrough=0 missing or overridden` | Execute `sudo omarchy-boot-rebuild` e reinicie. |
| Um erro de chave `immutable` durante o registro | Seu firmware pode ter apagado apenas uma chave. Se você está configurando com novas chaves, use a opção que apaga **todas** as chaves do Secure Boot. |
| `SecureBoot=0` após reiniciar | Ative o **Secure Boot** nas configurações UEFI. Em placas ASUS, também defina **OS Type** como **Windows UEFI Mode**. |
| Um erro `extra signature` | Outra ferramenta, como `sbctl sign`, reassigned os arquivos de inicialização do Omarchy. Execute `sudo omarchy boot secure status` e use `sudo sbctl remove-file <path>` para cada caminho listado na linha `sbctl tracking`. Se o erro nomear o kernel, reinstale-o com `sudo pacman -S linux-omarchy`. Se nomear o carregador, execute `sudo pacman -S systemd-boot-omarchy-signed`. Depois execute `sudo omarchy-boot-rebuild`. Não use `sbctl sign` nos arquivos do Omarchy. |
| A restauração de fábrica ou de snapshot se recusa a executar | [Desative o Secure Boot](#turn-off-secure-boot) primeiro. |

## Chaves de assinatura

A chave pública para todas as assinaturas de ISO e para o pacote do repositório do Omarchy é `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifique em openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). O pacote `omarchy/omarchy-keyring` também a contém e será usado para distribuir quaisquer possíveis atualizações de forma transparente.

Você pode encontrar a assinatura de qualquer lançamento de ISO adicionando `.sig` à sua URL, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ou `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. As ISOs da edição da China começam com `omarchy-cn`, em vez disso, como `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.
