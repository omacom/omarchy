# Flakk

Allt í Omarchy gerist með lyklaborðinu — _ALLT!_ Þegar kerfið ræsist fyrst geturðu bókstaflega ekki gert neitt með músinni einni. En þú getur ýtt á `Super + Space` til að opna Omarchy-valmyndina og þaðan geturðu gert eiginlega allt.

En Omarchy-valmyndin á ekki einu sinni að vera helsta leiðin til að stjórna kerfinu mestan tímann. Við getum verið hraðari en það! Öll mikilvægustu forritin eru bundin beint við einstaka flýtilykla. Þú ræsir skjáherminn með `Super + Return` og vafra með `Super + Shift + Return`. Prófaðu að gera annað á eftir hinu og þú munt sjá töfra flísaskipunar Hyprland í verki:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Þá geturðu ýtt á `Super + J` til að stafla þeim hvorn ofan á annan í stað þess að hafa þá hlið við hlið:

 ![navigation-stacked](images/navigation-stacked.webp)

Ýttu aftur á `Super + J` til að færa þá aftur í stöðuna hlið við hlið. Prófaðu svo `Super + Shift + Arrow Right` á meðan þú ert í vafranum til að skipta um glugga.

Prófaðu nú `Super + Shift + T` til að ræsa Activity monitor. Hann birtist sem fljótandi gluggi, með titilstiku til að draga hann í og hnöppum til að lágmarka, hámarka, setja í flísalag og loka honum. Sérhver fljótandi gluggi fær slíka stiku, hvar sem hann er. Þú getur sett hann í flísalag með flísahnappnum hans eða `Super + T` (og ýtt aftur á það til að gera hann fljótandi aftur, því gluggi í flísalagi hefur enga titilstiku). Ýttu nú á `Super + Shift + F` til að opna skráarstjórann. Þú færð þá snyrtilega fjórskipta uppsetningu:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Þú flakkar á milli gluggans sem þú vilt að sé virkur með `Super + Arrow`. Það skiptir um fókus og færir bendilinn í miðju nýja forritsins. Við jaðar skjás heldur það áfram yfir á skjáinn þeim megin.

Ef þú ýtir á `Super + Shift + 2` færirðu forritið sem nú er í fókus yfir á annað vinnusvæðið. `Super + Shift + 1` færir það til baka. (Og `Super + Shift + Alt + 2` færir forritið sem nú er í fókus yfir á annað vinnusvæðið án þess að skipta yfir á það).

Með fleiri en einum skjá hefur sérhver skjár vinnusvæði 1 til 10 út af fyrir sig. `Super + 2` fer á annað vinnusvæði skjásins sem þú ert á, og efsta stika sérhvers skjás sýnir vinnusvæðin hans og það sem hann sýnir. `Super + Tab` fer í gegnum vinnusvæðin á skjánum sem þú ert á. `Super + Shift + Ctrl + Arrows` færir gluggann sem þú ert á yfir á skjáinn í þá átt, á vinnusvæðið sem hann sýnir, og `Super + Shift + Alt + Arrows` færir vinnusvæðið sem þú ert á yfir á skjáinn í þá átt, þar sem það tekur sama númer ef það er laust. Skjár heldur vinnusvæðunum sínum þegar þú tekur hann úr sambandi: þau bætast við hjá öðrum skjá, númeruð á eftir þeim sem hann hefur þegar, og fara aftur undir gömlu númerin sín þegar skjárinn kemur til baka.

Ef þú heldur `Super` niðri og notar músina til að smella á glugga geturðu endurraðað því hvar hann situr. Ef þú heldur `Super` niðri og notar hægri hnappinn á músinni geturðu breytt stærð gluggans frjálst.

Þú lokar glugga með `Super + W` eða `Super + Q` (og lokar öllum gluggum með `Ctrl + Alt + Delete`).

Þú getur líka farið í fullan skjá með `Super + F` eða jafnvel bara í fulla breidd (en halda efstu stikunni) með `Super + Alt + F` eða í fullan skjá innan glugga með `Super + Ctrl + F` (gott fyrir YouTube!).

