# GUIs

## Files

O Files (Folio) é o gerenciador de arquivos gráfico. `Super + Shift + F` abre o Files, e `Super + Shift + Alt + F` abre ele no diretório em que o seu terminal está, o que economiza um monte de cliques. `Ctrl + L` permite digitar um caminho, e apertar `Space` em qualquer arquivo mostra uma prévia dele em tamanho real sem abri-lo.

Conecte um pendrive USB ou um cartão SD e ele é montado automaticamente, então simplesmente aparece na barra lateral. Para qualquer coisa mais elaborada — formatar uma unidade, verificar a saúde SMART, criar partições — abra o _Disks_ pelo lançador de aplicativos (`Super + Space`).

Uma unidade criptografada pede a senha quando é conectada. Para fazer uma desbloquear sozinha, adicione um keyfile a ela com `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` e coloque esse keyfile em `~/.config/omarchy/drive-keys/<UUID>`, nomeado pelo UUID que `lsblk -dno UUID /dev/sdX1` imprime para a partição criptografada, e legível só por você (`chmod 600`). Se esse keyfile estiver faltando ou for recusado, a senha é pedida como de costume.

O clique duplo segue padrões sensatos: imagens, vídeos e músicas abrem no Omaview, PDFs no Document Viewer, Markdown no Omawrite e texto simples no seu editor, Plain a menos que você escolha outro em _Setup > Defaults > Editor_.

## Disktree

