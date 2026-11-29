# Flakk

Allt í Omarchy gerist með lyklaborðinu — _ALLT!_ Þegar kerfið ræsist í fyrsta skipti geturðu bókstaflega ekki gert neitt með músinni einni. En þú getur ýtt á `Super + Space` til að birta Omarchy Menu og þaðan geturðu gert nánast allt.

En Omarchy-valmyndin er ekki einu sinni ætluð sem aðalleiðin til að stjórna kerfinu mestan tímann. Við getum gert þetta hraðar en það! Öll mikilvægustu forritin eru bundin beint við einstaka flýtilykla. Þú ræsir terminalinn með `Super + Return` og vafra með `Super + Shift + Return`. Prófaðu annað á eftir hinu og þú sérð töfra Hyprland í flísalagningu að verki:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Þá geturðu ýtt á `Super + J` til að stafla þeim hverjum ofan á annan í stað þess að hafa þá hlið við hlið:

 ![navigation-stacked](images/navigation-stacked.webp)

Ýttu aftur á `Super + J` til að færa þá aftur í stöðuna hlið við hlið. Prófaðu síðan `Super + Shift + Arrow Right` á meðan þú ert í vafranum til að víxla gluggunum.

Prófaðu nú `Super + Shift + T` til að ræsa Activity monitor. Hann birtist sem fljótandi gluggi, með titilstiku til að draga hann til og hnappa til að lágmarka, hámarka, flísaleggja og loka honum. Sérhver fljótandi gluggi fær eina slíka, hvar sem hann er. Þú getur flísalagt hann með flísalagningarhnappinum hans eða `Super + T` (og ýtt aftur á það til að gera hann fljótandi aftur, því flísalagður gluggi hefur enga titilstiku). Ýttu nú á `Super + Shift + F` til að opna skráarstjórann. Þú verður með snyrtilega fjögurra glugga uppsetningu:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Þú ferð á milli gluggans sem þú vilt að sé virkur með `Super + Arrow`. Það skiptir um fókus og færir bendilinn í miðju nýja forritsins. Við jaðar skjás heldur það áfram yfir á skjáinn þeim megin.

Ef þú ýtir á `Super + Shift + 2` færirðu forritið sem nú er í fókusi yfir á annað vinnusvæðið. `Super + Shift + 1` færir það aftur til baka. (Og `Super + Shift + Alt + 2` færir forritið sem nú er í fókusi yfir á annað vinnusvæðið án þess að skipta yfir á það).

Með fleiri en einum skjá hefur sérhver skjár sín eigin vinnusvæði 1 til 10. `Super + 2` fer á annað vinnusvæði skjásins sem þú ert á, og efsta stika hvers skjás sýnir vinnusvæðin sín og það sem hún sýnir. `Super + Tab` fer í gegnum vinnusvæðin á skjánum sem þú ert á í hring. `Super + Shift + Ctrl + Arrows` færir gluggann sem þú ert á yfir á skjáinn í þá átt, á vinnusvæðið sem hann sýnir, og `Super + Shift + Alt + Arrows` færir vinnusvæðið sem þú ert á yfir á skjáinn í þá átt, þar sem það tekur sama númer ef það er laust. Skjár heldur vinnusvæðum sínum þegar þú tekur hann úr sambandi: þau sameinast vinnusvæðum annars skjás, númeruð á eftir þeim sem sá hefur fyrir, og fara aftur undir gömlu númerin sín þegar skjárinn kemur til baka.

Ef þú heldur `Super` niðri og notar músina til að smella á glugga geturðu endurraðað hvar hann situr. Ef þú heldur `Super` niðri og notar hægri hnappinn á músinni geturðu breytt stærð gluggans að vild.

Þú lokar glugga með `Super + W` eða `Super + Q` (og lokar öllum gluggum með `Ctrl + Alt + Delete`).

Þú getur líka farið í fullan skjá með `Super + F` eða jafnvel bara í fulla breidd (og haldið efstu stikunni) með `Super + Alt + F` eða í fullan skjá innan glugga með `Super + Ctrl + F` (gott fyrir YouTube!).

### Dwindle á móti scrolling-uppsetningu

