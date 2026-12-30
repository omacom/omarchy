# Aplicações de ambiente de trabalho

Estas são as aplicações gráficas que acompanham o Omarchy, para aquilo que prefere não fazer num terminal. A maioria arranca a partir do menu do Omarchy (`Super + Space`, depois escreva o nome), e as que vai usar todos os dias têm uma tecla de atalho própria. Os navegadores têm [o seu próprio capítulo](18-browsers.md), tal como as [aplicações web](19-web-apps.md) e as [aplicações de terminal](29-tuis.md).

## Ficheiros e discos

### Files

O Files (Folio) é o gestor de ficheiros gráfico. `Super + Shift + F` abre-o, e `Super + Shift + Alt + F` abre-o na pasta onde o seu terminal está, o que poupa muitos cliques. `Ctrl + L` permite-lhe escrever um caminho, e carregar em `Space` em qualquer ficheiro pré-visualiza-o em tamanho completo sem o abrir.

![O Files a mostrar a pasta Imagens em colunas, com uma pré-visualização e os detalhes da imagem selecionada](images/guis-folio.webp)

Ligue uma pen USB ou um cartão SD e ele é montado automaticamente, por isso aparece logo na barra lateral. Para algo mais avançado — formatar uma unidade, verificar a saúde SMART, criar partições — inicie o _Disks_ a partir do menu do Omarchy (`Super + Space`). O SMART é o relatório de saúde da própria unidade.

Uma unidade encriptada pede a palavra-passe quando é ligada. Para que uma se desbloqueie sozinha:

1. Adicione-lhe um ficheiro de chave com `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Encontre o UUID da partição encriptada com `lsblk -dno UUID /dev/sdX1`.
3. Coloque o ficheiro de chave em `~/.config/omarchy/drive-keys/<UUID>`, legível apenas por si (`chmod 600`).

Se esse ficheiro de chave estiver em falta ou for recusado, é-lhe pedida a palavra-passe como habitualmente.

O duplo clique segue predefinições sensatas: imagens, vídeos e música abrem no Omaview, PDFs no Document Viewer, Markdown no Omawrite e texto simples no seu editor, o Plain a menos que escolha outro em _Setup > Defaults > Editor_.

#### Outros computadores, partilhas de rede e telemóveis

As máquinas da sua rede [Tailscale](36-networking.md#tailscale) aparecem sozinhas na barra lateral do Files e abrem por SFTP. É a forma mais fácil de aceder aos seus próprios computadores.

Uma partilha do Windows ou um NAS exige primeiro um comando num terminal. O Omarchy inclui o que é necessário para as montar, mas o Files não tem nenhum botão para isso:

```
gio mount smb://nas.local/photos
```

Pede um nome de utilizador e uma palavra-passe se a partilha os exigir. A partilha aparece depois como uma pasta em `/run/user/$UID/gvfs/`, que pode abrir no Files ao carregar em `Ctrl + L` e ao escrever esse caminho, e fixar com `Ctrl + P` para ficar a um clique da próxima vez. O NFS funciona da mesma forma com `nfs://server/path`. `gio mount -u smb://nas.local/photos` desliga-a.

Um telemóvel Android funciona da mesma forma por um cabo USB. Defina o telemóvel para _File transfer_ quando ele perguntar para que serve o cabo, depois execute `gio mount -li` para ver o endereço dele (começa por `mtp://`), monte-o com `gio mount` e o armazenamento dele aparece na mesma pasta.

