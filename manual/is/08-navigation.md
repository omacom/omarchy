# Gluggar og vinnusvæði

Omarchy er flísalagt skjáborð: gluggar raða sér sjálfir upp til að fylla skjáinn í stað þess að skarast, og þú færir þig á milli þeirra, og á milli vinnusvæða (sýndarskjáborða), með lyklaborðinu. Allt í Omarchy gerist með lyklaborðinu. _ALLT!_

Fljótlegasta leiðin til að læra það er að láta Omi sýna þér það: veldu _Læra > Skoðunarferð með Omi_ í Omarchy valmyndinni, eða smelltu á tilkynninguna sem þú færð við nýja uppsetningu. Hún opnar nokkur forrit, færir þau til og lætur þig síðan prófa flýtilyklana sjálf/ur. Það tekur nokkrar mínútur, kveikir á hljóðinu hjá þér ef það er þagnað, og stoppar með `Super + D`.

Þegar kerfið ræsist fyrst færðu tómt vinnusvæði með efstu stikuna og bryggjuna, og þú getur smellt á forrit í bryggjunni eða á Omarchy merkið í efstu stikunni. En fljóta leiðin er að ýta á `Super + Space` til að birta Omarchy valmyndina, og þaðan geturðu gert nánast allt.

![Tómt vinnusvæði með efstu stikuna fyrir ofan og bryggju með festum forritum fyrir neðan](images/navigation-dock.webp)

En Omarchy valmyndin er ekki einu sinni ætluð sem aðalleiðin til að stjórna kerfinu mestan tímann. Þú getur orðið hraðari en svo! Öll mikilvægustu forritin eru bundin beint við einstaka flýtilykla. Þú ræsir útstöðina með `Super + Return` og vafra með `Super + Shift + Return`. Prófaðu að gera annað á eftir hinu, og þú sérð töfra flísalagnar Hyprland í verki:

![Vafri og útstöð flísalögð hlið við hlið](images/navigation-browser-terminal.webp)

Þú getur síðan ýtt á `Super + J` til að stafla þeim hvorn ofan á annan í stað þess að hafa þá hlið við hlið:

![Vafrinn staflaður ofan á útstöðina](images/navigation-stacked.webp)

Ýttu aftur á `Super + J` til að koma þeim aftur í stöðuna hlið við hlið. Prófaðu síðan `Super + Shift + Arrow Right` á meðan þú ert í vafranum til að skipta á gluggunum.

Prófaðu núna `Super + Shift + T` til að ræsa Activity Monitor. Hann birtist sem fljótandi gluggi, með titilstiku til að draga hann með og hnöppum til að lágmarka, stækka, flísaleggja og loka honum. Sérhver fljótandi gluggi fær slíka stiku, hvar sem hann er. Þú getur flísalagt hann með flísahnappnum hans eða `Super + T` (og ýtt aftur á það til að gera hann fljótandi aftur, því flísalagður gluggi er ekki með titilstiku). Ýttu nú á `Super + Shift + F` til að opna skráastjórann. Þá verður þú með snyrtilega uppsetningu á fjóra vegu:

![Fjórir flísalagðir gluggar: vafri, útstöð, virknivaktari og skráastjóri](images/navigation-fourway-tiling.webp)

### Að færa sig á milli

Þetta eru flýtilyklarnir sem þú munt nota allan daginn. Fullur listi er í [flýtilyklum](10-hotkeys.md), og `Super + K` sýnir hann á skjánum.

| Flýtilykill | Hlutverk |
| --- | --- |
| `Super + Arrow` | Færir fókusinn á gluggann í þá átt. Bendillinn færist í miðju hans, og við brún skjás heldur fókusinn áfram yfir á skjáinn þeim megin |
| `Super + Shift + Arrow` | Skiptir glugganum við þann sem er í þá átt |
| `Super + 2` | Fer á annað vinnusvæðið |
| `Super + Shift + 2` | Færir gluggann í fókus á annað vinnusvæðið (`Super + Shift + 1` færir hann til baka) |
| `Super + Shift + Alt + 2` | Færir gluggann í fókus á annað vinnusvæðið án þess að skipta yfir á það |
| `Super + W` eða `Super + Q` | Lokar glugganum |
| `Ctrl + Alt + Delete` | Lokar öllum gluggum |
| `Super + F` | Fullur skjár |
| `Super + Alt + F` | Full breidd, með efstu stikuna áfram sýnilega |
| `Super + Ctrl + F` | Fullur skjár innan gluggans (gott fyrir YouTube!) |

