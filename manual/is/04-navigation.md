# Flakk

Allt í Omarchy gerist í gegnum lyklaborðið — _ALLT!_ Þegar kerfið ræsir í fyrsta skipti geturðu bókstaflega ekki gert neitt með músinni einni saman. En þú getur ýtt á `Super + Space` til að birta Omarchy Menu og þaðan geturðu gert nánast allt.

En Omarchy-valmyndin á ekki einu sinni að vera helsta leiðin til að stjórna kerfinu mestan tímann. Við getum orðið hraðari en það! Öll mikilvægustu forritin eru bundin beint við einstaka flýtilykla. Þú ræsir skjáhermi með `Super + Return` og vafra með `Super + Shift + Return`. Prófaðu að gera annað á eftir hinu og þú sérð töfra flísaleggingar Hyprland í verki:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Þú getur síðan ýtt á `Super + J` til að stafla þeim hvorn ofan á annan í stað þess að hafa þá hlið við hlið:

 ![navigation-stacked](images/navigation-stacked.webp)

Ýttu aftur á `Super + J` til að færa þá aftur í stöðurnar hlið við hlið. Prófaðu síðan `Super + Shift + Arrow Right` á meðan þú ert í vafranum til að víxla gluggunum.

Prófaðu nú `Super + Shift + T` til að ræsa Activity monitor. Hann birtist sem fljótandi gluggi, með titilstiku til að draga hann í og hnöppum til að lágmarka, hámarka og loka honum. Sérhver fljótandi gluggi fær eina slíka, hvar sem hann er. Þú getur flísalagt hann með `Super + T` (og ýtt aftur á það til að gera hann fljótandi aftur). Ýttu nú á `Super + Shift + F` til að opna skráarstjórann. Þú verður með snyrtilega fjögurra glugga uppsetningu:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Þú ferð á milli gluggans sem þú vilt að sé virkur með `Super + Arrow`. Það skiptir um fókus og færir bendilinn í miðju nýja forritsins. Við jaðar skjás heldur það áfram yfir á skjáinn þeim megin.

Ef þú ýtir á `Super + Shift + 2` færir þú forritið sem nú er í fókus yfir á annað vinnusvæðið. `Super + Shift + 1` færir það til baka. (Og `Super + Shift + Alt + 2` færir forritið sem nú er í fókus yfir á annað vinnusvæðið án þess að skipta yfir á það).

Með fleiri en einum skjá hefur sérhver skjár vinnusvæði 1 til 10 út af fyrir sig. `Super + 2` fer á annað vinnusvæði skjásins sem þú ert á og efsta stika sérhvers skjás sýnir eigin vinnusvæði hans og það vinnusvæði sem hann sýnir. `Super + Tab` fer í hring í gegnum vinnusvæðin á skjánum sem þú ert á. `Super + Shift + Ctrl + Arrows` færir gluggann sem þú ert á yfir á skjáinn í þá átt, á vinnusvæðið sem hann sýnir, og `Super + Shift + Alt + Arrows` færir vinnusvæðið sem þú ert á yfir á skjáinn í þá átt, þar sem það tekur sama númer ef það er laust. Skjár heldur vinnusvæðum sínum þegar þú tekur hann úr sambandi: þau sameinast vinnusvæðum annars skjás, númeruð á eftir þeim sem hann hefur þegar, og fara aftur undir gömlu númerin sín þegar skjárinn kemur til baka.

Ef þú heldur inni `Super` og notar músina til að smella á glugga geturðu endurraðað hvar hann situr. Ef þú heldur inni `Super` og notar hægri hnappinn á músinni geturðu breytt stærð gluggans að vild.

Þú lokar glugga með `Super + W` eða `Super + Q` (og lokar öllum gluggum með `Ctrl + Alt + Delete`).

Þú getur líka farið á fullan skjá með `Super + F` eða jafnvel bara í fulla breidd (og haldið efstu stikunni) með `Super + Alt + F` eða á fullan skjá innan glugga með `Super + Ctrl + F` (gott fyrir YouTube!).

