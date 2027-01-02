# Fontes

O Omarchy usa uma única fonte monoespaçada para tudo: o terminal, a barra superior e qualquer outra coisa que peça uma. Por padrão, essa fonte é a JetBrainsMono Nerd Font, exceto em uma instalação em chinês simplificado, que começa com a Maple Mono CN (veja abaixo).

![Neovim exibindo código Ruby na JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Altere-a em _Aparência > Fonte_ no menu do Omarchy (`Super + Space`).

A lista também tem outras fontes de programação populares: Cascadia Mono (como CaskaydiaMono), Meslo LG Mono, Fira Code, Victor Mono, Bitstream Vera Mono (como BitstromWera), Iosevka e Maple Mono CN. Escolha uma que você ainda não tem, e o Omarchy a baixa antes de mudar para ela. Elas vêm em suas versões Nerd Font, que adicionam os glifos de ícones dos quais a barra superior e o terminal dependem.

## Chinês, japonês e coreano

Chinês, japonês e coreano compartilham muitos caracteres, mas desenham alguns deles de forma diferente, então o mesmo caractere parece certo para um leitor e estranho para outro. Escolher um desses idiomas em _Configuração > Região > Idioma_, ou o seu método de entrada, define para você as formas correspondentes.

Para escolhê-las você mesmo, execute `omarchy font cjk` em um terminal com um destes:

| Argumento | Formas |
| --- | --- |
| `jp` | Japonês |
| `kr` | Coreano |
| `sc` | Chinês simplificado |
| `tc` | Chinês tradicional (Taiwan) |
| `hk` | Chinês tradicional (Hong Kong) |
| `default` | A escolha do sistema, que são as formas japonesas |

Duas coisas mantêm as suas próprias formas independentemente do que você definir: o texto que uma página da web ou documento marca com o seu próprio idioma e toda a área de trabalho enquanto o idioma dela for um desses três.

Para um terminal que exibe chinês, use a Maple Mono CN. Ela mesma desenha os caracteres Han, cada um com exatamente duas células de largura, no mesmo estilo das suas letras latinas e ícones. O Omarchy instalado em chinês simplificado começa com ela, e mudar o idioma depois não altera a fonte.

A Maple Mono CN sempre desenha os caracteres Han nas formas da China continental. Então, onde quer que ela seja a sua fonte monoespaçada, o texto Han monoespaçado fica do jeito dela, e nem a configuração de formas acima nem a etiqueta de idioma da própria página mudam isso. Essas só afetam as outras fontes.