Ef þú heldur `Super` inni og notar músina til að smella á glugga geturðu endurraðað því hvar hann situr. Ef þú heldur `Super` inni og notar hægri músarhnappinn geturðu breytt stærð gluggans að vild.

### Fleiri en einn skjár

Með fleiri en einn skjá hefur sérhver skjár vinnusvæði 1 til 10 fyrir sig, og efsta stika hvers skjás sýnir vinnusvæði hans og það sem hann sýnir.

- `Super + 2` fer á annað vinnusvæði skjásins sem þú ert á.
- `Super + Tab` fer í gegnum vinnusvæðin á skjánum sem þú ert á.
- `Super + Shift + Ctrl + Arrows` færir gluggann sem þú ert á yfir á skjáinn í þá átt, á vinnusvæðið sem hann sýnir.
- `Super + Shift + Alt + Arrows` færir vinnusvæðið sem þú ert á yfir á skjáinn í þá átt, þar sem það tekur sama númer ef það er laust.

Skjár heldur vinnusvæðum sínum þegar þú tekur hann úr sambandi: þau sameinast vinnusvæðum annars skjás, númeruð á eftir þeim sem hann hefur þegar, og fara aftur undir gömlu númerin sín þegar skjárinn kemur aftur.

### Dwindle á móti skrunskipulagi

Sjálfgefið skipulag Omarchy heitir dwindle. Það heldur öllum gluggum sem þú opnar á einu vinnusvæði sýnilegum öllum stundum, jafnvel þó það þurfi að minnka þá.

![Dwindle skipulagið með þremur gluggum sem deila einu vinnusvæði](images/navigation-dwindle-layout.webp)

En þú getur líka valið að gera vinnusvæði að skrunskipulagi þar sem gluggar raðast hlið við hlið, út fyrir sýnilega brún skjásins. Eða þú getur gert það fljótandi, þar sem gluggar skarast að vild og þú setur þá niður sjálfur.

![Skrunskipulagið með tveimur gluggum í fullri hæð og tilkynningu um að skipulag vinnusvæðisins sé stillt á skrun](images/navigation-scrolling-layout.webp)

Að ýta á `Super + L` gerir eitt vinnusvæði fljótandi, að ýta aftur gerir það að skrunskipulagi, og þriðja ýtingin kemur því aftur í dwindle. `Super + Alt + L` fer í gegnum þau í hina áttina.

Efsta stikan merkir vinnusvæðið sem þú ert á með skipulagi þess: ferning fyrir dwindle, þríhyrning fyrir fljótandi og hring fyrir skrun. Að smella á það merki fer líka í gegnum skipulögin, og það gerir skjáhnappurinn á fartölvum sem hafa slíkan hnapp líka.

Valið gildir fyrir hvert vinnusvæði, og það helst. Þannig geturðu haft vinnusvæði 1 á dwindle fyrir vafur og vinnusvæði 2 á skrun fyrir kóða, og þau koma þannig aftur eftir endurræsingu.

Gluggi sem flýtur hvort sem er (einn sem þú sprettir út með `Super + T`, eða forrit sem opnast alltaf fljótandi) heldur áfram að fljóta þegar vinnusvæðið fer aftur í flísalögn.

### Sjálfgefna skipulagið

Ný vinnusvæði, og öll sem þú hefur ekki gefið sitt eigið skipulag með `Super + L`, nota sjálfgefna skipulagið. Veldu það undir _Útlit > Skipulag vinnusvæðis_: Flísalögn, Fljótandi eða Skrun. `omarchy hyprland workspace layout default scrolling` stillir það úr útstöð.

Að breyta sjálfgefna skipulaginu endurstillir hvert vinnusvæði án glugga á það, en vinnusvæði með glugga á heldur skipulaginu sem það hefur. Gluggi sem hefur verið lágmarkaður í bryggjuna telst enn sem gluggi á vinnusvæðinu sem hann fór frá.

### Fljótandi vinnusvæði

