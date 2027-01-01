# Capturas de tela e gravação

Tudo o que você pode capturar da tela depende da tecla `Print Screen`. Uma tecla sozinha tira uma foto, e os modificadores fazem uma gravação, pegam uma cor ou o texto dentro de uma região. Se o seu teclado não tem uma tecla `Print Screen`, `Super + Ctrl + Alt + C` tira a mesma captura de tela, e `Super + Ctrl + C` abre todo o conjunto como um menu.

| Tecla de atalho | Função |
| ------ | -------- |
| `Print Screen` | Captura de tela |
| `Super + Ctrl + Alt + C` | Captura de tela |
| `Alt + Print Screen` | Gravação de tela (ou interrompe a que está em execução) |
| `Super + Shift + Ctrl + Alt + C` | Gravação de tela sem áudio, pulando o menu (pressione novamente para parar) |
| `Super + Print Screen` | Seletor de cores |
| `Super + Ctrl + Print Screen` | Extrair texto de uma região |
| `Super + Ctrl + C` | Menu de captura |
| `Super + Ctrl + .` | Transcodificar uma imagem ou vídeo |

## Capturas de tela

Pressione `Print Screen` (ou `Super + Ctrl + Alt + C`) e o Omasnap, a ferramenta de captura de tela do Omarchy, captura o monitor em foco antes que a sobreposição dele apareça, para que nada se desloque sob você enquanto você mira. Arraste para formar uma região livre, clique em uma janela para capturá-la ou clique em um espaço aberto para capturar o monitor inteiro. Pressione `S` antes de desenhar para capturar uma região com rolagem. Mudou de ideia? Pressione a mesma tecla novamente para fechar o Omasnap.

Depois que você seleciona uma área, o Omasnap salva a captura, copia para a área de transferência e mostra uma notificação com a miniatura dela, como faz uma gravação de tela salva. Escolha Abrir para ver a captura salva no seu visualizador de imagens, ou Editar para anotá-la.

O editor de anotações pode desenhar setas, linhas, formas, destaques, marcadores numerados, texto e ocultações seguras. Ele também pode recortar a imagem ou cortar um pedaço dela, extrair o texto dela e adicionar um fundo. No editor, pressione `Return` para copiar e salvar o PNG finalizado, `Ctrl + C` para copiá-lo sem salvar, ou `Ctrl + S` para salvá-lo sem copiar.

As capturas de tela salvas vão parar em `~/Pictures/Screenshots` por padrão, com um nome como `screenshot-2026-08-13_14-22-05-firefox.png`. Defina a variável de ambiente `OMASNAP_SCREENSHOT_DIR` para usar outro diretório. Veja [o FAQ](51-faq.md) para saber onde colocar variáveis de ambiente. O Omasnap cria o diretório quando salva a primeira captura. Defina `[output] autosave = false` em `~/.config/omasnap/omasnap.conf` para desativar o salvamento automático; as capturas passam então a ser apenas copiadas, e exibidas em uma prévia por 7 segundos que você pode manter na tela com o botão de fixar dela ou com `Ctrl + P`.

No terminal, `omarchy screenshot` abre a mesma sobreposição, e você pode escolher o modo inicial dela: `omarchy capture screenshot region`, `windows`, `fullscreen` ou `scroll`. Um segundo argumento, `copy` ou `save`, envia a captura direto para esse destino. Para editar antes da saída, use `omarchy screenshot --editor=overlay` para um editor em tela cheia ou `omarchy screenshot --editor=window` para uma janela separada.

### Controlando o seletor pelo teclado

Enquanto a seleção está aberta, você não precisa usar o mouse para nada:

| Tecla | Função |
| --- | -------- |
| `S` | Alternar o modo de região com rolagem |
| `Super + Arrow keys` | Mover-se entre janelas no modo Janela |
| `Return` | Capturar a janela destacada |
| `Ctrl + A` | Capturar o monitor em foco inteiro |
| `R` | Restaurar a última região desenhada nesta sessão |
| `Esc` | Fechar o Omasnap |

Esses atalhos só existem enquanto o Omasnap está aberto, então não podem entrar em conflito com nada na sua própria configuração.

## Gravação de tela

`Alt + Print Screen` abre _Trigger > Capture > Screenrecord_, que pergunta o que você quer na trilha sonora: nenhum áudio, áudio da área de trabalho, área de trabalho mais microfone ou área de trabalho mais microfone mais webcam. Essa última opção só aparece se você realmente tiver uma câmera conectada. Escolha uma e o seletor de gravação do Omarchy permite arrastar uma região ou clicar em uma janela ou monitor. Para pular o menu e gravar sem áudio na hora, pressione `Super + Shift + Ctrl + Alt + C`.

O resultado é um MP4 em `~/Videos`, com o nome `screenrecording-2026-08-13_14-22-05.mp4`. Defina `OMARCHY_SCREENRECORD_DIR` para mudar isso, mas note que, ao contrário do diretório de capturas de tela, este precisa já existir, ou a gravação se recusa a começar.

A gravação roda no gpu-screen-recorder, que codifica na GPU a 60fps e recorre à CPU se precisar. Qualquer coisa maior que 4K é gravada em 4K, para que o arquivo rode em qualquer lugar. Em GPUs que ele não suporta, como as do Apple Silicon, o Omarchy grava com o wf-recorder.

Enquanto você grava, um pequeno indicador aparece na barra superior. Clique nele para parar. Você também pode parar com `Alt + Print Screen` novamente, ou com a entrada _Stop Screenrecording_ em _Trigger > Capture > Screenrecord_, que só aparece enquanto algo está realmente gravando.

