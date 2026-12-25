# Aplicações de ambiente de trabalho

São as aplicações gráficas que vêm com o Omarchy, para aquilo que prefere não fazer num terminal. A maioria arranca a partir do menu do Omarchy (`Super + Space`, depois escreva o nome), e as que vai usar todos os dias têm um atalho próprio. Os navegadores têm [o seu próprio capítulo](18-browsers.md), tal como as [aplicações web](19-web-apps.md) e as [aplicações de terminal](29-tuis.md).

## Ficheiros e discos

### Files

O Files (Folio) é o gestor de ficheiros gráfico. `Super + Shift + F` abre-o, e `Super + Shift + Alt + F` abre-o na pasta onde o terminal está, o que poupa muitos cliques. `Ctrl + L` permite-lhe escrever um caminho, e carregar em `Space` num ficheiro mostra uma pré-visualização em tamanho real sem o abrir.

![O Files a mostrar a pasta Pictures em colunas, com uma pré-visualização e os detalhes da imagem selecionada](images/guis-folio.webp)

Ligue uma pen USB ou um cartão SD e ele é montado automaticamente, por isso aparece logo na barra lateral. Para algo mais avançado — formatar uma unidade, verificar o estado SMART, criar partições — inicie _Disks_ a partir do menu do Omarchy (`Super + Space`). O SMART é o relatório de saúde da própria unidade.

Uma unidade encriptada pede a palavra-passe quando é ligada. Para que uma se desbloqueie sozinha:

1. Adicione um ficheiro de chave à unidade com `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Descubra o UUID da partição encriptada com `lsblk -dno UUID /dev/sdX1`.
3. Coloque o ficheiro de chave em `~/.config/omarchy/drive-keys/<UUID>`, legível apenas por si (`chmod 600`).

Se esse ficheiro de chave estiver em falta ou for recusado, é-lhe pedida a palavra-passe, como habitualmente.

O duplo clique segue predefinições sensatas: as fotografias, os vídeos e a música abrem no Omaview, os PDF no Document Viewer, o Markdown no Omawrite e o texto simples no seu editor, o Plain, a menos que escolha outro em _Setup > Defaults > Editor_.

#### Outros computadores, partilhas de rede e telemóveis

As máquinas na sua rede [Tailscale](36-networking.md#tailscale) aparecem sozinhas na barra lateral do Files e abrem por SFTP. É a forma mais fácil de aceder aos seus próprios computadores.

Uma partilha do Windows ou um NAS precisa primeiro de um comando num terminal. O Omarchy traz o necessário para as montar, mas o Files não tem nenhum botão para isso:

```
gio mount smb://nas.local/photos
```

Pede um nome de utilizador e uma palavra-passe, se a partilha os exigir. A partilha aparece depois como uma pasta em `/run/user/$UID/gvfs/`, que pode abrir no Files ao carregar em `Ctrl + L` e ao escrever esse caminho, e fixar com `Ctrl + P` para ficar a um clique da próxima vez. O NFS funciona da mesma forma com `nfs://server/path`. `gio mount -u smb://nas.local/photos` desliga-a.

Um telemóvel Android funciona da mesma forma através de um cabo USB. Defina o telemóvel para _File transfer_ quando ele perguntar para que serve o cabo, depois execute `gio mount -li` para ver o endereço (começa por `mtp://`), monte-o com `gio mount` e o armazenamento aparece na mesma pasta.

