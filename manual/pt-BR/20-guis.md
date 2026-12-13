# Aplicativos de desktop

Estes são os aplicativos gráficos que acompanham o Omarchy, para as coisas que você prefere não fazer em um terminal. A maioria abre pelo menu do Omarchy (`Super + Space`, depois digite o nome), e os que você vai usar todo dia têm uma tecla de atalho própria. Os navegadores têm [capítulo próprio](18-browsers.md), assim como os [aplicativos web](19-web-apps.md) e os [aplicativos de terminal](29-tuis.md).

## Arquivos e discos

### Files

O Files (Folio) é o gerenciador de arquivos gráfico. `Super + Shift + F` abre ele, e `Super + Shift + Alt + F` abre ele no diretório em que seu terminal está, o que economiza muitos cliques. `Ctrl + L` permite digitar um caminho, e apertar `Space` em qualquer arquivo mostra uma prévia dele em tamanho real sem abri-lo.

![Files mostrando a pasta Pictures em colunas com uma prévia e os detalhes da imagem selecionada](images/guis-folio.webp)

Plugue um pendrive USB ou um cartão SD e ele é montado automaticamente, então simplesmente aparece na barra lateral. Para qualquer coisa mais envolvida — formatar uma unidade, verificar a saúde SMART, criar partições — abra o _Disks_ pelo menu do Omarchy (`Super + Space`). SMART é o relatório de saúde da própria unidade.

Uma unidade criptografada pede a senha quando é plugada. Para fazer uma desbloquear sozinha:

1. Adicione um arquivo de chave a ela com `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Encontre o UUID da partição criptografada com `lsblk -dno UUID /dev/sdX1`.
3. Coloque o arquivo de chave em `~/.config/omarchy/drive-keys/<UUID>`, legível apenas por você (`chmod 600`).

Se esse arquivo de chave estiver faltando ou for recusado, a senha é pedida como de costume.

O clique duplo segue padrões sensatos: imagens, vídeos e músicas abrem no Omaview, PDFs no Document Viewer, Markdown no Omawrite, e texto puro no seu editor, o Plain, a menos que você escolha outro em _Setup > Defaults > Editor_.

#### Outros computadores, compartilhamentos de rede e telefones

As máquinas na sua rede [Tailscale](36-networking.md#tailscale) aparecem sozinhas na barra lateral do Files e abrem via SFTP. Essa é a maneira mais fácil de acessar seus próprios computadores.

Um compartilhamento do Windows ou um NAS exige primeiro um comando em um terminal. O Omarchy já vem com o que é necessário para montá-los, mas o Files não tem um botão para isso:

```
gio mount smb://nas.local/photos
```

Ele pede um nome de usuário e uma senha se o compartilhamento exigir. Depois, o compartilhamento aparece como uma pasta em `/run/user/$UID/gvfs/`, que você pode abrir no Files apertando `Ctrl + L` e digitando esse caminho, e fixar com `Ctrl + P` para ficar a um clique da próxima vez. O NFS funciona da mesma forma com `nfs://server/path`. `gio mount -u smb://nas.local/photos` desconecta ele.

Um telefone Android funciona da mesma forma por um cabo USB. Configure o telefone para _File transfer_ quando ele perguntar para que serve o cabo, depois execute `gio mount -li` para ver o endereço dele (ele começa com `mtp://`), monte esse endereço com `gio mount`, e o armazenamento dele aparece na mesma pasta.

