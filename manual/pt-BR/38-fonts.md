# Fontes

O Omarchy usa a JetBrainsMono Nerd Font como fonte do terminal e do sistema por padrão, exceto em uma instalação em chinês simplificado, que começa com a Maple Mono CN (veja abaixo).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Você pode alterar isso pelo menu _Aparência > Fonte_ no menu do Omarchy (`Super + Space`). Isso define a fonte monoespaçada em todo lugar: no terminal, na barra e em qualquer outra coisa que a solicite.

Você pode instalar outras fontes de programação populares via _Instalar > Estilo > Fonte_ no menu do Omarchy: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka e Maple Mono CN estão todas a um clique de distância, em suas versões Nerd Font para que os glifos na barra e no terminal continuem funcionando. Instalar uma também muda todo o sistema para ela, e você pode voltar a qualquer momento em _Aparência > Fonte_.

## Chinês, japonês e coreano

Chinês, japonês e coreano compartilham muitos caracteres, mas desenham alguns deles de forma diferente, então o mesmo caractere parece correto para um leitor e estranho para outro. Escolher um desses idiomas em _Configuração > Região > Idioma_, ou o seu método de entrada, define as formas correspondentes. Para escolhê-las você mesmo, execute `omarchy font cjk jp`, `kr`, `sc`, `tc` (Taiwan) ou `hk` (Hong Kong) em um terminal; `omarchy font cjk default` volta à escolha do sistema, que são as formas japonesas. O texto que uma página da web ou documento marca com seu próprio idioma, e toda a área de trabalho enquanto está em um desses idiomas, mantém as formas desse idioma.

Para um terminal que exibe chinês, a Maple Mono CN desenha os caracteres Han por conta própria, cada um com exatamente duas células de largura, no mesmo estilo das suas letras latinas e ícones. O Omarchy instalado em chinês simplificado começa com ela; trocar de idioma depois não altera a fonte. Como ela desenha os Han por conta própria, nas formas da China continental, a configuração de formas acima, e o idioma com que uma página ou documento marca o seu texto, alcançam apenas as fontes de fallback: onde quer que a Maple Mono seja a fonte monoespaçada, os Han em texto monoespaçado são desenhados do jeito dela.
