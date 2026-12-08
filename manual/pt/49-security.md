# Segurança

O Omarchy leva a segurança extremamente a sério. Isto foi feito para ser um sistema operativo que pode utilizar para fazer _Trabalho a Sério_ no _Mundo Real_, onde perder um portátil não pode transformar-se numa emergência de segurança. Logo à partida, sem nada para configurar:

- **A ISO atual do Omarchy encripta o seu sistema e os seus ficheiros.** Utiliza o LUKS, a encriptação de disco de referência do Linux. A palavra-passe do seu disco protege os seus ficheiros se o seu computador for perdido ou roubado. As instalações mais antigas podem ter sido configuradas sem encriptação.
- **A firewall está ativada.** Todo o tráfego de entrada está bloqueado, exceto o pouco de que uma rede doméstica precisa. Ver [a firewall](#the-firewall).
- **As correções de segurança chegam rapidamente.** A Arch, a distribuição na qual o Omarchy assenta, é uma distribuição de atualização contínua, por isso uma correção para qualquer vulnerabilidade fica disponível assim que é empacotada. Execute `omarchy update` e já a tem.
- **O seu software vem de uma lista curta de fontes.** Ver [de onde vem o seu software](#where-your-software-comes-from).

O resto deste capítulo é o que pode alterar: as suas palavras-passe, quando o computador as pede, como entregar um computador a outra pessoa e o Secure Boot. Para autenticação por impressão digital e FIDO2, ver [autenticação por hardware](38-hardware-authentication.md).

## Alterar as suas palavras-passe

Uma instalação encriptada tem duas palavras-passe: uma desbloqueia a unidade no arranque, a outra é para o início de sessão e para o `sudo`. A configuração torna-as iguais, e _Atualizar > Palavra-passe_ no menu do Omarchy (`Super + Space`) altera ambas em conjunto, para que continuem iguais. Pede a palavra-passe atual da unidade, depois a nova, altera a da unidade e, depois, define a sua palavra-passe de início de sessão para corresponder.

- Num computador sem encriptação da unidade, altera apenas a sua palavra-passe de início de sessão.
- Se uma alteração for interrompida, execute novamente _Atualizar > Palavra-passe_. Ele pede a palavra-passe que desbloqueia agora a unidade, conclui a alteração e define a sua palavra-passe de início de sessão para essa.
- Para alterar a palavra-passe de outra unidade encriptada, execute `omarchy drive password` num terminal.

## `sudo` sem palavra-passe

Por vezes, quer que o `sudo` deixe de pedir, na maioria das vezes quando um agente de IA está a fazer um longo período de trabalho de sistema por si. _Configuração > Segurança > Sudo sem Palavra-passe_ pergunta durante quanto tempo pretende permitir o acesso: **15 minutos**, **1 Hora**, **1 Dia** ou **Permanentemente**. Um ícone de aviso vermelho aparece junto aos outros indicadores na barra superior enquanto o acesso estiver ativo. Clique nele ou execute novamente o comando para desativar o acesso. Também pode passar o seu próprio número de minutos (de 1 a 1440) com `omarchy security passwordless sudo 30`, ou utilizar `omarchy security passwordless sudo permanent`.

O acesso temporizado expira automaticamente, incluindo imediatamente após retomar de uma suspensão que ultrapassou o prazo. Reiniciar o computador termina-o mais cedo. O acesso permanente sobrevive aos reinícios e permanece ativado até o desativar.

Uma atualização do Omarchy pode terminar o acesso temporizado mais cedo. E se o comando indicar um erro de autorização ou de limpeza, resolva-o antes de tentar novamente: um erro não significa que o acesso sem palavra-passe esteja desativado.

Tenha os olhos bem abertos quanto a isto: enquanto estiver ativado, qualquer coisa que esteja a ser executada como o seu utilizador pode fazer qualquer coisa como root sem que lhe seja pedido. É exatamente esse o objetivo, e é também exatamente esse o risco.

## Início de sessão sem palavra-passe

Alguns computadores têm de arrancar sem ninguém presente para escrever a palavra-passe do disco: um computador remoto, um servidor doméstico ou um que entregou a um agente. _Configuração > Segurança > Início de Sessão sem Palavra-passe_ coloca uma chave que desbloqueia o disco na imagem de arranque, para que o computador arranque diretamente para o seu ambiente de trabalho, para o **Próximo arranque**, os **Próximos 3 arranques** ou **Sempre**. Ao despertar do modo de suspensão, também deixa de pedir a sua palavra-passe. Execute-o novamente para o desativar, o que remove a chave do disco.

Enquanto estiver ativado, a encriptação deixa de proteger o computador contra alguém que o leve: a chave viaja com ele. Ative-o apenas durante o tempo de que precisar. (Para instalações sem intervenção desses computadores, ver [instalações não assistidas](06-unattended-installs.md).)

## Chaves SSH

Todos os computadores com um TPM, o chip de segurança incorporado na maioria dos portáteis desde 2016, podem ter uma chave SSH própria, ligada a esse chip. Nada secreto é alguma vez copiado entre os seus computadores, e perder um portátil significa remover uma chave. Execute `omarchy security ssh key` para ver a chave pública deste computador. Da primeira vez, ele cria uma.

A chave funciona sem frase-passe nem pedido, e o seu ficheiro é inútil em qualquer outro computador, pelo que não pode ser copiada e utilizada noutro lugar. Um programa que esteja a ser executado como o seu utilizador neste computador pode, ainda assim, utilizá-la enquanto estiver a ser executado. As chaves TPM são ECDSA, não Ed25519, algo que tanto o GitHub como o OpenSSH aceitam.

Um computador sem TPM, como um Mac com Apple Silicon, não recebe nenhuma chave do Omarchy. Traga a sua própria, com uma frase-passe.

Para utilizar a chave entre os seus computadores, inicie sessão com `gh auth login` para mostrar Publicar e Revogar no menu SSH.

1. Escolha _Configuração > Segurança > SSH > Publicar Chave SSH no GitHub_ em cada computador, ou execute `omarchy security ssh publish`. Ele cria a chave se ainda não houver uma, copia-a e abre a página do GitHub para a adicionar. Dê-lhe como título o nome do computador, para os conseguir distinguir. É também isso que lhe permite fazer `git push` por SSH.
2. Num computador no qual pretende iniciar sessão, escolha _Configuração > Segurança > SSH > Permitir Inícios de Sessão SSH_ e escolha ir buscar as suas chaves ao GitHub.
3. Quando adicionar ou retirar um computador, escolha _Configuração > Segurança > SSH > Sincronizar Chaves SSH do GitHub_ (ou execute `omarchy security ssh sync`) nos computadores nos quais inicia sessão. Ele adiciona as chaves publicadas desde então e remove as que apagou do GitHub. As chaves que adicionou manualmente são deixadas em paz. Cada conta está fixada ao seu ID de conta do GitHub, pelo que, se outra pessoa alguma vez se apropriar do seu nome de utilizador, a sincronização recusa-se em vez de deixar entrar as chaves dessa pessoa. Depois de mudar o nome da sua própria conta, sincronize o novo nome.

Para retirar um computador, ou cortar o acesso a um que perdeu, escolha _Configuração > Segurança > SSH > Revogar Chave SSH no GitHub_ (ou execute `omarchy security ssh revoke`). Ele abre a página do GitHub com as suas chaves e mostra a impressão digital deste computador, para que possa apagar a chave certa, e depois sincronize como no passo 3. Se apagar a última chave da sua conta do GitHub, a sincronização recusa-se em vez de o deixar sem conseguir entrar, por isso remova manualmente a sua linha `github:` de `~/.ssh/authorized_keys`.

Se todas as chaves de uma conta sincronizada já tiverem restrições SSH locais, a sincronização regista o seu ID de conta do GitHub num comentário `# omarchy-ssh-sync` em `~/.ssh/authorized_keys`. Remova esse comentário para parar de sincronizar, mantendo as suas chaves restritas.

O GitHub remove chaves que não tenham sido utilizadas com ele durante um ano. Um computador que só alguma vez inicie sessão nos seus outros computadores desaparecerá dessa forma, e a próxima sincronização remove o seu acesso.

## Agente SSH

Num computador com um TPM, o Omarchy executa um agente SSH logo à partida: o agente TPM, que guarda a chave deste computador. As outras chaves que adicionar com `ssh-add` passam para o próprio agente do OpenSSH por trás dele, pelo que um único agente serve ambos, e escreve a frase-passe de uma chave uma vez por início de sessão.

Se configurou antes o agente gcr mais antigo, o Omarchy deixou-o em paz. Escolha _Configuração > Segurança > SSH > Mudar SSH para TPM_ para fazer a transição, e depois termine sessão e volte a iniciá-la. Ele cria a chave deste computador e, se `~/.ssh/config` enviar o ssh para o gcr, aponta essa linha para o agente TPM e mantém o ficheiro antigo como `~/.ssh/config.bak`. Execute `ssh-add path/to/private-key` após cada início de sessão para desbloquear uma chave que o gcr costumava desbloquear a partir do seu porta-chaves.

Se utiliza o 1Password para SSH, a sua linha `IdentityAgent` em `~/.ssh/config` faz o ssh ignorar a chave deste computador, e `omarchy security ssh key` diz-lhe isso. Remova essa linha para utilizar a chave TPM, ou mantenha ambas: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` mostra como permitir que o agente TPM também aceda às chaves do 1Password.

## A firewall

A firewall está ativada por defeito e bloqueia todo o tráfego de entrada, com algumas exceções:

| Permitido | Porquê |
| --- | --- |
| Porta 53317 | Partilha de ficheiros [LocalSend](https://localsend.org/) |
| DNS multicast (porta 5353) | Permite que as impressoras e outros dispositivos da sua rede se descubram mutuamente. Também anuncia lá o nome do seu computador. |
| Ping, DHCP e descoberta UPnP | As permissões habituais do UFW, incluindo obter um endereço a partir do seu router |
| Consultas DNS de contentores Docker | Aceites apenas no endereço da ponte do Docker (172.17.0.1), o sistema de resolução do próprio computador, provenientes dos intervalos de endereços privados que o Docker atribui aos seus contentores |

Há mais duas coisas bloqueadas que talvez esperasse que estivessem abertas:

- **O SSH está desativado** até o ativar através de _Configuração > Segurança > SSH > Permitir Inícios de Sessão SSH_, que autoriza a sua chave SSH, desativa os inícios de sessão com palavra-passe e só então abre a porta 22 (com limitação de frequência contra força bruta). _Parar Inícios de Sessão SSH_ no mesmo menu volta a desativá-lo.
- **O Docker não consegue abrir portas para o mundo por acidente.** O Omarchy utiliza a configuração [ufw-docker](https://github.com/chaifeng/ufw-docker) para impedir que os seus contentores fiquem expostos.

## De onde vem o seu software

Por defeito, o Omarchy depende apenas de pacotes dos repositórios core/extra/multilib da própria Arch (nos computadores ARM, os da Arch Linux ARM) e do seu próprio Repositório de Pacotes do Omarchy. Pode instalar software a partir do AUR, mas a instalação base não o faz. Apenas algumas instalações opcionais, como os navegadores de terceiros, recorrem ao AUR.

A infraestrutura de distribuição do Omarchy (as ISO, os pacotes do Omarchy, o espelho da Arch) está alojada na CDN da Cloudflare, protegida pela sua proteção contra DDoS, o que a mantém disponível. Tudo está assinado, ver [chaves de assinatura](#signing-keys).

## Entregar um computador que já utilizou

Se vai entregar o seu computador a outra pessoa, não tem de o reinstalar. Execute _Remover > Reposição de Fábrica_ no menu do Omarchy, escreva `reset` para confirmar, introduza a palavra-passe de encriptação da unidade, se lhe for pedido, e reinicie.

Isso apaga todas as contas de utilizador e tudo o que está em `/home`, elimina todos os pacotes e alterações ao sistema que fez desde a instalação e limpa a identidade do computador: ligações de rede, chaves do anfitrião e tudo o resto. O que volta a arrancar é o assistente de configuração do primeiro arranque, pronto para o novo proprietário introduzir o seu próprio nome e uma palavra-passe, que também desbloqueia a unidade se esta estiver encriptada.

Três coisas que deve saber antes:

- Funciona ao restaurar o [instantâneo](48-system-snapshots.md) de base que o instalador cria, por isso só está disponível em computadores instalados a partir da ISO do Omarchy.
- A reposição de fábrica não é um apagamento seguro. Numa unidade não encriptada, apaga os seus ficheiros e, numa encriptada, altera a palavra-passe sem voltar a encriptar o que lá estava. Se os dados eram sensíveis, utilize o procedimento de apagamento seguro do fabricante da unidade antes de reinstalar e entregar o computador.
- Se ativou o Secure Boot, [desative-o](#turn-off-secure-boot) antes da reposição. Um computador que foi migrado para o systemd-boot por causa do Secure Boot volta ao seu carregador de arranque original, por isso o seu próximo proprietário configura o Secure Boot desde o início.

## Chaves de Assinatura

Todas as ISO e pacotes do Omarchy estão assinados, para que possa verificar que aquilo que transferiu é o que o Omarchy publicou. A chave pública para todas as assinaturas de ISO e pacotes do repositório do Omarchy é `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verificar em openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). O pacote `omarchy/omarchy-keyring` também a contém e é a forma como qualquer futura alteração de chave chega ao seu computador.

Pode encontrar a assinatura de qualquer versão ISO adicionando `.sig` ao seu URL, como `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` ou `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. As ISO da edição para a China começam antes por `omarchy-cn`, como `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

O Secure Boot faz com que o seu computador verifique se o carregador de arranque (o pequeno programa que inicia o Omarchy) e o kernel estão assinados antes de os iniciar, para que nada adulterado possa ser carregado no arranque. Não precisa dele para o uso quotidiano, mas alguns jogos precisam, como o [Fortnite](23-gaming.md#fortnite).

Funciona na maioria dos PC Intel e AMD e em computadores UEFI ARM64 com TPM 2.0, ARM SMMU e o kernel ARM64 assinado (`linux-omarchy-efi-signed`, como os portáteis Snapdragon suportados). Não está disponível em Mac, na Raspberry Pi, na Steam Deck, no HP ZBook Ultra G3a 16, nem em computadores ARM sem TPM 2.0 ou sem gestão de chaves do Secure Boot na UEFI. O ZBook precisa de uma solução alternativa para a suspensão que entra em conflito com o Secure Boot.

A forma mais fácil de o configurar é _Configuração > Segurança > Secure Boot_ no menu do Omarchy (`Super + Space`), que o guia por tudo o que se segue e reabre após cada reinício. Se esse item de menu não estiver lá, o Secure Boot não está disponível nesta instalação. Os passos abaixo são a mesma coisa feita manualmente.

Vários passos acontecem nas suas definições UEFI, o ecrã de configuração do firmware a que antes se chamava BIOS. `systemctl reboot --firmware-setup` reinicia diretamente para esse ecrã.

### Antes de começar

Saiba ao que está a renunciar:

- A hibernação não funciona enquanto o Secure Boot estiver ativado.
- Alguns instantâneos mais antigos não podem ser restaurados.

Depois, verifique cada um destes pontos:

- **Windows com BitLocker?** [Suspenda o BitLocker](#windows-and-bitlocker) antes de alterar qualquer coisa nas suas definições UEFI.
- **Atualizado?** Execute `omarchy update` e reinicie se este lhe pedir.
- **TPM 2.0 e IOMMU ativados?** Nas suas definições UEFI, ative o **TPM 2.0**, o chip de segurança do seu computador (muitas vezes chamado Intel PTT ou AMD fTPM), e o **IOMMU**, que limita aquilo a que os dispositivos podem aceder na memória (Intel VT-d ou AMD-Vi).
- **Consegue limpar as chaves do Secure Boot?** As suas definições UEFI têm de o permitir. Alguns portáteis, como muitos Razer Blades, não permitem e ainda não podem utilizar o Secure Boot.
- **Ainda está no Limine com um disco MBR?** Antes de o Omarchy poder mudar para o systemd-boot para o Secure Boot, o disco que contém a sua partição de sistema EFI tem de utilizar GPT. A mudança interrompe-se antes de fazer alterações se encontrar MBR (`dos`).
- **Qual é o carregador de arranque?** Execute `omarchy boot backend`. Se disser `limine`, tem de utilizar o menu em vez dos passos abaixo, porque primeiro migra o seu computador para o systemd-boot, o carregador de arranque de que o Secure Boot precisa. Isso requer dois reinícios e não pode ser anulado. A migração apaga os seus instantâneos mais antigos e o Windows pode desaparecer do menu de arranque, por isso certifique-se de que o menu de arranque do próprio computador consegue iniciar o Windows antes de começar.

### Ativar o Secure Boot

1. Verifique se o seu computador está pronto.

   ```bash
   sudo omarchy boot secure --check
   ```

   Se não imprimir nada, está pronto. Se indicar um problema, corrija-o (ver [Resolução de problemas](#troubleshooting)) e execute novamente a verificação.

2. Se já configurou o Secure Boot do Omarchy e manteve as suas chaves, ou se gere as suas chaves com `sbctl`, avance para o passo 3. Se depende de outras chaves personalizadas do Secure Boot, pare aqui e verifique junto de quem gere essas chaves. Limpá-las pode impedir outro sistema operativo de arrancar. Caso contrário, reinicie para as definições UEFI com `systemctl reboot --firmware-setup`, limpe todas as chaves do Secure Boot como mostrado na tabela abaixo e, depois, guarde e saia.

3. De volta ao Omarchy, inscreva as chaves do Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   No HP OmniBook Ultra 14 com Snapdragon X2, reinicie diretamente para as definições UEFI com `systemctl reboot --firmware-setup` e defina **Secure Boot** como **Enabled** antes de arrancar o Omarchy. No primeiro arranque imediatamente após **Clear All Secure Boot Keys**, o firmware da HP pode apagar uma vez as chaves recém-inscritas (mesmo ao entrar diretamente na UEFI); se a UEFI ainda mostrar **Platform Key: Not Enrolled**, saia sem guardar, inscreva mais uma vez e, depois, ative o **Secure Boot** na UEFI. Noutros modelos, reinicie normalmente.

4. A maioria dos computadores ativa o Secure Boot sozinha após isto. Se o seu não o fizer, ative-o nas suas definições UEFI. Nas placas ASUS, defina também **OS Type** como **Windows UEFI Mode**.

5. Verifique se está a funcionar. Todas as linhas devem indicar `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Se suspendeu o BitLocker, arranque para o Windows e [volte a ativá-lo](#windows-and-bitlocker).

### Limpar as chaves do Secure Boot

Escolha a opção que limpa **todas** as chaves. Não escolha **Restore Factory Keys**, **Reset All Keys** nem **Reset BIOS Defaults**. Os nomes dos menus variam entre modelos, por isso consulte o manual do seu computador se não a encontrar.

| Marca | Onde encontrar |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: ative o **Custom Mode** e, depois, **Delete All Keys**. Mantenha o Custom Mode ativado. Se, depois disto, o ecrã ficar preto no arranque num computador de secretária com uma placa gráfica, ligue o monitor à placa-mãe. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Em alguns modelos, **Reset to Setup Mode** não as limpa todas. |
| **ASUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** como **Custom** e, depois, _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: defina **Secure Boot Mode** como **Custom**, desative **Provision Factory Default Keys** e, depois, _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: defina **Secure Boot Mode** como **Custom** e, depois, _Key Management > Reset to Setup Mode_. Responda «não» se lhe oferecer **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: defina **Secure Boot Mode** como **Custom** e, depois, _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (ou _Boot Options_ no OmniBook): **Clear All Secure Boot Keys** e, depois, confirme quando reiniciar. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Mantenha **Enforce Secure Boot** ativado. |

### Windows e BitLocker

O BitLocker é a encriptação de disco do Windows e pode exigir a sua chave de recuperação quando a configuração de arranque muda. Por isso, se também utiliza o Windows com BitLocker, suspenda-o enquanto configura o Secure Boot. (Aqui, suspender é suficiente. Instalar o Omarchy ao lado do Windows é diferente: para isso, o BitLocker tem de ser [totalmente desativado](04-dual-boot-install.md#bitlocker).)

Primeiro, guarde a sua chave de recuperação de 48 dígitos algures que não neste computador. Depois, antes de alterar quaisquer definições UEFI, abra um terminal como administrador no Windows e execute:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quando estiver pronto para voltar a ativar o BitLocker, inicie o Windows a partir do menu de arranque do próprio computador e execute isto num terminal de administrador.

```powershell
manage-bde -protectors -enable C:
```

### Desativar o Secure Boot

1. Se utiliza o Windows com BitLocker, [suspenda-o](#windows-and-bitlocker) primeiro.
2. Reinicie para as suas definições UEFI com `systemctl reboot --firmware-setup` e defina **Secure Boot** como **Disabled**.
3. De volta ao Omarchy, execute:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Se suspendeu o BitLocker, arranque para o Windows e [volte a ativá-lo](#windows-and-bitlocker).

### Resolução de problemas

| Problema | Correção |
|---|---|
| A verificação menciona módulos DKMS | Os módulos DKMS são controladores que o seu computador compilou sozinho, e o Secure Boot não consegue carregá-los. Remova o pacote `-dkms` que ela indica e a pasta restante em `/var/lib/dkms`, ou substitua-o pela versão assinada do Omarchy, como `linux-omarchy-nvidia-open` em vez de `nvidia-open-dkms`. Para comandos Xbox, execute `omarchy install gaming xbox-controllers`. Os controladores assinados precisam que `linux-omarchy` seja o seu único kernel e que não seja impedido de receber atualizações. |
| Falta o TPM 2.0 | Ative o **TPM 2.0** (Intel PTT ou AMD fTPM) nas suas definições UEFI. Se houver uma definição de banco de PCR, escolha **SHA-256**. |
| O IOMMU está indisponível | Ative o **Intel VT-d** ou o **AMD-Vi** nas suas definições UEFI. |
| `iommu.passthrough=0 missing or overridden` | Execute `sudo omarchy boot rebuild` e reinicie. |
| Um erro de chave `immutable` durante a inscrição | O seu firmware pode ter limpo apenas uma chave. Se estiver a configurar com chaves novas, utilize a opção que limpa **todas** as chaves do Secure Boot. |
| `SecureBoot=0` após reiniciar | Ative o **Secure Boot** nas suas definições UEFI. Nas placas ASUS, defina também **OS Type** como **Windows UEFI Mode**. |
| Um erro `extra signature` | Outra ferramenta, como `sbctl sign`, voltou a assinar os ficheiros de arranque do Omarchy. Execute `sudo omarchy boot secure status` e utilize `sudo sbctl remove-file <path>` para cada caminho indicado na linha `sbctl tracking`. Se o erro indicar o kernel, reinstale-o com `sudo pacman -S linux-omarchy`. Se indicar o carregador, execute `sudo pacman -S systemd-boot-omarchy-signed`. Depois, execute `sudo omarchy boot rebuild`. Não utilize `sbctl sign` nos ficheiros do Omarchy. |
| A reposição de fábrica ou o restauro de um instantâneo recusa-se a executar | [Desative primeiro o Secure Boot](#turn-off-secure-boot). |
