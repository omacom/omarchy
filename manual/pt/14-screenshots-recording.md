# Capturas de ecrã e gravação

Tudo o que pode capturar do ecrã está ligado à tecla `Print Screen`. Uma tecla sozinha tira uma fotografia, e os modificadores fazem uma gravação, obtêm uma cor ou extraem o texto dentro de uma região. Se o seu teclado não tiver tecla `Print Screen`, `Super + Ctrl + Alt + C` tira a mesma captura de ecrã, e `Super + Ctrl + C` abre todo o conjunto como um menu.

| Hotkey | Function |
| ------ | -------- |
| `Print Screen` | Captura de ecrã |
| `Super + Ctrl + Alt + C` | Captura de ecrã |
| `Alt + Print Screen` | Gravação de ecrã (ou parar a que estiver a decorrer) |
| `Super + Shift + Ctrl + Alt + C` | Gravação de ecrã sem áudio, sem passar pelo menu (prima outra vez para parar) |
| `Super + Print Screen` | Seletor de cor |
| `Super + Ctrl + Print Screen` | Extrair texto de uma região |
| `Super + Ctrl + C` | Menu de captura |
| `Super + Ctrl + .` | Transcodificar uma fotografia ou um vídeo |

## Capturas de ecrã

Prima `Print Screen` (ou `Super + Ctrl + Alt + C`) e o Omasnap, a ferramenta de captura de ecrã da Omarchy, captura o monitor focado antes de a sua sobreposição aparecer, para nada se deslocar por baixo de si enquanto aponta. Arraste uma região livre, clique numa janela para a capturar, ou clique num espaço aberto para capturar o monitor inteiro. Prima `S` antes de desenhar para capturar uma região com deslocamento. Mudou de ideias? Prima a mesma tecla outra vez para fechar o Omasnap.

Depois de selecionar uma área, o Omasnap guarda a captura, copia-a para a área de transferência e mostra uma notificação com a sua miniatura, tal como faz uma gravação de ecrã guardada. Escolha Open para ver a captura guardada no seu visualizador de imagens, ou Edit para lhe adicionar anotações.

O editor de anotações pode desenhar setas, linhas, formas, destaques, marcadores numerados, texto e redações seguras. Também pode recortar ou cortar parte da imagem, extrair o texto nela contido e adicionar um fundo. No editor, prima `Return` para copiar e guardar o PNG final, `Ctrl + C` para o copiar sem guardar, ou `Ctrl + S` para o guardar sem copiar.

As capturas de ecrã guardadas vão por predefinição para `~/Pictures/Screenshots`, com um nome como `screenshot-2026-08-13_14-22-05-firefox.png`. Defina a variável de ambiente `OMASNAP_SCREENSHOT_DIR` para usar outro diretório. Consulte [as FAQ](51-faq.md) para saber onde colocar variáveis de ambiente. O Omasnap cria o diretório quando guarda a primeira captura. Defina `[output] autosave = false` em `~/.config/omasnap/omasnap.conf` para desativar a gravação automática; as capturas passam então a ser apenas copiadas e mostradas numa pré-visualização durante 7 segundos, que pode manter no ecrã com o seu botão de fixar ou com `Ctrl + P`.

A partir do terminal, `omarchy screenshot` abre a mesma sobreposição, e pode escolher o seu modo inicial: `omarchy capture screenshot region`, `windows`, `fullscreen` ou `scroll`. Um segundo argumento de `copy` ou `save` envia a captura diretamente para esse destino. Para editar antes da saída, use `omarchy screenshot --editor=overlay` para um editor em ecrã inteiro ou `omarchy screenshot --editor=window` para uma janela separada.

### Controlar o seletor a partir do teclado

Enquanto a seleção estiver aberta, não tem de usar o rato de todo:

| Key | Function |
| --- | -------- |
| `S` | Ativar/desativar o modo de região com deslocamento |
| `Super + Arrow keys` | Mover-se entre janelas no modo Janela |
| `Return` | Capturar a janela destacada |
| `Ctrl + A` | Capturar o monitor focado inteiro |
| `R` | Repor a última região desenhada nesta sessão |
| `Esc` | Fechar o Omasnap |

Estas combinações só existem enquanto o Omasnap estiver aberto, por isso não podem entrar em conflito com nada na sua própria configuração.

## Gravação de ecrã

`Alt + Print Screen` abre _Trigger > Capture > Screenrecord_, que pergunta o que quer na banda sonora: sem áudio, áudio do ambiente de trabalho, ambiente de trabalho mais microfone, ou ambiente de trabalho mais microfone mais webcam. Esta última opção só aparece se tiver mesmo uma câmara ligada. Escolha uma e o seletor de gravação da Omarchy permite-lhe arrastar uma região ou clicar numa janela ou num monitor. Para saltar o menu e gravar sem áudio de imediato, prima `Super + Shift + Ctrl + Alt + C`.

O resultado é um MP4 em `~/Videos`, com um nome como `screenrecording-2026-08-13_14-22-05.mp4`. Defina `OMARCHY_SCREENRECORD_DIR` para alterar esse destino, mas note que, ao contrário do diretório das capturas de ecrã, este tem de existir previamente, caso contrário a gravação recusa-se a começar.

A gravação funciona sobre o gpu-screen-recorder, que codifica na GPU a 60fps e recorre à CPU se tiver de o fazer. Tudo o que for maior do que 4K é gravado em 4K, para o ficheiro ser reproduzido em todo o lado. Nas GPU que não suporta, como as da Apple Silicon, a Omarchy grava com o wf-recorder.

