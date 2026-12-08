# Aplicações de ambiente de trabalho

Estas são as aplicações gráficas que vêm com o Omarchy, para as coisas que preferes não fazer num terminal. A maioria arranca a partir do menu Omarchy (`Super + Space`, depois escreve o nome), e as que vais usar todos os dias têm uma tecla de atalho própria. Os navegadores têm [o seu próprio capítulo](18-browsers.md), tal como as [aplicações web](19-web-apps.md) e as [aplicações de terminal](29-tuis.md).

## Ficheiros e discos

### Files

O Files (Folio) é o gestor de ficheiros gráfico. `Super + Shift + F` abre-o, e `Super + Shift + Alt + F` abre-o na pasta onde o teu terminal está, o que poupa muitos cliques. `Ctrl + L` permite-te escrever um caminho, e carregar em `Space` sobre qualquer ficheiro mostra-o em pré-visualização em tamanho real sem o abrir.

![O Files a mostrar a pasta Pictures em colunas, com uma pré-visualização e os detalhes da imagem selecionada](images/guis-folio.webp)

Liga uma pen USB ou um cartão SD e ele é montado automaticamente, por isso aparece logo na barra lateral. Para algo mais avançado — formatar uma unidade, verificar o estado SMART, criar partições — abre _Disks_ a partir do menu Omarchy (`Super + Space`). O SMART é o relatório de estado da própria unidade.

Uma unidade encriptada pede a palavra-passe quando é ligada. Para que uma se desbloqueie sozinha:

1. Adiciona-lhe um ficheiro de chave com `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Descobre o UUID da partição encriptada com `lsblk -dno UUID /dev/sdX1`.
3. Coloca o ficheiro de chave em `~/.config/omarchy/drive-keys/<UUID>`, legível apenas por ti (`chmod 600`).

Se esse ficheiro de chave estiver em falta ou for recusado, é-te pedida a palavra-passe como habitualmente.

Um duplo clique segue predefinições sensatas: fotografias, vídeos e música abrem no Omaview, PDFs no Document Viewer, Markdown no Omawrite e texto simples no teu editor, o Plain, a menos que escolhas outro em _Setup > Defaults > Editor_.

#### Outros computadores, partilhas de rede e telemóveis

As máquinas na tua rede [Tailscale](36-networking.md#tailscale) aparecem sozinhas na barra lateral do Files e abrem por SFTP. É a forma mais fácil de acederes aos teus próprios computadores.

Uma partilha do Windows ou um NAS exige primeiro um comando num terminal. O Omarchy traz o que é preciso para as montar, mas o Files não tem um botão para isso:

```
gio mount smb://nas.local/photos
```

Pede um nome de utilizador e uma palavra-passe, se a partilha os exigir. A partilha aparece então como uma pasta em `/run/user/$UID/gvfs/`, que podes abrir no Files carregando em `Ctrl + L` e escrevendo esse caminho, e fixar com `Ctrl + P` para ficar a um clique da próxima vez. O NFS funciona da mesma forma com `nfs://server/path`. `gio mount -u smb://nas.local/photos` desliga-a.

Um telemóvel Android funciona da mesma forma através de um cabo USB. Define o telemóvel para _File transfer_ quando ele perguntar para que serve o cabo, depois executa `gio mount -li` para veres o endereço dele (começa por `mtp://`), monta esse endereço com `gio mount` e o armazenamento dele aparece na mesma pasta.

