# Leiðsögn

Allt í Omarchy gerist í gegnum lyklaborðið — _ALLT!_ Þegar kerfið ræsist í fyrsta sinn geturðu bókstaflega ekki gert neitt með músinni einni saman. En þú getur ýtt á `Super + Space` til að birta Omarchy-valmyndina og þaðan geturðu gert nánast allt.

En Omarchy-valmyndin er ekki einu sinni ætluð sem aðalleiðin til að stjórna kerfinu mestan tímann. Við getum verið hraðari en það! Öll mikilvægustu forritin eru bundin beint við einstaka flýtihnappa. Þú ræsir skelina með `Super + Return` og vafra með `Super + Shift + Return`. Prófaðu að gera annað á eftir hinu og þú sérð töfra flísaskipulags Hyprland í verki:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Þú getur síðan ýtt á `Super + J` til að stafla þeim ofan á hvorn annan í stað þess að hafa þau hlið við hlið:

 ![navigation-stacked](images/navigation-stacked.webp)

Ýttu aftur á `Super + J` til að færa þau aftur í stöðuna hlið við hlið. Prófaðu síðan `Super + Shift + Arrow Right` á meðan þú ert í vafranum til að víxla gluggunum.

Prófaðu nú `Super + Shift + T` til að ræsa virkniskjáinn. Hann birtist sem fljótandi gluggi, með titilstiku til að draga hann til og hnöppum til að lágmarka, hámarka, flísa og loka honum. Sérhver fljótandi gluggi fær eina slíka, hvar sem hann er. Þú getur flísað hann með flísahnappinum hans eða `Super + T` (og ýtt aftur á það til að gera hann fljótandi aftur, því flísaður gluggi hefur enga titilstiku). Ýttu nú á `Super + Shift + F` til að opna skráarstjórann. Þú verður með snyrtilega fjórskipta uppsetningu:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Þú ferð á milli glugganna sem þú vilt hafa virka með `Super + Arrow`. Það skiptir um fókus og færir bendilinn í miðju nýja forritsins. Við brún skjás heldur það áfram yfir á skjáinn þeim megin.

Ef þú ýtir á `Super + Shift + 2` færir þú forritið sem nú er í fókus yfir á annað vinnusvæðið. `Super + Shift + 1` færir það aftur til baka. (Og `Super + Shift + Alt + 2` færir forritið sem nú er í fókus yfir á annað vinnusvæðið án þess að skipta yfir á það).

Með fleiri en einum skjá hefur sérhver skjár vinnusvæði 1 til 10 út af fyrir sig. `Super + 2` fer á annað vinnusvæði skjásins sem þú ert á, og efsta stika hvers skjás sýnir vinnusvæði hans sjálfs og það sem hann sýnir. `Super + Tab` fer í gegnum vinnusvæði skjásins sem þú ert á í hring. `Super + Shift + Ctrl + Arrows` færir gluggann sem þú ert á yfir á skjáinn í þá átt, á vinnusvæðið sem hann sýnir, og `Super + Shift + Alt + Arrows` færir vinnusvæðið sem þú ert á yfir á skjáinn í þá átt, þar sem það fær sama númer ef það er laust. Skjár heldur vinnusvæðum sínum þegar þú tekur hann úr sambandi: þau sameinast vinnusvæðum annars skjás, númeruð á eftir þeim sem hann hefur fyrir, og fara aftur undir gömlu númerin sín þegar skjárinn kemur aftur.

Ef þú heldur inni `Super` og notar músina til að smella á glugga geturðu endurraðað því hvar hann situr. Ef þú heldur inni `Super` og notar hægri hnappinn á músinni geturðu breytt stærð gluggans frjálslega.

Þú lokar glugga með `Super + W` eða `Super + Q` (og lokar öllum gluggum með `Ctrl + Alt + Delete`).

Þú getur líka farið í fullan skjá með `Super + F` eða jafnvel bara í fulla breidd (og haldið efstu stikunni) með `Super + Alt + F` eða í fullan skjá innan glugga með `Super + Ctrl + F` (gott fyrir YouTube!).

### Dwindle á móti skrunskipulagi

