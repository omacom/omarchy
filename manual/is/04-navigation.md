# Flakk

Allt í Omarchy gerist í gegnum lyklaborðið — _ALLT!_ Þegar kerfið fer í gang í fyrsta sinn geturðu bókstaflega ekki gert neitt með músinni einni saman. En þú getur ýtt á `Super + Space` til að opna Omarchy Menu og þaðan geturðu gert nánast allt.

En Omarchy-valmyndin er ekki einu sinni ætluð sem aðalleiðin til að stjórna kerfinu mestan tímann. Við getum verið hraðari en það! Öll mikilvægustu forritin eru bundin beint við einstaka flýtilykla. Þú ræsir skjáherminn með `Super + Return` og vafra með `Super + Shift + Return`. Prófaðu að gera annað á eftir hinu og þú munt sjá töfra flísalagningar Hyprland í verki:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Þú getur síðan ýtt á `Super + J` til að stafla þeim hvorum ofan á annan í stað þess að hafa þá hlið við hlið:

 ![navigation-stacked](images/navigation-stacked.webp)

Ýttu aftur á `Super + J` til að skila þeim í stöðurnar hlið við hlið. Prófaðu síðan `Super + Shift + Arrow Right` á meðan þú ert í vafranum til að skipta á gluggunum.

Prófaðu nú `Super + Shift + T` til að ræsa Activity monitor. Hann birtist sem fljótandi gluggi, með titilstiku til að draga hann til og hnöppum til að lágmarka, hámarka, flísaleggja og loka honum. Sérhver fljótandi gluggi fær eina slíka, hvar sem hann er. Þú getur flísalagt hann með flísahnappinum hans eða `Super + T` (og ýtt aftur á það til að gera hann fljótandi á ný, þar sem flísalagður gluggi hefur enga titilstiku). Ýttu nú á `Super + Shift + F` til að opna skráarstjórann. Þú verður með snyrtilega fjórskipta uppsetningu:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Þú ferð á milli glugganna til að velja þann sem á að vera virkur með `Super + Arrow`. Það skiptir um fókus og færir bendilinn í miðju nýja forritsins. Við brún skjás heldur það áfram yfir á skjáinn þeim megin.

Ef þú ýtir á `Super + Shift + 2` færir þú forritið sem er í fókusi núna yfir á annað vinnusvæðið. `Super + Shift + 1` færir það til baka. (Og `Super + Shift + Alt + 2` færir forritið sem er í fókusi núna yfir á annað vinnusvæðið án þess að skipta yfir á það).

Með fleiri en einn skjá hefur sérhver skjár vinnusvæði 1 til 10 út af fyrir sig. `Super + 2` fer á annað vinnusvæði skjásins sem þú ert á, og efsta stika sérhvers skjás sýnir vinnusvæði hans sjálfs og það sem hann sýnir. `Super + Tab` fer í gegnum vinnusvæðin á skjánum sem þú ert á. `Super + Shift + Ctrl + Arrows` færir gluggann sem þú ert á yfir á skjáinn í þá átt, á vinnusvæðið sem hann sýnir, og `Super + Shift + Alt + Arrows` færir vinnusvæðið sem þú ert á yfir á skjáinn í þá átt, þar sem það tekur sama númer ef það er laust. Skjár heldur vinnusvæðum sínum þegar þú tekur hann úr sambandi: þau sameinast vinnusvæðum annars skjás, númeruð á eftir þeim sem hann hefur þegar, og fara aftur undir gömlu númerin sín þegar skjárinn kemur til baka.

Ef þú heldur `Super` niðri og notar músina til að smella á glugga geturðu endurraðað því hvar hann situr. Ef þú heldur `Super` niðri og notar hægri músarhnappinn geturðu breytt stærð gluggans að vild.

Þú lokar glugga með `Super + W` eða `Super + Q` (og lokar öllum gluggum með `Ctrl + Alt + Delete`).

Þú getur líka farið á fullan skjá með `Super + F` eða jafnvel bara í fulla breidd (og haldið efstu stikunni) með `Super + Alt + F` eða á fullan skjá innan glugga með `Super + Ctrl + F` (gott fyrir YouTube!).

