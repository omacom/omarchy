# Capturas de ecrã e gravação

Tudo o que pode capturar do ecrã depende da tecla `Print Screen`. A tecla sozinha tira uma captura de ecrã, e os modificadores fazem uma gravação, obtêm uma cor ou extraem o texto dentro de uma região. Se o teclado não tiver de todo uma tecla `Print Screen`, `Super + Ctrl + Alt + C` tira a mesma captura de ecrã, e `Super + Ctrl + C` abre todo o conjunto como um menu.

| Tecla de atalho | Função |
| ------ | -------- |
| `Print Screen` | Captura de ecrã |
| `Super + Ctrl + Alt + C` | Captura de ecrã |
| `Alt + Print Screen` | Gravação de ecrã (ou parar a que está a decorrer) |
| `Super + Shift + Ctrl + Alt + C` | Gravação de ecrã sem áudio, sem passar pelo menu (prima novamente para parar) |
| `Super + Print Screen` | Seletor de cores |
| `Super + Ctrl + Print Screen` | Extrair texto de uma região |
| `Super + Ctrl + C` | Menu de captura |
| `Super + Ctrl + .` | Transcodificar uma imagem ou um vídeo |

## Capturas de ecrã

Prima `Print Screen` (ou `Super + Ctrl + Alt + C`) e o Omasnap, a ferramenta de capturas de ecrã do Omarchy, captura o monitor focado antes de aparecer a sua sobreposição, para que nada se desloque por baixo de si enquanto está a apontar. Arraste para definir uma região livre, clique numa janela para a capturar, ou clique num espaço aberto para capturar o monitor inteiro. Prima `S` antes de desenhar para capturar uma região com deslocamento. Mudou de ideias? Prima a mesma tecla outra vez para fechar o Omasnap.

Depois de selecionar uma área, o Omasnap guarda a captura, copia-a para a área de transferência e mostra uma notificação com a sua miniatura, tal como faz uma gravação de ecrã guardada. Escolha Open para ver a captura guardada no seu visualizador de imagens, ou Edit para a anotar.

O editor de anotações pode desenhar setas, linhas, formas, destaques, marcadores numerados, texto e ocultações seguras. Também pode recortar ou cortar parte da imagem, extrair o texto nela contido e adicionar um fundo. No editor, prima `Return` para copiar e guardar o PNG finalizado, `Ctrl + C` para o copiar sem guardar, ou `Ctrl + S` para o guardar sem copiar.

As capturas de ecrã guardadas vão parar, por predefinição, a `~/Pictures/Screenshots`, com um nome como `screenshot-2026-08-13_14-22-05-firefox.png`. Defina a variável de ambiente `OMASNAP_SCREENSHOT_DIR` para usar outro diretório. Consulte [o FAQ](51-faq.md) para saber onde colocar as variáveis de ambiente. O Omasnap cria o diretório quando guarda a primeira captura. Defina `[output] autosave = false` em `~/.config/omasnap/omasnap.conf` para desativar a gravação automática; as capturas passam então apenas a ser copiadas e mostradas numa pré-visualização durante 7 segundos, que pode manter no ecrã com o botão de afixar ou com `Ctrl + P`.

A partir do terminal, `omarchy screenshot` abre a mesma sobreposição, e pode escolher o modo inicial: `omarchy capture screenshot region`, `windows`, `fullscreen` ou `scroll`. Um segundo argumento `copy` ou `save` envia a captura diretamente para esse destino. Para editar antes do resultado final, use `omarchy screenshot --editor=overlay` para um editor em ecrã inteiro ou `omarchy screenshot --editor=window` para uma janela separada.

### Controlar o seletor a partir do teclado

Enquanto a seleção estiver aberta, não precisa de usar o rato de todo:

| Tecla | Função |
| --- | -------- |
| `S` | Alternar o modo de região com deslocamento |
| `Super + Arrow keys` | Mover-se entre janelas no modo Janela |
| `Return` | Capturar a janela destacada |
| `Ctrl + A` | Capturar o monitor focado inteiro |
| `R` | Repor a última região desenhada nesta sessão |
| `Esc` | Fechar o Omasnap |

Estes atalhos só existem enquanto o Omasnap estiver aberto, por isso não podem entrar em conflito com nada na sua própria configuração.

## Gravação de ecrã

`Alt + Print Screen` abre _Trigger > Capture > Screenrecord_, que pergunta o que quer na banda sonora: sem áudio, áudio do ambiente de trabalho, ambiente de trabalho mais microfone, ou ambiente de trabalho mais microfone mais webcam. Esta última opção só aparece se tiver mesmo uma câmara ligada. Escolha uma opção e o seletor de gravação do Omarchy permite-lhe arrastar para definir uma região ou clicar numa janela ou num monitor. Para saltar o menu e gravar sem áudio de imediato, prima `Super + Shift + Ctrl + Alt + C`.

O resultado é um MP4 em `~/Videos`, com o nome `screenrecording-2026-08-13_14-22-05.mp4`. Defina `OMARCHY_SCREENRECORD_DIR` para alterar isso, mas note que, ao contrário do diretório das capturas de ecrã, este tem de já existir, caso contrário a gravação recusa-se a começar.

A gravação funciona com o gpu-screen-recorder, que codifica na GPU a 60fps e recorre à CPU se tiver de o fazer. Tudo o que for maior do que 4K é gravado em 4K, para que o ficheiro seja reproduzido em todo o lado. Nas GPUs que não suporta, como as do Apple Silicon, o Omarchy grava com o wf-recorder.

Enquanto estiver a gravar, aparece um pequeno indicador na barra superior. Clique nele para parar. Também pode parar outra vez com `Alt + Print Screen`, ou com a entrada _Stop Screenrecording_ em _Trigger > Capture > Screenrecord_, que só aparece enquanto algo estiver mesmo a ser gravado.

