# Tipus de lletra

Omarchy utilitza un sol tipus de lletra monoespaiat per a tot: el terminal, la barra superior i qualsevol altra cosa que en necessiti un. De sèrie és JetBrainsMono Nerd Font, excepte en una instal·lació en xinès simplificat, que comença amb Maple Mono CN (vegeu més avall).

![Neovim que mostra codi Ruby en JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Canvia'l a _Aparença > Tipus de lletra_ al menú d'Omarchy (`Super + Space`).

La llista també inclou altres tipus de lletra de programació populars: Cascadia Mono (com a CaskaydiaMono), Meslo LG Mono, Fira Code, Victor Mono, Bitstream Vera Mono (com a BitstromWera), Iosevka i Maple Mono CN. Tria'n un que encara no tinguis i Omarchy el descarregarà abans de canviar-hi. Venen en les seves versions Nerd Font, que afegeixen els glifs d'icones que la barra superior i el terminal necessiten.

## Xinès, japonès i coreà

El xinès, el japonès i el coreà comparteixen molts caràcters, però alguns els dibuixen de manera diferent, de manera que el mateix caràcter sembla correcte a un lector i estrany a un altre. Triar una d'aquestes llengües a _Configuració > Regió > Llengua_, o el seu mètode d'entrada, estableix les formes corresponents per tu.

Per triar-les tu mateix, executa `omarchy font cjk` en un terminal amb una d'aquestes opcions:

| Argument | Formes |
| --- | --- |
| `jp` | Japonès |
| `kr` | Coreà |
| `sc` | Xinès simplificat |
| `tc` | Xinès tradicional (Taiwan) |
| `hk` | Xinès tradicional (Hong Kong) |
| `default` | L'opció del sistema, que són les formes japoneses |

Dues coses mantenen les seves pròpies formes sigui quina sigui la teva tria: el text que una pàgina web o un document marca amb la seva pròpia llengua, i tot l'escriptori mentre la seva llengua sigui una d'aquestes tres.

Per a un terminal que mostri xinès, utilitza Maple Mono CN. Dibuixa els caràcters Han per si mateix, cadascun amb exactament dues cel·les d'amplada, amb el mateix estil que les seves lletres llatines i icones. Omarchy instal·lat en xinès simplificat comença amb aquest tipus de lletra, i canviar de llengua més tard no canvia el tipus de lletra.

Maple Mono CN sempre dibuixa els caràcters Han segons les formes de la Xina continental. Per tant, allà on sigui el teu tipus de lletra monoespaiat, el text Han monoespaiat tindrà el seu aspecte, i ni la configuració de formes anterior ni l'etiqueta de llengua pròpia d'una pàgina ho canvien. Aquestes només afecten els altres tipus de lletra.