### Dwindle gegn skrunskipan

Sjálfgefna skipanin í Omarchy heitir dwindle. Hún heldur öllum gluggunum sem þú opnar á einu vinnusvæði sýnilegum á öllum tímum, jafnvel þótt hún þurfi að minnka þá.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

En þú getur líka valið að breyta vinnusvæði í skrunskipan þar sem gluggar raðast hlið við hlið, út fyrir sýnilegan jaðar skjásins. Eða þú getur gert hana fljótandi, þar sem gluggar skarast frjálst og þú setur þá niður sjálfur.

Að ýta á `Super + L` gerir eitt vinnusvæði fljótandi, að ýta aftur gerir það að skrunskipan og þriðji smellurinn færir það aftur í dwindle. `Super + Alt + L` fer í gegnum þær í hina áttina. Gluggi sem flýtur hvort sem er — einn sem þú losaðir með `Super + T`, eða forrit sem opnast alltaf fljótandi — heldur áfram að fljóta þegar vinnusvæðið fer aftur í flísalag. Efsta stikan merkir vinnusvæðið sem þú ert á með skipan þess: ferningur fyrir dwindle, þríhyrningur fyrir fljótandi og hringur fyrir skrun. Að smella á það merki skiptir líka um skipan, og það sama gerir skjálykillinn á fartölvum sem hafa hann.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Valið gildir fyrir hvert vinnusvæði og það helst. Þannig geturðu haft vinnusvæði 1 í dwindle fyrir vafur og vinnusvæði 2 í skrun fyrir kóða, og þau koma þannig til baka eftir endurræsingu.