Os iPhones não são suportados por cabo. Use antes o [LocalSend](#localsend), que funciona com qualquer telemóvel na mesma rede Wi-Fi e não precisa de cabo nenhum.

#### Abrir um ficheiro noutra aplicação

Para abrir um ficheiro noutra coisa que não a aplicação predefinida, clique nele com o botão direito no Files (ou carregue em `Alt + Enter`) e escolha abri-lo com outra aplicação.

O seu navegador, terminal e editor são escolhidos em _Setup > Defaults_ no menu do Omarchy, e todas as aplicações seguem essa escolha.

Para qualquer outro tipo de ficheiro, muda-se a predefinição a partir de um terminal. Imagine que quer que os PDF abram no Chrome em vez do Document Viewer:

1. Pergunte que tipo de ficheiro é: `xdg-mime query filetype ~/Documents/report.pdf` responde `application/pdf`.
2. Descubra o nome da aplicação: `ls /usr/share/applications ~/.local/share/applications` lista todas as aplicações como ficheiros `.desktop`, e o do Chrome é `google-chrome.desktop`.
3. Junte as duas coisas: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` mostra o que está definido neste momento.

### Disktree

Quando a unidade se enche e não faz ideia do que está a ocupar o espaço, inicie o [Disktree](https://github.com/tobi/disktree) a partir do menu do Omarchy (`Super + Space`). Mostra um mapa em árvore gráfico da sua pasta pessoal. Os blocos maiores ocupam mais espaço; entre nas pastas com o teclado ou o rato, marque o que deve sair e reveja as suas seleções antes de remover seja o que for. Execute `disktree --disk` para analisar o disco inteiro.

## Escrita e escritório

### Plain

O [Plain](https://github.com/omacom/plain) é o editor de texto incrivelmente simples do Omarchy para ficheiros de configuração, com teclas normais como `Ctrl + S`, `Ctrl + Z` e `Ctrl + F`. É o editor predefinido nas instalações novas, por isso é o que abre os ficheiros de configuração e de texto, a menos que escolha outro em _Setup > Defaults > Editor_.

![O Plain a editar um ficheiro de configuração Lua, com uma lista de ficheiros na barra lateral](images/guis-plain.webp)

Inicie o Plain com `Super + Shift + N`, ou como _Text Editor_ através do menu do Omarchy (`Super + Space`).

### Omawrite

O [Omawrite](https://github.com/omacom-io/omawrite) é a aplicação de escrita Markdown incrivelmente simples do Omarchy. Sem cofres, sem plugins: fica só com as palavras.

Inicie o Omawrite com `Super + Shift + W`.

### Obsidian

O [Obsidian](https://obsidian.md/) é uma aplicação de notas gratuita e altamente extensível que usa ficheiros Markdown simples para armazenamento.

O Obsidian é gratuito para todos os fins, incluindo uso pessoal, comercial e sem fins lucrativos. Também oferece um [complemento comercial de sincronização](https://obsidian.md/sync) com aplicações móveis para iOS e Android (ver [preços](https://obsidian.md/pricing)).

Inicie o Obsidian com `Super + Shift + O`. Para que ele siga o tema do Omarchy, selecione o tema Omarchy em _Appearance > Themes_ dentro da aplicação.

### LibreOffice

O [LibreOffice](https://www.libreoffice.org/) é um pacote de escritório completo, com processador de texto, folha de cálculo, apresentações, aplicação de desenho e muito mais. É compatível com ficheiros do Microsoft Office, por isso é uma excelente forma de conseguir abrir aqueles documentos do Word.

Inicie o LibreOffice através do menu do Omarchy (`Super + Space`).

### Hype

O [Hype](https://github.com/omacom/hype) é a aplicação de apresentações do Omarchy. A apresentação é um único ficheiro Markdown, com as imagens e os vídeos ao lado: escreva cada diapositivo por baixo de uma pré-visualização em tempo real, arraste os diapositivos para a ordem pretendida e depois apresente em ecrã inteiro ou exporte para PDF e PowerPoint. Até adota o seu tema do Omarchy.

![O Hype a editar um diapositivo, com miniaturas dos diapositivos à esquerda e o Markdown do diapositivo por baixo da pré-visualização](images/guis-hype.webp)

Inicie o Hype através do menu do Omarchy (`Super + Space`). Carregue em `?` dentro da aplicação para ver todos os atalhos.

### Signed

O [Signed](https://github.com/omacom/signed) é a forma do Omarchy de assinar PDF e de os preencher. Coloque a sua assinatura guardada, texto e a data de hoje em qualquer ponto de uma página e depois guarde uma cópia assinada ao lado do original. Veja [Preencher PDF](21-filling-out-pdfs.md) para saber como.

![O Signed com um contrato de arrendamento preenchido com datas e uma assinatura](images/guis-signed.webp)

Inicie o Signed através do menu do Omarchy (`Super + Space`), ou abra um PDF com ele a partir do gestor de ficheiros.

## Fotografias, vídeo e música

### Omaview

O [Omaview](https://github.com/omacom/omaview) é o visualizador de imagens e leitor multimédia do Omarchy: uma janela para as suas fotografias, vídeos e música. Abra uma fotografia e as teclas de setas percorrem o resto da pasta, `N` e `P` fazem o mesmo para qualquer conteúdo e `Ctrl + M` mostra a pasta inteira como uma grelha. Também mostra fotografias HEIC, AVIF e JPEG XL e retoma onde ficou em qualquer conteúdo longo.

![O Omaview a mostrar uma pasta de fotografias como uma grelha de miniaturas](images/guis-omaview.webp)

Carregue em `F` para ecrã inteiro, `E` para editar uma imagem no Omasnap ou cortar um vídeo no Omacut, `Ctrl + P` para imprimir uma imagem e `Delete` para mover um ficheiro para o Lixo (`Ctrl + Z` trá-lo de volta). Carregue em `?` dentro da aplicação para ver todos os atalhos.

Inicie o Omaview como _Media Viewer_ através do menu do Omarchy (`Super + Space`), ou basta fazer duplo clique numa fotografia, num vídeo ou numa música no gestor de ficheiros.

### Omacut

O [Omacut](https://github.com/omacom-io/omacut) é o aparador de vídeo do Omarchy. Quando só precisa de cortar o início e o fim de um clipe, é bem melhor do que abrir um editor de vídeo completo.

Inicie o Omacut através do menu do Omarchy (`Super + Space`).

### Monologue

O [Monologue](https://github.com/omacom/monologue) é o gravador de webcam do Omarchy. Escolha a câmara e o microfone uma vez, depois carregue em `Space` para gravar e outra vez para pausar e retomar a mesma gravação. Grava sempre na resolução mais alta da câmara, com um medidor de microfone em tempo real para poder verificar os níveis antes de começar.

Termine a gravação e ela abre logo num editor integrado. Faça duplo clique num clipe para o dividir, arraste as pegas para aparar cada pedaço e remova as partes que não quer. Depois guarde-o como MP4. A gravação original é mantida até a descartar, por isso pode sempre voltar e cortá-la de outra forma.

Inicie o Monologue através do menu do Omarchy (`Super + Space`).

### Fantasi

O [Fantasi](https://github.com/omacom/fantasi) cria imagens, clipes de vídeo e músicas na sua própria máquina com os [modelos locais](32-ai.md#local-models) do Omarchy. Descreva uma imagem e veja-a aparecer, depois altere-a ao dizer o que deve mudar.

![O Fantasi a mostrar uma imagem gerada, com resultados anteriores ao lado](images/guis-fantasi.webp)

Inicie o Fantasi através do menu do Omarchy (`Super + Space`).

### Flowtunes

O [Flowtunes](https://github.com/omacom/flowtunes) toca música sem fim no género que escolher, criada na sua própria máquina pelo modelo de música local.

![O Flowtunes a tocar uma música lo-fi, com uma forma de onda e controlos de reprodução](images/guis-flowtunes.webp)

Inicie o Flowtunes através do menu do Omarchy (`Super + Space`).

## Partilha e mensagens

### LocalSend

O [LocalSend](https://localsend.org/) permite-lhe enviar ficheiros para outros dispositivos na mesma rede que estejam a executar a aplicação, como o AirDrop da Apple. No entanto, é multiplataforma, por isso pode enviar ficheiros para e a partir de Windows, macOS, Android, iOS e, claro, Linux.

Pode abrir o menu Share com `Super + Ctrl + S` ou em _Trigger > Share_ no menu do Omarchy. Dá-lhe quatro opções:

- **Clipboard** envia tudo o que tiver copiado como um ficheiro de texto. É ótimo para pôr uma ligação ou um excerto no telemóvel sem ter de enviar um e-mail para si próprio.
- **File** abre um seletor de ficheiros onde pode selecionar vários ao mesmo tempo.
- **Folder** envia uma pasta inteira.
- **Receive** abre o próprio LocalSend para que outro dispositivo lhe possa enviar alguma coisa.

A mesma coisa funciona a partir do terminal com `omarchy share clipboard`, `omarchy share file [path]` e `omarchy share folder [path]`. Omita o caminho e aparece o seletor.

Também pode enviar diretamente a partir do gestor de ficheiros: clique com o botão direito numa seleção no Files e partilhe-a com o LocalSend.

A firewall do Omarchy está fechada por predefinição, exceto na porta do LocalSend, por isso isto funciona imediatamente numa instalação nova. Veja [segurança](49-security.md).

### Signal

O [Signal](https://signal.org/) é o pioneiro das mensagens com encriptação ponto a ponto e uma excelente opção de comunicação para quem prefere não passar por um dos grandes conglomerados tecnológicos.

Inicie o Signal com `Super + Shift + G`. Não faz parte da instalação de base, por isso, na primeira vez que carregar nessa combinação, o Omarchy propõe instalá-lo por si (também está em _Install > Service_ no menu do Omarchy).

## Utilitários e jogos

### Omacalc

O [Omacalc](https://github.com/omacom-io/omacalc) é a calculadora do Omarchy e abre numa janela flutuante.

Inicie o Omacalc com `Super + Shift + Q` (ou com a tecla da calculadora, se o seu teclado tiver uma).

### Aether

O [Aether](https://github.com/bjarneo/aether) é uma aplicação de temas que consegue extrair cores de uma imagem de fundo e transformá-las num tema completo e coeso. É a forma mais fácil de [criar o seu próprio tema](43-making-your-own-theme.md).

Inicie o Aether através do menu do Omarchy (`Super + Space`).

### Game Vibes

O Game Vibes, no menu do Omarchy (`Super + Space`), é onde vivem os joguinhos do Omarchy. Cada um é uma única página web que segue o seu tema:

![O lançador do Game Vibes com o Cards selecionado e mais jogos à direita](images/guis-game-vibes.webp)

- **Checkmate** é um jogo de xadrez 3D contra um amigo ou contra o adversário integrado.
- **Cards** é o solitário Klondike.
- **Death Wish** é um jogo de plataformas de precisão ao píxel, com dez salas cheias de espigões e serras.
- **Neon Swarm** é um jogo de tiros arcade.

O Game Vibes abre em ecrã inteiro: `Super + F` transforma-o numa janela e `Super + W` fecha-o.

| Tecla | Função |
| --- | --- |
| Setas e `Return` | Escolher um jogo |
| `Esc` no ecrã inicial de um jogo, ou `Q` enquanto está em pausa | Voltar à lista |
| `N` na lista | Começar um jogo novo com o seu [agente](32-ai.md) |
| `T` na lista | Mudar o tema do lançador: Cracktro, Synthwave, Arcade ou Terminal |
| `V` num jogo | Abri-lo com a conversa do agente ao lado e continuar a trabalhar nele em tempo real |

Os jogos que criar com um agente também aparecem aqui: escolha _Make something cool > Game_ no painel de agentes e descreva um, ou indique um jogo que já esteja no Game Vibes para continuar a trabalhar nele. O agente copia-o para `~/Games/vibes`, onde fica seu para alterar, e abre-o quando terminar. Pode fazer essa cópia sozinho com `omarchy games vibes copy <game>`.

Um jogo partilhado por outra pessoa instala-se como um tema: escolha _Install > Gaming > Game Vibes_ e cole o endereço git dele, ou execute `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ volta a removê-lo e _Update > Game Vibes Games_ obtém versões novas. Os jogos usam a cópia do three.js que vem com o Omarchy, por isso funcionam sem ligação.
