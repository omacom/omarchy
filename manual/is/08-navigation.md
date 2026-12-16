# Gluggar og vinnusvæði

Omarchy er flísaskjástjóri: gluggar raða sér sjálfir til að fylla skjáinn í stað þess að skarast, og þú ferð á milli þeirra, og á milli vinnusvæða (sýndarskjáborða), af lyklaborðinu. Allt í Omarchy gerist af lyklaborðinu. _ALLT!_

Þegar kerfið ræsist í fyrsta skipti færðu tómt vinnusvæði með efri stikunni og dokkunni, og þú getur smellt á forrit í dokkunni eða á Omarchy-merkið í efri stikunni. En fljótlega leiðin er að ýta á `Super + Space` til að birta Omarchy-valmyndina, og þaðan geturðu gert nánast allt.

![Tómt vinnusvæði með efri stikuna fyrir ofan og dokkuna með festum forritum fyrir neðan](images/navigation-dock.webp)

En Omarchy-valmyndin er ekki einu sinni ætluð sem aðalleiðin til að stjórna kerfinu mestan hluta tímans. Þú getur orðið enn hraðari! Öll mikilvægustu forritin eru bundin beint við einstaka flýtilykla. Þú ræsir skjáherminn með `Super + Return` og vafra með `Super + Shift + Return`. Prófaðu að gera annað á eftir hinu, og þú sérð töfra flísaskipulags Hyprland í verki:

![Vafri og skjáhermir flísaðir hlið við hlið](images/navigation-browser-terminal.webp)

Þú getur svo ýtt á `Super + J` til að stafla þeim hverjum ofan á annan í stað þess að hafa þá hlið við hlið:

![Vafrinn staflaður ofan á skjáherminn](images/navigation-stacked.webp)

Ýttu aftur á `Super + J` til að skila þeim í hlið við hlið stöðuna. Prófaðu svo `Super + Shift + Arrow Right` á meðan þú ert í vafranum til að skipta um glugga.

Prófaðu nú `Super + Shift + T` til að ræsa Activity Monitor. Hann birtist sem fljótandi gluggi, með titilstiku til að draga hann í og hnöppum til að lágmarka, hámarka, flísa og loka honum. Sérhver fljótandi gluggi fær slíka, hvar sem hann er. Þú getur flísað hann með flísahnappnum eða `Super + T` (og ýtt aftur á það til að gera hann fljótandi á ný, því flísaður gluggi hefur enga titilstiku). Ýttu nú á `Super + Shift + F` til að opna skráarstjórann. Þú verður með snyrtilega fjögurra glugga uppsetningu:

![Fjórir flísaðir gluggar: vafri, skjáhermir, virknivakt og skráarstjóri](images/navigation-fourway-tiling.webp)

### Að færa sig um

Þetta eru flýtilyklarnir sem þú munt nota allan daginn. Heildarlistinn er í [flýtilyklum](10-hotkeys.md), og `Super + K` sýnir hann á skjánum.

| Flýtilykill | Virkni |
| --- | --- |
| `Super + Arrow` | Færa fókusinn að glugganum í þá átt. Bendillinn færist í miðju hans, og við kant skjás heldur fókusinn áfram á skjáinn þeim megin |
| `Super + Shift + Arrow` | Skipta glugganum út fyrir þann í þá átt |
| `Super + 2` | Fara á annað vinnusvæðið |
| `Super + Shift + 2` | Færa gluggann í fókus á annað vinnusvæðið (`Super + Shift + 1` færir hann til baka) |
| `Super + Shift + Alt + 2` | Færa gluggann í fókus á annað vinnusvæðið án þess að skipta yfir á það |
| `Super + W` eða `Super + Q` | Loka glugganum |
| `Ctrl + Alt + Delete` | Loka öllum gluggum |
| `Super + F` | Allur skjárinn |
| `Super + Alt + F` | Full breidd, með efri stikunni áfram sýnilegri |
| `Super + Ctrl + F` | Allur skjárinn innan gluggans (gott fyrir YouTube!) |

