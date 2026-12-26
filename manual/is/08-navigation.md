# Gluggar og vinnusvæði

Omarchy er flísalagt skjáborð: gluggar raða sér upp til að fylla skjáinn í stað þess að skarast, og þú færir þig á milli þeirra, og á milli vinnusvæða (sýndarskjáborða), frá lyklaborðinu. Allt í Omarchy gerist með lyklaborðinu. _ALLT!_

Þegar kerfið ræsir í fyrsta skipti færðu tómt vinnusvæði með efstu stikunni og bryggjunni, og þú getur smellt á forrit í bryggjunni eða Omarchy-táknið á efstu stikunni. En fljótlega leiðin er að ýta á `Super + Space` til að opna Omarchy-valmyndina, og héðan geturðu gert nánast allt.

![Tómt vinnusvæði með efstu stikunni fyrir ofan og bryggjunni með festum forritum fyrir neðan](images/navigation-dock.webp)

En Omarchy-valmyndin er ekki einu sinni ætluð sem aðalleiðin til að stjórna kerfinu mestan tímann. Þú getur orðið enn fljótari en það! Öll mikilvægustu forritin eru bundin beint við einstaka flýtilykla. Þú ræsir útstöðina með `Super + Return` og vafra með `Super + Shift + Return`. Prófaðu að gera annað á eftir hinu, og þú sérð töfra flísalögnunar í Hyprland í verki:

![Vafri og útstöð flísalögð hlið við hlið](images/navigation-browser-terminal.webp)

Þú getur síðan ýtt á `Super + J` til að stafla þeim hvorn ofan á annan í stað hlið við hlið:

![Vafrinn staflaður ofan á útstöðina](images/navigation-stacked.webp)

Ýttu aftur á `Super + J` til að færa þá aftur í hlið við hlið stöðuna. Prófaðu síðan `Super + Shift + Arrow Right` á meðan þú ert í vafranum til að skipta um glugga.

Prófaðu nú `Super + Shift + T` til að ræsa Activity Monitor. Hann birtist sem fljótandi gluggi, með titilstiku til að draga hann til og hnöppum til að lágmarka, hámarka, flísaleggja og loka honum. Sérhver fljótandi gluggi fær eina slíka, hvar sem hann er. Þú getur flísalagt hann með flísahnappinum eða `Super + T` (og ýtt aftur á það til að gera hann fljótandi aftur, því flísalagður gluggi hefur enga titilstiku). Ýttu nú á `Super + Shift + F` til að opna skráastjórann. Þú verður með snyrtilega fjögurra glugga uppsetningu:

![Fjórir flísalagðir gluggar: vafri, útstöð, Activity Monitor og skráastjóri](images/navigation-fourway-tiling.webp)

### Að færa sig til

Þetta eru flýtilyklarnir sem þú munt nota allan daginn. Heildarlistinn er í [flýtilyklum](10-hotkeys.md), og `Super + K` sýnir hann á skjánum.

| Flýtilykill | Virkni |
| --- | --- |
| `Super + Arrow` | Færa fókus að glugganum í þá átt. Bendillinn færist í miðju hans, og við jaðar skjás færist fókus áfram yfir á skjáinn þeim megin |
| `Super + Shift + Arrow` | Skipta glugganum við þann í þá átt |
| `Super + 2` | Fara á annað vinnusvæðið |
| `Super + Shift + 2` | Færa gluggann með fókus á annað vinnusvæðið (`Super + Shift + 1` færir hann til baka) |
| `Super + Shift + Alt + 2` | Færa gluggann með fókus á annað vinnusvæðið án þess að skipta yfir á það |
| `Super + W` eða `Super + Q` | Loka glugganum |
| `Ctrl + Alt + Delete` | Loka öllum gluggum |
| `Super + F` | Fullur skjár |
| `Super + Alt + F` | Full breidd, með efstu stikunni áfram sýnilegri |
| `Super + Ctrl + F` | Fullur skjár innan gluggans (gott fyrir YouTube!) |

Ef þú heldur niðri `Super` og notar músina til að smella á glugga geturðu endurraðað hvar hann situr. Ef þú heldur niðri `Super` og notar hægri hnappinn á músinni geturðu breytt stærð gluggans að vild.

### Fleiri en einn skjár

Með fleiri en einum skjá hefur sérhver skjár vinnusvæði 1 til 10 út af fyrir sig, og efsta stikan á hverjum skjá sýnir vinnusvæði hans og það sem hann sýnir.

- `Super + 2` fer á annað vinnusvæði skjásins sem þú ert á.
- `Super + Tab` fer í gegnum vinnusvæðin á skjánum sem þú ert á.
- `Super + Shift + Ctrl + Arrows` færir gluggann sem þú ert á yfir á skjáinn í þá átt, á vinnusvæðið sem hann sýnir.
- `Super + Shift + Alt + Arrows` færir vinnusvæðið sem þú ert á yfir á skjáinn í þá átt, þar sem það tekur sama númer ef það er laust.

