# Hátterek

Minden téma saját háttérkészlettel érkezik. Nyomd meg a `Super + Ctrl + W` billentyűkombinációt, hogy válassz az aktuális témád hátterei közül. Az a téma, amelynek nincsenek saját hátterei, a színeiből rajzolt hátteret kap: az Omarchy logót a téma kiemelő színével, a téma háttérszínén.

## Saját hátterek hozzáadása

A további háttereket témánként tárolja a rendszer, így egy hozzáadott háttér csak azzal a témával jelenik meg, amelyhez hozzáadtad. Így adhatsz hozzá egyet:

1. Nyisd meg a _Megjelenés > Háttér > Telepítés_ pontot az Omarchy menüben (`Super + Space`). Ez előhozza azt a mappát, amelyben az aktuális témád hátterei találhatók.
2. Nyomd meg a `Super + Shift + F` billentyűkombinációt egy másik fájlkezelő indításához, keresd meg a hátteredet, és másold át.
3. Nyomd meg a `Super + Ctrl + W` billentyűkombinációt, és a háttér máris szerepel a választható lehetőségek között.

Ha olyan témához adsz hozzá saját hátteret, amelynek korábban nem volt, az felváltja a rajzolt logós hátteret.

Hatalmas, gondosan összeválogatott, menő háttérgyűjteményt találsz itt: [dharmx/walls](https://github.com/dharmx/walls).

## Videós hátterek

A hátterek állóképek mellett videók is lehetnek. Dobj egy `mp4`, `m4v`, `mov`, `webm`, `mkv` vagy `avi` fájlt ugyanabba a mappába, és megjelenik a képek mellett.

A videókat az OWE háttérképmotor játssza le. Egyszer dekódolja a videót az összes monitor számára, a hangját az alapértelmezett hangkimeneten játssza le, és leállítja a lejátszást, whenever semmi sem láthatja. Egy videós háttérkép így is jóval több energiát fogyaszt, mint egy állókép.

A zárolási képernyő a videós háttér egy álló képkockáját mutatja, ugyanúgy, ahogyan egy animált GIF álló képkockáját is mutatja.

## Bevezetők és hurkok

Egy téma kétféle kísérővideót adhat egy álló háttérhez. Egyik sem jelenik meg a háttérválasztóban.

| | Bevezető | Hurok |
| --- | --- | --- |
| Mi ez | Egy rövid videó, amely egyszer lejátszódik, majd visszatér az állóképhez | Ugyanannak a képnek egy visszafogott változata, amely folyamatosan mozog, és az állókép helyén jelenik meg |
| Fájl a `backgrounds/road.webp` háttérhez | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Mikor játszódik le | Rendszerindításkor, amikor olyan témára váltasz, amelynél ez a háttér van kiválasztva, és amikor kiválasztod ezt a hátteret. Téma frissítésekor nem. | Folyamatosan, a bevezető után, ha van ilyen. Akkumulátoron ehelyett az állókép jelenik meg, és a hurok visszatér, amint csatlakoztatod a tápellátást. |

A _Megjelenés > Animációk kikapcsolása_ választása kikapcsolja mind a bevezetőket, mind a hurkokat, és az Omarchy ezt alapértelmezés szerint megteszi egy virtuális gépben. Ha csak a bevezetőket szeretnéd kikapcsolni, futtasd a következőt: `omarchy theme bg intro toggle`.