### Dwindle á móti skrunskipulagi

Sjálfgefið skipulag Omarchy heitir dwindle. Það heldur öllum gluggunum sem þú opnar á einu vinnusvæði sýnilegum öllum stundum, jafnvel þótt það þurfi að minnka þá.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

En þú getur líka valið að breyta vinnusvæði í skrunskipulagið þar sem gluggar raðast hlið við hlið, út fyrir sýnilegan jaðar skjásins. Eða þú getur gert það fljótandi, þar sem gluggar skarast frjálst og þú setur þá niður sjálfur.

Að ýta á `Super + L` gerir eitt vinnusvæði fljótandi, að ýta aftur gerir það að skrunskipulagi og þriðji smellurinn færir það aftur í dwindle. `Super + Alt + L` fer í gegnum þau í hina áttina. Gluggi sem flýtur hvort sem er — gluggi sem þú tókst út með `Super + T`, eða forrit sem opnast alltaf fljótandi — heldur áfram að fljóta þegar vinnusvæðið fer aftur í flísaleggingu. Efsta stikan merkir vinnusvæðið sem þú ert á með skipulagi þess: ferningur fyrir dwindle, þríhyrningur fyrir fljótandi og hringur fyrir skrun. Að smella á það merki fer líka í hring í gegnum skipulögin, og það gerir skjáhnappurinn á fartölvum sem hafa slíkan hnapp líka.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Valið gildir fyrir hvert vinnusvæði fyrir sig og það helst. Þannig geturðu haft vinnusvæði 1 í dwindle fyrir vafur og vinnusvæði 2 í skrun fyrir kóða, og þau munu koma þannig aftur eftir endurræsingu.

