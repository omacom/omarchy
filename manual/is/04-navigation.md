# Flakk

Allt í Omarchy gerist með lyklaborðinu — _ALLT!_ Þegar kerfið ræsir í fyrsta skipti geturðu bókstaflega ekki gert neitt með músinni einni saman. En þú getur ýtt á `Super + Space` til að opna Omarchy-valmyndina og þaðan geturðu gert nánast allt.

En Omarchy-valmyndin er ekki einu sinni ætluð sem aðalleiðin til að stjórna kerfinu mestan tímann. Við getum verið fljótari en það! Öll mikilvægustu forritin eru bundin beint við einstaka flýtilykla. Þú ræsir útstöðina með `Super + Return` og vafra með `Super + Shift + Return`. Prófaðu að gera annað á eftir hinu og þú sérð töfra flísalagningar Hyprland í verki:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Þá geturðu ýtt á `Super + J` til að stafla þeim hverju ofan á annað í stað þess að hafa þau hlið við hlið:

 ![navigation-stacked](images/navigation-stacked.webp)

Ýttu aftur á `Super + J` til að færa þau aftur í stöðuna hlið við hlið. Prófaðu síðan `Super + Shift + Arrow Right` á meðan þú ert í vafranum til að víxla gluggunum.

Prófaðu nú `Super + Shift + T` til að ræsa Activity-vaktinn. Hann birtist sem fljótandi gluggi, með titilstiku til að draga hann til og hnöppum til að lágmarka, hámarka, flísaleggja og loka honum. Sérhver fljótandi gluggi fær eina slíka, hvar sem hann er. Þú getur flísalagt hann með flísahnappinum hans eða `Super + T` (og ýtt aftur á það til að gera hann fljótandi aftur, því flísalagður gluggi hefur enga titilstiku). Ýttu nú á `Super + Shift + F` til að opna skráarstjórann. Þú verður með snyrtilega uppsetningu í fjórar áttir:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Þú flakkar á milli gluggans sem þú vilt að sé virkur með `Super + Arrow`. Það skiptir um fókus og færir bendilinn í miðju nýja forritsins. Við jaðar skjás heldur það áfram yfir á skjáinn þeim megin.

Ef þú ýtir á `Super + Shift + 2` færirðu forritið sem nú er í fókus yfir á annað vinnusvæðið. `Super + Shift + 1` færir það til baka. (Og `Super + Shift + Alt + 2` færir forritið sem nú er í fókus yfir á annað vinnusvæðið án þess að skipta yfir á það).

Með fleiri en einum skjá hefur sérhver skjár eigin vinnusvæði 1 til 10. `Super + 2` fer á annað vinnusvæði skjásins sem þú ert á og efri stika hvers skjás sýnir eigin vinnusvæði hans og það sem hann sýnir. `Super + Tab` fer í hring í gegnum vinnusvæðin á skjánum sem þú ert á. `Super + Shift + Ctrl + Arrows` færir gluggann sem þú ert á yfir á skjáinn í þá átt, inn á vinnusvæðið sem hann sýnir, og `Super + Shift + Alt + Arrows` færir vinnusvæðið sem þú ert á yfir á skjáinn í þá átt, þar sem það fær sama númer ef það er laust. Skjár heldur vinnusvæðum sínum þegar þú tekur hann úr sambandi: þau sameinast vinnusvæðum annars skjás, númeruð á eftir þeim sem hann hefur þegar, og fara aftur undir gömlu númerin sín þegar skjárinn kemur til baka.

Ef þú heldur `Super` inni og notar músina til að smella á glugga geturðu endurraðað því hvar hann situr. Ef þú heldur `Super` inni og notar hægri hnappinn á músinni geturðu breytt stærð gluggans frjálslega.

Þú lokar glugga með `Super + W` eða `Super + Q` (og lokar öllum gluggum með `Ctrl + Alt + Delete`).

Þú getur líka farið á fullan skjá með `Super + F` eða bara í fulla breidd (og haldið efri stikunni) með `Super + Alt + F` eða á fullan skjá innan glugga með `Super + Ctrl + F` (gott fyrir YouTube!).

### Dwindle á móti skrunframsetningu