Ef þú heldur `Super` niðri og notar músina til að smella á glugga geturðu endurraðað því hvar hann situr. Ef þú heldur `Super` niðri og notar hægri hnappinn á músinni geturðu breytt stærð gluggans frjálslega.

### Fleiri en einn skjár

Með fleiri en einum skjá hefur sérhver skjár vinnusvæði 1 til 10 fyrir sig, og efri stika hvers skjás sýnir vinnusvæði hans og það sem hann sýnir.

- `Super + 2` fer á annað vinnusvæði skjásins sem þú ert á.
- `Super + Tab` fer í gegnum vinnusvæðin á skjánum sem þú ert á.
- `Super + Shift + Ctrl + Arrows` færir gluggann sem þú ert á yfir á skjáinn í þá átt, á vinnusvæðið sem hann sýnir.
- `Super + Shift + Alt + Arrows` færir vinnusvæðið sem þú ert á yfir á skjáinn í þá átt, þar sem það tekur sama númer ef það er laust.

Skjár heldur vinnusvæðum sínum þegar þú tekur hann úr sambandi: þau sameinast vinnusvæðum annars skjás, númeruð á eftir þeim sem hann hefur þegar, og fara aftur undir gömlu númerin sín þegar skjárinn kemur til baka.

### Dwindle á móti skrununarskipulagi

Sjálfgefið skipulag Omarchy heitir dwindle. Það heldur öllum gluggunum sem þú opnar á einu vinnusvæði sýnilegum á öllum tímum, jafnvel þótt það þurfi að minnka þá.

![Dwindle-skipulagið með þremur gluggum sem deila einu vinnusvæði](images/navigation-dwindle-layout.webp)

En þú getur líka valið að breyta vinnusvæði í skrununarskipulagið þar sem gluggar eru raðaðir hlið við hlið, út fyrir sýnilegan kant skjásins. Eða þú getur gert það fljótandi, þar sem gluggar skarast frjálslega og þú staðsetur þá sjálfur.

![Skrununarskipulagið með tveimur gluggum í fullri hæð og tilkynningu um að skipulag vinnusvæðisins sé stillt á skrunun](images/navigation-scrolling-layout.webp)

Að ýta á `Super + L` gerir eitt vinnusvæði fljótandi, að ýta aftur á það gerir það að skrunun, og þriðji smellur skilar því í dwindle. `Super + Alt + L` fer í gegnum þau í hina áttina.

Efri stikan merkir vinnusvæðið sem þú ert á með skipulagi þess: ferningur fyrir dwindle, þríhyrningur fyrir fljótandi, og hringur fyrir skrunun. Að smella á það merki fer líka í gegnum skipulögin, og það gerir skjálykillinn líka á fartölvum sem hafa hann.

Valið er fyrir hvert vinnusvæði, og það helst. Svo þú getur haldið vinnusvæði 1 á dwindle fyrir vafur og vinnusvæði 2 á skrunun fyrir kóða, og þau koma aftur þannig eftir endurræsingu.

Gluggi sem flýtur hvort sem er (einn sem þú sprengdir út með `Super + T`, eða forrit sem opnast alltaf fljótandi) heldur áfram að fljóta þegar vinnusvæðið fer aftur í flísaskipulag.

### Sjálfgefna skipulagið

Ný vinnusvæði, og öll sem þú hefur ekki gefið eigið skipulag með `Super + L`, nota sjálfgefna skipulagið. Veldu það undir _Útlit > Skipulag vinnusvæðis_: Flísaskipulag, Fljótandi, eða Skrunun. `omarchy hyprland workspace layout default scrolling` stillir það úr skjáhermi.

