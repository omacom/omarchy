# Capturas de ecrã e gravação

Tudo o que pode capturar do ecrã depende da tecla `Print Screen`. Uma tecla por si só tira uma fotografia, e os modificadores fazem uma gravação, uma cor, ou o texto dentro de uma região. Se o seu teclado não tiver uma tecla `Print Screen`, `Super + Ctrl + Alt + C` faz a mesma captura de ecrã, e `Super + Ctrl + C` abre todo o conjunto como um menu.

| Tecla de atalho | Função |
| ------ | -------- |
| `Print Screen` | Captura de ecrã |
| `Super + Ctrl + Alt + C` | Captura de ecrã |
| `Alt + Print Screen` | Gravação de ecrã (ou parar a que está a decorrer) |
| `Super + Shift + Ctrl + Alt + C` | Gravação de ecrã sem áudio, ignorando o menu (prima novamente para parar) |
| `Super + Print Screen` | Seletor de cor |
| `Super + Ctrl + Print Screen` | Extrair texto de uma região |
| `Super + Ctrl + C` | Menu de captura |
| `Super + Ctrl + .` | Transcodificar uma imagem ou um vídeo |

## Capturas de ecrã

Prima `Print Screen` (ou `Super + Ctrl + Alt + C`) e o Omasnap, a ferramenta de capturas de ecrã do Omarchy, captura o monitor focado antes de a sua sobreposição aparecer, para que nada se desloque por baixo de si enquanto aponta. Arraste uma região livre, clique numa janela para a capturar, ou clique num espaço aberto para capturar o monitor inteiro. Prima `S` antes de desenhar para capturar uma região com deslocamento. Mudou de ideias? Prima a mesma tecla novamente para fechar o Omasnap.

Depois de selecionar uma área, o Omasnap guarda a captura, copia-a para a área de transferência e mostra uma notificação com a sua miniatura, tal como acontece com uma gravação de ecrã guardada. Escolha Abrir para ver a captura guardada no seu visualizador de imagens, ou Editar para a anotar.

O editor de anotações pode desenhar setas, linhas, formas, destaques, marcadores numerados, texto e redações seguras. Também pode recortar ou cortar parte da imagem, extrair o seu texto e adicionar um fundo. No editor, prima `Return` para copiar e guardar o PNG finalizado, `Ctrl + C` para o copiar sem guardar, ou `Ctrl + S` para o guardar sem copiar.

As capturas de ecrã guardadas vão parar a `~/Pictures/Screenshots` por predefinição, com um nome como `screenshot-2026-08-13_14-22-05-firefox.png`. Defina a variável de ambiente `OMASNAP_SCREENSHOT_DIR` para utilizar outro diretório. Consulte [as FAQ](51-faq.md) para saber onde colocar as variáveis de ambiente. O Omasnap cria o diretório quando guarda a primeira captura. Defina `[output] autosave = false` em `~/.config/omasnap/omasnap.conf` para desativar a gravação automática; as capturas passam então apenas a ser copiadas e mostradas numa pré-visualização durante 7 segundos que pode manter no ecrã com o seu botão de fixar ou com `Ctrl + P`.

A partir do terminal, `omarchy screenshot` abre a mesma sobreposição, e pode escolher o seu modo inicial: `omarchy capture screenshot region`, `windows`, `fullscreen` ou `scroll`. Um segundo argumento de `copy` ou `save` envia a captura diretamente para esse destino. Para editar antes da saída, utilize `omarchy screenshot --editor=overlay` para um editor em ecrã inteiro ou `omarchy screenshot --editor=window` para uma janela separada.

### Controlar o seletor a partir do teclado

Enquanto a seleção estiver ativa, não tem de utilizar o rato de todo:

| Tecla | Função |
| --- | -------- |
| `S` | Alternar o modo de região com deslocamento |
| `Super + Arrow keys` | Mover-se entre janelas no modo Janela |
| `Return` | Capturar a janela destacada |
| `Ctrl + A` | Capturar o monitor focado inteiro |
| `R` | Repor a última região desenhada nesta sessão |
| `Esc` | Fechar o Omasnap |

Estas combinações só existem enquanto o Omasnap está aberto, pelo que não podem entrar em conflito com nada na sua própria configuração.

## Gravação de ecrã

`Alt + Print Screen` abre _Trigger > Capture > Screenrecord_, que pergunta o que pretende na banda sonora: sem áudio, áudio do ambiente de trabalho, ambiente de trabalho mais microfone, ou ambiente de trabalho mais microfone mais webcam. Esta última opção só aparece se tiver mesmo uma câmara ligada. Escolha uma e o seletor de gravação do Omarchy permite-lhe arrastar uma região ou clicar numa janela ou num monitor. Para ignorar o menu e gravar sem áudio de imediato, prima `Super + Shift + Ctrl + Alt + C`.

O resultado é um MP4 em `~/Videos`, com o nome `screenrecording-2026-08-13_14-22-05.mp4`. Defina `OMARCHY_SCREENRECORD_DIR` para alterar isso, mas note que, ao contrário do diretório das capturas de ecrã, este tem de já existir, ou a gravação recusa-se a começar.

