# Fundos

Cada tema inclui o seu próprio conjunto de fundos. Prima `Super + Ctrl + W` para escolher entre os do seu tema atual. Um tema sem fundos próprios recebe um desenhado a partir das suas cores: o logótipo do Omarchy na cor de destaque do tema sobre a sua cor de fundo.

## Adicionar os seus próprios

Os fundos extra são guardados por tema, por isso um que adicione só aparece com o tema ao qual o adicionou. Para adicionar um:

1. Vá a _Install > Style > Background_ no menu do Omarchy (`Super + Space`). Isso abre a pasta onde estão guardados os fundos do seu tema atual.
2. Prima `Super + Shift + F` para abrir outro gestor de ficheiros, encontre o seu fundo e copie-o para lá.
3. Prima `Super + Ctrl + W`, e ele passa a estar incluído nas opções.

Adicionar um fundo seu a um tema que não tinha nenhum substitui o fundo com o logótipo desenhado.

Pode encontrar uma enorme coleção de fundos fixes e selecionados em [dharmx/walls](https://github.com/dharmx/walls).

## Fundos em vídeo

Os fundos também podem ser vídeos, para além de imagens fixas. Deixe um ficheiro `mp4`, `m4v`, `mov`, `webm`, `mkv` ou `avi` na mesma pasta e ele aparece ao lado das imagens.

Os vídeos são reproduzidos pelo motor de wallpaper OWE. Ele descodifica o vídeo uma vez para todos os monitores, reproduz o som através da saída de áudio predefinida e interrompe a reprodução sempre que nada o consegue ver. Um wallpaper em vídeo continua a consumir muito mais energia do que um fixo.

O ecrã de bloqueio mostra um fotograma fixo de um fundo em vídeo, da mesma forma que mostra um fotograma fixo de um GIF animado.

## Intros e loops

Um tema pode dar a um fundo fixo dois tipos de vídeo complementar. Nenhum deles aparece no seletor de fundos.

| | Intro | Loop |
| --- | --- | --- |
| O que é | Um vídeo curto que é reproduzido uma vez e depois volta à imagem fixa | Uma versão tranquila da mesma imagem que continua a mover-se, mostrada no lugar da imagem fixa |
| Ficheiro para `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Quando é reproduzido | No arranque, ao mudar para um tema com esse fundo selecionado e ao escolher esse fundo. Não ao atualizar um tema. | O tempo todo, depois da intro, se existir uma. Com bateria, é mostrada a imagem fixa, e o loop regressa assim que ligar à corrente. |

Escolher _Appearance > Animations Off_ desliga tanto as intros como os loops, e o Omarchy faz isto por predefinição numa máquina virtual. Para desligar apenas as intros, execute `omarchy theme bg intro toggle`.