Sjálfgefin framsetning Omarchy heitir dwindle. Hún heldur öllum gluggum sem þú opnar á einu vinnusvæði sýnilegum öllum stundum, jafnvel þótt hún þurfi að minnka þá.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

En þú getur líka valið að breyta vinnusvæði í skrunframsetninguna þar sem gluggar raðast hlið við hlið, út fyrir sýnilegan jaðar skjásins. Eða þú getur gert það fljótandi, þar sem gluggar skarast frjálslega og þú staðsetur þá sjálfur.

Að ýta á `Super + L` gerir eitt vinnusvæði fljótandi, að ýta aftur á það gerir það að skrunframsetningu og þriðji smellurinn færir það aftur í dwindle. `Super + Alt + L` fer í gegnum þær í hina áttina. Gluggi sem flýtur hvort sem er — einn sem þú sprettir út með `Super + T`, eða forrit sem opnast alltaf fljótandi — heldur áfram að fljóta þegar vinnusvæðið fer aftur í flísalagningu. Efri stikan merkir vinnusvæðið sem þú ert á með framsetningu þess: ferning fyrir dwindle, þríhyrning fyrir fljótandi og hring fyrir skrun. Að smella á það merki fer líka í hring í gegnum framsetningarnar, og það sama gerir skjáhnappurinn á fartölvum sem hafa slíkan.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Valið er fyrir hvert vinnusvæði og það helst. Þannig geturðu haldið vinnusvæði 1 í dwindle fyrir vafur og vinnusvæði 2 í skrun fyrir kóða, og þau koma þannig til baka eftir endurræsingu.