Os iPhones não são suportados por cabo. Usa o [LocalSend](#localsend) em alternativa, que funciona com qualquer telemóvel na mesma rede Wi-Fi e não precisa de cabo nenhum.

#### Abrir um ficheiro noutra aplicação

Para abrires um ficheiro com algo diferente da predefinição, clica com o botão direito nele no Files (ou carrega em `Alt + Enter`) e escolhe abri-lo com outra aplicação.

O teu navegador, terminal e editor são escolhidos em _Setup > Defaults_ no menu Omarchy, e todas as aplicações seguem essa escolha.

Para qualquer outro tipo de ficheiro, alteras a predefinição a partir de um terminal. Imagina que queres que os PDFs abram no Chrome em vez de no Document Viewer:

1. Pergunta que tipo de ficheiro é: `xdg-mime query filetype ~/Documents/report.pdf` responde `application/pdf`.
2. Descobre o nome da aplicação: `ls /usr/share/applications ~/.local/share/applications` lista todas as aplicações como ficheiros `.desktop`, e o do Chrome é `google-chrome.desktop`.
3. Junta as duas coisas: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` mostra o que está definido neste momento.

### Disktree

Quando a unidade fica cheia e não fazes ideia do que a está a consumir, abre o [Disktree](https://github.com/tobi/disktree) a partir do menu Omarchy (`Super + Space`). Mostra um mapa de árvore gráfico da tua pasta pessoal. Os blocos maiores ocupam mais espaço; percorre as pastas com o teclado ou o rato, marca o que deve sair e revê as tuas seleções antes de removeres seja o que for. Executa `disktree --disk` para analisar o disco inteiro.

## Escrita e escritório

### Plain

O [Plain](https://github.com/omacom/plain) é o editor de texto extremamente simples do Omarchy para ficheiros de configuração, com teclas normais como `Ctrl + S`, `Ctrl + Z` e `Ctrl + F`. É o editor predefinido nas instalações novas, por isso é o que abre ficheiros de configuração e de texto, a menos que escolhas outro em _Setup > Defaults > Editor_.

![O Plain a editar um ficheiro de configuração Lua, com uma lista de ficheiros na barra lateral](images/guis-plain.webp)

Arrancas o Plain com `Super + Shift + N`, ou como _Text Editor_ através do menu Omarchy (`Super + Space`).

### Omawrite

O [Omawrite](https://github.com/omacom-io/omawrite) é a aplicação de escrita em Markdown extremamente simples do Omarchy. Sem cofres, sem plugins, só tu e as palavras.

Arrancas o Omawrite com `Super + Shift + W`.

### Obsidian

O [Obsidian](https://obsidian.md/) é uma aplicação de notas gratuita e altamente extensível que utiliza ficheiros Markdown simples para armazenamento.

O Obsidian é gratuito para todos os fins, incluindo utilização pessoal, comercial e sem fins lucrativos. Oferece também um [complemento comercial para sincronização](https://obsidian.md/sync) com aplicações móveis no iOS e Android (ver [preços](https://obsidian.md/pricing)).

Arrancas o Obsidian com `Super + Shift + O`. Para que siga o teu tema Omarchy, seleciona o tema Omarchy através de _Appearance > Themes_ dentro da aplicação.

### LibreOffice

O [LibreOffice](https://www.libreoffice.org/) é um pacote de escritório completo com processador de texto, folha de cálculo, apresentações, aplicação de desenho e muito mais. É compatível com ficheiros do Microsoft Office, por isso é uma excelente forma de conseguires abrir esses documentos do Word.

Arrancas o LibreOffice através do menu Omarchy (`Super + Space`).

### Hype

O [Hype](https://github.com/omacom/hype) é a aplicação de apresentações do Omarchy. A tua apresentação é um único ficheiro Markdown, com as suas imagens e vídeos ao lado: escreve cada diapositivo por baixo de uma pré-visualização em tempo real, arrasta os diapositivos para a ordem que queres, depois apresenta em ecrã inteiro ou exporta para PDF e PowerPoint. Até adota o teu tema Omarchy.

![O Hype a editar um diapositivo, com miniaturas dos diapositivos à esquerda e o Markdown do diapositivo por baixo da pré-visualização](images/guis-hype.webp)

Arrancas o Hype através do menu Omarchy (`Super + Space`). Carrega em `?` dentro dele para veres todas as teclas de atalho.

### Signed

O [Signed](https://github.com/omacom/signed) é a forma do Omarchy de assinar PDFs e preenchê-los. Coloca a tua assinatura guardada, texto e a data de hoje em qualquer ponto de uma página, depois guarda uma cópia assinada ao lado do original. Vê [Preencher PDFs](21-filling-out-pdfs.md) para saberes como.

![O Signed com um contrato de arrendamento preenchido com datas e uma assinatura](images/guis-signed.webp)

Arrancas o Signed através do menu Omarchy (`Super + Space`), ou abres um PDF com ele a partir do gestor de ficheiros.

## Fotografias, vídeo e música

### Omaview

O [Omaview](https://github.com/omacom/omaview) é o visualizador de fotografias e leitor multimédia do Omarchy: uma janela para as tuas fotografias, vídeos e música. Abre uma fotografia e as teclas de seta percorrem o resto da sua pasta, `N` e `P` fazem o mesmo para qualquer coisa, e `Ctrl + M` mostra a pasta inteira como uma grelha. Mostra também fotografias HEIC, AVIF e JPEG XL, e retoma onde ficaste em qualquer coisa longa.

![O Omaview a mostrar uma pasta de fotografias como uma grelha de miniaturas](images/guis-omaview.webp)

Carrega em `F` para ecrã inteiro, `E` para editares uma fotografia no Omasnap ou cortares um vídeo no Omacut, `Ctrl + P` para imprimires uma fotografia e `Delete` para moveres um ficheiro para o Lixo (`Ctrl + Z` traz-lo de volta). Carrega em `?` dentro dele para veres todas as teclas de atalho.

Arrancas o Omaview como _Media Viewer_ através do menu Omarchy (`Super + Space`), ou basta fazeres duplo clique numa fotografia, vídeo ou música no gestor de ficheiros.

### Omacut

O [Omacut](https://github.com/omacom-io/omacut) é o aparador de vídeo do Omarchy. Quando só precisas de cortar o início e o fim de um clip, bate bem o trabalho de abrir um editor de vídeo completo.

Arrancas o Omacut através do menu Omarchy (`Super + Space`).

### Monologue

O [Monologue](https://github.com/omacom/monologue) é o gravador de webcam do Omarchy. Escolhe a tua câmara e o teu microfone uma vez, depois carrega em `Space` para gravares e outra vez para pausares e retomares a mesma tomada. Grava sempre na resolução mais alta da tua câmara, com um medidor de microfone em tempo real para poderes verificar os teus níveis antes de começares.

Para a tomada e ele abre de imediato num editor integrado. Faz duplo clique num clip para o dividires, arrasta as pegas para aparares cada pedaço e remove as partes que não queres. Depois guarda-o como um MP4. A tua gravação original é mantida até a descartares, por isso podes sempre voltar atrás e cortá-la de outra forma.

Arrancas o Monologue através do menu Omarchy (`Super + Space`).

### Pinta

O [Pinta](https://www.pinta-project.com/) é uma ferramenta básica de edição de imagem, excelente para recortar, redimensionar e outras manipulações básicas. Só não esperes uma alternativa ao Photoshop. Mas até tem uma Varinha Mágica e camadas!

Arrancas o Pinta através do menu Omarchy (`Super + Space`).

### Fantasi

O [Fantasi](https://github.com/omacom/fantasi) cria fotografias, clips de vídeo e músicas na tua própria máquina com os [modelos locais](32-ai.md#local-models) do Omarchy. Descreve uma fotografia e vê-la aparecer, depois altera-a dizendo o que deve mudar.

![O Fantasi a mostrar uma imagem gerada, com resultados anteriores ao lado](images/guis-fantasi.webp)

Arrancas o Fantasi através do menu Omarchy (`Super + Space`).

### Flowtunes

O [Flowtunes](https://github.com/omacom/flowtunes) toca música sem fim no género que escolheres, criada na tua própria máquina pelo modelo de música local.

![O Flowtunes a tocar uma música lo-fi, com uma forma de onda e controlos de reprodução](images/guis-flowtunes.webp)

Arrancas o Flowtunes através do menu Omarchy (`Super + Space`).

## Partilha e mensagens

### LocalSend

O [LocalSend](https://localsend.org/) permite-te enviar ficheiros para outros dispositivos na mesma rede que estejam a executar a aplicação, como o AirDrop da Apple. Mas é multiplataforma, por isso podes enviar ficheiros de e para Windows, macOS, Android, iOS e, claro, Linux.

Podes abrir o menu Share com `Super + Ctrl + S` ou em _Trigger > Share_ no menu Omarchy. Dá-te quatro opções:

- **Clipboard** envia tudo o que copiaste como um ficheiro de texto. Excelente para pores uma ligação ou um excerto no teu telemóvel sem te enviares um e-mail a ti próprio.
- **File** abre um seletor de ficheiros onde podes selecionar vários de uma só vez.
- **Folder** envia uma pasta inteira.
- **Receive** abre o LocalSend propriamente dito para que outro dispositivo te possa enviar alguma coisa.

O mesmo funciona a partir do terminal com `omarchy share clipboard`, `omarchy share file [path]` e `omarchy share folder [path]`. Omite o caminho e aparece o seletor.

Também podes enviar diretamente a partir do gestor de ficheiros: clica com o botão direito em qualquer seleção no Files e partilha-a com o LocalSend.

A firewall do Omarchy está fechada por predefinição, exceto na porta do LocalSend, por isso isto funciona logo de origem numa instalação nova. Vê [segurança](49-security.md).

### Signal

O [Signal](https://signal.org/) é o pioneiro das mensagens encriptadas ponto a ponto e uma excelente opção de comunicação para quem prefere não passar por um dos grandes conglomerados tecnológicos.

Arrancas o Signal com `Super + Shift + G`. Não faz parte da instalação base, por isso, da primeira vez que carregares nisso, o Omarchy propõe-se instalá-lo por ti (também está em _Install > Service_ no menu Omarchy).

## Utilitários e jogos

### Omacalc

O [Omacalc](https://github.com/omacom-io/omacalc) é a calculadora do Omarchy, que abre numa janela flutuante.

Arrancas o Omacalc com `Super + Shift + Q` (ou com a tecla da calculadora, se o teu teclado tiver uma).

### Aether

O [Aether](https://github.com/bjarneo/aether) é uma aplicação de temas que consegue extrair cores de uma imagem de fundo e transformá-las num tema completo e coeso. É a forma mais fácil de [criares o teu próprio tema](43-making-your-own-theme.md).

Arrancas o Aether através do menu Omarchy (`Super + Space`).

### Game Vibes

Game Vibes, no menu Omarchy (`Super + Space`), é onde vivem os joguinhos do Omarchy. Cada um é uma única página web que segue o teu tema:

![O lançador Game Vibes com Cards selecionado e mais jogos à direita](images/guis-game-vibes.webp)

- **Checkmate** é um jogo de xadrez 3D contra um amigo ou contra o adversário integrado.
- **Cards** é o solitário Klondike.
- **Death Wish** é um jogo de plataformas de precisão ao pixel de dez salas cheias de espigões e serras.
- **Neon Swarm** é um shooter arcade.

O Game Vibes abre em ecrã inteiro: `Super + F` transforma-o numa janela e `Super + W` fecha-o.

| Tecla | Função |
| --- | --- |
| Setas e `Return` | Escolher um jogo |
| `Esc` a partir do ecrã de título de um jogo, ou `Q` enquanto está em pausa | Voltar à lista |
| `N` na lista | Começar um jogo novo com o teu [agente](32-ai.md) |
| `V` sobre um jogo | Abri-lo com a conversa do agente ao lado e continuar a trabalhar nele em tempo real |

Os jogos que crias com um agente também aparecem aqui: escolhe _Make something cool > Game_ no painel de agentes e descreve um, ou indica o nome de um jogo que já esteja no Game Vibes para continuares a trabalhar nele. O agente copia-o para `~/Games/vibes`, onde é teu para alterares, e abre-o quando estiver pronto. Podes fazer essa cópia tu próprio com `omarchy games vibes copy <game>`.

Um jogo que outra pessoa partilhe instala-se como um tema: escolhe _Install > Gaming > Game Vibes_ e cola o endereço git dele, ou executa `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ volta a retirar um, e _Update > Game Vibes Games_ vai buscar versões novas. Os jogos utilizam a cópia do three.js que vem com o Omarchy, por isso funcionam sem ligação.