A gravação funciona com o gpu-screen-recorder, que codifica na GPU a 60fps e recorre à CPU se tiver de o fazer. Tudo o que for maior do que 4K é gravado em 4K, para que o ficheiro seja reproduzido em todo o lado. Nas GPU que não suporta, como as da Apple Silicon, o Omarchy grava com o wf-recorder.

Enquanto está a gravar, aparece um pequeno indicador na barra superior. Clique nele para parar. Também pode parar novamente com `Alt + Print Screen`, ou com a entrada _Stop Screenrecording_ em _Trigger > Capture > Screenrecord_, que só aparece enquanto algo está mesmo a gravar.

Parar faz uma pequena limpeza antes de lhe entregar o ficheiro: o primeiro fotograma é cortado e, se houver áudio, a sua intensidade é uniformizada (para -14 LUFS) e o estalido mesmo no início é silenciado. Depois aparece uma notificação com uma miniatura da gravação. Escolha _Open_ para reproduzir o ficheiro no Omaview, ou _Cut_ para o cortar no Omacut.

### A sobreposição da webcam

Quando grava com uma webcam, a câmara aparece como uma janela de retrato fixada e recortada no canto inferior direito daquilo que está a gravar. Se estiver por cima de algo de que precisa, redimensione-a em tempo real:

| Tecla de atalho | Função |
| ------ | -------- |
| `Super + Alt + [` | Tornar a sobreposição da webcam mais pequena |
| `Super + Alt + ]` | Tornar a sobreposição da webcam maior |

Existem três tamanhos (pequeno, médio e grande) e as teclas de atalho alternam entre eles. O médio é a predefinição. São proporcionais à gravação, pelo que a câmara ocupa a mesma parte do fotograma quer esteja a gravar um monitor de 1080p ou um de 6K. E se tiver gravado uma região em vez de um ecrã inteiro, a sobreposição fica ancorada ao canto dessa região e não ao do monitor, para se manter dentro da captura.

Também pode chamá-la diretamente com `omarchy capture webcam resize small`, ou `reset` para voltar ao médio.

## Partilhar o seu ecrã numa chamada

Quando prime o botão de partilha numa chamada de vídeo, quer seja no Google Meet, Zoom, Teams ou Slack no browser ou como aplicação Web, o Omarchy abre o seu próprio seletor e pergunta o que o outro lado deve ver. Segue o seu tema e mostra uma pré-visualização de cada escolha.

1. Comece a partilhar a partir da chamada, da mesma forma que faria em qualquer outro sistema.
2. Escolha o que partilhar: um dos seus ecrãs (é nesse separador que o seletor abre), uma única janela, ou uma região que arrasta.
3. Clique na pré-visualização. Um clique chega.

Pare a partilha a partir da própria chamada.

O mesmo seletor aparece para qualquer outra aplicação que peça para capturar o seu ecrã.

## Texto, códigos QR e cores

`Super + Ctrl + Print Screen` seleciona uma região e coloca o texto nela na área de transferência. Isso está explicado em [extração de texto](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ faz o mesmo truque para códigos QR. Selecione a região com o código e o valor descodificado vai para a área de transferência. Só procura códigos QR, não outros códigos de barras.

O valor descodificado vai para a área de transferência e para mais lado nenhum. Não é impresso, não está na notificação e não fica guardado no [histórico da área de transferência](11-unified-clipboard-history.md#clipboard-history). Os códigos QR transportam frequentemente segredos, como o código de configuração da autenticação de dois fatores, e não quer isso num registo. Colar continua a funcionar bem.

`Super + Print Screen` (ou _Trigger > Capture > Color_) transforma o cursor num conta-gotas. Clique em qualquer coisa no ecrã e a cor vai parar à área de transferência. Prima a tecla de atalho novamente para sair sem escolher.

## Transcodificar antes de partilhar

Uma gravação de ecrã em 4K ou um HEIC em bruto do seu telemóvel são muitas vezes demasiado grandes para simplesmente enviar. `Super + Ctrl + .` (ou _Trigger > Transcode_) resolve isso. Oferece-lhe um seletor de ficheiros com pesquisa aproximada sobre `~/Pictures` e `~/Videos`, e depois pede um formato e um tamanho.

As imagens vão para jpg ou png em alto, médio ou baixo, o que limita a largura a 3160, 2160 e 1080 píxeis. Os vídeos vão para mp4 ou um gif animado em 4k, 1080p ou 720p. O ficheiro convertido é escrito ao lado do original com a resolução no nome (`demo-1080p.mp4`), e o caminho é copiado para a área de transferência como um URI de ficheiro, para que possa colá-lo diretamente numa aplicação que aceite ficheiros largados.

Também funciona a partir do terminal, se já souber o que pretende: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Também existe `omarchy transcode ascii`, que transforma uma imagem em arte ASCII. Esse serve sobretudo para [branding](42-branding.md).

## Enviar para algum lado

Quando tiver o ficheiro, `Super + Ctrl + S` abre o menu Partilhar e envia-o para outro dispositivo na sua rede através do LocalSend. Consulte [LocalSend](20-guis.md#localsend) para isso.