Ao parar, é feita uma pequena arrumação antes de lhe entregar o ficheiro: o primeiro fotograma é aparado e, se houver áudio, o seu volume é uniformizado (para -14 LUFS) e o estalido mesmo no início é silenciado. Depois aparece uma notificação com uma miniatura da gravação. Escolha _Open_ para reproduzir o ficheiro no Omaview, ou _Cut_ para o aparar no Omacut.

### Teclas de atalho visíveis

Está a fazer um screencast? Ative _Trigger > Toggle > Visible Hotkeys On_ (ou execute `omarchy toggle visible-hotkeys`), e cada tecla de atalho que premir aparece no ecrã como uma fila de teclas. Só são mostradas combinações com `Super`, `Ctrl` ou `Alt`, nunca aquilo que escreve, por isso uma palavra-passe não vai parar à gravação. _Visible Hotkeys Off_, no mesmo sítio, desativa-o outra vez.

### A sobreposição da webcam

Quando grava com uma webcam, a câmara aparece como uma janela de retrato afixada e recortada no canto inferior direito daquilo que estiver a gravar. Se ela estiver em cima de algo de que precisa, redimensione-a na hora:

| Tecla de atalho | Função |
| ------ | -------- |
| `Super + Alt + [` | Tornar a sobreposição da webcam mais pequena |
| `Super + Alt + ]` | Tornar a sobreposição da webcam maior |

Existem três tamanhos (pequeno, médio e grande) e as teclas de atalho avançam entre eles. O médio é a predefinição. São proporcionais à gravação, por isso a câmara ocupa a mesma parte do enquadramento quer esteja a gravar um monitor de 1080p ou um de 6K. E se tiver gravado uma região em vez de um ecrã inteiro, a sobreposição fica ancorada ao canto dessa região e não ao do monitor, para se manter dentro da captura.

Também pode chamá-la diretamente com `omarchy capture webcam resize small`, ou com `reset` para voltar ao tamanho médio.

## Partilhar o ecrã numa chamada

Quando carrega no botão de partilha numa videochamada, seja no Google Meet, no Zoom, no Teams ou no Slack no navegador ou como aplicação web, o Omarchy abre o seu próprio seletor e pergunta o que o outro lado deve ver. Segue o seu tema e mostra uma pré-visualização de cada opção.

1. Comece a partilhar a partir da chamada, da mesma forma que faria em qualquer outro sistema.
2. Escolha o que partilhar: um dos seus ecrãs (é nesse separador que o seletor abre), uma única janela, ou uma região que define ao arrastar.
3. Clique na pré-visualização. Um clique chega.

Pare a partilha a partir da própria chamada.

O mesmo seletor aparece para qualquer outra aplicação que peça para capturar o seu ecrã.

## Texto, códigos QR e cores

`Super + Ctrl + Print Screen` seleciona uma região e coloca o texto nela contido na área de transferência. Isso está explicado em [extração de texto](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ faz o mesmo truque para códigos QR. Selecione a região com o código e o valor descodificado vai para a área de transferência. Só procura códigos QR, não outros códigos de barras.

O valor descodificado vai para a área de transferência e para mais lado nenhum. Não é impresso, não está na notificação e não fica guardado no [histórico da área de transferência](11-unified-clipboard-history.md#clipboard-history). Os códigos QR transportam habitualmente segredos, como o código de configuração da autenticação de dois fatores, e não quer isso num registo. Colar continua a funcionar sem problemas.

`Super + Print Screen` (ou _Trigger > Capture > Color_) transforma o cursor num conta-gotas. Clique em qualquer coisa no ecrã e a cor vai parar à área de transferência. Prima a tecla de atalho outra vez para sair sem escolher nenhuma cor.

## Transcodificar antes de partilhar

Uma gravação de ecrã em 4K ou um HEIC em bruto vindo do telemóvel é muitas vezes demasiado grande para enviar sem mais nem menos. `Super + Ctrl + .` (ou _Trigger > Transcode_) resolve isso. Oferece-lhe um seletor de ficheiros com pesquisa aproximada sobre `~/Pictures` e `~/Videos`, e depois pede um formato e um tamanho.

As imagens passam para jpg ou png em qualidade alta, média ou baixa, que limitam a largura a 3160, 2160 e 1080 píxeis. Os vídeos passam para mp4 ou para um gif animado em 4k, 1080p ou 720p. O ficheiro convertido é escrito ao lado do original, com a resolução no nome (`demo-1080p.mp4`), e o caminho é copiado para a área de transferência como um URI de ficheiro, para poder colá-lo diretamente numa aplicação que aceite ficheiros largados.

Também funciona a partir do terminal, se já souber o que quer: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Também existe `omarchy transcode ascii`, que transforma uma imagem em arte ASCII. Esse serve sobretudo para [branding](42-branding.md).

### Ampliação e transcrição

Dois comandos adicionais usam [modelos locais](32-ai.md#local-models), por isso nada sai da sua máquina:

- `omarchy media upscale photo.png --5k` torna uma imagem maior e guarda-a ao lado do original. Configure primeiro o modelo com `omarchy models use best upscale`.
- `omarchy media transcribe meeting.m4a` imprime o que é dito numa gravação ou num vídeo, e `omarchy media transcribe talk.mp4 -o talk.srt` cria legendas. Configure primeiro o modelo com `omarchy models use best voice`.

## Enviar para algum lado

Quando tiver o ficheiro, `Super + Ctrl + S` abre o menu Share e envia-o para outro dispositivo na sua rede através do LocalSend. Consulte [LocalSend](20-guis.md#localsend) para saber mais sobre isso.
