# Tipus de lletra

Omarchy utilitza JetBrainsMono Nerd Font com a tipus de lletra tant del terminal com del sistema per defecte, excepte en una instal·lació per a la Xina continental (la regió `cn`), que comença amb Maple Mono CN (vegeu més avall).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Pots canviar-ho mitjançant el menú _Appearance > Font_ al menú d'Omarchy (`Super + Space`). Això defineix el tipus de lletra monoespaiat a tot arreu: el terminal, la barra i qualsevol altra cosa que el demani.

Pots instal·lar altres tipus de lletra de programació populars mitjançant _Install > Style > Font_ al menú d'Omarchy: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka i Maple Mono CN són a un sol clic de distància, en les seves versions Nerd Font perquè els glifs de la barra i del terminal continuïn funcionant. Instal·lar-ne un també hi canvia tot el sistema, i pots tornar enrere en qualsevol moment a _Appearance > Font_.

## Xinès, japonès i coreà

El xinès, el japonès i el coreà comparteixen molts caràcters però en dibuixen alguns de manera diferent, de manera que el mateix caràcter sembla correcte a un lector i estrany a un altre. Escollir un d'aquests idiomes a _Setup > Region > Language_, o el seu mètode d'entrada, estableix les formes corresponents. Per triar-les tu mateix, executa `omarchy font cjk jp`, `kr`, `sc`, `tc` (Taiwan), o `hk` (Hong Kong) en un terminal; `omarchy font cjk default` torna a l'elecció del sistema, que són les formes japoneses. El text que una pàgina web o un document marca amb el seu propi idioma, i tot l'escriptori mentre està en un d'aquests idiomes, conserva les formes d'aquell idioma.

Per a un terminal que mostra xinès, Maple Mono CN dibuixa els caràcters Han ell mateix, cadascun d'exactament dues cel·les d'amplada, amb el mateix estil que les seves lletres llatines i icones. Una instal·lació per a la Xina continental comença amb ell. Com que dibuixa els Han ell mateix, en les formes de la Xina continental, l'ajust de formes anterior, i l'idioma amb què una pàgina o un document etiqueta el seu text, només arriben als tipus de lletra de reserva: allà on Maple Mono és el tipus de lletra monoespaiat, els Han en el text monoespaiat es dibuixen a la seva manera.
