# Fontes

O Omarchy utiliza a JetBrainsMono Nerd Font como fonte do terminal e do sistema por omissão, exceto numa instalação em chinês simplificado, que arranca com a Maple Mono CN (ver abaixo).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Pode alterar isto através do menu _Aspeto > Fonte_ no menu do Omarchy (`Super + Space`). Isso define a fonte monoespaçada em todo o lado: no terminal, na barra e em tudo o resto que a peça.

Pode instalar outras fontes de programação populares através de _Instalar > Estilo > Fonte_ no menu do Omarchy: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka e Maple Mono CN estão todas a um clique de distância, nas respetivas versões Nerd Font, para que os glifos na barra e no terminal continuem a funcionar. Instalar uma também muda todo o sistema para ela, e pode voltar atrás a qualquer momento em _Aspeto > Fonte_.

## Chinês, japonês e coreano

O chinês, o japonês e o coreano partilham muitos caracteres, mas desenham alguns deles de forma diferente, por isso o mesmo carácter parece certo a um leitor e estranho a outro. Escolher um destes idiomas em _Configuração > Região > Idioma_, ou o respetivo método de introdução, define as formas correspondentes. Para as escolher por si próprio, execute `omarchy font cjk jp`, `kr`, `sc`, `tc` (Taiwan), ou `hk` (Hong Kong) num terminal; `omarchy font cjk default` volta à escolha do sistema, que são as formas japonesas. O texto que uma página web ou um documento marca com o seu próprio idioma, e todo o ambiente de trabalho enquanto estiver num destes idiomas, mantêm as formas desse idioma.

Para um terminal que mostra chinês, a Maple Mono CN desenha ela própria os caracteres Han, cada um com exatamente duas células de largura, no mesmo estilo das suas letras latinas e ícones. O Omarchy instalado em chinês simplificado arranca com ela; mudar de idioma mais tarde não altera a fonte. Como desenha o Han ela própria, nas formas da China continental, a definição de formas acima, e o idioma com que uma página ou um documento etiqueta o seu texto, só alcançam as fontes de recurso: onde quer que a Maple Mono seja a fonte monoespaçada, o Han em texto monoespaçado é desenhado à sua maneira.
