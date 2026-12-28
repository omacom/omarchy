# Gluggar og vinnusvæði

Omarchy er flísalagt skjáborð: gluggar raða sér sjálfir til að fylla skjáinn í stað þess að skarast, og þú færir þig á milli þeirra, og á milli vinnusvæða (sýndarskjáborða), með lyklaborðinu. Allt í Omarchy gerist með lyklaborðinu. _ALLT!_

Þegar kerfið ræsist í fyrsta skipti færðu tómt vinnusvæði með efstu stikuna og bryggjuna, og þú getur smellt á forrit í bryggjunni eða á Omarchy merkið í efstu stikunni. En fljótlega leiðin er að ýta á `Super + Space` til að birta Omarchy valmyndina, og héðan geturðu gert nánast allt.

![Tómt vinnusvæði með efstu stikuna fyrir ofan og bryggjuna með festum forritum fyrir neðan](images/navigation-dock.webp)

En Omarchy valmyndin er ekki einu sinni ætluð sem aðalleiðin til að stjórna kerfinu mestan hluta tímans. Þú getur orðið enn hraðari en það! Öll mikilvægustu forritin eru bundin beint við einstaka flýtilykla. Þú ræsir útstöðina með `Super + Return` og vafra með `Super + Shift + Return`. Prófaðu að gera annað á eftir hinu, og þú sérð töfra Hyprland flísalögunarinnar í verki:

![Vafri og útstöð flísalögð hlið við hlið](images/navigation-browser-terminal.webp)

Þú getur síðan ýtt á `Super + J` til að stafla þeim hverjum ofan á annan í stað þess að hafa þá hlið við hlið:

![Vafrinn staflaður ofan á útstöðina](images/navigation-stacked.webp)

Ýttu aftur á `Super + J` til að skila þeim í hlið við hlið stöðuna. Prófaðu síðan `Super + Shift + Arrow Right` á meðan þú ert í vafranum til að skipta á gluggunum.

Prófaðu núna `Super + Shift + T` til að ræsa Activity Monitor. Hann birtist sem fljótandi gluggi, með titilstiku til að draga hann í og hnöppum til að lágmarka, hámarka, flísaleggja og loka honum. Sérhver fljótandi gluggi fær eina slíka, hvar sem hann er. Þú getur flísalagt hann með flísahnappnum eða `Super + T` (og ýtt aftur á það til að gera hann fljótandi aftur, því flísalagður gluggi hefur enga titilstiku). Ýttu núna á `Super + Shift + F` til að opna skráastjórann. Þú verður með snyrtilega fjórskipta uppsetningu:

![Fjórir flísalagðir gluggar: vafri, útstöð, Activity Monitor og skráastjóri](images/navigation-fourway-tiling.webp)

### Að færa sig á milli

Þetta eru flýtilyklarnir sem þú notar allan daginn. Heildarlistinn er í [hotkeys](10-hotkeys.md), og `Super + K` sýnir hann á skjánum.

| Flýtilykill | Virkni |
| --- | --- |
| `Super + Arrow` | Færa fókus að glugganum í þá átt. Bendillinn færist að miðju hans, og við brún skjás heldur fókus áfram yfir á skjáinn þeim megin |
| `Super + Shift + Arrow` | Skipta glugganum við þann sem er í þá átt |
| `Super + 2` | Fara á annað vinnusvæðið |
| `Super + Shift + 2` | Færa gluggann í fókus á annað vinnusvæðið (`Super + Shift + 1` færir hann til baka) |
| `Super + Shift + Alt + 2` | Færa gluggann í fókus á annað vinnusvæðið án þess að skipta yfir á það |
| `Super + W` eða `Super + Q` | Loka glugganum |
| `Ctrl + Alt + Delete` | Loka öllum gluggum |
| `Super + F` | Fullur skjár |
| `Super + Alt + F` | Full breidd, með efstu stikunni áfram sýnilegri |
| `Super + Ctrl + F` | Fullur skjár inni í glugganum (gott fyrir YouTube!) |