iPhones não são compatíveis por cabo. Use o [LocalSend](#localsend) em vez disso, que funciona com qualquer telefone na mesma Wi-Fi e não precisa de cabo nenhum.

#### Abrindo um arquivo em outro aplicativo

Para abrir um arquivo em algo que não seja o padrão, clique com o botão direito nele no Files (ou aperte `Alt + Enter`) e escolha abri-lo com outro aplicativo.

Seu navegador, seu terminal e seu editor são escolhidos em _Setup > Defaults_ no menu do Omarchy, e todos os aplicativos seguem essa escolha.

Para qualquer outro tipo de arquivo, você muda o padrão por um terminal. Digamos que você queira que PDFs abram no Chrome em vez do Document Viewer:

1. Pergunte que tipo de arquivo é: `xdg-mime query filetype ~/Documents/report.pdf` responde `application/pdf`.
2. Encontre o nome do aplicativo: `ls /usr/share/applications ~/.local/share/applications` lista todos os aplicativos como arquivos `.desktop`, e o do Chrome é `google-chrome.desktop`.
3. Junte os dois: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` mostra o que está definido agora.

### Disktree

Quando a unidade enche e você não tem ideia do que está consumindo o espaço, abra o [Disktree](https://github.com/tobi/disktree) pelo menu do Omarchy (`Super + Space`). Ele mostra um treemap gráfico do seu diretório home. Blocos maiores ocupam mais espaço; navegue pelos diretórios com o teclado ou o mouse, marque o que deve sair e revise suas seleções antes de remover qualquer coisa. Execute `disktree --disk` para escanear o disco inteiro.

## Escrita e escritório

### Plain

O [Plain](https://github.com/omacom/plain) é o editor de texto extremamente simples do próprio Omarchy para arquivos de configuração, com teclas comuns como `Ctrl + S`, `Ctrl + Z` e `Ctrl + F`. Ele é o editor padrão nas novas instalações, então é ele que abre arquivos de configuração e de texto, a menos que você escolha outro em _Setup > Defaults > Editor_.

![Plain editando um arquivo de configuração Lua com uma lista de arquivos na barra lateral](images/guis-plain.webp)

Você abre o Plain com `Super + Shift + N`, ou como _Text Editor_ pelo menu do Omarchy (`Super + Space`).

### Omawrite

O [Omawrite](https://github.com/omacom-io/omawrite) é o aplicativo de escrita em Markdown extremamente simples do próprio Omarchy. Sem cofres, sem plugins, só você e as palavras.

Você abre o Omawrite com `Super + Shift + W`.

### Obsidian

O [Obsidian](https://obsidian.md/) é um aplicativo de anotações gratuito e altamente extensível que usa arquivos Markdown simples para armazenamento.

O Obsidian é gratuito para todos os fins, incluindo uso pessoal, comercial e sem fins lucrativos. Ele também oferece um [complemento comercial para sincronização](https://obsidian.md/sync) com aplicativos móveis no iOS e no Android (veja os [preços](https://obsidian.md/pricing)).

Você abre o Obsidian com `Super + Shift + O`. Para que ele siga o seu tema do Omarchy, selecione o tema Omarchy em _Appearance > Themes_ dentro do aplicativo.

### LibreOffice

O [LibreOffice](https://www.libreoffice.org/) é um pacote de escritório completo com processador de texto, planilha, apresentações, aplicativo de desenho e muito mais. Ele é compatível com arquivos do Microsoft Office, então é uma ótima maneira de conseguir abrir aqueles documentos do Word.

Você abre o LibreOffice pelo menu do Omarchy (`Super + Space`).

### Hype

O [Hype](https://github.com/omacom/hype) é o aplicativo de apresentações do próprio Omarchy. Seu deck é um único arquivo Markdown com as imagens e os vídeos ao lado dele: escreva cada slide abaixo de uma prévia ao vivo, arraste os slides para ordená-los, depois apresente em tela cheia ou exporte para PDF e PowerPoint. Ele até adota o seu tema do Omarchy.

![Hype editando um slide, com miniaturas de slides à esquerda e o Markdown do slide abaixo da prévia](images/guis-hype.webp)

Você abre o Hype pelo menu do Omarchy (`Super + Space`). Aperte `?` dentro dele para ver todas as teclas de atalho.

### Signed

O [Signed](https://github.com/omacom/signed) é a maneira do próprio Omarchy de assinar PDFs e preenchê-los. Coloque sua assinatura salva, texto e a data de hoje em qualquer lugar de uma página, depois salve uma cópia assinada ao lado do original. Veja [Preenchendo PDFs](21-filling-out-pdfs.md) para saber como.

![Signed com um contrato de aluguel preenchido com datas e uma assinatura](images/guis-signed.webp)

Você abre o Signed pelo menu do Omarchy (`Super + Space`), ou abre um PDF com ele pelo gerenciador de arquivos.

## Imagens, vídeo e música

### Omaview

O [Omaview](https://github.com/omacom/omaview) é o visualizador de imagens e reprodutor de mídia do próprio Omarchy: uma janela para suas fotos, vídeos e músicas. Abra uma foto e as teclas de seta percorrem o resto da pasta dela, `N` e `P` fazem isso para qualquer coisa, e `Ctrl + M` mostra a pasta inteira como uma grade. Ele também mostra fotos HEIC, AVIF e JPEG XL, e continua de onde você parou em qualquer coisa longa.

![Omaview mostrando uma pasta de imagens como uma grade de miniaturas](images/guis-omaview.webp)

Aperte `F` para tela cheia, `E` para editar uma imagem no Omasnap ou cortar um vídeo no Omacut, `Ctrl + P` para imprimir uma imagem, e `Delete` para mover um arquivo para a Lixeira (`Ctrl + Z` traz ele de volta). Aperte `?` dentro dele para ver todas as teclas de atalho.

Você abre o Omaview como _Media Viewer_ pelo menu do Omarchy (`Super + Space`), ou simplesmente clica duas vezes em uma imagem, um vídeo ou uma música no gerenciador de arquivos.

### Omacut

O [Omacut](https://github.com/omacom-io/omacut) é o cortador de vídeo do próprio Omarchy. Quando tudo que você precisa é cortar o começo e o fim de um clipe, ele ganha de abrir um editor de vídeo completo.

Você abre o Omacut pelo menu do Omarchy (`Super + Space`).

### Monologue

O [Monologue](https://github.com/omacom/monologue) é o gravador de webcam do próprio Omarchy. Escolha sua câmera e seu microfone uma vez, depois aperte `Space` para gravar, e de novo para pausar e retomar a mesma tomada. Ele sempre grava na resolução mais alta da sua câmera, com um medidor de microfone ao vivo para você verificar seus níveis antes de começar.

Pare a tomada e ela abre imediatamente em um editor integrado. Clique duas vezes em um clipe para dividi-lo, arraste as alças para cortar cada pedaço e remova as partes que você não quer. Depois salve como um MP4. Sua gravação original é mantida até você descartá-la, então você sempre pode voltar e cortá-la de outro jeito.

Você abre o Monologue pelo menu do Omarchy (`Super + Space`).

### Pinta

O [Pinta](https://www.pinta-project.com/) é uma ferramenta básica de edição de imagens que é ótima para cortar, redimensionar e outras manipulações básicas. Só não espere uma alternativa ao Photoshop. Mas ele ainda tem Varinha Mágica e camadas!

Você abre o Pinta pelo menu do Omarchy (`Super + Space`).

### Fantasi

O [Fantasi](https://github.com/omacom/fantasi) faz imagens, clipes de vídeo e músicas na sua própria máquina com os [modelos locais](32-ai.md#local-models) do Omarchy. Descreva uma imagem e veja ela aparecer, depois mude ela dizendo o que deve mudar.

![Fantasi mostrando uma imagem gerada com resultados anteriores na lateral](images/guis-fantasi.webp)

Você abre o Fantasi pelo menu do Omarchy (`Super + Space`).

### Flowtunes

O [Flowtunes](https://github.com/omacom/flowtunes) toca música sem fim no gênero que você escolher, feita na sua própria máquina pelo modelo local de música.

![Flowtunes tocando uma música lo-fi com uma forma de onda e controles de reprodução](images/guis-flowtunes.webp)

Você abre o Flowtunes pelo menu do Omarchy (`Super + Space`).

## Compartilhamento e mensagens

### LocalSend

O [LocalSend](https://localsend.org/) permite enviar arquivos para outros dispositivos na mesma rede executando o aplicativo, como o AirDrop da Apple. Ele é multiplataforma, porém, então você pode enviar arquivos de e para Windows, macOS, Android, iOS e, claro, Linux.

Você pode abrir o menu Share em `Super + Ctrl + S` ou em _Trigger > Share_ no menu do Omarchy. Ele oferece quatro opções:

- **Clipboard** envia o que você copiou como um arquivo de texto. Ótimo para colocar um link ou um trecho no seu telefone sem enviar um e-mail para si mesmo.
- **File** abre um seletor de arquivos onde você pode selecionar vários de uma vez.
- **Folder** envia um diretório inteiro.
- **Receive** abre o LocalSend propriamente dito para que outro dispositivo possa enviar algo para você.

A mesma coisa funciona pelo terminal com `omarchy share clipboard`, `omarchy share file [path]` e `omarchy share folder [path]`. Deixe o caminho de fora e você ganha o seletor.

Você também pode enviar direto do gerenciador de arquivos: clique com o botão direito em qualquer seleção no Files e compartilhe ela com o LocalSend.

O firewall do Omarchy é fechado por padrão, exceto pela porta do LocalSend, então isso funciona de fábrica em uma instalação nova. Veja [segurança](49-security.md).

### Signal

O [Signal](https://signal.org/) é o pioneiro das mensagens com criptografia de ponta a ponta, e uma ótima opção de comunicação para quem prefere não passar por um dos grandes conglomerados de tecnologia.

Você abre o Signal com `Super + Shift + G`. Ele não faz parte da instalação base, então na primeira vez que você apertar isso, o Omarchy vai oferecer instalá-lo para você (ele também está em _Install > Service_ no menu do Omarchy).

## Utilitários e jogos

### Omacalc

O [Omacalc](https://github.com/omacom-io/omacalc) é a calculadora do próprio Omarchy, que abre em uma janela flutuante.

Você abre o Omacalc com `Super + Shift + Q` (ou a tecla de calculadora, se o seu teclado tiver uma).

### Aether

O [Aether](https://github.com/bjarneo/aether) é um aplicativo de temas que pode extrair cores de uma imagem de fundo e transformá-las em um tema completo e coeso. É a maneira mais fácil de [criar seu próprio tema](43-making-your-own-theme.md).

Você abre o Aether pelo menu do Omarchy (`Super + Space`).

### Game Vibes

O Game Vibes, no menu do Omarchy (`Super + Space`), é onde vivem os joguinhos do Omarchy. Cada um é uma única página web que segue o seu tema:

![O inicializador do Game Vibes com Cards selecionado e mais jogos à direita](images/guis-game-vibes.webp)

- **Checkmate** é um jogo de xadrez 3D contra um amigo ou o oponente integrado.
- **Cards** é paciência Klondike.
- **Death Wish** é um jogo de plataforma com precisão de pixel, de dez salas cheias de espinhos e serras.
- **Neon Swarm** é um jogo de tiro arcade.

O Game Vibes abre em tela cheia: `Super + F` transforma ele em uma janela, e `Super + W` fecha ele.

| Tecla | Função |
| --- | --- |
| Setas e `Return` | Escolher um jogo |
| `Esc` na tela de título de um jogo, ou `Q` enquanto ele está pausado | Voltar para a lista |
| `N` na lista | Começar um novo jogo com seu [agente](32-ai.md) |
| `V` em um jogo | Abrir ele com o chat do agente ao lado e continuar trabalhando nele ao vivo |

Os jogos que você faz com um agente também aparecem aqui: escolha _Make something cool > Game_ no painel de agentes e descreva um, ou nomeie um jogo que já está no Game Vibes para continuar trabalhando nele. O agente copia ele para `~/Games/vibes`, onde ele é seu para mudar, e abre ele quando termina. Você mesmo pode fazer essa cópia com `omarchy games vibes copy <game>`.

Um jogo que outra pessoa compartilha instala como um tema: escolha _Install > Gaming > Game Vibes_ e cole o endereço git dele, ou execute `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ remove um novamente, e _Update > Game Vibes Games_ busca novas versões. Os jogos usam a cópia do three.js que acompanha o Omarchy, então funcionam sem conexão.