### Dwindle á móti scrolling-skipulagi

Sjálfgefið skipulag Omarchy heitir dwindle. Það heldur öllum gluggunum sem þú opnar á einu vinnusvæði sýnilegum á öllum tímum, jafnvel þótt það þurfi að minnka þá.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

En þú getur líka valið að breyta vinnusvæði í scrolling-skipulagið þar sem gluggar raðast hlið við hlið, út fyrir sýnilega brún skjásins. Eða þú getur gert það fljótandi, þar sem gluggar skarast frjálst og þú setur þá niður sjálfur.

Að ýta á `Super + L` gerir eitt vinnusvæði fljótandi, að ýta aftur á það gerir það scrolling, og þriðji smellur skilar því í dwindle. `Super + Alt + L` fer í gegnum þau í hina áttina. Gluggi sem flýtur hvort sem er — einn sem þú sprettir út með `Super + T`, eða forrit sem opnast alltaf fljótandi — heldur áfram að fljóta þegar vinnusvæðið fer aftur í flísalagningu. Efsta stikan merkir vinnusvæðið sem þú ert á með skipulagi þess: ferningur fyrir dwindle, þríhyrningur fyrir fljótandi og hringur fyrir scrolling. Að smella á það merki skiptir líka um skipulag, og það gerir skjálykillinn á fartölvum sem hafa slíkan líka.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Valið gildir fyrir hvert vinnusvæði fyrir sig, og það helst. Þannig geturðu haldið vinnusvæði 1 á dwindle fyrir vafur og vinnusvæði 2 á scrolling fyrir kóða, og þau munu koma aftur þannig eftir endurræsingu.