Ef þú heldur niðri `Super` og notar músina til að smella á glugga geturðu endurraðað því hvar hann situr. Ef þú heldur niðri `Super` og notar hægri hnappinn á músinni geturðu breytt stærð gluggans frjálslega.

### Meira en einn skjár

Með meira en einum skjá hefur sérhver skjár vinnusvæði 1 til 10 út af fyrir sig, og efsta stika hvers skjás sýnir vinnusvæði hans og það sem hann sýnir.

- `Super + 2` fer á annað vinnusvæði skjásins sem þú ert á.
- `Super + Tab` fer í gegnum vinnusvæðin á skjánum sem þú ert á.
- `Super + Shift + Ctrl + Arrows` færir gluggann sem þú ert á yfir á skjáinn í þá átt, á vinnusvæðið sem hann sýnir.
- `Super + Shift + Alt + Arrows` færir vinnusvæðið sem þú ert á yfir á skjáinn í þá átt, þar sem það fær sama númer ef það er laust.

Skjár heldur vinnusvæðum sínum þegar þú tekur hann úr sambandi: þau sameinast vinnusvæðum annars skjás, númeruð á eftir þeim sem hann hefur þegar, og fara aftur undir gömlu númerin sín þegar skjárinn kemur til baka.

### Dwindle á móti skrunaflögun

Sjálfgefna flögun Omarchy heitir dwindle. Hún heldur öllum gluggum sem þú opnar á einu vinnusvæði sýnilegum á öllum tímum, jafnvel þótt hún þurfi að minnka þá.

![Dwindle flögunin með þrjá glugga sem deila einu vinnusvæði](images/navigation-dwindle-layout.webp)

En þú getur líka valið að breyta vinnusvæði í skrunaflögun þar sem gluggar raðast hlið við hlið, út fyrir sýnilega brún skjásins. Eða þú getur gert hana fljótandi, þar sem gluggar skarast frjálslega og þú setur þá niður sjálfur.

![Skrunaflögunin með tvo glugga í fullri hæð og tilkynningu um að flögun vinnusvæðisins sé stillt á skrunun](images/navigation-scrolling-layout.webp)

Að ýta á `Super + L` gerir eitt vinnusvæði fljótandi, að ýta aftur gerir það að skrunu, og þriðji smellur skilar því í dwindle. `Super + Alt + L` fer í gegnum þær í hina áttina.

Efsta stikan merkir vinnusvæðið sem þú ert á með flögun þess: ferningur fyrir dwindle, þríhyrningur fyrir fljótandi og hringur fyrir skrunun. Að smella á það merki fer líka í gegnum flögunina, og það gerir skjátakkinn á fartölvum sem hafa hann líka.

Valið gildir fyrir hvert vinnusvæði, og það helst. Þannig geturðu haft vinnusvæði 1 á dwindle fyrir vafr og vinnusvæði 2 á skrunun fyrir kóða, og þau koma aftur þannig eftir endurræsingu.

Gluggi sem flýtur hvort eð er (einn sem þú sprengdir út með `Super + T`, eða forrit sem opnast alltaf fljótandi) heldur áfram að fljóta þegar vinnusvæðið fer aftur í flísalögn.

### Sjálfgefna flögunin

Ný vinnusvæði, og öll sem þú hefur ekki gefið eigin flögun með `Super + L`, nota sjálfgefnu flögunina. Veldu hana undir _Appearance > Workspace Layout_: Tiling, Floating eða Scrolling. `omarchy hyprland workspace layout default scrolling` stillir hana frá útstöð.

Að breyta sjálfgefinni flögun endurstilla öll vinnusvæði án glugga yfir í hana, á meðan vinnusvæði með glugga á heldur flöguninni sem það hefur. Gluggi sem er lágmarkaður í bryggjuna telst enn sem gluggi á vinnusvæðinu sem hann fór frá.

