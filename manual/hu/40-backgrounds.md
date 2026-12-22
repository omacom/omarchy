# Hátterek

Minden téma saját háttérkészlettel érkezik. Nyomd meg a `Super + Ctrl + W` billentyűkombinációt, hogy válassz az aktuális témádhoz tartozók közül. Az a téma, amelynek nincsenek saját hátterei, a színeiből rajzoltat kap: az Omarchy logót a téma kiemelő színével a téma háttérszínén.

## Saját hozzáadása

A további háttereket témánként tárolja a rendszer, így amit hozzáadsz, csak annál a témánál jelenik meg, amelyhez hozzáadtad. Hozzáadáshoz:

1. Lépj a _Telepítés > Stílus > Háttér_ menüpontra az Omarchy menüben (`Super + Space`). Ez megnyitja azt a mappát, ahol az aktuális témád hátterei vannak tárolva.
2. Nyomd meg a `Super + Shift + F` billentyűkombinációt egy másik fájlkezelő elindításához, keresd meg a hátteredet, és másold át.
3. Nyomd meg a `Super + Ctrl + W` billentyűkombinációt, és máris szerepel a választható lehetőségek között.

Ha olyan témához adsz hozzá saját hátteret, amelynek nem volt egy sem, az felváltja a rajzolt logós hátteret.

A [dharmx/walls](https://github.com/dharmx/walls) gyűjteményben hatalmas válogatást találsz menő, gondosan összeválogatott hátterekből.

## Videós hátterek

A hátterek videók is lehetnek, nemcsak állóképek. Dobj egy `mp4`, `m4v`, `mov`, `webm`, `mkv` vagy `avi` fájlt ugyanabba a mappába, és megjelenik a képek mellett.

A videókat az OWE háttérkép-motor játssza le. Egyszer dekódolja a videót az összes monitorhoz, a hangját az alapértelmezett hangkimeneten keresztül játssza le, és leállítja a lejátszást, amikor semmi sem láthatja. A videós háttérkép még így is sokkal több energiát fogyaszt, mint egy álló.

A zárolási képernyő a videós háttér egy álló képkockáját mutatja, ugyanúgy, ahogy egy animált GIF egy álló képkockáját is mutatja.

## Bevezetők és hurkok

Egy téma kétféle kísérő videót adhat egy álló háttérhez. Egyik sem jelenik meg a háttérválasztóban.

| | Bevezető | Hurok |
| --- | --- | --- |
| Mi ez | Egy rövid videó, amely egyszer lejátszódik, majd visszatér az állóképre | Ugyanannak a képnek egy visszafogott változata, amely folyamatosan mozog, és az állókép helyén jelenik meg |
| A `backgrounds/road.webp` fájlhoz tartozó fájl | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Mikor játssza le | Indításkor, amikor olyan témára váltasz, amelynél ez a háttér van kiválasztva, és amikor kiválasztod ezt a hátteret. Téma frissítésekor nem. | Folyamatosan, a bevezető után, ha van olyan. Akkumulátoron ehelyett az állókép jelenik meg, a hurok pedig visszatér, amint csatlakoztatod a tápellátást. |

A _Megjelenés > Animációk ki_ kiválasztása kikapcsolja a bevezetőket és a hurkokat is, és az Omarchy ezt alapértelmezés szerint megteszi egy virtuális gépen. Csak a bevezetők kikapcsolásához futtasd a következő parancsot: `omarchy theme bg intro toggle`.