Ef þú vilt nota skrunskipulagið sem sjálfgefið skipulag geturðu stillt það í `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Fljótandi vinnusvæði

Fljótandi vinnusvæði virkar eins og hefðbundið skjáborð: gluggar skarast og þú færir þá og breytir stærð þeirra sjálfur. Sérhver gluggi fær titilstiku í litum þemans þíns, með hnöppum til að lágmarka, hámarka og loka. `Super + M` lágmarkar líka gluggann sem er í fókus. Lágmarkaður gluggi bíður í dockinu; smelltu á forritið hans til að fá hann aftur. Smelltu á glugga til að færa hann fram. Breyttu stærð hans frá hvaða jaðri eða horni sem er. Tvísmelltu á titilstiku til að hámarka gluggann en halda efstu stikunni sýnilegri, og aftur til að fá gömlu stærðina hans aftur. Chrome og aðrir vafrar byggðir á Chromium, Disks og Document Viewer sleppa titilstikunni og nota eigin haus í staðinn; `Super + Alt + F` hámarkar þá og `Super + M` lágmarkar þá.

Sérhvert vinnusvæði hefur dock, með festum forritunum þínum, öllu sem er í gangi og rist af öllum forritum á bak við forritahnappinn, sem `Super + Alt + Space` og _Apps_ í Omarchy-valmyndinni opna líka. Hægrismelltu á forrit á ristinni, eða ýttu á `Delete`, til að fjarlægja það. Smelltu á forrit til að opna það, eða til að færa gluggann þess fram; smelltu aftur til að fara í hring í gegnum glugga þess. Files færir aðeins aftur glugga frá vinnusvæðinu sem þú ert á og opnar annars nýjan, og Terminal og Agent ræsa alltaf annan til viðbótar, þótt lágmarkaður gluggi komi fyrst aftur. Miðjusmellur opnar nýjan glugga. Dragðu tákn eftir dockinu til að færa það; að draga forrit í gangi inn á milli hinna heldur því þar. Hægrismelltu til að halda forriti í dockinu, taka það út, eða hætta í því. Dockið helst úti á meðan vinnusvæði er tómt, og um leið og vinnusvæðið hefur glugga felur það sig þar til bendillinn nær að jaðri þess. Gluggi á fullum skjá felur það alveg. Dragðu forritahnappinn í átt að öðrum jaðri skjásins til að færa dockið þangað. Hægrismelltu á hann fyrir _Position_, til að velja jaðar, _Layout_, til að stilla sjálfgefið skipulag eins og _Appearance > Workspace Layout_ gerir, og _Visibility_, til að hafa dockið alltaf kveikt, láta fyrsta forritið fela það, eða hafa það alltaf falið. `omarchy dock visibility always` stillir það frá skjáhermi. Staðsetningin er líka undir _Appearance > Dock > Dock Position_, og `omarchy dock position left` stillir hana frá skjáhermi. Forrit sem þú heldur í dockinu eru dauf á meðan þau eru ekki í gangi. Til að takmarka dockið við fljótandi vinnusvæði skaltu nota _Appearance > Dock > Dock Only on Floating_ eða `omarchy dock tiling off`.

Ný vinnusvæði, og öll sem þú hefur ekki gefið eigið skipulag með `Super + L`, nota sjálfgefna skipulagið. Að breyta sjálfgefna skipulaginu endurstillir hvert vinnusvæði án glugga á það, en vinnusvæði með glugga á heldur skipulaginu sem það hefur. Gluggi sem lágmarkaður er í dockið telst enn vera gluggi á vinnusvæðinu sem hann fór frá. Veldu það undir _Appearance > Workspace Layout_: Tiling, Floating, eða Scrolling. `omarchy hyprland workspace layout default scrolling` stillir það frá skjáhermi.

### Að hópa glugga

Hægt er að hópa glugga með `Super + G`. Þegar þú ert kominn í hóp mun sérhver gluggi sem þú ræsir á meðan það er virkt tilheyra hópnum. Þú getur farið á milli þessara hópuðu glugga með `Super + Ctrl + Arrow Left/Right` eða `Super + Alt + 1/2/3/4` til að fara beint á hópaða glugga í röð.

Þú getur fært glugga út úr hópnum með `Super + Alt + G` eða tekið allan hópinn í sundur með því að ýta aftur á `Super + G`. Loks geturðu fært glugga fyrir utan hópinn inn í hann með `Super + Alt + Arrows`.

### Að losa glugga út

Þú getur losað glugga út úr úthlutun vinnusvæðis hans með `Super + O`. Það festir hann sem fljótandi glugga sem fylgir þér á hvaða vinnusvæði sem þú ferð á. Frábært fyrir myndbandsspilarar og þess háttar.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Scratchpad-vinnusvæði

Það er sérstakt scratchpad-vinnusvæði í fullri stærð sem leggst yfir hvaða vinnusvæði sem þú ert á. Þú nálgast það sem er á því með `Super + S`, og þú setur glugga þangað með `Super + Alt + S`.

Það virkar vel fyrir stjórntæki eða skjáhermi sem þú vilt nota hratt án þess að yfirgefa núverandi vinnusvæði.

### Quake-stjórnborð

Loks er til Quake-stjórnborð í hálfri hæð sem fellur niður yfir hvaða vinnusvæði sem þú ert á. Kveiktu og slökktu á því með `Super + the key above Tab` (grave á bandarískum lyklaborðum), og settu glugga þangað með `Super + Shift + the key above Tab`.

Í fyrsta skipti sem það opnast ræsir það sjálfgefna agentinn þinn, eða biður þig að velja einn ef þú hefur ekki valið einn enn. Á meðan stjórnborðið geymir einn glugga fellur það niður sem miðjusett spjald í stað þess að spanna skjáinn. Settu annað forrit á það og það fer aftur í fulla breidd, þannig að þau tvö hafa pláss til að sitja hlið við hlið.

Til að færa glugga af annaðhvort scratchpadinu eða stjórnborðinu skaltu senda hann beint á annað vinnusvæði með einhverju á borð við `Super + Shift + 1`.

### Þetta tekur smá tíma að venjast!

Það tekur smá tíma að venjast því að flakka um skjáborðið þitt svona, en þegar þú gerir það verður erfitt að fara aftur í hefðbundna upplifun af skjáborði sem stjórnað er með músinni!