Os iPhones não são suportados por cabo. Use o [LocalSend](#localsend) em alternativa, que funciona com qualquer telemóvel na mesma rede Wi-Fi e não precisa de cabo nenhum.

#### Abrir um ficheiro noutra aplicação

Para abrir um ficheiro em algo diferente da predefinição, clique nele com o botão direito no Files (ou carregue em `Alt + Enter`) e escolha abri-lo com outra aplicação.

O seu navegador, terminal e editor são escolhidos em _Setup > Defaults_ no menu do Omarchy, e todas as aplicações seguem essa escolha.

Para qualquer outro tipo de ficheiro, muda a predefinição a partir de um terminal. Digamos que quer que os PDFs abram no Chrome em vez de no Document Viewer:

1. Pergunte que tipo de ficheiro é: `xdg-mime query filetype ~/Documents/report.pdf` responde `application/pdf`.
2. Encontre o nome da aplicação: `ls /usr/share/applications ~/.local/share/applications` lista todas as aplicações como ficheiros `.desktop`, e o do Chrome é `google-chrome.desktop`.
3. Junte os dois: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` mostra o que está definido neste momento.

### Disktree

Quando a unidade ficar cheia e não fizer ideia do que está a ocupá-la, inicie o [Disktree](https://github.com/tobi/disktree) a partir do menu do Omarchy (`Super + Space`). Mostra um mapa de árvore gráfico da sua pasta pessoal. Os blocos maiores ocupam mais espaço; percorra as pastas com o teclado ou o rato, marque o que deve sair e reveja as suas seleções antes de remover seja o que for. Execute `disktree --disk` para analisar o disco inteiro.

## Escrita e escritório

### Plain

O [Plain](https://github.com/omacom/plain) é o editor de texto incrivelmente simples do próprio Omarchy para ficheiros de configuração, com teclas normais como `Ctrl + S`, `Ctrl + Z` e `Ctrl + F`. É o editor predefinido nas instalações novas, por isso é ele que abre os ficheiros de configuração e de texto a menos que escolha outro em _Setup > Defaults > Editor_.

![O Plain a editar um ficheiro de configuração Lua, com uma lista de ficheiros na barra lateral](images/guis-plain.webp)

Inicia o Plain com `Super + Shift + N`, ou como _Text Editor_ através do menu do Omarchy (`Super + Space`).

### Omawrite

O [Omawrite](https://github.com/omacom-io/omawrite) é a aplicação de escrita em Markdown incrivelmente simples do próprio Omarchy. Sem cofres, sem plugins, só o utilizador e as palavras.

Inicia o Omawrite com `Super + Shift + W`.

### Obsidian

O [Obsidian](https://obsidian.md/) é uma aplicação de notas gratuita e altamente extensível que usa ficheiros Markdown simples para armazenamento.

O Obsidian é gratuito para todos os fins, incluindo utilização pessoal, comercial e sem fins lucrativos. Oferece também um [complemento comercial para sincronização](https://obsidian.md/sync) com aplicações móveis em iOS e Android (ver [preços](https://obsidian.md/pricing)).

Inicia o Obsidian com `Super + Shift + O`. Para que ele siga o seu tema do Omarchy, selecione o tema Omarchy em _Appearance > Themes_ dentro da aplicação.

### LibreOffice

O [LibreOffice](https://www.libreoffice.org/) é um pacote de escritório completo com processador de texto, folha de cálculo, apresentações, aplicação de desenho e muito mais. É compatível com ficheiros do Microsoft Office, por isso é uma excelente forma de conseguir abrir esses documentos do Word.

Inicia o LibreOffice através do menu do Omarchy (`Super + Space`).

### Hype

O [Hype](https://github.com/omacom/hype) é a aplicação de apresentações do próprio Omarchy. A sua apresentação é um único ficheiro Markdown com as imagens e os vídeos ao lado: escreva cada diapositivo por baixo de uma pré-visualização ao vivo, arraste os diapositivos para os ordenar, depois apresente em ecrã inteiro ou exporte para PDF e PowerPoint. Até adota o seu tema do Omarchy.

![O Hype a editar um diapositivo, com miniaturas de diapositivos à esquerda e o Markdown do diapositivo por baixo da pré-visualização](images/guis-hype.webp)

Inicia o Hype através do menu do Omarchy (`Super + Space`). Carregue em `?` dentro dele para ver todas as teclas de atalho.

### Signed

O [Signed](https://github.com/omacom/signed) é a forma do próprio Omarchy de assinar PDFs e de os preencher. Coloque a sua assinatura guardada, texto e a data de hoje em qualquer ponto de uma página, depois guarde uma cópia assinada ao lado do original. Consulte [Preencher PDFs](21-filling-out-pdfs.md) para saber como.

![O Signed com um contrato de arrendamento preenchido com datas e uma assinatura](images/guis-signed.webp)

Inicia o Signed através do menu do Omarchy (`Super + Space`), ou abra um PDF com ele a partir do gestor de ficheiros.

## Imagens, vídeo e música

### Omaview

O [Omaview](https://github.com/omacom/omaview) é o visualizador de imagens e o leitor multimédia do próprio Omarchy: uma janela para as suas fotografias, vídeos e música. Abra uma fotografia e as teclas de setas percorrem o resto da sua pasta, `N` e `P` fazem-no para qualquer coisa, e `Ctrl + M` mostra a pasta inteira como uma grelha. Também mostra fotografias HEIC, AVIF e JPEG XL, e retoma onde deixou qualquer conteúdo longo.

![O Omaview a mostrar uma pasta de imagens como uma grelha de miniaturas](images/guis-omaview.webp)

Carregue em `F` para ecrã inteiro, `E` para editar uma imagem no Omasnap ou cortar um vídeo no Omacut, `Ctrl + P` para imprimir uma imagem e `Delete` para mover um ficheiro para o Lixo (`Ctrl + Z` traz-lo de volta). Carregue em `?` dentro dele para ver todas as teclas de atalho.

Inicia o Omaview como _Media Viewer_ através do menu do Omarchy (`Super + Space`), ou basta fazer duplo clique numa imagem, num vídeo ou numa música no gestor de ficheiros.

### Omacut

O [Omacut](https://github.com/omacom-io/omacut) é o cortador de vídeo do próprio Omarchy. Quando só precisa de cortar o início e o fim de um clipe, compensa muito mais do que abrir um editor de vídeo completo.

Inicia o Omacut através do menu do Omarchy (`Super + Space`).

### Monologue

O [Monologue](https://github.com/omacom/monologue) é o gravador de webcam do próprio Omarchy. Escolha a sua câmara e o seu microfone uma vez, depois carregue em `Space` para gravar e outra vez para pausar e retomar a mesma gravação. Grava sempre na resolução mais alta da sua câmara, com um medidor de microfone ao vivo para poder verificar os seus níveis antes de começar.

Pare a gravação e ela abre logo num editor integrado. Faça duplo clique num clipe para o dividir, arraste as pegas para cortar cada parte e remova as partes que não quer. Depois guarde-o como um MP4. A sua gravação original é mantida até a descartar, por isso pode sempre voltar e cortá-la de outra forma.

Inicia o Monologue através do menu do Omarchy (`Super + Space`).

### Fantasi

O [Fantasi](https://github.com/omacom/fantasi) cria imagens, clipes de vídeo e músicas na sua própria máquina com os [modelos locais](32-ai.md#local-models) do Omarchy. Descreva uma imagem e veja-a aparecer, depois altere-a ao dizer o que deve mudar.

![O Fantasi a mostrar uma imagem gerada, com resultados anteriores ao longo da lateral](images/guis-fantasi.webp)

Inicia o Fantasi através do menu do Omarchy (`Super + Space`).

### Flowtunes

O [Flowtunes](https://github.com/omacom/flowtunes) toca música sem fim no género que escolher, criada na sua própria máquina pelo modelo de música local.

![O Flowtunes a tocar uma música lo-fi, com uma forma de onda e controlos de reprodução](images/guis-flowtunes.webp)

Inicia o Flowtunes através do menu do Omarchy (`Super + Space`).

## Partilha e mensagens

### LocalSend

O [LocalSend](https://localsend.org/) permite-lhe enviar ficheiros para outros dispositivos na mesma rede que estejam a executar a aplicação, como o AirDrop da Apple. No entanto, é multiplataforma, por isso pode enviar ficheiros para e a partir de Windows, macOS, Android, iOS e, claro, Linux.

Pode abrir o menu Share em `Super + Ctrl + S` ou em _Trigger > Share_ no menu do Omarchy. Dá-lhe quatro opções:

- **Clipboard** envia tudo o que copiou como um ficheiro de texto. Excelente para pôr uma ligação ou um excerto no seu telemóvel sem se enviar um e-mail a si próprio.
- **File** abre um seletor de ficheiros onde pode selecionar vários de uma vez.
- **Folder** envia uma pasta inteira.
- **Receive** abre o próprio LocalSend para que outro dispositivo lhe possa enviar algo.

A mesma coisa funciona a partir do terminal com `omarchy share clipboard`, `omarchy share file [path]` e `omarchy share folder [path]`. Omita o caminho e obtém o seletor.

Também pode enviar diretamente a partir do gestor de ficheiros: clique com o botão direito em qualquer seleção no Files e partilhe-a com o LocalSend.

A firewall do Omarchy está fechada por predefinição, exceto na porta do LocalSend, por isso isto funciona logo de origem numa instalação nova. Consulte [segurança](49-security.md).

### Signal

O [Signal](https://signal.org/) é o pioneiro das mensagens encriptadas ponto a ponto e uma excelente opção de comunicação para quem preferir não passar por um dos grandes conglomerados tecnológicos.

Inicia o Signal com `Super + Shift + G`. Não faz parte da instalação base, por isso, da primeira vez que carregar nisso, o Omarchy vai oferecer-se para o instalar por si (também está em _Install > Service_ no menu do Omarchy).

## Utilitários e jogos

### Omacalc

O [Omacalc](https://github.com/omacom-io/omacalc) é a calculadora do próprio Omarchy, que abre numa janela flutuante.

Inicia o Omacalc com `Super + Shift + Q` (ou a tecla da calculadora, se o seu teclado tiver uma).

### Aether

O [Aether](https://github.com/bjarneo/aether) é uma aplicação de temas que consegue extrair cores de uma imagem de fundo e transformá-las num tema completo e coeso. É a forma mais fácil de [criar o seu próprio tema](43-making-your-own-theme.md).

Inicia o Aether através do menu do Omarchy (`Super + Space`).

### Game Vibes

O Game Vibes, no menu do Omarchy (`Super + Space`), é onde vivem os joguinhos do Omarchy. Cada um é uma única página web que segue o seu tema:

![O iniciador do Game Vibes com o Cards selecionado e mais jogos à direita](images/guis-game-vibes.webp)

- **Checkmate** é um jogo de xadrez 3D contra um amigo ou o adversário integrado.
- **Cards** é o solitário Klondike.
- **Death Wish** é um jogo de plataformas de precisão ao píxel, com dez salas cheias de espigões e serras.
- **Neon Swarm** é um jogo de tiros arcade.

O Game Vibes abre em ecrã inteiro: `Super + F` transforma-o numa janela e `Super + W` fecha-o.

| Tecla | Função |
| --- | --- |
| Setas e `Return` | Escolher um jogo |
| `Esc` a partir do ecrã de título de um jogo, ou `Q` enquanto está em pausa | Voltar à lista |
| `N` na lista | Começar um jogo novo com o seu [agente](32-ai.md) |
| `T` na lista | Mudar o tema do iniciador: Cracktro, Synthwave, Arcade ou Terminal |
| `V` num jogo | Abri-lo com a conversa do agente ao lado e continuar a trabalhar nele ao vivo |

Os jogos que criar com um agente também aparecem aqui: escolha _Vibe Studios > Game_ no painel de agentes e descreva um, ou indique o nome de um jogo que já esteja no Game Vibes para continuar a trabalhar nele. O agente copia-o para `~/Games/vibes`, onde é seu para alterar, e abre-o quando estiver pronto. Pode fazer essa cópia por si próprio com `omarchy games vibes copy <game>`.

Um jogo que outra pessoa partilhe instala-se como um tema: escolha _Install > Gaming > Game Vibes_ e cole o endereço git dele, ou execute `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ volta a remover um, e _Update > Game Vibes Games_ obtém versões novas. Os jogos usam a cópia do three.js que vem com o Omarchy, por isso funcionam sem ligação.
