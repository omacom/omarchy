# Planos de fundo

Todo tema vem com seu próprio conjunto de planos de fundo. Pressione `Super + Ctrl + W` para escolher entre os do seu tema atual. Um tema sem planos de fundo próprios ganha um desenhado a partir das suas cores: o logotipo do Omarchy na cor de destaque do tema sobre a cor de fundo dele.

## Adicionando os seus

Os planos de fundo extras são mantidos por tema, então um que você adiciona aparece apenas com o tema ao qual você o adicionou. Para adicionar um:

1. Vá para _Aparência > Plano de fundo > Instalar_ no menu do Omarchy (`Super + Space`). Isso abre a pasta onde os planos de fundo do seu tema atual são armazenados.
2. Pressione `Super + Shift + F` para abrir outro gerenciador de arquivos, encontre seu plano de fundo e copie-o para lá.
3. Pressione `Super + Ctrl + W`, e ele estará incluído nas opções.

Adicionar um seu a um tema que não tinha nenhum substitui o plano de fundo com o logotipo desenhado.

Você pode encontrar uma coleção enorme de planos de fundo legais e selecionados em [dharmx/walls](https://github.com/dharmx/walls).

## Planos de fundo em vídeo

Os planos de fundo também podem ser vídeos, além de imagens estáticas. Coloque um arquivo `mp4`, `m4v`, `mov`, `webm`, `mkv` ou `avi` na mesma pasta e ele aparece junto com as imagens.

Os vídeos são reproduzidos pelo mecanismo de papel de parede OWE. Ele decodifica o vídeo uma vez para todos os monitores, reproduz o som pela saída de áudio padrão e interrompe a reprodução sempre que nada consegue vê-lo. Um papel de parede em vídeo ainda consome muito mais energia do que um estático.

A tela de bloqueio mostra um quadro estático de um plano de fundo em vídeo, da mesma forma que mostra um quadro estático de um GIF animado.

## Introduções e loops

Um tema pode dar a um plano de fundo estático dois tipos de vídeo complementar. Nenhum dos dois aparece no seletor de planos de fundo.

| | Introdução | Loop |
| --- | --- | --- |
| O que é | Um vídeo curto que é reproduzido uma vez e depois volta para a imagem estática | Uma versão silenciosa da mesma imagem que continua se movendo, mostrada no lugar da imagem estática |
| Arquivo para `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Quando é reproduzido | Na inicialização, ao trocar para um tema com esse plano de fundo selecionado e ao escolher esse plano de fundo. Não ao atualizar um tema. | O tempo todo, depois da introdução, se houver uma. Na bateria, a imagem estática aparece no lugar, e o loop volta assim que você conecta na tomada. |

Escolher _Aparência > Animações desativadas_ desativa tanto as introduções quanto os loops, e o Omarchy faz isso por padrão em uma máquina virtual. Para desativar apenas as introduções, execute `omarchy theme bg intro toggle`.
