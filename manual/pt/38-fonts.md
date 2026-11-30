# Tipos de letra

O Omarchy usa a JetBrainsMono Nerd Font como tipo de letra do terminal e do sistema por predefinição, exceto numa instalação para a China continental (a região `cn`), que começa com a Maple Mono CN (ver abaixo).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Pode alterar isto através do menu _Aparência > Fonte_ no menu do Omarchy (`Super + Space`). Isso define o tipo de letra monoespaçado em todo o lado: o terminal, a barra e tudo o resto que o solicite.

Pode instalar outros tipos de letra de programação populares através de _Instalar > Estilo > Fonte_ no menu do Omarchy: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka e Maple Mono CN estão todos a um clique de distância, nas respetivas versões Nerd Font, para que os glifos na barra e no terminal continuem a funcionar. Instalar um deles também muda todo o sistema para esse tipo de letra, e pode voltar a alterá-lo a qualquer momento em _Aparência > Fonte_.

## Chinês, japonês e coreano

O chinês, o japonês e o coreano partilham muitos caracteres, mas desenham alguns deles de forma diferente, pelo que o mesmo caracter pode parecer correto a um leitor e estranho a outro. Escolher um destes idiomas em _Configuração > Região > Idioma_, ou o respetivo método de introdução, define as formas correspondentes. Para as escolher manualmente, execute `omarchy font cjk jp`, `kr`, `sc`, `tc` (Taiwan) ou `hk` (Hong Kong) num terminal; `omarchy font cjk default` repõe a escolha do sistema, que são as formas japonesas. O texto que uma página web ou um documento marca com o seu próprio idioma, e todo o ambiente de trabalho enquanto estiver num destes idiomas, mantém as formas desse idioma.

Para um terminal que apresenta chinês, a Maple Mono CN desenha os caracteres Han por si própria, cada um com exatamente duas células de largura, no mesmo estilo das suas letras latinas e dos seus ícones. Uma instalação para a China continental começa com este tipo de letra. Como desenha os caracteres Han por si própria, nas formas da China continental, a definição de formas acima e o idioma com que uma página ou um documento marca o seu texto só afetam os tipos de letra de recurso: onde quer que a Maple Mono seja o tipo de letra monoespaçado, os caracteres Han no texto monoespaçado são desenhados à sua maneira.