Ef þú vilt nota skrunskipanina sem sjálfgefna geturðu stillt það í `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Fljótandi vinnusvæði

Fljótandi vinnusvæði virkar eins og hefðbundið skjáborð: gluggar skarast og þú færir þá og breytir stærð þeirra sjálfur. Sérhver gluggi fær titilstiku í litum þemans þíns, með hnöppum til að lágmarka, hámarka, setja í flísalag og loka. `Super + M` lágmarkar líka gluggann sem er í fókus. Lágmarkaður gluggi bíður í dokkunni; smelltu á forritið hans til að fá hann til baka. Smelltu á glugga til að færa hann fram. Breyttu stærð hans frá hvaða jaðri eða horni sem er. Tvísmelltu á titilstiku til að hámarka gluggann en halda efstu stikunni sýnilegri, og aftur til að fá gömlu stærðina hans til baka. Chrome og aðrir vafrar byggðir á Chromium, Disks og Document Viewer sleppa titilstikunni og nota sinn eigin haus í staðinn; `Super + Alt + F` hámarkar þá og `Super + M` lágmarkar þá.

Sérhvert vinnusvæði hefur dokku, með festu forritunum þínum, öllu sem er í gangi og hnitaneti allra forrita á bak við forritahnappinn, sem `Super + Alt + Space` og _Forrit_ í Omarchy-valmyndinni opna líka. Hægrismelltu á forrit á hnitanetinu, eða ýttu á `Delete`, til að fjarlægja það. Smelltu á forrit til að opna það, eða til að færa gluggann þess fram; smelltu aftur til að fara í gegnum gluggana þess. Files færir aðeins til baka glugga af vinnusvæðinu sem þú ert á og opnar annars nýjan, og Terminal og Agent ræsa alltaf annan til viðbótar, þótt lágmarkaður gluggi komi fyrst til baka. Miðsmellur opnar nýjan glugga. Dragðu tákn eftir dokkunni til að færa það; að draga forrit í gangi inn á milli hinna heldur því þar. Hægrismelltu til að halda forriti í dokkunni, taka það út eða hætta í því. Dokkan helst úti á meðan vinnusvæði er tómt, og þegar vinnusvæðið hefur glugga felur hún sig þar til bendillinn nær að jaðri hennar. Gluggi í fullum skjá felur hana alveg. Dragðu forritahnappinn í átt að öðrum jaðri skjásins til að færa dokkuna þangað. Hægrismelltu á hann fyrir _Staðsetningu_, til að velja jaðar, _Skipan_, til að stilla sjálfgefnu skipanina eins og _Útlit > Skipan vinnusvæðis_ gerir, og _Sýnileika_, til að halda dokkunni alltaf á, láta fyrsta forritið fela hana, eða halda henni alltaf falinni. `omarchy dock visibility always` stillir það úr skjáhermi. Staðsetningin er líka undir _Útlit > Dokka > Staðsetning dokku_, og `omarchy dock position left` stillir hana úr skjáhermi. Forrit sem þú heldur í dokkunni eru dauf á meðan þau eru ekki í gangi. Til að slökkva á dokkunni skaltu nota _Útlit > Dokka > Sýnileiki dokku > Slökkva á dokku_ eða `omarchy dock visibility off`.

Ný vinnusvæði, og öll sem þú hefur ekki gefið sína eigin skipan með `Super + L`, nota sjálfgefnu skipanina. Að breyta sjálfgefnu skipaninni endurstillir hvert vinnusvæði án glugga á hana, en vinnusvæði með glugga á heldur skipaninni sem það hefur. Gluggi sem er lágmarkaður í dokkuna telst enn sem gluggi á vinnusvæðinu sem hann fór frá. Veldu hana undir _Útlit > Skipan vinnusvæðis_: Flísalag, Fljótandi eða Skrun. `omarchy hyprland workspace layout default scrolling` stillir hana úr skjáhermi.

### Að hópa glugga

Gluggum er hægt að hópa saman með `Super + G`. Þegar þú ert kominn í hóp mun sérhver gluggi sem þú ræsir á meðan það er virkt tilheyra hópnum. Þú getur farið á milli þessara hópuðu glugga með `Super + Ctrl + Arrow Left/Right` eða `Super + Alt + 1/2/3/4` til að fara beint í hópaða glugga í röð.

Þú getur fært glugga út úr hópnum með `Super + Alt + G` eða tekið allan hópinn í sundur með því að ýta aftur á `Super + G`. Að lokum geturðu fært glugga utan hópsins inn í hann með `Super + Alt + Arrows`.

### Að losa glugga

Þú getur losað glugga úr úthlutun vinnusvæðisins hans með `Super + O`. Það festir hann sem fljótandi glugga sem fylgir þér á hvaða vinnusvæði sem þú ferð á. Frábært fyrir myndbandsspilar og þess háttar.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Kladdavinnusvæði

Til er sérstakt kladdavinnusvæði í fullri stærð sem leggst yfir hvaða vinnusvæði sem þú ert á. Þú nálgast það sem er á því með `Super + S`, og þú setur glugga þar með `Super + Alt + S`.

Það hentar vel fyrir stýringar eða skjáhermi sem þú vilt nota hratt án þess að yfirgefa núverandi vinnusvæði.

### Quake-stjórnborð

Að lokum er til Quake-stjórnborð í hálfri hæð sem fellur niður yfir hvaða vinnusvæði sem þú ert á. Kveiktu og slökktu á því með `Super + the key above Tab` (grave á bandarískum uppsetningum), og settu glugga þar með `Super + Shift + the key above Tab`.

Í fyrsta skipti sem það opnast ræsir það sjálfgefna agentinn þinn, eða biður þig að velja einn ef þú hefur ekki valið enn. Á meðan stjórnborðið heldur einum glugga fellur það niður sem miðsettur spjaldgluggi í stað þess að spanna skjáinn. Settu annað forrit á það og það fer aftur í fulla breidd, svo þau tvö hafi rými til að sitja hlið við hlið.

Til að færa glugga af annaðhvort kladdavinnusvæðinu eða stjórnborðinu skaltu senda hann beint á annað vinnusvæði með einhverju eins og `Super + Shift + 1`.

### Það tekur smátíma að venjast þessu!

Það tekur smástund að venjast því að flakka um skjáborðið þitt svona, en þegar þú gerir það verður erfitt að fara aftur í hefðbundna upplifun á skjáborði sem er stjórnað með mús!
