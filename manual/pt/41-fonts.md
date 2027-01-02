# Tipos de letra

O Omarchy utiliza um único tipo de letra monoespaçado para tudo: o terminal, a barra superior e tudo o resto que peça um. Por predefinição, é o JetBrainsMono Nerd Font, exceto numa instalação em chinês simplificado, que começa com o Maple Mono CN (ver abaixo).

![Neovim a mostrar código Ruby em JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Altere-o em _Aparência > Tipo de letra_ no menu do Omarchy (`Super + Space`).

A lista também inclui outros tipos de letra de programação populares: Cascadia Mono (como CaskaydiaMono), Meslo LG Mono, Fira Code, Victor Mono, Bitstream Vera Mono (como BitstromWera), Iosevka e Maple Mono CN. Escolha um que ainda não tenha e o Omarchy descarrega-o antes de mudar para ele. Vêm nas suas versões Nerd Font, que acrescentam os glifos de ícones de que a barra superior e o terminal dependem.

## Chinês, japonês e coreano

O chinês, o japonês e o coreano partilham muitos caracteres, mas desenham alguns deles de forma diferente, por isso o mesmo carácter parece certo a um leitor e estranho a outro. Escolher um destes idiomas em _Configuração > Região > Idioma_, ou o respetivo método de introdução, define as formas correspondentes por si.

Para as escolher você mesmo, execute `omarchy font cjk` num terminal com um destes:

| Argumento | Formas |
| --- | --- |
| `jp` | Japonesas |
| `kr` | Coreanas |
| `sc` | Chinês simplificado |
| `tc` | Chinês tradicional (Taiwan) |
| `hk` | Chinês tradicional (Hong Kong) |
| `default` | A escolha do sistema, que são as formas japonesas |

Duas coisas mantêm as suas próprias formas, independentemente do que definir: o texto que uma página web ou um documento marca com o seu próprio idioma e todo o ambiente de trabalho enquanto o seu idioma for um destes três.

Para um terminal que mostre chinês, utilize o Maple Mono CN. Este desenha os próprios caracteres Han, cada um com exatamente duas células de largura, no mesmo estilo das suas letras latinas e dos seus ícones. O Omarchy instalado em chinês simplificado começa com ele e mudar de idioma mais tarde não altera o tipo de letra.

O Maple Mono CN desenha sempre os caracteres Han nas formas da China continental. Por isso, onde quer que seja o seu tipo de letra monoespaçado, o texto Han monoespaçado surge à sua maneira, e nem a definição das formas acima nem a etiqueta de idioma da própria página alteram isso. Essas só afetam os outros tipos de letra.