Ef þú vilt nota scrolling-skipulagið sem sjálfgefið skipulag geturðu stillt það í `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Fljótandi vinnusvæði

Fljótandi vinnusvæði virkar eins og hefðbundið skjáborð: gluggar skarast, og þú færir þá og breytir stærð þeirra sjálfur. Sérhver gluggi fær titilstiku í litum þemans þíns, með hnöppum til að lágmarka, hámarka, flísaleggja og loka. `Super + M` lágmarkar líka gluggann sem er í fókusi. Lágmarkaður gluggi bíður í bryggjunni; smelltu á forritið hans til að sækja hann aftur. Smelltu á glugga til að færa hann fram. Breyttu stærð hans frá hvaða brún eða horni sem er. Tvísmelltu á titilstiku til að hámarka gluggann en halda efstu stikunni sýnilegri, og aftur til að fá gömlu stærðina hans til baka. Chrome og aðrir vafrar sem byggja á Chromium, Disks og Document Viewer sleppa titilstikunni og nota sinn eigin haus í staðinn; `Super + Alt + F` hámarkar þá, og `Super + M` lágmarkar þá.

Sérhvert vinnusvæði hefur bryggju, með föstum forritunum þínum, öllu sem er í gangi, og rist af öllum forritum á bak við forritahnappinn, sem `Super + Alt + Space` og _Apps_ í Omarchy-valmyndinni opna líka. Hægrismelltu á forrit á ristinni, eða ýttu á `Delete`, til að fjarlægja það. Smelltu á forrit til að opna það, eða til að færa gluggann þess fram; smelltu aftur til að fara í gegnum gluggana þess. Files sækir aðeins aftur glugga frá vinnusvæðinu sem þú ert á og opnar annars nýjan, og Terminal og Agent ræsa alltaf annan til viðbótar, þótt lágmarkaður gluggi komi fyrst til baka. Miðsmellur opnar nýjan glugga. Dragðu tákn eftir bryggjunni til að færa það; að draga forrit í gangi inn á milli hinna heldur því þar. Hægrismelltu til að halda forriti í bryggjunni, taka það út eða loka því. Bryggjan helst úti á meðan vinnusvæði er tómt, og um leið og vinnusvæðið hefur glugga felur hún sig þar til bendillinn nær að brún hennar. Gluggi á fullum skjá felur hana alveg. Dragðu forritahnappinn að annarri brún skjásins til að færa bryggjuna þangað. Hægrismelltu á hann fyrir _Position_, til að velja brún, _Layout_, til að stilla sjálfgefið skipulag eins og _Appearance > Workspace Layout_ gerir, og _Visibility_, til að halda bryggjunni alltaf á, láta fyrsta forritið fela hana, eða halda henni alltaf falinni. `omarchy dock visibility always` stillir það frá skjáhermi. Táknin standa á glerkenndri hillu sem þokar út það sem er á bak við þau; _Background > Clear_ í sömu valmynd skilur þau eftir ber í staðinn, eins og _Appearance > Dock > Dock Background > Clear Dock_ og `omarchy dock background none` gera. Staðsetningin er líka undir _Appearance > Dock > Dock Position_, og `omarchy dock position left` stillir hana frá skjáhermi. Forrit sem þú geymir í bryggjunni eru dauf á meðan þau eru ekki í gangi. Til að slökkva á bryggjunni skaltu nota _Appearance > Dock > Dock Visibility > Disable Dock_ eða `omarchy dock visibility off`.

Ný vinnusvæði, og öll sem þú hefur ekki gefið eigið skipulag með `Super + L`, nota sjálfgefna skipulagið. Að breyta sjálfgefna skipulaginu endurstillir hvert vinnusvæði án glugga yfir á það, á meðan vinnusvæði með glugga á heldur skipulaginu sem það hefur. Gluggi sem er lágmarkaður í bryggjuna telst enn sem gluggi á vinnusvæðinu sem hann fór frá. Veldu það undir _Appearance > Workspace Layout_: Tiling, Floating eða Scrolling. `omarchy hyprland workspace layout default scrolling` stillir það frá skjáhermi.

### Að hópa glugga

Glugga er hægt að hópa með `Super + G`. Þegar þú ert í hópi mun sérhver gluggi sem þú ræsir á meðan það er virkt tilheyra hópnum. Þú getur farið á milli þessara hópuðu glugga með `Super + Ctrl + Arrow Left/Right` eða `Super + Alt + 1/2/3/4` til að fara beint að hópuðum gluggum í röð.

Þú getur fært glugga út úr hópnum með `Super + Alt + G` eða tekið allan hópinn í sundur með því að ýta aftur á `Super + G`. Að lokum geturðu fært glugga utan hópsins inn í hann með `Super + Alt + Arrows`.

### Að spretta gluggum út

Þú getur sprett glugga út úr úthlutun vinnusvæðisins hans með `Super + O`. Það festir hann sem fljótandi glugga sem fylgir þér á hvaða vinnusvæði sem þú ferð á. Frábært fyrir myndbandsspilarar og þess háttar.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad-vinnusvæði

Það er sérstakt scratchpad-vinnusvæði í fullri stærð sem leggst yfir hvaða vinnusvæði sem þú ert á núna. Þú opnar það sem er á því með `Super + S`, og þú setur glugga þar með `Super + Alt + S`.

Það virkar vel fyrir stjórntæki eða skjáhermi sem þú vilt nota fljótt án þess að yfirgefa núverandi vinnusvæði.

### Quake-stjórnborðið

Að lokum er til Quake-stjórnborð í hálfri hæð sem fellur niður yfir hvaða vinnusvæði sem þú ert á núna. Kveiktu og slökktu á því með `Super + the key above Tab` (grave á bandarískum uppsetningum), og settu glugga þar með `Super + Shift + the key above Tab`.

Í fyrsta sinn sem það opnast ræsir það sjálfgefna agentinn þinn, eða biður þig að velja einn ef þú hefur ekki valið einn enn. Á meðan stjórnborðið geymir einn glugga fellur það niður sem miðsett spjald í stað þess að teygja sig yfir skjáinn. Settu annað forrit á það og það fer aftur í fulla breidd, svo þau tvö hafi pláss til að sitja hlið við hlið.

Til að færa glugga af annaðhvort scratchpad-inu eða stjórnborðinu skaltu senda hann beint á annað vinnusvæði með einhverju eins og `Super + Shift + 1`.

### Það tekur smá tíma að venjast þessu!

Það tekur smá tíma að venjast því að flakka um skjáborðið þitt svona, en þegar þú gerir það verður erfitt að fara aftur í hefðbundna upplifun á skjáborði sem er stjórnað með músinni!
