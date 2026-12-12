# Suporte ao Mac

O Omarchy roda nos dois tipos de Mac, mas as duas instalações têm pouco em comum:

- **[Macs com Apple Silicon](#omarchy-for-apple-silicon)** (M1, M2, M3 e o MacBook Neo) são instalados a partir do macOS, e o Omarchy fica ao lado do macOS.
- **[Macs Intel](#intel-macs)** são instalados a partir de um pendrive USB como um PC, e o Omarchy substitui o macOS.

Recebeu um aviso sobre o Omarchy Mac? Vá para [Vindo do Omarchy Mac](#coming-from-omarchy-mac).

## Omarchy para Apple Silicon

O Omarchy para Apple Silicon é uma solução oficial da Omacom. Ele é instalado ao lado do macOS, e você escolhe entre os dois quando o Mac inicia.

Ele roda nestes Macs:

| Mac | Chips |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

Macs com M4 e mais recentes ainda não são compatíveis. O suporte ao M4 está em testes no canal edge e vem em seguida. O instalador verifica seu Mac antes de alterar qualquer coisa.

Em qualquer Mac com Apple Silicon, incluindo o M4 e mais recentes, você pode rodar o Omarchy em uma máquina virtual com o [Try Omarchy](https://github.com/omacom/try-omarchy).

### O que você precisa

- macOS 15 Sequoia ou posterior, e uma conta de administrador
- Espaço livre em disco para o Omarchy. O instalador sugere um tamanho e permite alterá-lo.
- Um backup do seu Mac, energia e uma conexão com a internet. A instalação baixa vários gigabytes.

### Instalando

Você instala a partir do macOS. O macOS permanece no disco e nenhum pendrive USB é necessário.

1. Obtenha o Instalador do Omarchy. Instale-o com o [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   Ou baixe-o em [omarchy.org](https://omarchy.org/#install) e abra-o.

2. Execute o instalador. Ele verifica seu Mac, mostra o plano e abre espaço para o Omarchy reduzindo a partição do macOS.
3. Quando a primeira etapa terminar, conclua a configuração no macOS Recovery, conforme o instalador orienta você: desligue, mantenha o botão liga/desliga pressionado até que "Loading startup options" apareça, escolha Omarchy e siga as etapas.
4. Na primeira inicialização, escolha a senha que criptografa o disco do Omarchy. Não há chave de recuperação: se você esquecer a senha, seus arquivos do Omarchy não poderão ser recuperados.

### Alternando entre Omarchy e macOS

Desligue, depois mantenha o botão liga/desliga pressionado até que as opções de inicialização apareçam e escolha uma.

### Bom saber

- Nos MacBooks com M1 e M2, desperte do repouso abrindo a tampa ou pressionando o botão liga/desliga.
- Novas instalações começam no [canal](47-updates.md#four-channels) edge. Há um canal stable como em qualquer outra máquina com Omarchy: altere em _Update > Channel_ no menu do Omarchy.
- Hibernação e Secure Boot não estão disponíveis em Macs com Apple Silicon.
- Dúvidas ou problemas: pergunte no [Discord](https://discord.gg/tXFUdasqhY).

O [README do instalador](https://github.com/omacom/omarchy-mac-installer#readme) aborda canais de lançamento, atualização do instalador e remoção do Omarchy.

## Macs Intel

Em um teste simples, um MacBook Pro de 2019 ganhou 36% de desempenho só ao instalar o Omarchy.

![A mesma suíte de testes terminando em 396 segundos no macOS e 253 segundos no Omarchy](images/macbook-omarchy.webp)

Em um Mac Intel, o Omarchy precisa ser o **único** sistema operacional instalado. Durante a instalação, a unidade é apagada e o macOS não poderá mais ser inicializado. Você ainda pode restaurar o macOS depois via Internet Recovery, se quiser.

### Instalando em um Mac Intel

Leia [Instalando o Omarchy](02-getting-started.md) primeiro e tenha seu pendrive USB com a ISO x86 pronta. Depois há duas partes específicas do Mac: permitir que o Mac inicialize a partir do USB e iniciar a partir do pendrive.

#### 1. Desative o Secure Boot

O Secure Boot da Apple precisa estar desativado para inicializar tanto o pendrive USB quanto o próprio Omarchy:

1. Desligue seu Mac.
2. Ligue-o e _imediatamente_ pressione e segure `Cmd + R` até ver a tela de carregamento aparecer.
3. Selecione seu usuário e digite sua senha, se solicitado.
4. Quando estiver na tela de recuperação, escolha _Utilities > Startup Security Utility_ na barra de menus.
5. Digite sua senha quando solicitado para autenticar.
6. Escolha **No Security** entre as opções de Secure Boot.
7. Escolha **Allow booting from external or removable media** entre as opções de External Boot.

#### 2. Inicie a instalação

1. Insira o pendrive USB.
2. Reinicie seu Mac e _imediatamente_ pressione e segure `Option` até ver uma tela com dispositivos de inicialização.
3. Selecione o dispositivo EFI Boot laranja.
4. Prossiga com a [instalação normalmente](02-getting-started.md).

O instalador detecta o hardware do Mac e aplica as correções necessárias automaticamente:

- Drivers e firmware de Wi-Fi Broadcom.
- O driver da câmera FaceTime HD em máquinas com um Broadcom 1570. Seu firmware é baixado da Apple assim que o Mac fica online, já que o instalador funciona offline.
- O driver de teclado SPI nos modelos de MacBook que precisam dele, e uma correção de suspensão NVMe para esses mesmos modelos.

### Quais Macs Intel funcionam, e o quão bem

O que funciona depende principalmente de qual chip de segurança da Apple o Mac tem.

| Mac | Modelo | Chip | O que esperar |
| --- | --- | --- | --- |
| MacBook Pro de 13 polegadas (2016, duas portas Thunderbolt 3) | A1706 | T1 | Touch Bar e som não funcionam |
| MacBook Pro de 13 polegadas (2016, quatro portas Thunderbolt 3) | A1708 | T1 | Touch Bar e som não funcionam |
| MacBook Pro de 15 polegadas (2016) | A1707 | T1 | Touch Bar e som não funcionam |
| iMac (Retina 5K, 27 polegadas, 2017) | A1419 | None | Veja [abaixo](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Configurado automaticamente |
| MacBook Pro de 13 polegadas (2018, quatro portas Thunderbolt 3) | A1989 | T2 | Configurado automaticamente |
| MacBook Pro de 15 polegadas (2018) | A1990 | T2 | Configurado automaticamente |
| MacBook Air (Retina, 13 polegadas, 2018) | A1932 | T2 | Configurado automaticamente |
| Mac mini (2018) | A1998 | T2 | Configurado automaticamente |
| MacBook Pro de 13 polegadas (2019, duas portas Thunderbolt 3) | A2159 | T2 | Configurado automaticamente |
| MacBook Pro de 13 polegadas (2019, quatro portas Thunderbolt 3) | A2178 | T2 | Configurado automaticamente |
| MacBook Pro de 15 polegadas (2019) | A1990 | T2 | Configurado automaticamente |
| iMac (Retina 5K, 27 polegadas, 2020) | A2115 (iMac20,1 e iMac20,2) | T2 | Configurado automaticamente |
| MacBook Pro de 13 polegadas (2020, duas portas Thunderbolt 3) | A2265 | T2 | Configurado automaticamente |
| MacBook Pro de 15 polegadas (2020) | A1990 | T2 | Configurado automaticamente |

O chip T1 foi usado apenas nos modelos de MacBook Pro de primeira geração com Touch Bar, do final de 2016. O chip T2 veio em seguida em 2017 e durou até a transição para o Apple Silicon em 2020.

Nos modelos com T2, o instalador configura automaticamente o kernel `linux-t2` com patches, a configuração de áudio do T2, o firmware de Wi-Fi/Bluetooth Broadcom da Apple e o controle de ventoinha via `t2fanrd`. A Touch Bar roda com o suporte integrado estilo Boot Camp do kernel.

A comunidade está trabalhando constantemente nas lacunas restantes, então, se alguma for um problema para você, entre em #omarchy-on-other no [Discord](https://discord.gg/tXFUdasqhY) e veja se há uma correção atualizada.

#### iMac Retina 5K (2017)

O iMac de 27 polegadas de 2017 não tem chip T2, então o instalador o configura como os outros Macs Intel. Ele tem estes problemas conhecidos:

- A tela não roda em sua resolução nativa de 5120×2880: o painel é formado por dois blocos, e o driver padrão acende apenas um.
- O som não funciona.
- O controle de brilho não tem efeito.
- O repouso trava a máquina, e só desligar e ligar novamente a recupera.

Um patcher da comunidade para este modelo corrige a tela, o som e o brilho: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### A câmera FaceTime HD

Duas coisas para saber sobre a câmera integrada em Macs Intel:

**Ela só funciona depois que o Mac ficou online.** O firmware da câmera é baixado da Apple. O download começa na inicialização e é tentado novamente a cada 15 minutos enquanto o problema for a rede; se o arquivo da Apple tiver mudado, ele para e aguarda uma atualização do Omarchy. Se a câmera não aparecer:

| Comando | O que ele faz |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Diz por que o download falhou |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Tenta o download novamente |

Se o download terminou, mas a câmera ainda não está lá, reinicie para carregar o driver.

**Feche os aplicativos de câmera antes de hibernar.** O driver da câmera trava a máquina se estiver carregado quando o Mac hiberna, então o Omarchy o descarrega antes, e ele não pode ser descarregado enquanto um aplicativo estiver com a câmera aberta. Nesse caso, a hibernação é cancelada com uma notificação nomeando o aplicativo: feche-o e hiberne novamente. Isso inclui hibernar automaticamente com bateria crítica, e suspender-e-depois-hibernar, que é recusado antes de suspender. A suspensão comum é recusada pelo próprio driver enquanto a câmera estiver aberta, sem uma notificação.

## Vindo do Omarchy Mac

O Omarchy Mac, o Omarchy anterior para Macs com Apple Silicon, agora faz parte do Omarchy para Apple Silicon, e todos os Macs que o rodavam são compatíveis. Sua instalação atual continua rodando, e seus pacotes de sistema ainda são atualizados, mas ela não recebe mais atualizações do Omarchy.

Não há prazo e nem atualização no local: você faz backup, remove a instalação antiga, instala do zero e restaura. As etapas de 2 a 5 acontecem no macOS, então abra esta página no seu celular antes de reiniciar.

1. **Faça backup a partir do Omarchy, fora do Mac.** Remover a instalação antiga a apaga, e o macOS não consegue ler o disco do Omarchy. Copie sua pasta pessoal para uma unidade externa ou outro computador, incluindo chaves SSH e GPG, perfis do navegador e trabalho não enviado. Salve sua lista de pacotes com `pacman -Qqe > ~/packages.txt`. Faça backup do macOS também, já que remover e instalar redimensionam o disco dele.
2. **Inicie seu Mac no macOS.** Desligue, mantenha o botão liga/desliga pressionado até que as opções de inicialização apareçam e escolha macOS.
3. **Instale o Instalador do Omarchy** como mostrado em [Instalando](#installing).
4. **Remova a instalação antiga.** Abra o Instalador do Omarchy e escolha _Installation > Remove Omarchy_. Ele mostra o que será excluído e devolve o espaço ao macOS. Se ele não reconhecer sua instalação, ele para sem alterar o disco. Peça ajuda no [Discord](https://discord.gg/tXFUdasqhY) em vez de excluir partições manualmente, o que pode apagar o macOS.
5. **Instale o Omarchy para Apple Silicon** com o instalador.
6. **Restaure seus arquivos.** Traga suas configurações de volta aos poucos, em vez de copiar todo o `~/.config` por cima dos novos padrões, já que configurações antigas podem sobrescrevê-los.
