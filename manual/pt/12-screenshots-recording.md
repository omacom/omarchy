# Capturas de ecrã e gravação

Tudo o que pode capturar do ecrã está pendurado na tecla Print Screen. Uma tecla sozinha tira uma fotografia, e os modificadores fazem uma gravação, obtêm uma cor, ou o texto dentro de uma região. Se o seu teclado não tiver tecla Print Screen nenhuma, `Super + Ctrl + Alt + C` tira a mesma captura de ecrã, e `Super + Ctrl + C` abre todo o conjunto como um menu.

| Tecla de atalho | Função |
| ------ | -------- |
| `Print Screen` | Captura de ecrã |
| `Super + Ctrl + Alt + C` | Captura de ecrã |
| `Alt + Print Screen` | Gravação de ecrã (ou parar a que estiver a decorrer) |
| `Super + Shift + Ctrl + Alt + C` | Gravação de ecrã sem áudio, a saltar o menu (prima novamente para parar) |
| `Super + Print Screen` | Seletor de cor |
| `Super + Ctrl + Print Screen` | Extrair texto de uma região |
| `Super + Ctrl + C` | Menu de captura |
| `Super + Ctrl + .` | Transcodificar uma fotografia ou um vídeo |

## Capturas de ecrã

Prima `Print Screen` (ou `Super + Ctrl + Alt + C`) e o Omasnap captura o monitor focado antes de a sua sobreposição aparecer, para nada se deslocar debaixo de si enquanto aponta. Arraste uma região de forma livre, clique numa janela para a capturar, ou clique num espaço aberto para capturar o monitor inteiro. Prima `S` antes de desenhar para capturar uma região com deslocamento. Mudou de ideias? Prima a mesma tecla novamente para fechar o Omasnap.

Depois de selecionar uma área, o Omasnap guarda a captura, copia-a para a área de transferência e mostra uma notificação com a sua miniatura, como faz uma gravação de ecrã guardada. Escolha Open para ver a captura guardada no seu visualizador de imagens, ou Edit para a anotar.

O editor de anotações pode desenhar setas, linhas, formas, destaques, marcadores numerados, texto e ocultações seguras; recortar ou cortar parte da imagem; aplicar OCR ao seu texto; e adicionar um fundo. No editor, prima `Enter` para copiar e guardar o PNG acabado, `Ctrl + C` para o copiar sem guardar, ou `Ctrl + S` para o guardar sem copiar.

As capturas de ecrã guardadas vão parar a `~/Pictures/Screenshots` por predefinição, com um nome como `screenshot-2026-08-13_14-22-05-firefox.png`. Defina `OMASNAP_SCREENSHOT_DIR` para usar outro diretório — consulte [as perguntas frequentes](46-faq.md) para saber onde colocar variáveis de ambiente de sessão. O Omasnap cria o diretório quando guarda a primeira captura. Defina `[output] autosave = false` em `~/.config/omasnap/omasnap.conf` para desativar a gravação automática; as capturas passam então a ser apenas copiadas e mostradas numa pré-visualização durante 7 segundos que pode manter no ecrã com o seu botão de fixar ou com `Ctrl + P`.

A partir do terminal, `omarchy screenshot` abre a mesma sobreposição, e pode escolher o seu modo inicial: `omarchy capture screenshot region`, `windows`, `fullscreen`, ou `scroll`. Um segundo argumento de `copy` ou `save` envia a captura diretamente para esse destino. Para editar antes da saída, use `omarchy screenshot --editor=overlay` para um editor em ecrã inteiro ou `omarchy screenshot --editor=window` para uma janela separada.

### Controlar o seletor a partir do teclado

Enquanto a seleção estiver aberta, não tem de usar o rato de todo:

| Tecla | Função |
| --- | -------- |
| `S` | Alternar o modo de região com deslocamento |
| `Super + Arrow keys` | Mover entre janelas no modo Janela |
| `Return` | Capturar a janela destacada |
| `Ctrl + A` | Capturar o monitor focado inteiro |
| `R` | Restaurar a última região desenhada nesta sessão |
| `Esc` | Fechar o Omasnap |

Estes atalhos só existem enquanto o Omasnap estiver aberto, por isso não podem colidir com nada na sua própria configuração.

## Gravação de ecrã

`Alt + Print Screen` abre _Trigger > Capture > Screenrecord_, que pergunta o que quer na banda sonora: sem áudio, áudio do ambiente de trabalho, ambiente de trabalho mais microfone, ou ambiente de trabalho mais microfone mais webcam. Esta última opção só aparece se tiver mesmo uma câmara ligada. Escolha uma e o seletor de gravação do Omarchy permite-lhe arrastar uma região ou clicar numa janela ou num monitor. Para saltar o menu e gravar sem áudio de imediato, prima `Super + Shift + Ctrl + Alt + C`.

