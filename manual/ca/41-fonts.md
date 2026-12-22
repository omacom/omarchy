# Tipus de lletra

Omarchy fa servir un sol tipus de lletra monoespai per a tot: el terminal, la barra superior i qualsevol altra cosa que en demani un. De sèrie, és JetBrainsMono Nerd Font, excepte en una instal·lació en xinès simplificat, que comença amb Maple Mono CN (vegeu més avall).

![Neovim mostrant codi Ruby amb JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Canvia'l a _Aparença > Tipus de lletra_ al menú d'Omarchy (`Super + Space`).

Instal·la altres tipus de lletra de programació populars mitjançant _Instal·la > Estil > Tipus de lletra_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka i Maple Mono CN són a un sol clic. Arriben en les seves versions Nerd Font, que afegeixen els glifs d'icones que necessiten la barra superior i el terminal. Instal·lar-ne un també hi canvia tot el sistema, i pots tornar enrere en qualsevol moment a _Aparença > Tipus de lletra_.

## Xinès, japonès i coreà

El xinès, el japonès i el coreà comparteixen molts caràcters, però alguns els dibuixen de manera diferent, de manera que el mateix caràcter a un lector li pot semblar correcte i a un altre, estrany. Si tries una d'aquestes llengües a _Configuració > Regió > Llengua_, o el seu mètode d'entrada, es configuren les formes corresponents per a tu.

Per triar-les tu mateix, executa `omarchy font cjk` en un terminal amb una d'aquestes opcions:

| Argument | Formes |
| --- | --- |
| `jp` | Japonès |
| `kr` | Coreà |
| `sc` | Xinès simplificat |
| `tc` | Xinès tradicional (Taiwan) |
| `hk` | Xinès tradicional (Hong Kong) |
| `default` | L'opció del sistema, que són les formes japoneses |

Dues coses conserven les seves pròpies formes, sigui el que sigui el que configuris: el text que una pàgina web o un document marqui amb la seva pròpia llengua, i tot l'escriptori mentre la seva llengua sigui una d'aquestes tres.

Per a un terminal que mostri xinès, fes servir Maple Mono CN. Dibuixa els caràcters Han ell mateix, cadascun amb exactament dues cel·les d'amplada, amb el mateix estil que les seves lletres llatines i les seves icones. Omarchy instal·lat en xinès simplificat comença amb aquest tipus de lletra, i canviar de llengua més endavant no canvia el tipus de lletra.

Maple Mono CN sempre dibuixa els caràcters Han amb les formes de la Xina continental. Així doncs, allà on sigui el teu tipus de lletra monoespai, el text Han monoespai es veu a la seva manera, i ni la configuració de formes anterior ni l'etiqueta de llengua d'una pròpia pàgina no ho canvien. Aquestes només arriben als altres tipus de lletra.
