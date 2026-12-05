# Capturas de tela e gravação

Tudo o que você pode capturar da tela está pendurado na tecla Print Screen. Uma tecla sozinha tira uma foto, e os modificadores tiram uma gravação, uma cor ou o texto dentro de uma região. Se o seu teclado não tiver tecla Print Screen nenhuma, `Super + Ctrl + Alt + C` tira a mesma captura de tela, e `Super + Ctrl + C` abre todo o conjunto como um menu.

| Tecla de atalho | Função |
| ------ | -------- |
| `Print Screen` | Captura de tela |
| `Super + Ctrl + Alt + C` | Captura de tela |
| `Alt + Print Screen` | Gravação de tela (ou parar a que está em execução) |
| `Super + Shift + Ctrl + Alt + C` | Gravação de tela sem áudio, pulando o menu (aperte de novo para parar) |
| `Super + Print Screen` | Seletor de cores |
| `Super + Ctrl + Print Screen` | Extrair texto de uma região |
| `Super + Ctrl + C` | Menu de captura |
| `Super + Ctrl + .` | Transcodificar uma imagem ou vídeo |

## Capturas de tela

Aperte `Print Screen` (ou `Super + Ctrl + Alt + C`) e o Omasnap captura o monitor em foco antes que sua sobreposição apareça, então nada se move embaixo de você enquanto você mira. Arraste uma região livre, clique em uma janela para capturá-la ou clique em um espaço aberto para capturar o monitor inteiro. Pressione `S` antes de desenhar para capturar uma região com rolagem. Mudou de ideia? Aperte a mesma tecla de novo para fechar o Omasnap.

Depois que você seleciona uma área, o Omasnap salva a captura, copia para a área de transferência e mostra uma notificação com sua miniatura, como acontece com uma gravação de tela salva. Escolha Open para ver a captura salva no seu visualizador de imagens, ou Edit para anotá-la.

O editor de anotações pode desenhar setas, linhas, formas, destaques, marcadores numerados, texto e ocultações seguras; recortar ou cortar parte da imagem; fazer OCR do texto dela; e adicionar um fundo. No editor, pressione `Enter` para copiar e salvar o PNG finalizado, `Ctrl + C` para copiá-lo sem salvar, ou `Ctrl + S` para salvá-lo sem copiar.

As capturas de tela salvas vão para `~/Pictures/Screenshots` por padrão, com um nome como `screenshot-2026-08-13_14-22-05-firefox.png`. Defina `OMASNAP_SCREENSHOT_DIR` para usar outro diretório — veja [a FAQ](46-faq.md) para saber onde colocar as variáveis de ambiente da sessão. O Omasnap cria o diretório quando salva a primeira captura. Defina `[output] autosave = false` em `~/.config/omasnap/omasnap.conf` para desativar o salvamento automático; as capturas então são apenas copiadas e mostradas em uma prévia por 7 segundos, que você pode manter na tela com seu botão de fixar ou com `Ctrl + P`.

Pelo terminal, `omarchy screenshot` abre a mesma sobreposição, e você pode escolher seu modo inicial: `omarchy capture screenshot region`, `windows`, `fullscreen` ou `scroll`. Um segundo argumento, `copy` ou `save`, envia a captura direto para esse destino. Para editar antes da saída, use `omarchy screenshot --editor=overlay` para um editor em tela cheia ou `omarchy screenshot --editor=window` para uma janela separada.

### Controlando o seletor pelo teclado

Enquanto a seleção está aberta, você não precisa usar o mouse para nada:

| Tecla | Função |
| --- | -------- |
| `S` | Alternar o modo de região com rolagem |
| `Super + Arrow keys` | Mover-se entre janelas no modo Janela |
| `Return` | Capturar a janela destacada |
| `Ctrl + A` | Capturar todo o monitor em foco |
| `R` | Restaurar a última região desenhada nesta sessão |
| `Esc` | Fechar o Omasnap |

Esses atalhos só existem enquanto o Omasnap está aberto, então não podem colidir com nada na sua própria configuração.

## Gravação de tela

`Alt + Print Screen` abre _Trigger > Capture > Screenrecord_, que pergunta o que você quer na trilha sonora: sem áudio, áudio da área de trabalho, área de trabalho mais microfone, ou área de trabalho mais microfone mais webcam. Essa última opção só aparece se você realmente tiver uma câmera conectada. Escolha uma e o seletor de gravação do Omarchy permite arrastar uma região ou clicar em uma janela ou monitor. Para pular o menu e gravar sem áudio na hora, aperte `Super + Shift + Ctrl + Alt + C`.