A gravação corre no gpu-screen-recorder, que codifica na GPU a 60fps e recorre à CPU se tiver de ser. Qualquer coisa maior do que 4K é gravada a 4K, para o ficheiro ser reproduzido em todo o lado. Em GPUs que não suporta, como as da Apple Silicon, o Omarchy grava com o wf-recorder. O resultado é um MP4 em `~/Videos`, com o nome `screenrecording-2026-08-13_14-22-05.mp4`. Defina `OMARCHY_SCREENRECORD_DIR` para mudar isso — mas note que, ao contrário do diretório das capturas de ecrã, este tem de já existir, ou a gravação recusa-se a arrancar.

Enquanto estiver a gravar, aparece um pequeno indicador na barra. Clique nele para parar. Também pode parar com `Alt + Print Screen` novamente, ou com a entrada _Stop Screenrecording_ em _Trigger > Capture > Screenrecord_, que só aparece enquanto alguma coisa estiver mesmo a gravar.

Parar faz um pouco de arrumação antes de lhe entregar o ficheiro: o primeiro fotograma é cortado, e se houver áudio é normalizado para -14 LUFS, com o estalido da captura do PipeWire mesmo no início silenciado. Depois, aparece uma notificação com uma miniatura da gravação. Escolha _Open_ para reproduzir o ficheiro no Omaview, ou _Cut_ para o cortar no Omacut.

### A sobreposição da webcam

Quando grava com uma webcam, a câmara aparece como uma janela de retrato fixada e recortada no canto inferior direito daquilo que estiver a gravar. Se estiver por cima de alguma coisa de que precisa, redimensione-a na hora:

| Tecla de atalho | Função |
| ------ | -------- |
| `Super + Alt + [` | Tornar a sobreposição da webcam mais pequena |
| `Super + Alt + ]` | Tornar a sobreposição da webcam maior |

Existem três tamanhos — pequeno, médio e grande — e as teclas de atalho avançam entre eles. O médio é a predefinição. São proporcionais à gravação, por isso a câmara ocupa a mesma parte do fotograma quer esteja a gravar um monitor de 1080p quer um de 6K. E se tiver gravado uma região em vez de um ecrã inteiro, a sobreposição fica ancorada ao canto dessa região em vez de ao canto do monitor, para se manter dentro da captura.

Também pode chamá-la diretamente com `omarchy-capture-webcam-resize small`, ou `reset` para voltar ao médio.

## Texto, códigos QR e cores

`Super + Ctrl + Print Screen` seleciona uma região e aplica-lhe OCR para a área de transferência. Isso é tratado como deve ser em [Extração de Texto e Ditado](11-text-extraction-dictation.md).

_Trigger > Capture > QR Code_ faz o mesmo truque para códigos QR. Selecione a região com o código lá dentro, e o valor descodificado vai para a área de transferência. Só procura códigos QR — o conteúdo denso do ecrã tem o hábito de gerar falsos positivos como código de barras, de outra forma. Vale a pena saber: o valor descodificado vai para a área de transferência e para mais lado nenhum. Não é impresso, não está na notificação, e está marcado como sensível para não ficar no [histórico da área de transferência](08-unified-clipboard-history.md). Os códigos QR transportam segredos por rotina — o URI `otpauth://` por trás de um código de configuração de 2FA, por exemplo — e não quer isso num registo. Colar continua a funcionar perfeitamente.

`Super + Print Screen` (ou _Trigger > Capture > Color_) transforma o cursor numa pipeta. Clique em qualquer coisa no ecrã e a cor vai parar à área de transferência. Prima a tecla de atalho novamente para sair sem escolher.

## Transcodificar antes de partilhar

Uma gravação de ecrã em 4K ou um HEIC bruto saído do telemóvel é muitas vezes demasiado grande para simplesmente enviar. `Super + Ctrl + .` (ou _Trigger > Transcode_) resolve isso. Oferece-lhe um seletor de ficheiros com pesquisa difusa sobre `~/Pictures` e `~/Videos`, e depois pede um formato e um tamanho.

As fotografias vão para jpg ou png em alto, médio ou baixo, que limitam a largura a 3160, 2160 e 1080 píxeis. Os vídeos vão para mp4 ou um gif animado em 4k, 1080p ou 720p. O ficheiro convertido é escrito ao lado do original com a resolução no nome — `demo-1080p.mp4` — e o caminho é copiado para a área de transferência como um URI de ficheiro, para poder colá-lo diretamente numa aplicação que aceite ficheiros largados.

Também funciona a partir do terminal, se já souber o que quer: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Existe também `omarchy transcode ascii`, que transforma uma imagem em arte ASCII — esse serve sobretudo para [branding](41-branding.md).

## Enviar para algum lado

Depois de ter o ficheiro, `Super + Ctrl + S` abre o menu Partilhar e envia-o para outro dispositivo na sua rede através do LocalSend. Consulte [GUIs](22-guis.md) para isso.
