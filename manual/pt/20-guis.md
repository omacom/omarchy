# Aplicações de ambiente de trabalho

Estas são as aplicações gráficas que vêm com o Omarchy, para aquilo que preferes não fazer num terminal. A maioria abre-se a partir do menu do Omarchy (`Super + Space`, depois escreve o nome), e as que vais usar todos os dias têm uma tecla de atalho própria. Os navegadores têm [o seu próprio capítulo](18-browsers.md), tal como as [aplicações web](19-web-apps.md) e as [aplicações de terminal](29-tuis.md).

## Ficheiros e discos

### Files

O Files (Folio) é o gestor de ficheiros gráfico. `Super + Shift + F` abre-o, e `Super + Shift + Alt + F` abre-o no diretório onde está o teu terminal, o que te poupa muitos cliques. `Ctrl + L` permite-te escrever um caminho, e carregar em `Space` sobre qualquer ficheiro mostra-o em pré-visualização em tamanho real sem o abrir.

![O Files a mostrar a pasta Pictures em colunas, com uma pré-visualização e os detalhes da imagem selecionada](images/guis-folio.webp)

Liga uma pen USB ou um cartão SD e ele fica montado automaticamente, por isso aparece logo na barra lateral. Para algo mais avançado — formatar uma unidade, verificar a saúde SMART, criar partições — abre _Disks_ a partir do menu do Omarchy (`Super + Space`). O SMART é o relatório de saúde da própria unidade.

Uma unidade encriptada pede a palavra-passe quando é ligada. Para que uma se desbloqueie sozinha:

1. Adiciona-lhe um ficheiro de chave com `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Encontra o UUID da partição encriptada com `lsblk -dno UUID /dev/sdX1`.
3. Coloca o ficheiro de chave em `~/.config/omarchy/drive-keys/<UUID>`, legível apenas por ti (`chmod 600`).

Se esse ficheiro de chave estiver em falta ou for recusado, é-te pedida a palavra-passe como habitualmente.

O duplo clique segue predefinições sensatas: fotografias, vídeos e música abrem no Omaview, PDFs no Document Viewer, Markdown no Omawrite e texto simples no teu editor, o Plain, a menos que escolhas outro em _Setup > Defaults > Editor_.

#### Outros computadores, partilhas de rede e telemóveis

As máquinas na tua rede [Tailscale](36-networking.md#tailscale) aparecem sozinhas na barra lateral do Files e abrem por SFTP. É a forma mais fácil de acederes aos teus próprios computadores.

Uma partilha do Windows ou um NAS exige primeiro um comando num terminal. O Omarchy traz o que é preciso para as montar, mas o Files não tem nenhum botão para isso:

```
gio mount smb://nas.local/photos
```

Pede um nome de utilizador e uma palavra-passe se a partilha os exigir. A partilha aparece depois como uma pasta em `/run/user/$UID/gvfs/`, que podes abrir no Files ao carregares em `Ctrl + L` e ao escreveres esse caminho, e fixar com `Ctrl + P` para ficar a um clique da próxima vez. O NFS funciona da mesma forma com `nfs://server/path`. `gio mount -u smb://nas.local/photos` desliga-a.

Um telemóvel Android funciona da mesma forma através de um cabo USB. Define o telemóvel para _File transfer_ quando ele perguntar para que serve o cabo, depois executa `gio mount -li` para veres o endereço dele (começa por `mtp://`), monta esse endereço com `gio mount` e o armazenamento dele aparece na mesma pasta.