### Fljótandi vinnusvæði

Fljótandi vinnusvæði virkar eins og hefðbundið skjáborð: gluggar skarast, og þú færir þá og breytir stærð þeirra sjálfur. Sérhver gluggi fær titilstiku í litum þemans þíns, með hnöppum til að lágmarka, hámarka, flísaleggja og loka.

![Fljótandi vinnusvæði með skarandi gluggum, hver með titilstiku og hnöppum til að lágmarka, hámarka, flísaleggja og loka](images/navigation-floating-workspace.webp)

- Smelltu á glugga til að færa hann fram.
- Breyttu stærð hans frá hvaða brún eða horni sem er.
- Tvísmelltu á titilstiku til að hámarka gluggann á meðan efsta stikan helst sýnileg, og aftur til að fá gömlu stærðina hans til baka.
- `Super + M` lágmarkar gluggann í fókus líka. Lágmarkaður gluggi bíður í bryggjunni; smelltu á forritið hans til að fá hann til baka.

Chrome og aðrir Chromium byggðir vafrar fá sömu titilstikuna, því Omarchy stillir þá til að nota titilstiku kerfisins. Vafri sem þú hefur skipt aftur yfir í eigin ramma sleppir titilstikunni og notar eigin haus í staðinn; `Super + Alt + F` hámarkar hann, og `Super + M` lágmarkar hann.

### Bryggjan

Sérhvert vinnusvæði hefur bryggju, með festum forritum þínum, öllu sem er í gangi, og forritahnappi sem opnar rúðu með sérhverju forriti. `Super + Alt + Space` og _Apps_ í Omarchy valmyndinni opna þá rúðu líka. Bryggjan helst úti á meðan vinnusvæði er tómt, og þegar vinnusvæðið hefur glugga felur hún sig þar til bendillinn nær brún hennar. Gluggi í fullum skjá felur hana alveg.

![Bryggjan sýnd yfir tveimur flísalögðum gluggum, skráastjóranum og Neovim](images/navigation-dock-windows.webp)

![Forritarúðan með leitarreit og tákni fyrir hvert uppsett forrit](images/navigation-apps-grid.webp)

| Gerðu þetta | Til að |
| --- | --- |
| Smella á forrit | Opna það, eða færa gluggann þess fram. Smelltu aftur til að fara í gegnum glugga þess |
| Miðsmella á forrit | Opna nýjan glugga |
| Hægrismella á forrit | Halda því í bryggjunni, taka það út, eða hætta í því |
| Draga tákn eftir bryggjunni | Færa það. Að draga forrit í gangi inn á milli hinna heldur því þar |
| Draga forritahnappinn í átt að annarri brún skjásins | Færa bryggjuna þangað |
| Hægrismella á forritahnappinn | Stilla _Position_, _Layout_, _Visibility_ og _Background_ |
| Hægrismella á forrit á rúðunni, eða ýta á `Delete` | Fjarlægja það |

Nokkur forrit svara smelli öðruvísi. Files færir aðeins til baka glugga frá vinnusvæðinu sem þú ert á og opnar annars nýjan. Terminal og Agent ræsa alltaf annan glugga, þótt lágmarkaður gluggi komi fyrst til baka. Forrit sem þú heldur í bryggjunni eru dauf á meðan þau eru ekki í gangi.

Valmynd forritahnappsins, _Appearance_ í Omarchy valmyndinni, og skipanir í útstöð breyta öll sömu stillingunum:

