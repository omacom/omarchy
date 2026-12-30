# Fontes

O Omarchy usa uma única fonte monoespaçada para tudo: o terminal, a barra superior e qualquer outra coisa que peça uma. De fábrica, é a JetBrainsMono Nerd Font, exceto em uma instalação em chinês simplificado, que começa com a Maple Mono CN (veja abaixo).

![Neovim mostrando código Ruby na JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Mude isso em _Aparência > Fonte_ no menu do Omarchy (`Super + Space`).

Instale outras fontes de programação populares em _Aparência > Fonte > Instalar_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka e Maple Mono CN estão a um clique de distância. Elas vêm nas suas versões Nerd Font, que adicionam os glifos de ícones dos quais a barra superior e o terminal dependem. Instalar uma também muda todo o sistema para ela, e você pode voltar a qualquer momento em _Aparência > Fonte_.

## Chinês, japonês e coreano

O chinês, o japonês e o coreano compartilham muitos caracteres, mas desenham alguns deles de forma diferente, então o mesmo caractere parece certo para um leitor e estranho para outro. Escolher um desses idiomas em _Configuração > Região > Idioma_, ou o seu método de entrada, define as formas correspondentes para você.

Para escolher você mesmo, execute `omarchy font cjk` em um terminal com um destes:

| Argumento | Formas |
| --- | --- |
| `jp` | Japonês |
| `kr` | Coreano |
| `sc` | Chinês simplificado |
| `tc` | Chinês tradicional (Taiwan) |
| `hk` | Chinês tradicional (Hong Kong) |
| `default` | A escolha do sistema, que são as formas japonesas |

Duas coisas mantêm suas próprias formas, não importa o que você defina: o texto que uma página da web ou um documento marca com seu próprio idioma, e toda a área de trabalho enquanto o idioma dela for um desses três.

Para um terminal que mostra chinês, use a Maple Mono CN. Ela mesma desenha os caracteres Han, cada um com exatamente duas células de largura, no mesmo estilo das suas letras latinas e dos seus ícones. O Omarchy instalado em chinês simplificado já começa com ela, e mudar de idioma depois não altera a fonte.

A Maple Mono CN sempre desenha os caracteres Han nas formas da China continental. Então, onde quer que ela seja a sua fonte monoespaçada, o texto Han monoespaçado aparece do jeito dela, e nem a configuração de formas acima nem a marcação de idioma da própria página mudam isso. Essas só alcançam as outras fontes.