Skjár heldur vinnusvæðum sínum þegar þú tekur hann úr sambandi: þau sameinast vinnusvæðum annars skjás, númeruð á eftir þeim sem hann hefur nú þegar, og fara aftur undir gömlu númerin sín þegar skjárinn kemur til baka.

### Dwindle á móti rúllandi uppstillingu

Sjálfgefna uppstillingin í Omarchy heitir dwindle. Hún heldur öllum gluggunum sem þú opnar á einu vinnusvæði sýnilegum á öllum tímum, jafnvel þó hún þurfi að minnka þá.

![Dwindle-uppstillingin með þremur gluggum sem deila einu vinnusvæði](images/navigation-dwindle-layout.webp)

En þú getur líka valið að gera vinnusvæði að rúllandi uppstillingu þar sem gluggar raðast hlið við hlið, út fyrir sýnilegan jaðar skjásins. Eða þú getur gert það fljótandi, þar sem gluggar skarast frjálst og þú setur þá sjálfur.

![Rúllandi uppstillingin með tveimur gluggum í fullri hæð og tilkynningu um að uppstilling vinnusvæðisins sé stillt á rúllandi](images/navigation-scrolling-layout.webp)

Að ýta á `Super + L` gerir eitt vinnusvæði fljótandi, að ýta aftur á það gerir það rúllandi, og þriðji smellur færir það aftur í dwindle. `Super + Alt + L` fer í gegnum þær í hina áttina.

Efsta stikan merkir vinnusvæðið sem þú ert á með uppstillingu þess: ferningur fyrir dwindle, þríhyrningur fyrir fljótandi og hringur fyrir rúllandi. Að smella á það merki fer líka í gegnum uppstillingarnar, og það gerir skjáhnappurinn líka á fartölvum sem hafa hann.

Valið gildir fyrir hvert vinnusvæði um sig, og það helst. Þannig geturðu haft vinnusvæði 1 á dwindle fyrir vafur og vinnusvæði 2 á rúllandi fyrir kóða, og þau koma þannig til baka eftir endurræsingu.

Gluggi sem flýtur hvort sem er (einn sem þú sprengdir út með `Super + T`, eða forrit sem opnast alltaf fljótandi) heldur áfram að fljóta þegar vinnusvæðið fer aftur í flísalögn.

### Sjálfgefna uppstillingin

Ný vinnusvæði, og þau sem þú hefur ekki gefið eigin uppstillingu með `Super + L`, nota sjálfgefnu uppstillinguna. Veldu hana undir _Appearance > Workspace Layout_: Tiling, Floating eða Scrolling. `omarchy hyprland workspace layout default scrolling` stillir hana frá útstöð.

Að breyta sjálfgefnu uppstillingunni endurstillir sérhvert vinnusvæði án glugga á hana, á meðan vinnusvæði með glugga á sér heldur uppstillingunni sem það hefur. Gluggi sem hefur verið lágmarkaður í bryggjuna telst enn vera gluggi á vinnusvæðinu sem hann fór frá.

### Fljótandi vinnusvæði

Fljótandi vinnusvæði virkar eins og hefðbundið skjáborð: gluggar skarast, og þú færir þá og breytir stærð þeirra sjálfur. Sérhver gluggi fær titilstiku í litum þemans þíns, með hnöppum til að lágmarka, hámarka, flísaleggja og loka.

![Fljótandi vinnusvæði með skarandi gluggum, hver með titilstiku og hnöppum til að lágmarka, hámarka, flísaleggja og loka](images/navigation-floating-workspace.webp)

- Smelltu á glugga til að færa hann fram.
- Breyttu stærð hans frá hvaða jaðri eða horni sem er.
- Tvísmelltu á titilstiku til að hámarka gluggann en halda efstu stikunni sýnilegri, og aftur til að fá gömlu stærðina hans til baka.
- `Super + M` lágmarkar líka gluggann með fókus. Lágmarkaður gluggi bíður í bryggjunni; smelltu á forritið hans til að fá hann til baka.

Chrome og aðrir Chromium-byggðir vafrar fá sömu titilstikuna, því Omarchy stillir þá til að nota titilstiku kerfisins. Vafri sem þú hefur skipt aftur yfir í sinn eigin ramma sleppir titilstikunni og notar sinn eigin haus í staðinn; `Super + Alt + F` hámarkar hann, og `Super + M` lágmarkar hann.

### Bryggjan

Sérhvert vinnusvæði hefur bryggju, með festu forritunum þínum, öllu sem er í gangi, og forritahnappi sem opnar yfirlit yfir öll forrit. `Super + Alt + Space` og _Apps_ í Omarchy-valmyndinni opna það yfirlit líka. Bryggjan heldur sig frá á meðan vinnusvæði er tómt, og þegar vinnusvæðið hefur glugga felur hún sig þar til bendillinn nær að jaðri hennar. Gluggi á fullum skjá felur hana alveg.

![Bryggjan sýnd yfir tveimur flísalögðum gluggum, skráastjóranum og Neovim](images/navigation-dock-windows.webp)