| Stilling | Hvað hún gerir | Í Omarchy valmyndinni | Frá útstöð |
| --- | --- | --- | --- |
| _Position_ | Velur brún skjásins sem bryggjan situr á | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Stillir [sjálfgefnu flögunina](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Heldur bryggjunni alltaf á, lætur fyrsta forritið fela hana, eða heldur henni alltaf falinni | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Heldur táknunum _Glassy_ eða _Clear_ alltaf | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Nema þú stillir bakgrunn standa táknin ber á tómu vinnusvæði, og á glerkenndri hillu sem þokar það sem er fyrir aftan þau þegar vinnusvæðið hefur glugga.

Til að slökkva á bryggjunni notarðu _Appearance > Dock > Visibility > Disable_ eða `omarchy dock visibility off`. Hún kemur þá aðeins út á meðan gluggi er lágmarkaður, svo þú getir fengið þann glugga til baka, nema stikan hafi [gluggalista eða valmyndastiku](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Skjáborðstákn

Skjáborðið er bert eins og það kemur. _Appearance > Desktop Icons_ setur tákn niður vinstri eða hægri hlið þess, fyrir tölvuna þína, heimamöppu, skjöl, disk, net, vafra, útstöð, stillingar og rusl. Tvísmelltu á eitt til að opna það.

Til að hafa aðeins sum þeirra skaltu nefna þau sem þú vilt, í röð:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Að hópa glugga

Hópur er nokkrir gluggar sem deila einni flís, eins og flipar. Þú hópar glugga með `Super + G`. Þegar þú ert kominn í hóp mun sérhver gluggi sem þú ræsir á meðan það er virkt tilheyra hópnum. Þú getur fært þig á milli þessara hópuðu glugga með `Super + Ctrl + Arrow Left/Right` eða `Super + Alt + 1/2/3/4` til að fara beint á hópaða glugga í röð.

Þú getur fært glugga út úr hópnum með `Super + Alt + G` eða tekið allan hópinn í sundur með því að ýta aftur á `Super + G`. Að lokum geturðu fært glugga fyrir utan hópinn inn í hann með `Super + Alt + Arrows`.

### Að spretta gluggum út

Þú getur sprengt glugga út úr úthlutun vinnusvæðis hans með `Super + O`. Það festir hann sem fljótandi glugga sem fylgir þér á hvaða vinnusvæði sem þú ferð á. Frábært fyrir myndbandsspilar og þess háttar.

![Activity Monitor sprengdur út og fljótandi yfir tveimur flísalögðum gluggum](images/navigation-popped-window.webp)

### Kladdavinnusvæði

Það er sérstakt kladdavinnusvæði í fullri stærð sem leggst yfir vinnusvæðið sem þú ert á hverju sinni. Þú opnar það sem er á því með `Super + S`, og þú setur glugga þar með `Super + Alt + S`.

Það virkar vel fyrir stjórntæki eða útstöð sem þú vilt nota fljótt án þess að yfirgefa núverandi vinnusvæði.

### Quake stjórnborð

Að lokum er til Quake stjórnborð í hálfri hæð sem fellur niður yfir vinnusvæðið sem þú ert á hverju sinni. Kveiktu og slökktu á því með `Super + the key above Tab` (grave á bandarískum lyklaborðum), og settu glugga þar með `Super + Shift + the key above Tab`.

Í fyrsta skipti sem það opnast ræsir það útstöð. Ef þú vilt frekar hafa sjálfgefna [agent](32-ai.md) þinn þar skaltu velja hann undir _Setup > Keyboard > Qconsole_. Vélar sem voru settar upp áður en þessi stilling var til halda sig við agent þar til þú breytir því.

Á meðan stjórnborðið hefur aðeins einn glugga fellur það niður sem miðjusett spjald í stað þess að spanna skjáinn. Settu annað forrit á það og það fer aftur í fulla breidd, svo þau tvö hafi pláss til að sitja hlið við hlið.

Til að færa glugga af annaðhvort kladdavinnusvæðinu eða stjórnborðinu skaltu senda hann beint á annað vinnusvæði með einhverju eins og `Super + Shift + 1`.

### Þetta tekur smá tíma að venjast!

Það tekur smá tíma að venjast því að færa sig um skjáborðið svona, en þegar þú gerir það verður erfitt að fara aftur í hefðbundna músdrifna skjáborðsupplifun!
