# GUIs

## Files

Files (Folio) é o gestor de ficheiros gráfico. `Super + Shift + F` abre-o, e `Super + Shift + Alt + F` abre-o na pasta em que o teu terminal se encontra, o que poupa muitos cliques. `Ctrl + L` permite-te escrever um caminho, e carregar em `Space` sobre qualquer ficheiro pré-visualiza-o em tamanho real sem o abrires.

Liga uma pen USB ou um cartão SD e é montado automaticamente, por isso aparece logo na barra lateral. Para algo mais avançado — formatar uma unidade, verificar a saúde SMART, criar partições — inicia _Disks_ a partir do lançador de aplicações (`Super + Space`).

Uma unidade encriptada pede a sua palavra-passe quando é ligada. Para que uma se desbloqueie sozinha, adiciona-lhe um ficheiro de chave com `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` e coloca esse ficheiro de chave em `~/.config/omarchy/drive-keys/<UUID>`, com o nome do UUID que `lsblk -dno UUID /dev/sdX1` imprime para a partição encriptada, e legível apenas por ti (`chmod 600`). Se esse ficheiro de chave estiver em falta ou for recusado, é-te pedida a palavra-passe como habitualmente.

O duplo clique segue predefinições sensatas: fotografias, vídeos e música abrem no Omaview, PDFs no Document Viewer, Markdown no Omawrite e texto simples no teu editor, o Plain, a menos que escolhas outro em _Setup > Defaults > Editor_.

## Disktree

