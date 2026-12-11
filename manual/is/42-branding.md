# Vörumerki

Skjáhvílan og Um-skjárinn sýna bæði Omarchy-merkið, teiknað með textastöfum. Þú getur skipt því út fyrir merki fyrirtækisins þíns, eigin listaverk eða nokkur orð. Bæði er hægt að breyta undir _Útlit > Vörumerki_ í Omarchy-valmyndinni (`Super + Space`).

### Skjáhvíla

Breyttu merkinu í skjáhvílunni undir _Útlit > Vörumerki > Skjáhvíla_. Þetta er ASCII-merki, svo þú getur breytt textanum beint, en þú getur líka gefið henni png- eða svg-mynd og Omarchy umbreytir henni í ASCII. Það lítur ansi vel út.

![Skjáhvílan þar sem Omarchy-merkið er hreyft með textastöfum](images/branding-screensaver.webp)

Í þeirri valmynd eru þrír valkostir:

- **Breyta texta** opnar `~/.config/omarchy/branding/screensaver.txt` í ritlinum þínum. Skrifaðu eða límdu það sem þér dettur í hug: ASCII-list, nafnið þitt, dónalegt orð. Vistaðu og hættu, og þá fer skjáhvílan strax í gang svo þú getir séð útkomuna.
- **Setja frá mynd** opnar skráarveljara fyrir png eða svg, umbreytir henni í ASCII og sýnir þér niðurstöðuna. Merki með skýra útlínu virka miklu betur en ljósmyndir.
- **Endurheimta sjálfgefið** setur Omarchy-merkið aftur.

### Um-skjárinn

Sömu þrír valkostirnir eru undir _Útlit > Vörumerki > Um_ fyrir _Um_-skjáinn sem þú færð úr Omarchy-valmyndinni, og þeir virka nákvæmlega eins. Skráin er `~/.config/omarchy/branding/about.txt`, og Um-glugginn birtist eftir hverja breytingu. Listaverkinu fyrir Um-skjáinn er umbreytt í minni stærð en því fyrir skjáhvíluna, þar sem það þarf að passa inn í glugga í stað þess að fylla allan skjáinn.

Meðan glugginn er opinn þeysist rönd af björtu, hvítu ljósi yfir listaverkið á nokkurra sekúndna fresti. Þitt eigið listaverk fær það líka, svo lengi sem sérhver stafur í því er einn dálkur á breidd, sem allt sem _Setja frá mynd_ framleiðir er. Listaverk sem eru byggð úr emoji eða tvöfalt breiðum stöfum haldast kyrr, og það gerir skjárinn líka ef þú ert með þína eigin fastfetch-stillingu. Það er gert viljandi, þetta er ekki galli.

![Um-skjárinn með Omarchy-merkinu við hliðina á upplýsingum um vélbúnað og hugbúnað](images/branding-about.webp)

### Að umbreyta myndum sjálfur

Báðir _Setja frá mynd_-valkostirnir kalla einfaldlega á `omarchy transcode ascii`, sem þú getur keyrt beint ef þú vilt hafa stjórn á umbreytingunni:

```
omarchy transcode ascii ~/logo.svg ~/.config/omarchy/branding/screensaver.txt --width 100
```

Það tekur `--width` og `--height` í dálkum og röðum í útstöð, `--mode` sem er annaðhvort `braille` (sjálfgefið og miklu fínna) eða `block`, `--threshold` sem prósentu sem ákveður hvaða dílar teljast til merkisins, og `--invert` fyrir tilvik þegar merkið þitt er ljóst á dökkum bakgrunni. Ef umbreytingin kemur út sem ein klessa er þröskuldurinn yfirleitt það sem á að stilla.

### Orð í stað merkis

`omarchy ascii` teiknar texta í Delta Corps Priest 1, FIGlet-leturgerðinni sem Omarchy-orðmerkið sjálft er teiknað í, svo skjáhvíla getur sagt eitthvað í stað þess að sýna mynd:

```
omarchy ascii "Back in five" > ~/.config/omarchy/branding/screensaver.txt
```

Það tekur textann sem viðföng, eða les hann úr pípu þegar enginn texti er gefinn. Leturgerðin hefur aðeins bókstafi og bil, enga tölustafi eða greinarmerki, svo öllu öðru er sleppt, og skipunin lætur þig vita hvaða stöfum hún sleppti.