Quando a unidade encher e você não tiver ideia do que está consumindo o espaço, abra o [Disktree](https://github.com/tobi/disktree) pelo lançador de aplicativos (`Super + Space`). Ele mostra um treemap gráfico do seu diretório pessoal. Blocos maiores ocupam mais espaço; navegue pelos diretórios com o teclado ou o mouse, marque o que deve sair e revise suas seleções antes de remover qualquer coisa. Execute `disktree --disk` para escanear o disco inteiro.

## Obsidian

O [Obsidian](https://obsidian.md/) é um aplicativo de notas gratuito e altamente extensível que usa arquivos Markdown simples para armazenamento.

O Obsidian é gratuito para todos os fins, incluindo uso pessoal, comercial e sem fins lucrativos.

O Obsidian também oferece um [complemento comercial para sincronização](https://obsidian.md/sync) com aplicativos móveis no iOS e no Android. (https://obsidian.md/pricing).

Você abre o Obsidian com `Super + Shift + O`. Para usar a sincronização de temas, você precisa selecionar o tema `Omarchy` nas configurações.

## Omawrite

O [Omawrite](https://github.com/omacom-io/omawrite) é o aplicativo de escrita em Markdown simplesíssimo do próprio Omarchy. Sem cofres, sem plugins, só você e as palavras.

Você abre o Omawrite com `Super + Shift + W`.

## Plain

O [Plain](https://github.com/omacom/plain) é o editor de texto simplesíssimo do próprio Omarchy para arquivos de configuração, com teclas comuns como `Ctrl + S`, `Ctrl + Z` e `Ctrl + F`. Ele é o editor padrão nas novas instalações, então é ele que abre arquivos de configuração e de texto, a menos que você escolha outro em _Setup > Defaults > Editor_.

Você abre o Plain com `Super + Shift + N`, ou como _Text Editor_ pelo lançador de aplicativos (`Super + Space`).

## Fantasi

O [Fantasi](https://github.com/omacom/fantasi) faz imagens, clipes de vídeo e músicas na sua própria máquina com os [modelos locais](17-ai.md#local-models) do Omarchy. Descreva uma imagem e veja ela aparecer, depois altere ela dizendo o que deve mudar.

Você abre o Fantasi pelo lançador de aplicativos (`Super + Space`).

## Flowtunes

O [Flowtunes](https://github.com/omacom/flowtunes) toca música infinita no gênero que você escolher, feita na sua própria máquina pelo modelo local de música.

Você abre o Flowtunes pelo lançador de aplicativos (`Super + Space`).

## Pinta

O [Pinta](https://www.pinta-project.com/) é uma ferramenta básica de edição de imagens que é ótima para recortar, redimensionar e outras manipulações básicas. Só não espere uma alternativa ao Photoshop. Mas ele ainda tem Magic Wand e camadas!

Você abre o Pinta pelo lançador de aplicativos (`Super + Space`).

## Aether

O [Aether](https://github.com/bjarneo/aether) é um aplicativo de temas que pode extrair cores de uma imagem de fundo e transformá-las em um tema completo e coeso. É a maneira mais fácil de [criar seu próprio tema](43-making-your-own-theme.md).

Você abre o Aether pelo lançador de aplicativos (`Super + Space`).

## LocalSend

O [LocalSend](https://localsend.org/) permite enviar arquivos para outros dispositivos na mesma rede que estejam executando o aplicativo, como o AirDrop da Apple. Mas ele é multiplataforma, então você pode enviar arquivos de e para Windows, macOS, Android, iOS e, é claro, Linux.

Você pode abrir o menu Share com `Super + Ctrl + S` ou em _Trigger > Share_ no menu do Omarchy. Ele oferece quatro opções:

- **Clipboard** envia o que você copiou como um arquivo de texto. Ótimo para colocar um link ou um trecho no seu celular sem enviar um e-mail para si mesmo.
- **File** abre um seletor de arquivos onde você pode selecionar vários de uma vez.
- **Folder** envia um diretório inteiro.
- **Receive** abre o LocalSend propriamente dito para que outro dispositivo possa enviar algo para você.

A mesma coisa funciona pelo terminal com `omarchy share clipboard`, `omarchy share file [path]` e `omarchy share folder [path]`. Omita o caminho e você ganha o seletor.

Você também pode enviar direto do gerenciador de arquivos: clique com o botão direito em qualquer seleção no Files e compartilhe com o LocalSend.

O firewall do Omarchy é fechado por padrão, exceto pela porta do LocalSend, então isso funciona de fábrica em uma instalação nova. Veja [segurança](48-security.md).

## LibreOffice

O [LibreOffice](https://www.libreoffice.org/) é um pacote de escritório completo com processador de texto, planilha, apresentações, aplicativo de desenho e muito mais. Ele é compatível com arquivos do Microsoft Office, então é uma ótima maneira de conseguir abrir aqueles documentos do Word.

Você abre o LibreOffice pelo lançador de aplicativos (`Super + Space`).

## Hype

O [Hype](https://github.com/omacom/hype) é o aplicativo de apresentações simplesíssimo do próprio Omarchy. Sua apresentação é um único arquivo Markdown com as imagens e os vídeos ao lado dele: escreva cada slide abaixo de uma prévia ao vivo, arraste os slides para colocá-los em ordem, depois apresente em tela cheia ou exporte para PDF e PowerPoint. Ele até adota o seu tema do Omarchy.

Você abre o Hype pelo lançador de aplicativos (`Super + Space`). Aperte `?` dentro dele para ver todos os atalhos.

## Signed

O [Signed](https://github.com/omacom/signed) é a maneira simplesíssima do próprio Omarchy de assinar PDFs e preenchê-los. Coloque sua assinatura salva, texto e a data de hoje em qualquer lugar de uma página, depois salve uma cópia assinada ao lado do original. Veja [Preenchendo PDFs](27-filling-out-pdfs.md) para saber como.

Você abre o Signed pelo lançador de aplicativos (`Super + Space`), ou abre um PDF com ele pelo gerenciador de arquivos.

## Game Vibes

O Game Vibes, no lançador de aplicativos (`Super + Space`), é onde moram os joguinhos do Omarchy: Checkmate, um jogo de xadrez 3D contra um amigo ou o oponente integrado; Cards, paciência Klondike; Death Wish, um jogo de plataforma com precisão de pixels e dez salas cheias de espinhos e serras; e Neon Swarm, um shooter arcade. Cada um é uma única página web que segue o seu tema. Escolha um com as setas e `Enter`, e volte à lista com `Esc` na tela de título de um jogo ou `Q` enquanto ele estiver pausado. Ele abre em tela cheia: `Super + F` transforma ele em janela, e `Super + W` fecha ele. Aperte `N` na lista para começar um jogo novo com seu agente, ou `V` em um jogo para abri-lo com o chat do agente ao lado e continuar trabalhando nele ao vivo.

Os jogos que você cria com um agente também aparecem aqui: escolha _Make something cool → Game_ no painel de agentes e descreva um, ou cite um jogo que já esteja no Game Vibes para continuar trabalhando nele. O agente copia ele para `~/Games/vibes`, onde ele é seu para alterar, e abre ele quando terminar. Você mesmo pode fazer essa cópia com `omarchy games vibes copy <game>`. Um jogo que outra pessoa compartilha se instala como um tema: escolha _Install > Gaming > Game Vibes_ e cole o endereço git dele, ou execute `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ remove um de novo, e _Update > Game Vibes Games_ busca novas versões. Os jogos usam a cópia do three.js que acompanha o Omarchy, então funcionam sem conexão.

## Omacalc

O [Omacalc](https://github.com/omacom-io/omacalc) é a calculadora simplesíssima do próprio Omarchy, que abre em uma janela flutuante.

Você abre o Omacalc com `Super + Shift + Q` (ou a tecla de calculadora, se o seu teclado tiver uma).

## Signal

O [Signal](https://signal.org/) é o pioneiro das mensagens com criptografia E2E, e uma ótima opção de comunicação para quem prefere não passar por um dos grandes conglomerados de tecnologia.

Você abre o Signal com `Super + Shift + G`. Ele não faz parte da instalação básica, então, na primeira vez que você apertar isso, o Omarchy oferecerá instalá-lo para você (ele também está em _Install > Service_ no menu do Omarchy).

## Omaview

O [Omaview](https://github.com/omacom/omaview) é o visualizador de imagens e reprodutor de mídia simplesíssimo do próprio Omarchy: uma janela para suas fotos, vídeos e músicas. Abra uma foto e as teclas de seta percorrem o restante da pasta dela, `N` e `P` fazem isso para qualquer coisa, e `Ctrl + M` mostra a pasta inteira como uma grade. Ele também exibe fotos HEIC, AVIF e JPEG XL, e retoma de onde você parou em qualquer coisa longa.

Aperte `F` para tela cheia, `E` para editar uma imagem no Omasnap ou cortar um vídeo no Omacut, `Ctrl + P` para imprimir uma imagem e `Delete` para mover um arquivo para a Lixeira (`Ctrl + Z` traz ele de volta). Aperte `?` dentro dele para ver todos os atalhos.

Você abre o Omaview como _Media Viewer_ pelo lançador de aplicativos (`Super + Space`), ou simplesmente clica duas vezes em uma imagem, vídeo ou música no gerenciador de arquivos.

## Omacut

O [Omacut](https://github.com/omacom-io/omacut) é o cortador de vídeo simplesíssimo do próprio Omarchy. Quando tudo que você precisa é cortar o início e o fim de um clipe, ele ganha de abrir um editor de vídeo completo.

Você abre o Omacut pelo lançador de aplicativos (`Super + Space`).

## Monologue

O [Monologue](https://github.com/omacom/monologue) é o gravador de webcam simplesíssimo do próprio Omarchy. Escolha sua câmera e seu microfone uma vez, depois aperte `Space` para gravar, e de novo para pausar e retomar a mesma tomada. Ele sempre grava na maior resolução da sua câmera, com um medidor de microfone ao vivo para você verificar seus níveis antes de começar.

Pare a tomada e ela abre na hora em um editor integrado. Clique duas vezes em um clipe para dividi-lo, arraste as alças para cortar cada pedaço e remova as partes que você não quer. Depois salve como MP4. Sua gravação original é mantida até você descartá-la, então você sempre pode voltar e cortá-la de outro jeito.

Você abre o Monologue pelo lançador de aplicativos (`Super + Space`).
