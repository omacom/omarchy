# Fonts

Omarchy utilitza una sola font monoespai per a tot: el terminal, la barra superior i qualsevol altra cosa que en demani una. De fàbrica és JetBrainsMono Nerd Font, excepte en una instal·lació en xinès simplificat, que comença amb Maple Mono CN (vegeu més avall).

![Neovim que mostra codi Ruby amb JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Canvia-la a _Aparença > Font_ al menú d'Omarchy (`Super + Space`).

Instal·la altres fonts de programació populars mitjançant _Aparença > Font > Instal·la_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka i Maple Mono CN són a un sol clic. Venen en les seves versions Nerd Font, que afegeixen els glifs d'icones dels quals depenen la barra superior i el terminal. Instal·lar-ne una també hi canvia tot el sistema, i pots tornar enrere en qualsevol moment a _Aparença > Font_.

## Xinès, japonès i coreà

El xinès, el japonès i el coreà comparteixen molts caràcters, però en dibuixen alguns de manera diferent, de manera que el mateix caràcter sembla correcte a un lector i estrany a un altre. Si tries una d'aquestes llengües a _Configuració > Regió > Llengua_, o el seu mètode d'entrada, s'estableixen les formes corresponents per a tu.

Per triar-les tu mateix, executa `omarchy font cjk` en un terminal amb un d'aquests:

| Argument | Formes |
| --- | --- |
| `jp` | Japonès |
| `kr` | Coreà |
| `sc` | Xinès simplificat |
| `tc` | Xinès tradicional (Taiwan) |
| `hk` | Xinès tradicional (Hong Kong) |
| `default` | L'elecció del sistema, que són les formes japoneses |

Dues coses conserven les seves pròpies formes sigui el que sigui el que configuris: el text que una pàgina web o un document marca amb la seva pròpia llengua, i tot l'escriptori mentre la seva llengua sigui una d'aquestes tres.

Per a un terminal que mostri xinès, utilitza Maple Mono CN. Dibuixa els caràcters Han per si mateixa, cadascun d'exactament dues cel·les d'amplada, amb el mateix estil que les seves lletres llatines i icones. Omarchy instal·lat en xinès simplificat comença amb ella, i canviar de llengua més tard no canvia la font.

Maple Mono CN sempre dibuixa els caràcters Han amb les formes de la Xina continental. Així que allà on sigui la teva font monoespai, el text Han monoespai es veu a la seva manera, i ni la configuració de formes anterior ni l'etiqueta de llengua pròpia d'una pàgina ho canvien. Aquestes només arriben a les altres fonts.
