# Suporte para Mac

O Omarchy funciona nos dois tipos de Mac, mas as duas instalações têm pouco em comum:

- **[Macs Apple Silicon](#omarchy-for-apple-silicon)** (M1, M2, M3 e o MacBook Neo) instalam-se a partir do macOS, e o Omarchy vive ao lado do macOS.
- **[Macs Intel](#intel-macs)** instalam-se a partir de uma pen USB como um PC, e o Omarchy substitui o macOS.

Recebeu um aviso sobre o Omarchy Mac? Vá para [Para quem vem do Omarchy Mac](#coming-from-omarchy-mac).

## Omarchy para Apple Silicon

O Omarchy para Apple Silicon é uma solução oficial da Omacom. Instala-se ao lado do macOS, e o utilizador escolhe entre os dois quando o Mac arranca.

Funciona nestes Macs:

| Mac | Chips |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

Os Macs M4 e mais recentes ainda não são suportados. O suporte para M4 está a ser testado no canal edge e chega a seguir. O instalador verifica o seu Mac antes de alterar o que quer que seja.

Em qualquer Mac Apple Silicon, incluindo o M4 e mais recentes, pode executar o Omarchy numa máquina virtual com o [Try Omarchy](https://github.com/omacom/try-omarchy).

### O que precisa

- macOS 15 Sequoia ou posterior, e uma conta de administrador
- Espaço livre em disco para o Omarchy. O instalador sugere um tamanho e permite-lhe alterá-lo.
- Uma cópia de segurança do seu Mac, alimentação e uma ligação à internet. A instalação transfere vários gigabytes.

### Instalação

Instala a partir do macOS. O macOS fica no disco e não é necessária nenhuma unidade USB.

1. Obtenha o Omarchy Installer. Instale-o com o [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   Ou transfira-o de [omarchy.org](https://omarchy.org/#install) e abra-o.

2. Execute o instalador. Este verifica o seu Mac, mostra-lhe o plano e abre espaço para o Omarchy ao reduzir a partição do macOS.
3. Quando a primeira fase estiver concluída, termine a configuração no macOS Recovery, à medida que o instalador o guia: desligue, mantenha premido o botão de alimentação até aparecer "Loading startup options", escolha Omarchy e siga os passos.
4. No primeiro arranque, escolha a palavra-passe que cifra o disco do Omarchy. Não há chave de recuperação: se se esquecer da palavra-passe, os seus ficheiros do Omarchy não podem ser recuperados.

### Alternar entre o Omarchy e o macOS

Desligue e, em seguida, mantenha premido o botão de alimentação até aparecerem as opções de arranque e escolha uma.

### Bom saber

- Nos MacBooks M1 e M2, desperte do modo de suspensão ao abrir a tampa ou ao premir o botão de alimentação.
- As novas instalações começam no [canal](47-updates.md#four-channels) edge. Existe um canal stable como em qualquer outra máquina Omarchy: mude em _Update > Channel_ no menu do Omarchy.
- A hibernação e o Secure Boot não estão disponíveis nos Macs Apple Silicon.
- Perguntas ou problemas: pergunte no [Discord](https://discord.gg/tXFUdasqhY).

O [README do instalador](https://github.com/omacom/omarchy-mac-installer#readme) abrange os canais de lançamento, a atualização do instalador e a remoção do Omarchy.

## Macs Intel

Num teste simples, um MacBook Pro de 2019 ganhou 36% em desempenho só por instalar o Omarchy.

![O mesmo conjunto de testes a terminar em 396 segundos no macOS e em 253 segundos no Omarchy](images/macbook-omarchy.webp)

Num Mac Intel, o Omarchy tem de ser o **único** sistema operativo instalado. Durante a instalação, a unidade é apagada e o macOS deixará de poder arrancar. Ainda pode restaurar o macOS mais tarde através do Internet Recovery, se quiser.

### Instalar num Mac Intel

Leia primeiro [Instalar o Omarchy](02-getting-started.md) e tenha a sua pen USB com o ISO x86 pronta. Depois há duas partes específicas do Mac: permitir que o Mac arranque a partir de USB e arrancar a partir da pen.

#### 1. Desativar o Secure Boot

O Secure Boot da Apple tem de estar desligado para arrancar tanto a pen USB como o próprio Omarchy:

1. Desligue o seu Mac.
2. Ligue-o e prima e mantenha _imediatamente_ premido `Cmd + R` até ver aparecer o ecrã de carregamento.
3. Selecione o seu utilizador e introduza a sua palavra-passe, se lhe for pedido.
4. Depois de estar no ecrã de recuperação, escolha _Utilities > Startup Security Utility_ na barra de menus.
5. Introduza a sua palavra-passe quando lhe for pedido para se autenticar.
6. Escolha **No Security** nas opções do Secure Boot.
7. Escolha **Allow booting from external or removable media** nas opções External Boot.

#### 2. Iniciar a instalação

1. Insira a pen USB.
2. Reinicie o seu Mac e prima e mantenha _imediatamente_ premido `Option` até ver um ecrã com dispositivos de arranque.
3. Selecione o dispositivo EFI Boot laranja.
4. Avance com a [instalação como habitualmente](02-getting-started.md).

O instalador deteta o hardware do Mac e aplica automaticamente as correções necessárias:

- Controladores Wi-Fi Broadcom e firmware.
- O controlador da câmara FaceTime HD nas máquinas com um Broadcom 1570. O respetivo firmware é transferido da Apple assim que o Mac estiver online, uma vez que o instalador funciona offline.
- O controlador do teclado SPI nos modelos MacBook que dele precisam, e uma correção para a suspensão NVMe nesses mesmos modelos.

### Que Macs Intel funcionam, e quão bem

O que funciona depende sobretudo do chip de segurança da Apple que o Mac tem.

| Mac | Modelo | Chip | O que esperar |
| --- | --- | --- | --- |
| MacBook Pro de 13 polegadas (2011) | A1278 (MacBookPro8,1) | None | Configurado automaticamente |
| MacBook Pro de 13 polegadas (2016, duas portas Thunderbolt 3) | A1706 | T1 | A Touch Bar e o som não funcionam |
| MacBook Pro de 13 polegadas (2016, quatro portas Thunderbolt 3) | A1708 | T1 | A Touch Bar e o som não funcionam |
| MacBook Pro de 15 polegadas (2016) | A1707 | T1 | A Touch Bar e o som não funcionam |
| iMac (Retina 5K, 27 polegadas, 2017) | A1419 | None | Ver [abaixo](#imac-retina-5k-2017) |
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

O chip T1 foi utilizado apenas nos modelos MacBook Pro de primeira geração com Touch Bar, do final de 2016. O chip T2 surgiu em 2017 e durou até à transição para Apple Silicon em 2020.

Nos modelos T2, o instalador configura automaticamente o kernel `linux-t2` corrigido, a configuração de áudio T2, o firmware Wi-Fi/Bluetooth Broadcom da Apple e o controlo da ventoinha através do `t2fanrd`. A Touch Bar funciona com o suporte estilo Boot Camp integrado no kernel.

A comunidade está constantemente a trabalhar nas falhas que restam, por isso, se alguma for um problema para si, junte-se a #omarchy-on-other no [Discord](https://discord.gg/tXFUdasqhY) e veja se existe uma correção atualizada.

#### iMac Retina 5K (2017)

O iMac de 27 polegadas de 2017 não tem chip T2, por isso o instalador configura-o como os outros Macs Intel. Tem estes problemas conhecidos:

- O ecrã não funciona na sua resolução nativa de 5120×2880: o painel é composto por dois blocos, e o controlador de origem acende apenas um.
- O som não funciona.
- O controlo de brilho não tem efeito.
- A suspensão bloqueia a máquina, e só desligar e voltar a ligar a recupera.

Um patcher da comunidade para este modelo corrige o ecrã, o som e o brilho: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### A câmara FaceTime HD

Duas coisas a saber sobre a câmara integrada nos Macs Intel:

**Só funciona depois de o Mac ter estado online.** O firmware da câmara é transferido da Apple. A transferência começa no arranque e é tentada novamente a cada 15 minutos enquanto o problema for a rede; se o ficheiro da Apple tiver mudado, para e aguarda uma atualização do Omarchy. Se a câmara não aparecer:

| Comando | O que faz |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Diz por que razão a transferência falhou |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Tenta a transferência novamente |

Se a transferência tiver terminado, mas a câmara continuar sem aparecer, reinicie para carregar o controlador.

**Feche as aplicações da câmara antes de hibernar.** O controlador da câmara bloqueia a máquina se estiver carregado quando o Mac hiberna, por isso o Omarchy descarrega-o primeiro, e este não pode ser descarregado enquanto uma aplicação tiver a câmara aberta. Nesse caso, a hibernação é cancelada com uma notificação que indica a aplicação: feche-a e hiberne novamente. Isto inclui hibernar automaticamente com a bateria em estado crítico, e suspender e depois hibernar, o que é recusado antes de suspender. A suspensão normal é recusada pelo próprio controlador enquanto a câmara estiver aberta, sem notificação.

## Para quem vem do Omarchy Mac

O Omarchy Mac, o Omarchy anterior para Macs Apple Silicon, faz agora parte do Omarchy para Apple Silicon, e todos os Macs que o executaram são suportados. A sua instalação atual continua a funcionar, e os seus pacotes de sistema continuam a atualizar, mas não recebe mais atualizações do Omarchy.

Não há prazo nem atualização no local: faz uma cópia de segurança, remove a instalação antiga, instala de novo e restaura. Os passos 2 a 5 acontecem no macOS, por isso abra esta página no seu telemóvel antes de reiniciar.

1. **Faça uma cópia de segurança a partir do Omarchy, para fora do Mac.** Remover a instalação antiga apaga-a, e o macOS não consegue ler o disco do Omarchy. Copie a sua pasta pessoal para uma unidade externa ou para outro computador, incluindo chaves SSH e GPG, perfis do navegador e trabalho que ainda não enviou. Guarde a sua lista de pacotes com `pacman -Qqe > ~/packages.txt`. Faça também uma cópia de segurança do macOS, uma vez que tanto remover como instalar redimensionam o disco dele.
2. **Inicie o seu Mac no macOS.** Desligue, mantenha premido o botão de alimentação até aparecerem as opções de arranque e escolha macOS.
3. **Instale o Omarchy Installer** como mostrado em [Instalação](#installing).
4. **Remova a instalação antiga.** Abra o Omarchy Installer e escolha _Installation > Remove Omarchy_. Este mostra o que vai eliminar e devolve o espaço ao macOS. Se não reconhecer a sua instalação, para sem alterar o disco. Peça ajuda no [Discord](https://discord.gg/tXFUdasqhY) em vez de eliminar partições à mão, o que pode apagar o macOS.
5. **Instale o Omarchy para Apple Silicon** com o instalador.
6. **Restaure os seus ficheiros.** Reponha as suas definições uma parte de cada vez, em vez de copiar todo o `~/.config` por cima das novas predefinições, uma vez que as definições antigas podem sobrepor-se a elas.