Sjálfgefin uppsetning Omarchy heitir dwindle. Hún heldur öllum gluggunum sem þú opnar á einu vinnusvæði sýnilegum á öllum stundum, jafnvel þótt hún þurfi að minnka þá.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

En þú getur líka valið að breyta vinnusvæði í scrolling-uppsetninguna þar sem gluggar raðast hlið við hlið, út fyrir sýnilegan jaðar skjásins. Eða þú getur gert það fljótandi, þar sem gluggar skarast að vild og þú setur þá sjálfur niður.

Að ýta á `Super + L` gerir eitt vinnusvæði fljótandi, að ýta aftur á það gerir það að scrolling og þriðji smellurinn færir það aftur í dwindle. `Super + Alt + L` fer í gegnum þau í hina áttina. Gluggi sem flýtur hvort sem er — einn sem þú sprettir út með `Super + T`, eða forrit sem opnast alltaf fljótandi — heldur áfram að fljóta þegar vinnusvæðið fer aftur í flísalagningu. Efsta stikan merkir vinnusvæðið sem þú ert á með uppsetningu þess: ferningur fyrir dwindle, þríhyrningur fyrir fljótandi og hringur fyrir scrolling. Að smella á það merki fer líka í gegnum uppsetningarnar í hring, og það gerir skjáhnappurinn líka á fartölvum sem hafa slíkan.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Valið gildir fyrir hvert vinnusvæði fyrir sig, og það helst. Þannig geturðu haldið vinnusvæði 1 í dwindle fyrir vafur og vinnusvæði 2 í scrolling fyrir kóða, og þau koma þannig til baka eftir endurræsingu.