Sjálfgefið skipulag Omarchy heitir dwindle. Það heldur öllum gluggum sem þú opnar á einu vinnusvæði sýnilegum á öllum tímum, jafnvel þótt það þurfi að minnka þá.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

En þú getur líka valið að breyta vinnusvæði í skrunskipulagið þar sem gluggar raðast hlið við hlið, út fyrir sýnilega brún skjásins. Eða þú getur gert það fljótandi, þar sem gluggar skarast frjálslega og þú setur þá niður sjálfur.

Að ýta á `Super + L` gerir eitt vinnusvæði fljótandi, að ýta aftur á það gerir það að skrunskipulagi, og þriðji smellurinn færir það aftur í dwindle. `Super + Alt + L` fer í gegnum þau í hina áttina. Gluggi sem flýtur hvort sem er — einn sem þú sprattir út með `Super + T`, eða forrit sem alltaf opnast fljótandi — heldur áfram að fljóta þegar vinnusvæðið fer aftur í flísaskipulag. Efsta stikan merkir vinnusvæðið sem þú ert á með skipulagi þess: ferningur fyrir dwindle, þríhyrningur fyrir fljótandi og hringur fyrir skrun. Að smella á merkið fer líka í gegnum skipulögin í hring, og það gerir skjáhnappurinn á fartölvum sem hafa slíkan líka.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Valið er fyrir hvert vinnusvæði, og það helst. Svo þú getur haldið vinnusvæði 1 í dwindle fyrir vafur og vinnusvæði 2 í skrun fyrir kóða, og þau koma aftur þannig eftir endurræsingu.