Fljótandi vinnusvæði virkar eins og hefðbundið skjáborð: gluggar skarast, og þú færir þá og breytir stærð þeirra sjálfur. Sérhver gluggi fær titilstiku í litum þemans þíns, með hnöppum til að lágmarka, stækka, flísaleggja og loka.

![Fljótandi vinnusvæði með skarast gluggum, hver með titilstiku og hnöppum til að lágmarka, stækka, flísaleggja og loka](images/navigation-floating-workspace.webp)

- Smelltu á glugga til að færa hann fram.
- Breyttu stærð hans frá hvaða brún eða horni sem er.
- Tvísmelltu á titilstiku til að stækka gluggann á meðan efsta stikan er áfram sýnileg, og aftur til að fá gömlu stærðina hans aftur.
- `Super + M` lágmarkar líka gluggann í fókus. Lágmarkaður gluggi bíður í bryggjunni; smelltu á forritið hans til að fá hann aftur.

Chrome og aðrir vafrar sem byggja á Chromium fá sömu titilstiku, því Omarchy stillir þá á að nota titilstiku kerfisins. Vafri sem þú hefur skipt aftur yfir á sinn eigin ramma sleppir titilstikunni og notar sinn eigin haus í staðinn; `Super + Alt + F` stækkar hann, og `Super + M` lágmarkar hann.

### Bryggjan

Sérhvert vinnusvæði er með bryggju, með festu forritunum þínum, öllu sem er í gangi, og forritahnappi sem opnar yfirlit yfir öll forrit. `Super + Alt + Space` og _Forrit_ í Omarchy valmyndinni opna það yfirlit líka. Bryggjan er úti á meðan vinnusvæði er tómt, og um leið og vinnusvæðið er með glugga felur hún sig þar til bendillinn nær að brún hennar. Gluggi í fullum skjá felur hana alveg.

![Bryggjan sýnd yfir tveimur flísalögðum gluggum, skráastjóranum og Neovim](images/navigation-dock-windows.webp)

![Forritayfirlitið með leitarreit og tákni fyrir hvert uppsett forrit](images/navigation-apps-grid.webp)

| Gerðu þetta | Til að |
| --- | --- |
| Smelltu á forrit | Opna það, eða færa gluggann þess fram. Smelltu aftur til að fara í gegnum gluggana þess |
| Miðsmelltu á forrit | Opna nýjan glugga |
| Hægrismelltu á forrit | Halda því í bryggjunni, taka það út, eða hætta í því |
| Dragðu tákn eftir bryggjunni | Færa það. Að draga forrit í gangi inn á milli hinna heldur því þar |
| Dragðu forritahnappinn að annarri brún skjásins | Færa bryggjuna þangað |
| Hægrismelltu á forritahnappinn | Stilla _Staðsetningu_, _Skipulag_, _Sýnileika_ og _Bakgrunn_ |
| Hægrismelltu á forrit í yfirlitinu, eða ýttu á `Delete` | Fjarlægja það |

Nokkur forrit bregðast öðruvísi við smelli. Files færir aðeins aftur glugga frá vinnusvæðinu sem þú ert á og opnar annars nýjan. Terminal og Agent ræsa alltaf annan glugga, þó lágmarkaður gluggi komi fyrst aftur. Forrit sem þú geymir í bryggjunni eru dauf á meðan þau eru ekki í gangi.

Valmynd forritahnappsins, _Útlit_ í Omarchy valmyndinni og skipanir í útstöð breyta öll sömu stillingunum:

| Stilling | Hvað hún gerir | Í Omarchy valmyndinni | Úr útstöð |
| --- | --- | --- | --- |
| _Staðsetning_ | Velur brún skjásins sem bryggjan situr á | _Útlit > Bryggja > Staðsetning_ | `omarchy dock position left` |
| _Skipulag_ | Stillir [sjálfgefna skipulagið](#the-default-layout) | _Útlit > Skipulag vinnusvæðis_ | `omarchy hyprland workspace layout default scrolling` |
| _Sýnileiki_ | Heldur bryggjunni alltaf inni, lætur fyrsta forritið fela hana, eða heldur henni alltaf falinni | _Útlit > Bryggja > Sýnileiki_ | `omarchy dock visibility always` |
| _Bakgrunnur_ | Heldur táknunum alltaf _Glerkenndum_ eða _Glærum_ | _Útlit > Bryggja > Bakgrunnur_ | `omarchy dock background glassy` |

Nema þú stillir bakgrunn standa táknin ber á tómu vinnusvæði, og á glerkenndri hillu sem þokar það sem er fyrir aftan þau um leið og vinnusvæðið er með glugga.

Til að slökkva á bryggjunni skaltu nota _Útlit > Bryggja > Sýnileiki > Slökkva_ eða `omarchy dock visibility off`. Hún kemur þá aðeins út á meðan gluggi er lágmarkaður, svo þú getur fengið þann glugga aftur, nema stikan sé með [gluggalista eða valmyndastiku](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Tákn á skjáborði

Skjáborðið er bert eins og það kemur. _Útlit > Tákn á skjáborði_ setur tákn niður vinstri eða hægri hlið þess, fyrir tölvuna þína, heimamöppu, skjöl, disk, net, vafra, útstöð, stillingar og rusl. Tvísmelltu á eitt þeirra til að opna það.

Til að hafa aðeins sum þeirra skaltu nefna þau sem þú vilt, í röð:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Að hópa glugga

Hópur er nokkrir gluggar sem deila einni flís, eins og flipar. Þú hópar glugga með `Super + G`. Um leið og þú ert í hópi mun sérhver gluggi sem þú ræsir á meðan hann er virkur tilheyra hópnum. Þú getur fært þig á milli þessara hópuðu glugga með `Super + Ctrl + Arrow Left/Right` eða `Super + Alt + 1/2/3/4` til að fara beint á hópaða glugga í röð.

Þú getur fært glugga út úr hópnum með `Super + Alt + G` eða tekið allan hópinn í sundur með því að ýta aftur á `Super + G`. Að lokum geturðu fært glugga fyrir utan hópinn inn í hann með `Super + Alt + Arrows`.

### Að spretta gluggum út

Þú getur spretti glugga út úr úthlutun vinnusvæðisins hans með `Super + O`. Það festir hann sem fljótandi glugga sem fylgir þér á hvaða vinnusvæði sem þú ferð á. Frábært fyrir myndbandsspilarar og þess háttar.

![Virknivaktarinn sprettur út og fljótandi yfir tveimur flísalögðum gluggum](images/navigation-popped-window.webp)

### Kladdavinnusvæði

Það er sérstakt kladdavinnusvæði í fullri stærð sem leggst yfir hvaða vinnusvæði sem þú ert á. Þú opnar það sem er á því með `Super + S`, og þú setur glugga þar með `Super + Alt + S`.

Það virkar vel fyrir stjórntæki eða útstöð sem þú vilt nota hratt án þess að yfirgefa núverandi vinnusvæði.

### Quake stjórnborð

Að lokum er Quake stjórnborð í hálfri hæð sem fellur niður yfir hvaða vinnusvæði sem þú ert á. Kveiktu og slökktu á því með `Super + the key above Tab` (grafartákn á bandarískum lyklaborðsuppsetningum), og settu glugga þar með `Super + Shift + the key above Tab`.

Í fyrsta skipti sem það opnast ræsir það útstöð. Ef þú vilt frekar hafa sjálfgefna [umboðið þitt](32-ai.md) þar skaltu velja það undir _Uppsetning > Lyklaborð > Qconsole_. Vélar sem voru settar upp áður en þessi stilling var til haldast á umboðinu þar til þú breytir því.

Á meðan stjórnborðið heldur einum glugga fellur það niður sem miðjusett spjald í stað þess að spanna skjáinn. Settu annað forrit á það og það fer aftur í fulla breidd, svo þau tvö hafa pláss til að sitja hlið við hlið.

Til að færa glugga af annaðhvort kladdavinnusvæðinu eða stjórnborðinu skaltu senda hann beint á annað vinnusvæði með einhverju eins og `Super + Shift + 1`.

### Þetta tekur smá tíma að venjast!

Það tekur smá tíma að venjast því að færa sig um skjáborðið svona, en um leið og þú gerir það verður erfitt að fara aftur í hefðbundna upplifun á skjáborði sem er stjórnað með músinni!