A gravação roda no gpu-screen-recorder, que codifica na GPU a 60fps e recorre à CPU se precisar. Qualquer coisa maior que 4K é gravada em 4K, para o arquivo tocar em qualquer lugar. Em GPUs que ele não suporta, como as do Apple Silicon, o Omarchy grava com o wf-recorder. O resultado é um MP4 em `~/Videos`, chamado `screenrecording-2026-08-13_14-22-05.mp4`. Defina `OMARCHY_SCREENRECORD_DIR` para mudar isso — mas note que, ao contrário do diretório de capturas de tela, este precisa já existir, ou a gravação se recusa a começar.

Enquanto você grava, um pequeno indicador aparece na barra. Clique nele para parar. Você também pode parar com `Alt + Print Screen` de novo, ou com a entrada _Stop Screenrecording_ em _Trigger > Capture > Screenrecord_, que só aparece enquanto algo está realmente gravando.

Parar faz um pouco de arrumação antes de entregar o arquivo: o primeiro quadro é cortado e, se houver áudio, ele é normalizado para -14 LUFS, com o estalo da captura do PipeWire bem no início silenciado. Depois aparece uma notificação com uma miniatura da gravação. Escolha _Open_ para tocar o arquivo no Omaview, ou _Cut_ para cortá-lo no Omacut.

### A sobreposição da webcam

Quando você grava com uma webcam, a câmera aparece como uma janela em retrato, fixada e recortada, no canto inferior direito do que você está gravando. Se ela estiver em cima de algo de que você precisa, redimensione na hora:

| Tecla de atalho | Função |
| ------ | -------- |
| `Super + Alt + [` | Deixar a sobreposição da webcam menor |
| `Super + Alt + ]` | Deixar a sobreposição da webcam maior |

São três tamanhos — pequeno, médio e grande — e as teclas de atalho alternam entre eles. O médio é o padrão. Eles são proporcionais à gravação, então a câmera ocupa a mesma parte do quadro quer você esteja gravando um monitor de 1080p ou um de 6K. E, se você gravou uma região em vez de uma tela inteira, a sobreposição se ancora no canto dessa região, e não no do monitor, então ela fica dentro da captura.

Você também pode chamá-la diretamente com `omarchy-capture-webcam-resize small`, ou `reset` para voltar ao médio.

## Texto, códigos QR e cores

`Super + Ctrl + Print Screen` seleciona uma região e faz OCR dela para a área de transferência. Isso está coberto direito em [Extração de Texto e Ditado](11-text-extraction-dictation.md).

_Trigger > Capture > QR Code_ faz o mesmo truque para códigos QR. Selecione a região com o código nela, e o valor decodificado vai para a área de transferência. Ele só procura códigos QR — conteúdo denso da tela tem o hábito de ser detectado como código de barras por engano fora isso. Vale saber: o valor decodificado vai para a área de transferência e para nenhum outro lugar. Ele não é impresso, não está na notificação e é marcado como sensível para não ficar no [histórico da área de transferência](08-unified-clipboard-history.md). Códigos QR costumam carregar segredos — a URI `otpauth://` por trás de um código de configuração de 2FA, por exemplo — e você não quer isso em um log. Colar continua funcionando normalmente.

`Super + Print Screen` (ou _Trigger > Capture > Color_) transforma o cursor em um conta-gotas. Clique em qualquer coisa na tela e a cor vai para a área de transferência. Pressione a tecla de atalho de novo para sair sem escolher.

## Transcodificação antes de compartilhar

Uma gravação de tela em 4K ou um HEIC bruto do seu celular costuma ser grande demais para simplesmente enviar. `Super + Ctrl + .` (ou _Trigger > Transcode_) resolve isso. Ele oferece um seletor de arquivos fuzzy em `~/Pictures` e `~/Videos`, e depois pergunta o formato e o tamanho.

Imagens vão para jpg ou png em alto, médio ou baixo, que limitam a largura a 3160, 2160 e 1080 pixels. Vídeos vão para mp4 ou um gif animado em 4k, 1080p ou 720p. O arquivo convertido é escrito ao lado do original, com a resolução no nome — `demo-1080p.mp4` — e o caminho é copiado para a área de transferência como uma URI de arquivo, então você pode colá-lo direto em um aplicativo que aceita arquivos soltos.

Funciona pelo terminal também, se você já sabe o que quer: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Também existe `omarchy transcode ascii`, que transforma uma imagem em arte ASCII — esse é mais para [branding](41-branding.md).

## Enviando para algum lugar

Depois que você tem o arquivo, `Super + Ctrl + S` abre o menu Share e o envia para outro dispositivo na sua rede via LocalSend. Veja [GUIs](22-guis.md) para isso.
