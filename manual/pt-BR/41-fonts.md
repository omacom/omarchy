# Fontes

O Omarchy usa uma única fonte monoespaçada para tudo: o terminal, a barra superior e qualquer outra coisa que peça uma. Por padrão, é a JetBrainsMono Nerd Font, exceto em uma instalação em chinês simplificado, que começa com a Maple Mono CN (veja abaixo).

![Neovim mostrando código Ruby na JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Altere em _Aparência > Fonte_ no menu do Omarchy (`Super + Space`).

Instale outras fontes de programação populares em _Instalar > Estilo > Fonte_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka e Maple Mono CN estão a um clique de distância. Elas vêm em suas versões Nerd Font, que adicionam os glifos de ícones dos quais a barra superior e o terminal dependem. Instalar uma também muda todo o sistema para ela, e você pode voltar a qualquer momento em _Aparência > Fonte_.

## Chinês, japonês e coreano

Chinês, japonês e coreano compartilham muitos caracteres, mas desenham alguns deles de forma diferente, então o mesmo caractere parece certo para um leitor e estranho para outro. Escolher um desses idiomas em _Configuração > Região > Idioma_, ou seu método de entrada, define as formas correspondentes para você.

Para escolhê-las você mesmo, execute `omarchy font cjk` em um terminal com um destes:

| Argumento | Formas |
| --- | --- |
| `jp` | japonesas |
| `kr` | coreanas |
| `sc` | chinês simplificado |
| `tc` | chinês tradicional (Taiwan) |
| `hk` | chinês tradicional (Hong Kong) |
| `default` | A escolha do sistema, que são as formas japonesas |

Duas coisas mantêm suas próprias formas independentemente do que você definir: o texto que uma página da web ou um documento marca com seu próprio idioma, e toda a área de trabalho enquanto seu idioma for um desses três.

Para um terminal que mostra chinês, use a Maple Mono CN. Ela mesma desenha os caracteres Han, cada um com exatamente duas células de largura, no mesmo estilo de suas letras latinas e ícones. O Omarchy instalado em chinês simplificado já começa com ela, e mudar o idioma depois não altera a fonte.

A Maple Mono CN sempre desenha os caracteres Han nas formas da China continental. Então, onde quer que ela seja sua fonte monoespaçada, o texto Han monoespaçado fica do jeito dela, e nem a configuração de formas acima nem a marcação de idioma da própria página mudam isso. Essas só alcançam as outras fontes.