Ef þú vilt nota scrolling-uppsetninguna sem sjálfgefna geturðu stillt það í `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Fljótandi vinnusvæði

Fljótandi vinnusvæði virkar eins og hefðbundið skjáborð: gluggar skarast, og þú færir þá og breytir stærð þeirra sjálfur. Sérhver gluggi fær titilstiku í litum þemans þíns, með hnappa til að lágmarka, hámarka, flísaleggja og loka. `Super + M` lágmarkar líka gluggann sem er í fókusi. Lágmarkaður gluggi bíður í forritastikunni; smelltu á forritið hans til að koma honum aftur. Smelltu á glugga til að koma honum fram. Breyttu stærð hans frá hvaða jaðri eða horni sem er. Tvísmelltu á titilstiku til að hámarka gluggann en halda efstu stikunni sýnilegri, og aftur til að fá gömlu stærðina hans aftur. Chrome og aðrir Chromium-byggðir vafrar, Disks og Document Viewer sleppa titlistikunni og nota sinn eigin haus í staðinn; `Super + Alt + F` hámarkar þá, og `Super + M` lágmarkar þá.

Sérhvert vinnusvæði hefur forritastiku, með festum forritum þínum, öllu því sem er í gangi, og neti allra forrita á bak við forritahnappinn, sem `Super + Alt + Space` og _Forrit_ í Omarchy-valmyndinni opna líka. Hægrismelltu á forrit í netinu, eða ýttu á `Delete`, til að fjarlægja það. Smelltu á forrit til að opna það, eða til að koma glugganum þess fram; smelltu aftur til að fara í gegnum gluggana þess í hring. Files kemur aðeins með glugga aftur af vinnusvæðinu sem þú ert á og opnar annars nýjan, og Terminal og Agent ræsa alltaf annan til viðbótar, þótt lágmarkaður gluggi komi fyrst aftur. Miðjusmellur opnar nýjan glugga. Dragðu tákn eftir forritastikunni til að færa það; að draga forrit í gangi inn á milli hinna heldur því þar. Hægrismelltu til að halda forriti í forritastikunni, taka það þaðan eða hætta í því. Forritastikan helst úti á meðan vinnusvæði er tómt, og um leið og vinnusvæðið hefur glugga felur hún sig þar til bendillinn nær að jaðri hennar. Gluggi í fullum skjá felur hana alveg. Dragðu forritahnappinn í átt að öðrum jaðri skjásins til að færa forritastikuna þangað. Hægrismelltu á hann fyrir _Staðsetning_, til að velja jaðar, _Uppsetning_, til að stilla sjálfgefnu uppsetninguna eins og _Útlit > Uppsetning vinnusvæðis_ gerir, og _Sýnileiki_, til að halda forritastikunni alltaf á, láta fyrsta forritið fela hana eða halda henni alltaf falinni. `omarchy dock visibility always` stillir það frá terminal. Staðsetningin er líka undir _Útlit > Forritastika > Staðsetning forritastiku_, og `omarchy dock position left` stillir hana frá terminal. Forrit sem þú heldur í forritastikunni eru dauf á meðan þau eru ekki í gangi. Til að takmarka forritastikuna við fljótandi vinnusvæði skaltu nota _Útlit > Forritastika > Forritastika aðeins á fljótandi_ eða `omarchy dock tiling off`.

Ný vinnusvæði, og öll þau sem þú hefur ekki gefið sína eigin uppsetningu með `Super + L`, nota sjálfgefnu uppsetninguna. Að breyta sjálfgefninni endurstillir hvert vinnusvæði án glugga á hana, en vinnusvæði með glugga á sér heldur uppsetningunni sem það hefur. Gluggi sem er lágmarkaður í forritastikuna telst enn sem gluggi á vinnusvæðinu sem hann fór frá. Veldu hana undir _Útlit > Uppsetning vinnusvæðis_: Flísalagning, Fljótandi eða Scrolling. `omarchy hyprland workspace layout default scrolling` stillir hana frá terminal.

### Að hópa glugga

Hægt er að hópa glugga með `Super + G`. Þegar þú ert kominn í hóp mun sérhver gluggi sem þú ræsir á meðan hann er virkur tilheyra hópnum. Þú getur farið á milli þessara hópuðu glugga með `Super + Ctrl + Arrow Left/Right` eða `Super + Alt + 1/2/3/4` til að fara beint á hópaða glugga í röð.

Þú getur fært glugga út úr hópuninni með `Super + Alt + G` eða tekið allan hópinn í sundur með því að ýta aftur á `Super + G`. Að lokum geturðu fært glugga utan hópsins inn í hann með `Super + Alt + Arrows`.

### Að spretta gluggum út

Þú getur sprottið glugga út úr úthlutun vinnusvæðisins hans með `Super + O`. Það festir hann sem fljótandi glugga sem fylgir þér á hvaða vinnusvæði sem þú ferð á. Frábært fyrir myndbandsspilar og þess háttar.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Kladdavinnusvæði

Það er sérstakt kladdavinnusvæði í fullri stærð sem leggst yfir vinnusvæðið sem þú ert á hverju sinni. Þú opnar það sem er á því með `Super + S`, og þú setur glugga þar með `Super + Alt + S`.

Það virkar vel fyrir stjórntæki eða terminal sem þú vilt nota fljótt án þess að yfirgefa núverandi vinnusvæði.

### Quake-stjórnborð

Að lokum er til Quake-stjórnborð í hálfri hæð sem fellur niður yfir vinnusvæðið sem þú ert á hverju sinni. Kveiktu og slökktu á því með `Super + the key above Tab` (grave á bandarískum lyklaborðum), og settu glugga þar með `Super + Shift + the key above Tab`.

Í fyrsta skipti sem það opnast ræsir það sjálfgefna umboðsmanninn þinn, eða biður þig að velja einn ef þú hefur ekki valið einn enn. Á meðan stjórnborðið heldur einum glugga fellur það niður sem miðjusett spjald í stað þess að spanna skjáinn. Settu annað forrit á það og það fer aftur í fulla breidd, svo þau tvö hafi rými til að sitja hlið við hlið.

Til að færa glugga af annaðhvort kladdavinnusvæðinu eða stjórnborðinu skaltu senda hann beint á annað vinnusvæði með einhverju eins og `Super + Shift + 1`.

### Þetta tekur smá tíma að venjast!

Það tekur smá tíma að venjast því að fara um skjáborðið þitt svona, en þegar þú gerir það verður erfitt að fara aftur í hefðbundna, músdrifna skjáborðsupplifun!
