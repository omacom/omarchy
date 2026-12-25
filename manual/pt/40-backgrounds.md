# Fundos

Todos os temas trazem o seu próprio conjunto de fundos. Prima `Super + Ctrl + W` para escolher entre os do seu tema atual. Um tema sem fundos próprios recebe um desenhado a partir das suas cores: o logótipo do Omarchy na cor de destaque do tema sobre a sua cor de fundo.

## Adicionar os seus próprios

Os fundos extra são guardados por tema, por isso um que adicione aparece apenas com o tema ao qual o adicionou. Para adicionar um:

1. Vá a _Aspeto > Fundo > Instalar_ no menu Omarchy (`Super + Space`). Isto abre a pasta onde estão guardados os fundos do seu tema atual.
2. Prima `Super + Shift + F` para abrir outro gestor de ficheiros, encontre o seu fundo e copie-o para essa pasta.
3. Prima `Super + Ctrl + W`, e ele passa a estar incluído nas opções.

Adicionar um dos seus a um tema que não tinha nenhum substitui o fundo com o logótipo desenhado.

Pode encontrar uma enorme coleção de fundos fixes, cuidadosamente selecionados, em [dharmx/walls](https://github.com/dharmx/walls).

## Fundos em vídeo

Os fundos podem ser vídeos, além de imagens fixas. Deixe um ficheiro `mp4`, `m4v`, `mov`, `webm`, `mkv` ou `avi` na mesma pasta e ele aparece junto às imagens.

Os vídeos são reproduzidos pelo motor de fundos de ecrã OWE. Ele descodifica o vídeo uma vez para todos os monitores, reproduz o respetivo som através da saída de áudio predefinida e interrompe a reprodução sempre que nada o consegue ver. Um fundo de ecrã em vídeo continua a custar muito mais energia do que um fixo.

O ecrã de bloqueio mostra uma imagem fixa de um fundo em vídeo, da mesma forma que mostra uma imagem fixa de um GIF animado.

## Introduções e ciclos

Um tema pode dar a um fundo fixo dois tipos de vídeo acompanhante. Nenhum deles aparece no seletor de fundos.

| | Introdução | Ciclo |
| --- | --- | --- |
| O que é | Um vídeo curto que é reproduzido uma vez e depois regressa à imagem fixa | Uma versão tranquila da mesma imagem que continua a mover-se, mostrada no lugar da imagem fixa |
| Ficheiro para `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Quando é reproduzido | No arranque, ao mudar para um tema com esse fundo selecionado e ao escolher esse fundo. Não ao atualizar um tema. | Sempre, depois da introdução, se existir uma. Com bateria, a imagem fixa é mostrada em seu lugar, e o ciclo regressa assim que o ligar à corrente. |

Escolher _Aspeto > Animações Desligadas_ desativa tanto as introduções como os ciclos, e o Omarchy faz isto por predefinição numa máquina virtual. Para desativar apenas as introduções, execute `omarchy theme bg intro toggle`.