![Forritayfirlitið með leitarreit og tákni fyrir hvert uppsett forrit](images/navigation-apps-grid.webp)

| Gerðu þetta | Til að |
| --- | --- |
| Smella á forrit | Opna það, eða færa gluggann þess fram. Smella aftur til að fara í gegnum glugga þess |
| Miðsmella á forrit | Opna nýjan glugga |
| Hægrismella á forrit | Geyma það í bryggjunni, taka það þaðan, eða hætta í því |
| Draga tákn eftir bryggjunni | Færa það. Að draga forrit í gangi inn á milli hinna geymir það þar |
| Draga forritahnappinn að öðrum jaðri skjásins | Færa bryggjuna þangað |
| Hægrismella á forritahnappinn | Stilla _Position_, _Layout_, _Visibility_ og _Background_ |
| Hægrismella á forrit á yfirlitinu, eða ýta á `Delete` | Fjarlægja það |

Nokkur forrit svara smelli á annan hátt. Files sækir aðeins glugga til baka frá vinnusvæðinu sem þú ert á og opnar annars nýjan. Terminal og Agent ræsa alltaf annan glugga, þó lágmarkaður gluggi komi fyrst til baka. Forrit sem þú geymir í bryggjunni eru dauf á meðan þau eru ekki í gangi.

Valmynd forritshnappsins, _Appearance_ í Omarchy-valmyndinni og skipanir í útstöð breyta öll sömu stillingunum:

| Stilling | Hvað hún gerir | Í Omarchy-valmyndinni | Frá útstöð |
| --- | --- | --- | --- |
| _Position_ | Velur jaðar skjásins sem bryggjan situr á | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Stillir [sjálfgefnu uppstillinguna](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Heldur bryggjunni alltaf inni, lætur fyrsta forritið fela hana, eða heldur henni alltaf falinni | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Heldur táknunum _Glassy_ eða _Clear_ alltaf | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Nema þú stillir bakgrunn standa táknin ber á tómu vinnusvæði, og á glerkenndri hillu sem þokar það sem er fyrir aftan þau þegar vinnusvæðið hefur glugga.

Til að slökkva á bryggjunni skaltu nota _Appearance > Dock > Visibility > Disable_ eða `omarchy dock visibility off`.

### Að flokka glugga saman

Hópur er nokkrir gluggar sem deila einni flís, eins og flipar. Þú flokkar glugga saman með `Super + G`. Þegar þú ert kominn í hóp mun sérhver gluggi sem þú ræsir á meðan það er virkt tilheyra hópnum. Þú getur fært þig á milli þessara flokkuðu glugga með `Super + Ctrl + Arrow Left/Right` eða `Super + Alt + 1/2/3/4` til að fara beint að flokkuðum gluggum í röð.

Þú getur fært glugga úr hópnum með `Super + Alt + G` eða tekið allan hópinn í sundur með því að ýta aftur á `Super + G`. Að lokum geturðu fært glugga utan hópsins inn í hann með `Super + Alt + Arrows`.

### Að sprengja glugga út

Þú getur sprengt glugga út úr úthlutun vinnusvæðisins hans með `Super + O`. Það festir hann sem fljótandi glugga sem fylgir þér á hvaða vinnusvæði sem þú ferð á. Frábært fyrir myndbandsspilar og þess háttar.

![Activity Monitor sprengdur út og fljótandi yfir tveimur flísalögðum gluggum](images/navigation-popped-window.webp)

### Scratchpad-vinnusvæði

Það er sérstakt scratchpad-vinnusvæði í fullri stærð sem leggst yfir hvaða vinnusvæði sem þú ert á. Þú opnar það sem er á því með `Super + S`, og þú setur glugga þangað með `Super + Alt + S`.

Það virkar vel fyrir stjórntæki eða útstöð sem þú vilt nota fljótt án þess að yfirgefa núverandi vinnusvæði.

### Quake-stjórnborð

Að lokum er Quake-stjórnborð í hálfri hæð sem fellur niður yfir hvaða vinnusvæði sem þú ert á. Kveiktu og slökktu á því með `Super + the key above Tab` (grave á bandarískum lyklaborðsuppsetningum), og settu glugga þangað með `Super + Shift + the key above Tab`.

Í fyrsta skipti sem það opnast ræsir það sjálfgefna [agent](32-ai.md) þinn, eða biður þig að velja einn ef þú hefur ekki valið einn enn. Á meðan stjórnborðið heldur einum glugga fellur það niður sem miðsett spjald frekar en að spanna skjáinn. Settu annað forrit á það og það fer aftur í fulla breidd, svo þau tvö hafi pláss til að sitja hlið við hlið.

Til að færa glugga af annaðhvort scratchpadinu eða stjórnborðinu skaltu senda hann beint á annað vinnusvæði með einhverju eins og `Super + Shift + 1`.

### Það tekur smá tíma að venjast þessu!

Það tekur smá stund að venjast því að færa sig um skjáborðið svona, en þegar þú gerir það verður erfitt að fara aftur í hefðbundna músknúna skjáborðsupplifun!