Ef þú vilt nota skrunframsetninguna sem sjálfgefna geturðu stillt það í `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Fljótandi vinnusvæði

Fljótandi vinnusvæði virkar eins og hefðbundið skjáborð: gluggar skarast og þú færir þá og stærðarstillir sjálfur. Sérhver gluggi fær titilstiku í litum þemans þíns, með hnöppum til að lágmarka, hámarka, flísaleggja og loka. `Super + M` lágmarkar líka gluggann í fókus. Lágmarkaður gluggi bíður í dokkunni; smelltu á forritið hans til að sækja hann aftur. Smelltu á glugga til að færa hann fram. Breyttu stærð hans frá hvaða jaðri eða horni sem er. Tvísmelltu á titilstiku til að hámarka gluggann en halda efri stikunni sýnilegri, og aftur til að fá gömlu stærðina hans til baka. Chrome og aðrir vafrar byggðir á Chromium, Disks og Document Viewer sleppa titilstikunni og nota eigin haus í staðinn; `Super + Alt + F` hámarkar þá og `Super + M` lágmarkar þá.

Sérhvert vinnusvæði hefur dokku, með festum forritunum þínum, öllu sem er í gangi, og grind af öllum forritum á bak við forritahnappinn, sem `Super + Alt + Space` og _Forrit_ í Omarchy-valmyndinni opna líka. Hægrismelltu á forrit á grindinni, eða ýttu á `Delete`, til að fjarlægja það. Smelltu á forrit til að opna það, eða til að færa gluggann þess fram; smelltu aftur til að fara í hring í gegnum glugga þess. Files sækir aðeins glugga til baka af vinnusvæðinu sem þú ert á og opnar annars nýjan, og Terminal og Agent ræsa alltaf annan til viðbótar, þótt lágmarkaður gluggi komi fyrst til baka. Miðjusmellur opnar nýjan glugga. Dragðu tákn eftir dokkunni til að færa það; að draga forrit í gangi inn á milli hinna heldur því þar. Hægrismelltu til að halda forriti í dokkunni, taka það út eða hætta í því. Dokkan helst úti á meðan vinnusvæði er tómt, og um leið og vinnusvæðið hefur glugga felur hún sig þar til bendillinn nær að jaðri hennar. Gluggi á fullum skjá felur hana alveg. Dragðu forritahnappinn í átt að öðrum jaðri skjásins til að færa dokkuna þangað. Hægrismelltu á hann fyrir _Staðsetningu_, til að velja jaðar, _Framsetningu_, til að stilla sjálfgefnu framsetninguna eins og _Útlit > Framsetning vinnusvæðis_ gerir, og _Sýnileika_, til að halda dokkunni alltaf á, láta fyrsta forritið fela hana, eða halda henni alltaf falinni. `omarchy dock visibility always` stillir það úr útstöð. Táknin standa ber á því sem er á bak við þau; _Bakgrunnur_ í sömu valmynd setur óskarpa hillu undir þau, eins og _Útlit > Dokka > Bakgrunnur dokku_ og `omarchy dock backdrop on` gera. Staðsetningin er líka undir _Útlit > Dokka > Staðsetning dokku_, og `omarchy dock position left` stillir hana úr útstöð. Forrit sem þú heldur í dokkunni eru dauf á meðan þau eru ekki í gangi. Til að slökkva á dokkunni skaltu nota _Útlit > Dokka > Sýnileiki dokku > Slökkva á dokku_ eða `omarchy dock visibility off`.

Ný vinnusvæði, og öll sem þú hefur ekki gefið eigin framsetningu með `Super + L`, nota sjálfgefnu framsetninguna. Að breyta sjálfgefnu framsetningunni endurstillir hvert vinnusvæði án glugga á hana, en vinnusvæði með glugga á heldur framsetningunni sem það hefur. Gluggi sem er lágmarkaður í dokkuna telst enn sem gluggi á vinnusvæðinu sem hann fór af. Veldu hana undir _Útlit > Framsetning vinnusvæðis_: Flísalagning, Fljótandi eða Skrun. `omarchy hyprland workspace layout default scrolling` stillir hana úr útstöð.

### Að hópa glugga

Hægt er að hópa glugga með `Super + G`. Þegar þú ert kominn í hóp mun sérhver gluggi sem þú ræsir á meðan það er virkt tilheyra hópnum. Þú getur færst á milli þessara hópuðu glugga með `Super + Ctrl + Arrow Left/Right` eða `Super + Alt + 1/2/3/4` til að fara beint á hópaða glugga í röð.

Þú getur fært glugga út úr hópnum með `Super + Alt + G` eða tekið allan hópinn í sundur með því að ýta aftur á `Super + G`. Að lokum geturðu fært glugga fyrir utan hópinn inn í hann með `Super + Alt + Arrows`.

### Að spretta gluggum út

Þú getur sprett glugga út úr úthlutun vinnusvæðis hans með `Super + O`. Það festir hann sem fljótandi glugga sem fylgir þér á hvaða vinnusvæði sem þú ferð á. Frábært fyrir myndbandsspilar og þess háttar.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad-vinnusvæði

Til er sérstakt Scratchpad-vinnusvæði í fullri stærð sem leggst yfir vinnusvæðið sem þú ert á hverju sinni. Þú opnar það sem er á því með `Super + S`, og þú setur glugga þangað með `Super + Alt + S`.

Það hentar vel fyrir stýringar eða útstöð sem þú vilt nota hratt án þess að yfirgefa núverandi vinnusvæði.

### Quake-stjórnborð

Að lokum er til Quake-stjórnborð í hálfri hæð sem fellur niður yfir vinnusvæðið sem þú ert á hverju sinni. Kveiktu og slökktu á því með `Super + the key above Tab` (grave á bandarískum lyklaborðsuppsetningum), og settu glugga þangað með `Super + Shift + the key above Tab`.

Í fyrsta skipti sem það opnast ræsir það sjálfgefna agent-inn þinn, eða biður þig að velja einn ef þú hefur ekki valið einn enn. Á meðan stjórnborðið heldur einum glugga fellur það niður sem miðjusett spjald í stað þess að spanna skjáinn. Settu annað forrit á það og það fer aftur í fulla breidd, svo þau tvö hafa pláss til að sitja hlið við hlið.

Til að færa glugga af annaðhvort Scratchpad-inu eða stjórnborðinu skaltu senda hann beint á annað vinnusvæði með einhverju á borð við `Super + Shift + 1`.

### Þetta tekur smá tíma að venjast!

Það tekur smá tíma að venjast því að flakka um skjáborðið þitt svona, en þegar þú gerir það verður erfitt að fara aftur í hefðbundna skjáborðsupplifun sem er rekin með mús!