Enquanto estiver a gravar, aparece um pequeno indicador na barra superior. Clique nele para parar. Também pode parar com `Alt + Print Screen` outra vez, ou com a entrada _Stop Screenrecording_ em _Trigger > Capture > Screenrecord_, que só aparece enquanto estiver mesmo algo a gravar.

Parar faz um pouco de arrumação antes de lhe entregar o ficheiro: o primeiro fotograma é aparado e, se houver áudio, o seu volume é uniformizado (para -14 LUFS) e o estalo mesmo no início é silenciado. Depois aparece uma notificação com uma miniatura da gravação. Escolha _Open_ para reproduzir o ficheiro no Omaview, ou _Cut_ para o aparar no Omacut.

### Teclas de atalho visíveis

A fazer um screencast? Ative _Trigger > Toggle > Visible Hotkeys On_ (ou execute `omarchy toggle visible-hotkeys`), e cada tecla de atalho que premir aparece no ecrã como uma linha de teclas. Só são mostradas combinações com `Super`, `Ctrl` ou `Alt`, nunca aquilo que escreve, para uma palavra-passe não acabar na gravação. _Visible Hotkeys Off_ no mesmo sítio desativa-as outra vez.

### A sobreposição da webcam

Quando grava com uma webcam, a câmara aparece como uma janela vertical fixada e recortada no canto inferior direito daquilo que estiver a gravar. Se estiver por cima de algo de que precisa, redimensione-a na hora:

| Hotkey | Function |
| ------ | -------- |
| `Super + Alt + [` | Tornar a sobreposição da webcam mais pequena |
| `Super + Alt + ]` | Tornar a sobreposição da webcam maior |

Existem três tamanhos (pequeno, médio e grande) e as teclas de atalho avançam entre eles. Médio é a predefinição. São proporcionais à gravação, por isso a câmara ocupa a mesma parte do fotograma quer esteja a gravar um monitor de 1080p ou um de 6K. E se tiver gravado uma região em vez de um ecrã inteiro, a sobreposição fixa-se ao canto dessa região em vez de ao canto do monitor, para ficar dentro da captura.

Também pode chamá-la diretamente com `omarchy capture webcam resize small`, ou `reset` para voltar ao médio.

## Partilhar o ecrã numa chamada

Quando prime o botão de partilha numa videochamada, seja no Google Meet, Zoom, Teams ou Slack no browser ou como aplicação web, a Omarchy abre o seu próprio seletor e pergunta o que o outro lado deve ver. Segue o seu tema e mostra uma pré-visualização de cada escolha.

1. Comece a partilhar a partir da chamada, da mesma forma que faria em qualquer outro sistema.
2. Escolha o que partilhar: um dos seus ecrãs (é esse o separador em que o seletor abre), uma única janela, ou uma região que arraste.
3. Clique na pré-visualização. Um clique chega.

Pare a partilha a partir da chamada em si.

O mesmo seletor aparece para qualquer outra aplicação que peça para capturar o seu ecrã.

## Texto, códigos QR e cores

`Super + Ctrl + Print Screen` seleciona uma região e coloca o texto nela contido na área de transferência. Isso é abordado em [extração de texto](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ faz o mesmo truque para códigos QR. Selecione a região com o código e o valor descodificado vai para a área de transferência. Só procura códigos QR, não outros códigos de barras.

O valor descodificado vai para a área de transferência e para mais lado nenhum. Não é impresso, não está na notificação e não fica no [histórico da área de transferência](11-unified-clipboard-history.md#clipboard-history). Os códigos QR transportam habitualmente segredos, como o código de configuração da autenticação de dois fatores, e não quer isso num registo. Colar continua a funcionar perfeitamente.

`Super + Print Screen` (ou _Trigger > Capture > Color_) transforma o cursor num conta-gotas. Clique em qualquer coisa no ecrã e a cor vai parar à área de transferência. Prima a tecla de atalho outra vez para sair sem escolher.

## Transcodificar antes de partilhar

Uma gravação de ecrã em 4K ou um HEIC em bruto do seu telemóvel são muitas vezes grandes demais para simplesmente enviar. `Super + Ctrl + .` (ou _Trigger > Transcode_) resolve isso. Oferece-lhe um seletor de ficheiros difuso sobre `~/Pictures` e `~/Videos`, e depois pede um formato e um tamanho.

As fotografias vão para jpg ou png em alta, média ou baixa, que limitam a largura a 3160, 2160 e 1080 píxeis. Os vídeos vão para mp4 ou um gif animado em 4k, 1080p ou 720p. O ficheiro convertido é escrito ao lado do original com a resolução no nome (`demo-1080p.mp4`), e o caminho é copiado para a área de transferência como um URI de ficheiro, para poder colá-lo diretamente numa aplicação que aceite ficheiros arrastados.

Também funciona a partir do terminal, se já souber o que quer: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Existe ainda `omarchy transcode ascii`, que transforma uma imagem em arte ASCII. Esse serve sobretudo para [imagem de marca](42-branding.md).

## Enviar para outro sítio

Assim que tiver o ficheiro, `Super + Ctrl + S` abre o menu Share e envia-o para outro dispositivo na sua rede através do LocalSend. Consulte [LocalSend](20-guis.md#localsend) para isso.