Quando o disco fica cheio e não fazes ideia do que o está a ocupar, inicia [Disktree](https://github.com/tobi/disktree) a partir do lançador de aplicações (`Super + Space`). Mostra um treemap gráfico da tua pasta pessoal. Os blocos maiores ocupam mais espaço; percorre as pastas com o teclado ou o rato, marca o que deve sair e revê as tuas seleções antes de removeres seja o que for. Executa `disktree --disk` para analisares todo o disco.

## Obsidian

[Obsidian](https://obsidian.md/) é uma aplicação de notas gratuita e altamente extensível que utiliza ficheiros Markdown simples para armazenamento.

Obsidian é gratuito para todos os fins, incluindo utilização pessoal, comercial e sem fins lucrativos.

Obsidian também oferece um [complemento comercial para sincronização](https://obsidian.md/sync) com aplicações móveis em iOS e Android. (https://obsidian.md/pricing).

Inicias o Obsidian com `Super + Shift + O`. Para utilizares a sincronização de temas, tens de selecionar o tema `Omarchy` nas definições.

## Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) é a aplicação de escrita Markdown do Omarchy, simples ao extremo. Sem cofres, sem plugins, só tu e as palavras.

Inicias o Omawrite com `Super + Shift + W`.

## Plain

[Plain](https://github.com/omacom/plain) é o editor de texto do Omarchy, simples ao extremo, para ficheiros de configuração, com teclas habituais como `Ctrl + S`, `Ctrl + Z` e `Ctrl + F`. É o editor predefinido nas instalações novas, por isso é o que abre ficheiros de configuração e de texto, a menos que escolhas outro em _Setup > Defaults > Editor_.

Inicias o Plain com `Super + Shift + N`, ou como _Text Editor_ através do lançador de aplicações (`Super + Space`).

## Fantasi

[Fantasi](https://github.com/omacom/fantasi) cria fotografias, clipes de vídeo e canções na tua própria máquina com os [modelos locais](17-ai.md#local-models) do Omarchy. Descreve uma fotografia e vê-a aparecer, depois altera-a dizendo o que deve mudar.

Inicias o Fantasi através do lançador de aplicações (`Super + Space`).

## Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) toca música sem fim no género que escolheres, criada na tua própria máquina pelo modelo de música local.

Inicias o Flowtunes através do lançador de aplicações (`Super + Space`).

## Pinta

[Pinta](https://www.pinta-project.com/) é uma ferramenta básica de edição de imagem, excelente para cortar, redimensionar e outras manipulações básicas. Só não esperes uma alternativa ao Photoshop. Mas mesmo assim tem Varinha Mágica e camadas!

Inicias o Pinta através do lançador de aplicações (`Super + Space`).

## Aether

[Aether](https://github.com/bjarneo/aether) é uma aplicação de temas que consegue extrair cores de uma imagem de fundo e transformá-las num tema completo e coeso. É a forma mais fácil de [criares o teu próprio tema](43-making-your-own-theme.md).

Inicias o Aether através do lançador de aplicações (`Super + Space`).

## LocalSend

[LocalSend](https://localsend.org/) permite-te enviar ficheiros para outros dispositivos na mesma rede que estejam a executar a aplicação, como o AirDrop da Apple. No entanto, é multiplataforma, por isso consegues enviar ficheiros de e para Windows, macOS, Android, iOS e, claro, Linux.

Podes abrir o menu Share em `Super + Ctrl + S` ou em _Trigger > Share_ no menu do Omarchy. Dá-te quatro opções:

- **Clipboard** envia o que copiaste como um ficheiro de texto. Excelente para pores uma ligação ou um excerto no telemóvel sem te enviares um e-mail a ti próprio.
- **File** abre um seletor de ficheiros onde podes selecionar vários de uma só vez.
- **Folder** envia uma pasta inteira.
- **Receive** abre o LocalSend propriamente dito para que outro dispositivo te possa enviar alguma coisa.

O mesmo funciona a partir do terminal com `omarchy share clipboard`, `omarchy share file [path]` e `omarchy share folder [path]`. Omite o caminho e aparece o seletor.

Também podes enviar diretamente a partir do gestor de ficheiros: clica com o botão direito numa seleção no Files e partilha-a com o LocalSend.

A firewall do Omarchy está fechada por predefinição, exceto quanto à porta do LocalSend, por isso isto funciona imediatamente numa instalação nova. Vê [segurança](48-security.md).

## LibreOffice

[LibreOffice](https://www.libreoffice.org/) é um pacote de escritório completo com processador de texto, folha de cálculo, apresentações, aplicação de desenho e muito mais. É compatível com ficheiros do Microsoft Office, por isso é uma excelente forma de conseguires abrir aqueles documentos Word.

Inicias o LibreOffice através do lançador de aplicações (`Super + Space`).

## Hype

[Hype](https://github.com/omacom/hype) é a aplicação de apresentações do Omarchy, simples ao extremo. A tua apresentação é um único ficheiro Markdown com as suas imagens e vídeos ao lado: escreve cada diapositivo por baixo de uma pré-visualização ao vivo, arrasta os diapositivos para os ordenares, depois apresenta em ecrã inteiro ou exporta para PDF e PowerPoint. Até vai buscar o teu tema do Omarchy.

Inicias o Hype através do lançador de aplicações (`Super + Space`). Prime `?` dentro dele para veres todos os atalhos.

## Signed

[Signed](https://github.com/omacom/signed) é a forma do Omarchy, simples ao extremo, de assinar PDFs e preenchê-los. Coloca a tua assinatura guardada, texto e a data de hoje em qualquer ponto de uma página, depois guarda uma cópia assinada ao lado do original. Vê [Preencher PDFs](27-filling-out-pdfs.md) para saberes como.

Inicias o Signed através do lançador de aplicações (`Super + Space`), ou abre um PDF com ele a partir do gestor de ficheiros.

## Game Vibes

Game Vibes, no lançador de aplicações (`Super + Space`), é onde vivem os joguinhos do Omarchy: Checkmate, um jogo de xadrez 3D contra um amigo ou o adversário incorporado; Cards, o solitário Klondike; Death Wish, um jogo de plataformas de precisão milimétrica com dez salas cheias de espigões e serras; e Neon Swarm, um shooter arcade. Cada um é uma única página web que segue o teu tema. Escolhe um com as setas e `Enter`, e volta à lista com `Esc` a partir do ecrã de título de um jogo ou com `Q` enquanto está em pausa. Abre em ecrã inteiro: `Super + F` transforma-o numa janela e `Super + W` fecha-o. Prime `N` na lista para começares um jogo novo com o teu agente, ou `V` num jogo para o abrires com o chat do agente ao lado e continuares a trabalhar nele em direto.

Os jogos que fazes com um agente também aparecem aqui: escolhe _Make something cool → Game_ no painel de agentes e descreve um, ou indica o nome de um jogo já presente no Game Vibes para continuares a trabalhar nele. O agente copia-o para `~/Games/vibes`, onde é teu para alterares, e abre-o quando termina. Podes fazer essa cópia tu próprio com `omarchy games vibes copy <game>`. Um jogo que outra pessoa partilhe instala-se como um tema: escolhe _Install > Gaming > Game Vibes_ e cola o seu endereço git, ou executa `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ volta a remover um, e _Update > Game Vibes Games_ obtém novas versões. Os jogos utilizam a cópia do three.js que vem com o Omarchy, por isso jogam-se sem ligação.

## Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) é a calculadora do Omarchy, simples ao extremo, que abre numa janela flutuante.

Inicias o Omacalc com `Super + Shift + Q` (ou com a tecla da calculadora, se o teu teclado tiver uma).

## Signal

[Signal](https://signal.org/) é o pioneiro das mensagens encriptadas E2E e uma excelente opção de comunicação para quem preferir não passar por um dos grandes conglomerados tecnológicos.

Inicias o Signal com `Super + Shift + G`. Não faz parte da instalação base, por isso, na primeira vez que carregares nessa combinação, o Omarchy propõe instalá-lo por ti (também está em _Install > Service_ no menu do Omarchy).

## Omaview

[Omaview](https://github.com/omacom/omaview) é o visualizador de fotografias e leitor multimédia do Omarchy, simples ao extremo: uma janela para as tuas fotografias, vídeos e música. Abre uma fotografia e as teclas de seta percorrem o resto da sua pasta, `N` e `P` fazem-no para qualquer coisa, e `Ctrl + M` mostra a pasta inteira como uma grelha. Também mostra fotografias HEIC, AVIF e JPEG XL, e retoma onde ficaste em qualquer coisa longa.

Prime `F` para ecrã inteiro, `E` para editares uma fotografia no Omasnap ou cortares um vídeo no Omacut, `Ctrl + P` para imprimires uma fotografia e `Delete` para moveres um ficheiro para o Lixo (`Ctrl + Z` trá-lo de volta). Prime `?` dentro dele para veres todos os atalhos.

Inicias o Omaview como _Media Viewer_ através do lançador de aplicações (`Super + Space`), ou basta fazeres duplo clique numa fotografia, vídeo ou canção no gestor de ficheiros.

## Omacut

[Omacut](https://github.com/omacom-io/omacut) é o aparador de vídeo do Omarchy, simples ao extremo. Quando só precisas de cortar o início e o fim de um clipe, compensa mais do que abrir um editor de vídeo completo.

Inicias o Omacut através do lançador de aplicações (`Super + Space`).

## Monologue

[Monologue](https://github.com/omacom/monologue) é o gravador de webcam do Omarchy, simples ao extremo. Escolhe a tua câmara e o teu microfone uma vez, depois prime `Space` para gravares e outra vez para pausares e retomares a mesma tomada. Grava sempre na resolução mais alta da tua câmara, com um medidor de microfone em direto para conseguires verificar os teus níveis antes de começares.

Paras a tomada e ela abre logo num editor incorporado. Faz duplo clique num clipe para o dividires, arrasta as pegas para aparares cada pedaço e remove as partes que não queres. Depois guarda-o como um MP4. A tua gravação original é mantida até a descartares, por isso consegues sempre voltar atrás e cortá-la de outra forma.

Inicias o Monologue através do lançador de aplicações (`Super + Space`).