Ef þú vilt nota skrunskipulagið sem sjálfgefið geturðu stillt það í `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Fljótandi vinnusvæði

Fljótandi vinnusvæði virkar eins og hefðbundið skjáborð: gluggar skarast, og þú færir þá og breytir stærð þeirra sjálfur. Sérhver gluggi fær titilstiku í litum þemans þíns, með hnöppum til að lágmarka, hámarka, flísa og loka. `Super + M` lágmarkar líka gluggann sem er í fókus. Lágmarkaður gluggi bíður í dokkunni; smelltu á forrit hans til að koma honum aftur. Smelltu á glugga til að koma honum fram. Breyttu stærð hans frá hvaða brún eða horni sem er. Tvísmelltu á titilstiku til að hámarka gluggann á meðan efsta stikan er áfram sýnileg, og aftur til að fá gömlu stærðina hans til baka. Chrome og aðrir vafrar byggðir á Chromium, Disks og Document Viewer sleppa titlistikunni og nota eigin haus í staðinn; `Super + Alt + F` hámarkar þá, og `Super + M` lágmarkar þá.

Sérhvert vinnusvæði hefur dokku, með festum forritum þínum, öllu sem er í gangi og rúðuneti með öllum forritum á bak við forritahnappinn, sem `Super + Alt + Space` og _Forrit_ í Omarchy-valmyndinni opna líka. Hægrismelltu á forrit á rúðunetinu, eða ýttu á `Delete`, til að fjarlægja það. Smelltu á forrit til að opna það, eða til að koma glugga þess fram; smelltu aftur til að fara í gegnum glugga þess í hring. Files kemur aðeins með glugga aftur af vinnusvæðinu sem þú ert á og opnar annars nýjan, og Terminal og Agent ræsa alltaf annan til viðbótar, þótt lágmarkaður gluggi komi fyrst aftur. Miðsmellur opnar nýjan glugga. Dragðu tákn eftir dokkunni til að færa það; að draga forrit í gangi inn á milli hinna heldur því þar. Hægrismelltu til að halda forriti í dokkunni, taka það út, eða hætta í því. Dokkan helst úti á meðan vinnusvæði er tómt, og þegar vinnusvæðið hefur glugga felur hún sig þar til bendillinn nær að brún hennar. Gluggi í fullum skjá felur hana alveg. Dragðu forritahnappinn að annarri brún skjásins til að færa dokkuna þangað. Hægrismelltu á hann fyrir _Staðsetningu_, til að velja brún, _Skipulag_, til að stilla sjálfgefið skipulag eins og _Útlit > Skipulag vinnusvæðis_ gerir, og _Sýnileika_, til að halda dokkunni alltaf á, láta fyrsta forritið fela hana, eða halda henni alltaf falinni. `omarchy dock visibility always` stillir það úr skel. Táknin standa ber á tómu vinnusvæði, og á glerkenndri hillu sem þokar út það sem er á bak við þau þegar vinnusvæðið hefur glugga; _Bakgrunnur_ í sömu valmynd heldur þeim í staðinn alltaf _Glerkenndum_ eða _Berum_, eins og _Útlit > Dokka > Bakgrunnur dokku_ og `omarchy dock background glassy` gera. Staðsetningin er líka undir _Útlit > Dokka > Staðsetning dokku_, og `omarchy dock position left` stillir hana úr skel. Forrit sem þú heldur í dokkunni eru dauf á meðan þau eru ekki í gangi. Til að slökkva á dokkunni skaltu nota _Útlit > Dokka > Sýnileiki dokku > Slökkva á dokku_ eða `omarchy dock visibility off`.

Ný vinnusvæði, og öll sem þú hefur ekki gefið eigið skipulag með `Super + L`, nota sjálfgefna skipulagið. Að breyta sjálfgefna skipulaginu endurstillir hvert vinnusvæði án glugga í það, á meðan eitt með glugga á heldur skipulaginu sem það hefur. Gluggi sem lágmarkaður er í dokkuna telst enn sem gluggi á vinnusvæðinu sem hann yfirgaf. Veldu það undir _Útlit > Skipulag vinnusvæðis_: Flísar, Fljótandi, eða Skrun. `omarchy hyprland workspace layout default scrolling` stillir það úr skel.

### Að hópa glugga

Hægt er að hópa glugga með `Super + G`. Þegar þú ert kominn í hóp mun sérhver gluggi sem þú ræsir á meðan það er virkt tilheyra hópnum. Þú getur farið á milli þessara hópuðu glugga með `Super + Ctrl + Arrow Left/Right` eða `Super + Alt + 1/2/3/4` til að fara beint á hópaða glugga í röð.

Þú getur fært glugga út úr hópnum með `Super + Alt + G` eða tekið allan hópinn í sundur með því að ýta aftur á `Super + G`. Að lokum geturðu fært glugga utan hópsins inn í hann með `Super + Alt + Arrows`.

### Að spretta gluggum út

Þú getur sprett glugga út úr úthlutun vinnusvæðis hans með `Super + O`. Það festir hann sem fljótandi glugga sem fylgir þér á hvaða vinnusvæði sem þú ferð á. Frábært fyrir myndbandsspilar og þess háttar.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Kladdavinnusvæði

Það er sérstakt kladdavinnusvæði í fullri stærð sem leggst yfir hvaða vinnusvæði sem þú ert á. Þú opnar það sem er á því með `Super + S`, og þú setur glugga þar með `Super + Alt + S`.

Það virkar vel fyrir stjórntæki eða skel sem þú vilt nota hratt án þess að yfirgefa núverandi vinnusvæði.

### Quake-stjórnborð

Að lokum er það Quake-stjórnborð í hálfri hæð sem fellur niður yfir hvaða vinnusvæði sem þú ert á. Kveiktu og slökktu á því með `Super + the key above Tab` (grave á US skipulögum), og settu glugga þar með `Super + Shift + the key above Tab`.

Í fyrsta sinn sem það opnast ræsir það sjálfgefna agentinn þinn, eða biður þig að velja einn ef þú hefur ekki valið einn enn. Á meðan stjórnborðið heldur einum glugga fellur það niður sem miðjusett spjald í stað þess að teygja sig yfir skjáinn. Settu annað forrit á það og það fer aftur í fulla breidd, svo þau tvö hafi pláss til að sitja hlið við hlið.

Til að færa glugga af annaðhvort kladdavinnusvæðinu eða stjórnborðinu skaltu senda hann beint á annað vinnusvæði með einhverju eins og `Super + Shift + 1`.

### Þetta tekur smá tíma að venjast!

Það tekur smá tíma að venjast því að fara svona um skjáborðið þitt, en þegar þú gerir það verður erfitt að fara aftur í hefðbundna músdrifna skjáborðsupplifun!