Að breyta sjálfgefnu stillingunni endurstillir hvert vinnusvæði án glugga yfir í það, en vinnusvæði með glugga á heldur skipulaginu sem það hefur. Gluggi sem er lágmarkaður í dokkuna telst enn sem gluggi á vinnusvæðinu sem hann fór frá.

### Fljótandi vinnusvæði

Fljótandi vinnusvæði virkar eins og hefðbundið skjáborð: gluggar skarast, og þú færir og stærðarstillir þá sjálfur. Sérhver gluggi fær titilstiku í litum þemans þíns, með hnöppum til að lágmarka, hámarka, flísa og loka.

![Fljótandi vinnusvæði með skarandi gluggum, hver með titilstiku og hnöppum til að lágmarka, hámarka, flísa og loka](images/navigation-floating-workspace.webp)

- Smelltu á glugga til að færa hann fram.
- Breyttu stærð hans frá hvaða kanti eða horni sem er.
- Tvísmelltu á titilstiku til að hámarka gluggann á meðan efri stikan er áfram sýnileg, og aftur til að fá gömlu stærðina hans til baka.
- `Super + M` lágmarkar gluggann í fókus líka. Lágmarkaður gluggi bíður í dokkunni; smelltu á forritið hans til að koma honum aftur.

Chrome og aðrir vafrar byggðir á Chromium fá sömu titilstikuna, því Omarchy stillir þá til að nota titilstiku kerfisins. Vafri sem þú hefur skipt aftur yfir í eigin ramma sleppir titilstikunni og notar eigin haus í staðinn; `Super + Alt + F` hámarkar hann, og `Super + M` lágmarkar hann.

### Dokkan

Sérhvert vinnusvæði hefur dokku, með festu forritunum þínum, öllu sem er í gangi, og forritahnappi sem opnar rist með hverju forriti. `Super + Alt + Space` og _Forrit_ í Omarchy-valmyndinni opna þá rist líka. Dokkan helst úti á meðan vinnusvæði er tómt, og þegar vinnusvæðið hefur glugga felur hún sig þar til bendillinn nær kanti hennar. Gluggi á öllum skjánum felur hana alveg.

![Dokkan sýnd yfir tveimur flísuðum gluggum, skráarstjóranum og Neovim](images/navigation-dock-windows.webp)

![Forritaristin með leitarreit og tákni fyrir hvert uppsett forrit](images/navigation-apps-grid.webp)

| Gerðu þetta | Til að |
| --- | --- |
| Smella á forrit | Opna það, eða færa gluggann þess fram. Smella aftur til að fara í gegnum glugga þess |
| Miðsmella á forrit | Opna nýjan glugga |
| Hægrismella á forrit | Halda því í dokkunni, taka það úr henni, eða hætta í því |
| Draga tákn eftir dokkunni | Færa það. Að draga forrit í gangi inn á milli hinna heldur því þar |
| Draga forritahnappinn að öðrum kanti skjásins | Færa dokkuna þangað |
| Hægrismella á forritahnappinn | Stilla _Staðsetningu_, _Skipulag_, _Sýnileika_ og _Bakgrunn_ |
| Hægrismella á forrit á ristinni, eða ýta á `Delete` | Fjarlægja það |

Nokkur forrit svara smelli öðruvísi. Files kemur aðeins með glugga aftur af vinnusvæðinu sem þú ert á og opnar annars nýjan. Terminal og Agent ræsa alltaf annan glugga, þótt lágmarkaður gluggi komi fyrst aftur. Forrit sem þú heldur í dokkunni eru dauf á meðan þau eru ekki í gangi.

Valmynd forritahnappsins, _Útlit_ í Omarchy-valmyndinni, og skipanir í skjáhermi breyta öll sömu stillingunum:

| Stilling | Það sem hún gerir | Í Omarchy-valmyndinni | Úr skjáhermi |
| --- | --- | --- | --- |
| _Staðsetning_ | Velur kant skjásins sem dokkan situr á | _Útlit > Dokka > Staðsetning dokku_ | `omarchy dock position left` |
| _Skipulag_ | Stillir [sjálfgefna skipulagið](#the-default-layout) | _Útlit > Skipulag vinnusvæðis_ | `omarchy hyprland workspace layout default scrolling` |
| _Sýnileiki_ | Heldur dokkunni alltaf inni, lætur fyrsta forritið fela hana, eða heldur henni alltaf falinni | _Útlit > Dokka > Sýnileiki dokku_ | `omarchy dock visibility always` |
| _Bakgrunnur_ | Heldur táknunum _Glassy_ eða _Clear_ alltaf | _Útlit > Dokka > Bakgrunnur dokku_ | `omarchy dock background glassy` |

Nema þú stillir bakgrunn standa táknin ber á tómu vinnusvæði, og á glerkenndri hillu sem þokar út það sem er fyrir aftan þau þegar vinnusvæðið hefur glugga.

Til að slökkva á dokkunni skaltu nota _Útlit > Dokka > Sýnileiki dokku > Slökkva á dokku_ eða `omarchy dock visibility off`.

### Að hópa glugga

Hópur er nokkrir gluggar sem deila einni flís, eins og flipar. Þú hópar glugga með `Super + G`. Þegar þú ert kominn í hóp mun sérhver gluggi sem þú ræsir á meðan það er virkt tilheyra hópnum. Þú getur fært þig á milli þessara hópuðu glugga með `Super + Ctrl + Arrow Left/Right` eða `Super + Alt + 1/2/3/4` til að fara beint að hópuðum gluggum í röð.

Þú getur fært glugga út úr hópnum með `Super + Alt + G` eða tekið allan hópinn í sundur með því að ýta aftur á `Super + G`. Að lokum geturðu fært glugga utan hópsins inn í hann með `Super + Alt + Arrows`.

### Að springa glugga út

Þú getur sprengt glugga út úr úthlutun vinnusvæðisins hans með `Super + O`. Það festir hann sem fljótandi glugga sem fylgir þér á hvaða vinnusvæði sem þú ferð á. Frábært fyrir myndbandsspilar og þess háttar.

![Virknivaktin sprengd út og fljótandi yfir tveimur flísuðum gluggum](images/navigation-popped-window.webp)

### Kladdavinnusvæði

Það er sérstakt kladdavinnusvæði í fullri stærð sem leggst yfir hvaða vinnusvæði sem þú ert á. Þú nærð í það sem er á því með `Super + S`, og þú staðsetur glugga þar með `Super + Alt + S`.

Það virkar vel fyrir stjórntæki eða skjáhermi sem þú vilt nota fljótt án þess að yfirgefa núverandi vinnusvæði.

### Quake-stjórnborðið

Að lokum er það Quake-stjórnborð í hálfri hæð sem fellur niður yfir hvaða vinnusvæði sem þú ert á. Kveiktu og slökktu á því með `Super + the key above Tab` (grave á bandarískum lyklaborðum), og staðsettu glugga þar með `Super + Shift + the key above Tab`.

Í fyrsta skipti sem það opnast ræsir það sjálfgefna [agent](32-ai.md) þinn, eða biður þig að velja einn ef þú hefur ekki valið einn enn. Á meðan stjórnborðið heldur einum glugga fellur það niður sem miðjuð spjald í stað þess að teygja sig yfir skjáinn. Settu annað forrit á það og það fer aftur í fulla breidd, svo þau tvö hafi pláss til að sitja hlið við hlið.

Til að færa glugga af annaðhvort kladdavinnusvæðinu eða stjórnborðinu skaltu senda hann beint á annað vinnusvæði með einhverju eins og `Super + Shift + 1`.

### Það tekur smá tíma að venjast þessu!

Það tekur smá tíma að venjast því að ferðast um skjáborðið þitt svona, en þegar þú gerir það verður erfitt að fara aftur í hefðbundna músstýrða skjáborðsupplifun!