Os iPhones não são suportados através de cabo. Usa o [LocalSend](#localsend) em alternativa, que funciona com qualquer telemóvel na mesma rede Wi-Fi e não precisa de cabo nenhum.

#### Abrir um ficheiro noutra aplicação

Para abrires um ficheiro numa aplicação diferente da predefinida, clica nele com o botão direito no Files (ou carrega em `Alt + Enter`) e escolhe abri-lo com outra aplicação.

O teu navegador, terminal e editor são escolhidos em _Setup > Defaults_ no menu do Omarchy, e todas as aplicações seguem essa escolha.

Para qualquer outro tipo de ficheiro, mudas a predefinição a partir de um terminal. Imagina que queres que os PDFs abram no Chrome em vez de no Document Viewer:

1. Pergunta que tipo de ficheiro é: `xdg-mime query filetype ~/Documents/report.pdf` responde `application/pdf`.
2. Encontra o nome da aplicação: `ls /usr/share/applications ~/.local/share/applications` lista todas as aplicações como ficheiros `.desktop`, e o do Chrome é `google-chrome.desktop`.
3. Junta as duas coisas: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` mostra o que está definido neste momento.

### Disktree

Quando a unidade enche e não fazes ideia do que está a ocupá-la, abre o [Disktree](https://github.com/tobi/disktree) a partir do menu do Omarchy (`Super + Space`). Mostra um treemap gráfico do teu diretório pessoal. Os blocos maiores ocupam mais espaço; entra nos diretórios com o teclado ou o rato, marca o que deve sair e revê as tuas seleções antes de removeres alguma coisa. Executa `disktree --disk` para analisar o disco inteiro.

## Escrita e escritório

### Plain

O [Plain](https://github.com/omacom/plain) é o editor de texto mesmo simples do próprio Omarchy para ficheiros de configuração, com teclas normais como `Ctrl + S`, `Ctrl + Z` e `Ctrl + F`. É o editor predefinido nas instalações novas, por isso é ele que abre os ficheiros de configuração e de texto, a menos que escolhas outro em _Setup > Defaults > Editor_.

![O Plain a editar um ficheiro de configuração Lua, com uma lista de ficheiros na barra lateral](images/guis-plain.webp)

Abres o Plain com `Super + Shift + N`, ou como _Text Editor_ através do menu do Omarchy (`Super + Space`).

### Omawrite

O [Omawrite](https://github.com/omacom-io/omawrite) é a aplicação de escrita em Markdown mesmo simples do próprio Omarchy. Sem vaults, sem plugins, só tu e as palavras.

Abres o Omawrite com `Super + Shift + W`.

### Obsidian

O [Obsidian](https://obsidian.md/) é uma aplicação de notas gratuita e altamente extensível que usa ficheiros Markdown simples para armazenamento.

O Obsidian é gratuito para todos os fins, incluindo utilização pessoal, comercial e sem fins lucrativos. Também oferece um [extra comercial de sincronização](https://obsidian.md/sync) com aplicações móveis em iOS e Android (ver [preços](https://obsidian.md/pricing)).

Abres o Obsidian com `Super + Shift + O`. Para que siga o teu tema do Omarchy, seleciona o tema Omarchy em _Appearance > Themes_ dentro da aplicação.

### LibreOffice

O [LibreOffice](https://www.libreoffice.org/) é um pacote de escritório completo, com processador de texto, folha de cálculo, apresentações, aplicação de desenho e muito mais. É compatível com ficheiros do Microsoft Office, por isso é uma ótima forma de conseguires abrir aqueles documentos do Word.

Abres o LibreOffice através do menu do Omarchy (`Super + Space`).

### Hype

O [Hype](https://github.com/omacom/hype) é a aplicação de apresentações do próprio Omarchy. A apresentação é um único ficheiro Markdown, com as imagens e os vídeos ao lado: escreve cada diapositivo por baixo de uma pré-visualização em direto, arrasta os diapositivos para os pôr por ordem e depois apresenta em ecrã inteiro ou exporta para PDF e PowerPoint. Até adota o teu tema do Omarchy.

![O Hype a editar um diapositivo, com miniaturas dos diapositivos à esquerda e o Markdown do diapositivo por baixo da pré-visualização](images/guis-hype.webp)

Abres o Hype através do menu do Omarchy (`Super + Space`). Carrega em `?` dentro dele para veres todas as teclas de atalho.

### Signed

O [Signed](https://github.com/omacom/signed) é a forma do próprio Omarchy de assinar PDFs e preenchê-los. Coloca a assinatura guardada, texto e a data de hoje em qualquer ponto de uma página e depois guarda uma cópia assinada ao lado do original. Vê [Preencher PDFs](21-filling-out-pdfs.md) para saberes como.

![O Signed com um contrato de arrendamento preenchido com datas e uma assinatura](images/guis-signed.webp)

Abres o Signed através do menu do Omarchy (`Super + Space`), ou abres um PDF com ele a partir do gestor de ficheiros.

## Imagens, vídeo e música

### Omaview

O [Omaview](https://github.com/omacom/omaview) é o visualizador de imagens e leitor multimédia do próprio Omarchy: uma janela para as tuas fotografias, os teus vídeos e a tua música. Abre uma fotografia e as teclas de seta percorrem o resto da pasta, `N` e `P` fazem o mesmo para qualquer conteúdo, e `Ctrl + M` mostra a pasta inteira como uma grelha. Também mostra fotografias HEIC, AVIF e JPEG XL, e retoma tudo o que for longo no ponto onde ficou.

![O Omaview a mostrar uma pasta de imagens como uma grelha de miniaturas](images/guis-omaview.webp)

Carrega em `F` para ecrã inteiro, `E` para editar uma imagem no Omasnap ou cortar um vídeo no Omacut, `Ctrl + P` para imprimir uma imagem e `Delete` para mover um ficheiro para o Lixo (`Ctrl + Z` trá-lo de volta). Carrega em `?` dentro dele para veres todas as teclas de atalho.

Abres o Omaview como _Media Viewer_ através do menu do Omarchy (`Super + Space`), ou fazes simplesmente duplo clique numa imagem, num vídeo ou numa música no gestor de ficheiros.

### Omacut

O [Omacut](https://github.com/omacom-io/omacut) é o cortador de vídeo do próprio Omarchy. Quando só precisas de cortar o início e o fim de um clipe, é bem melhor do que abrir um editor de vídeo completo.

Abres o Omacut através do menu do Omarchy (`Super + Space`).

### Monologue

O [Monologue](https://github.com/omacom/monologue) é o gravador de webcam do próprio Omarchy. Escolhe a câmara e o microfone uma vez, depois carrega em `Space` para gravar e outra vez para pausar e retomar a mesma gravação. Grava sempre na resolução máxima da tua câmara, com um medidor de microfone em direto para poderes verificar os níveis antes de começares.

Para a gravação e ela abre logo num editor incorporado. Faz duplo clique num clipe para o dividir, arrasta as pegas para aparar cada parte e remove as partes que não queres. Depois guarda-o como um MP4. A gravação original fica guardada até a descartares, por isso podes sempre voltar e cortá-la de outra forma.

Abres o Monologue através do menu do Omarchy (`Super + Space`).

### Fantasi

O [Fantasi](https://github.com/omacom/fantasi) cria imagens, clipes de vídeo e músicas na tua própria máquina com os [modelos locais](32-ai.md#local-models) do Omarchy. Descreve uma imagem e vê-a aparecer, depois altera-a ao dizeres o que deve mudar.

![O Fantasi a mostrar uma imagem gerada, com resultados anteriores ao longo da lateral](images/guis-fantasi.webp)

Abres o Fantasi através do menu do Omarchy (`Super + Space`).

### Flowtunes

O [Flowtunes](https://github.com/omacom/flowtunes) toca música sem fim no género que escolheres, criada na tua própria máquina pelo modelo de música local.

![O Flowtunes a tocar uma música lo-fi, com uma forma de onda e controlos de reprodução](images/guis-flowtunes.webp)

Abres o Flowtunes através do menu do Omarchy (`Super + Space`).

## Partilha e mensagens

### LocalSend

O [LocalSend](https://localsend.org/) permite-te enviar ficheiros para outros dispositivos na mesma rede que estejam a executar a aplicação, como o AirDrop da Apple. Mas é multiplataforma, por isso podes enviar ficheiros de e para Windows, macOS, Android, iOS e, claro, Linux.

Podes abrir o menu Share em `Super + Ctrl + S` ou em _Trigger > Share_ no menu do Omarchy. Dá-te quatro opções:

- **Clipboard** envia tudo o que copiaste como um ficheiro de texto. Ótimo para pôr uma ligação ou um excerto no telemóvel sem te enviares um e-mail a ti próprio.
- **File** abre um seletor de ficheiros onde podes selecionar vários de uma vez.
- **Folder** envia um diretório inteiro.
- **Receive** abre o próprio LocalSend para que outro dispositivo te possa enviar alguma coisa.

O mesmo funciona a partir do terminal com `omarchy share clipboard`, `omarchy share file [path]` e `omarchy share folder [path]`. Omite o caminho e aparece o seletor.

Também podes enviar diretamente a partir do gestor de ficheiros: clica com o botão direito numa seleção no Files e partilha-a com o LocalSend.

A firewall do Omarchy está fechada por predefinição, exceto na porta do LocalSend, por isso isto funciona logo à partida numa instalação nova. Vê [segurança](49-security.md).

### Signal

O [Signal](https://signal.org/) é o pioneiro das mensagens com encriptação ponto a ponto e uma ótima opção de comunicação para quem prefere não passar por um dos grandes conglomerados tecnológicos.

Abres o Signal com `Super + Shift + G`. Não faz parte da instalação base, por isso, da primeira vez que carregares nessa combinação, o Omarchy propõe instalá-lo por ti (também está em _Install > Service_ no menu do Omarchy).

## Utilitários e jogos

### Omacalc

O [Omacalc](https://github.com/omacom-io/omacalc) é a calculadora do próprio Omarchy, que se abre numa janela flutuante.

Abres o Omacalc com `Super + Shift + Q` (ou com a tecla da calculadora, se o teu teclado tiver uma).

### Aether

O [Aether](https://github.com/bjarneo/aether) é uma aplicação de temas que consegue extrair cores de uma imagem de fundo e transformá-las num tema completo e coeso. É a forma mais fácil de [criares o teu próprio tema](43-making-your-own-theme.md).

Abres o Aether através do menu do Omarchy (`Super + Space`).

### Game Vibes

O Game Vibes, no menu do Omarchy (`Super + Space`), é onde vivem os joguinhos do Omarchy. Cada um é uma única página web que segue o teu tema:

![O lançador do Game Vibes, com o Cards selecionado e mais jogos à direita](images/guis-game-vibes.webp)

- **Checkmate** é um jogo de xadrez 3D contra um amigo ou contra o adversário incorporado.
- **Cards** é paciência Klondike.
- **Death Wish** é um jogo de plataformas de precisão ao píxel, com dez salas cheias de espigões e serras.
- **Neon Swarm** é um jogo de tiros arcade.

O Game Vibes abre em ecrã inteiro: `Super + F` transforma-o numa janela e `Super + W` fecha-o.

| Tecla | Função |
| --- | --- |
| Setas e `Return` | Escolher um jogo |
| `Esc` no ecrã de título de um jogo, ou `Q` enquanto está em pausa | Voltar à lista |
| `N` na lista | Começar um jogo novo com o teu [agente](32-ai.md) |
| `V` num jogo | Abri-lo com o chat do agente ao lado e continuar a trabalhar nele em direto |

Os jogos que crias com um agente também aparecem aqui: escolhe _Make something cool > Game_ no painel de agentes e descreve um, ou indica um jogo que já esteja no Game Vibes para continuares a trabalhar nele. O agente copia-o para `~/Games/vibes`, onde podes alterá-lo à vontade, e abre-o quando estiver pronto. Podes fazer essa cópia tu mesmo com `omarchy games vibes copy <game>`.

Um jogo partilhado por outra pessoa instala-se como um tema: escolhe _Install > Gaming > Game Vibes_ e cola o endereço git dele, ou executa `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ volta a removê-lo, e _Update > Game Vibes Games_ obtém novas versões. Os jogos usam a cópia do three.js que vem com o Omarchy, por isso funcionam sem ligação.
