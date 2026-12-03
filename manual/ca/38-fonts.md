# Tipus de lletra

Omarchy utilitza JetBrainsMono Nerd Font com a tipus de lletra tant del terminal com del sistema per defecte, excepte en una instal·lació en xinès simplificat, que comença amb Maple Mono CN (vegeu més avall).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Ho pots canviar des del menú _Aparença > Tipus de lletra_ del menú d'Omarchy (`Super + Space`). Això estableix el tipus de lletra monoespai a tot arreu: el terminal, la barra i qualsevol altra cosa que el demani.

Pots instal·lar altres tipus de lletra de programació populars des de _Instal·la > Estil > Tipus de lletra_ al menú d'Omarchy: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka i Maple Mono CN són a un sol clic, en les seves versions Nerd Font perquè els glifs de la barra i del terminal continuïn funcionant. Instal·lar-ne un també hi canvia tot el sistema, i pots tornar enrere en qualsevol moment des de _Aparença > Tipus de lletra_.

## Xinès, japonès i coreà

El xinès, el japonès i el coreà comparteixen molts caràcters, però en dibuixen alguns de manera diferent, de manera que el mateix caràcter sembla correcte a un lector i estrany a un altre. Triar una d'aquestes llengües a _Configuració > Regió > Idioma_, o el seu mètode d'entrada, estableix les formes corresponents. Per triar-les tu mateix, executa `omarchy font cjk jp`, `kr`, `sc`, `tc` (Taiwan) o `hk` (Hong Kong) en un terminal; `omarchy font cjk default` torna a la tria del sistema, que són les formes japoneses. El text que una pàgina web o un document marca amb la seva pròpia llengua, i tot l'escriptori mentre està en una d'aquestes llengües, manté les formes d'aquesta llengua.

Per a un terminal que mostra xinès, Maple Mono CN dibuixa els caràcters Han ell mateix, cadascun amb exactament dues cel·les d'amplada, amb el mateix estil que les seves lletres llatines i icones. Omarchy instal·lat en xinès simplificat comença amb ell; canviar de llengua més tard no canvia el tipus de lletra. Com que dibuixa el Han ell mateix, amb les formes de la Xina continental, l'ajust de formes anterior i la llengua amb què una pàgina o un document etiqueta el seu text només arriben als tipus de lletra de reserva: allà on Maple Mono és el tipus de lletra monoespai, el Han del text monoespai es dibuixa a la seva manera.
