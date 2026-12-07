# Fontes

O Omarchy utiliza uma única fonte monoespaçada para tudo: o terminal, a barra superior e qualquer outra coisa que peça uma. De origem, é a JetBrainsMono Nerd Font, exceto numa instalação em chinês simplificado, que começa com a Maple Mono CN (ver abaixo).

![Neovim a mostrar código Ruby em JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Altere-a em _Aparência > Fonte_ no menu do Omarchy (`Super + Space`).

Instale outras fontes de programação populares através de _Instalar > Estilo > Fonte_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka e Maple Mono CN estão todas a um clique de distância. Vêm nas suas versões Nerd Font, que adicionam os glifos de ícones de que a barra superior e o terminal dependem. Instalar uma também muda todo o sistema para ela, e pode voltar atrás a qualquer momento em _Aparência > Fonte_.

## Chinês, japonês e coreano

O chinês, o japonês e o coreano partilham muitos caracteres, mas desenham alguns deles de forma diferente, por isso o mesmo carácter parece certo a um leitor e estranho a outro. Escolher uma destas línguas em _Configuração > Região > Língua_, ou o seu método de introdução, define as formas correspondentes por si.

Para as escolher você mesmo, execute `omarchy font cjk` num terminal com um destes:

| Argumento | Formas |
| --- | --- |
| `jp` | Japonês |
| `kr` | Coreano |
| `sc` | Chinês simplificado |
| `tc` | Chinês tradicional (Taiwan) |
| `hk` | Chinês tradicional (Hong Kong) |
| `default` | A escolha do sistema, que são as formas japonesas |

Duas coisas mantêm as suas próprias formas, independentemente do que definir: o texto que uma página web ou um documento marca com a sua própria língua e todo o ambiente de trabalho enquanto a sua língua for uma destas três.

Para um terminal que mostra chinês, utilize a Maple Mono CN. Desenha os caracteres Han por si própria, cada um com exatamente duas células de largura, no mesmo estilo das suas letras latinas e dos seus ícones. O Omarchy instalado em chinês simplificado começa com ela, e mudar de língua mais tarde não altera a fonte.

A Maple Mono CN desenha sempre os caracteres Han nas formas da China continental. Por isso, onde quer que seja a sua fonte monoespaçada, o texto Han monoespaçado aparece à sua maneira, e nem a definição de formas acima nem a etiqueta de língua da própria página alteram isso. Essas só afetam as outras fontes.