Ao parar, ele faz uma pequena arrumação antes de entregar o arquivo: o primeiro quadro é cortado e, se houver áudio, o volume dele é nivelado (para -14 LUFS) e o estalo bem no início é silenciado. Depois, aparece uma notificação com uma miniatura da gravação. Escolha _Open_ para reproduzir o arquivo no Omaview, ou _Cut_ para cortá-lo no Omacut.

### Teclas de atalho visíveis

Vai fazer um screencast? Ative _Trigger > Toggle > Visible Hotkeys On_ (ou rode `omarchy toggle visible-hotkeys`), e cada tecla de atalho que você pressionar aparece na tela como uma fileira de teclas. Só são mostradas combinações com `Super`, `Ctrl` ou `Alt`, nunca o que você digita, então uma senha não vai parar na gravação. _Visible Hotkeys Off_, no mesmo lugar, desativa de novo.

### A sobreposição da webcam

Quando você grava com uma webcam, a câmera aparece como uma janela de retrato fixada e recortada no canto inferior direito do que quer que você esteja gravando. Se ela estiver em cima de algo de que você precisa, redimensione na hora:

| Tecla de atalho | Função |
| ------ | -------- |
| `Super + Alt + [` | Deixar a sobreposição da webcam menor |
| `Super + Alt + ]` | Deixar a sobreposição da webcam maior |

Há três tamanhos (pequeno, médio e grande) e as teclas de atalho alternam entre eles. O médio é o padrão. Eles são proporcionais à gravação, então a câmera ocupa a mesma parcela do quadro quer você esteja gravando um monitor 1080p ou um de 6K. E se você gravou uma região em vez de uma tela inteira, a sobreposição se ancora no canto dessa região, e não no do monitor, então ela fica dentro da captura.

Você também pode chamar diretamente com `omarchy capture webcam resize small`, ou `reset` para voltar ao médio.

## Compartilhando sua tela em uma chamada

Quando você clica no botão de compartilhar em uma videochamada, seja no Google Meet, Zoom, Teams ou Slack no navegador ou como aplicativo web, o Omarchy abre o próprio seletor e pergunta o que o outro lado deve ver. Ele segue o seu tema e mostra uma prévia de cada opção.

1. Comece a compartilhar a partir da chamada, do mesmo jeito que faria em qualquer outro sistema.
2. Escolha o que compartilhar: uma das suas telas (é nessa aba que o seletor abre), uma única janela ou uma região que você arrasta para desenhar.
3. Clique na prévia. Um clique basta.

Pare de compartilhar a partir da própria chamada.

O mesmo seletor aparece para qualquer outro aplicativo que peça para capturar sua tela.

## Texto, códigos QR e cores

`Super + Ctrl + Print Screen` seleciona uma região e coloca o texto nela na área de transferência. Isso está explicado em [extração de texto](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ faz o mesmo truque com códigos QR. Selecione a região com o código nela, e o valor decodificado vai para a área de transferência. Ele procura apenas códigos QR, não outros códigos de barras.

O valor decodificado vai para a área de transferência e para nenhum outro lugar. Ele não é impresso, não está na notificação e não fica guardado no [histórico da área de transferência](11-unified-clipboard-history.md#clipboard-history). Códigos QR costumam carregar segredos, como o código de configuração da autenticação de dois fatores, e você não quer isso em um log. Colar continua funcionando normalmente.

`Super + Print Screen` (ou _Trigger > Capture > Color_) transforma o cursor em um conta-gotas. Clique em qualquer coisa na tela e a cor vai parar na área de transferência. Pressione a tecla de atalho novamente para desistir sem escolher nenhuma.

## Transcodificando antes de compartilhar

Uma gravação de tela em 4K ou um HEIC bruto do seu celular costuma ser grande demais para simplesmente enviar. `Super + Ctrl + .` (ou _Trigger > Transcode_) resolve isso. Ele oferece um seletor de arquivos com busca aproximada sobre `~/Pictures` e `~/Videos`, e depois pergunta o formato e o tamanho.

As imagens vão para jpg ou png em alto, médio ou baixo, o que limita a largura a 3160, 2160 e 1080 pixels. Os vídeos vão para mp4 ou um gif animado em 4k, 1080p ou 720p. O arquivo convertido é gravado ao lado do original, com a resolução no nome (`demo-1080p.mp4`), e o caminho é copiado para a área de transferência como um URI de arquivo, então você pode colá-lo diretamente em um aplicativo que aceita arquivos arrastados.

Também funciona no terminal, se você já sabe o que quer: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Também há o `omarchy transcode ascii`, que transforma uma imagem em arte ASCII. Esse serve principalmente para [identidade visual](42-branding.md).

### Ampliação e transcrição

Dois outros comandos usam [modelos locais](32-ai.md#local-models), então nada sai da sua máquina:

- `omarchy media upscale photo.png --5k` deixa uma imagem maior e a salva ao lado do original. Configure o modelo antes com `omarchy models use best upscale`.
- `omarchy media transcribe meeting.m4a` imprime o que é dito em uma gravação ou vídeo, e `omarchy media transcribe talk.mp4 -o talk.srt` cria legendas. Configure o modelo antes com `omarchy models use best voice`.

## Enviando para algum lugar

Quando tiver o arquivo, `Super + Ctrl + S` abre o menu Share e o envia para outro dispositivo na sua rede via LocalSend. Veja [LocalSend](20-guis.md#localsend) para isso.
