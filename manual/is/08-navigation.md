# Gluggar og vinnusvæði

Omarchy er flísalagt skjáborð: gluggar raða sér sjálfir til að fylla skjáinn í stað þess að skarast, og þú færir þig á milli þeirra, og á milli vinnusvæða (sýndarskjáborða), frá lyklaborðinu. Allt í Omarchy gerist með lyklaborðinu. _ALLT!_

Þegar kerfið ræsir í fyrsta sinn færðu tómt vinnusvæði með efstu stikunni og dokkunni, og þú getur smellt á forrit í dokkunni eða á Omarchy-merkið í efstu stikunni. En fljótlega leiðin er að ýta á `Super + Space` til að opna Omarchy-valmyndina, og héðan geturðu gert nánast allt.

![Tómt vinnusvæði með efstu stikuna fyrir ofan og dokkuna með festum forritum fyrir neðan](images/navigation-dock.webp)

En Omarchy-valmyndin er ekki einu sinni ætluð sem aðalleiðin til að stjórna kerfinu mestan hluta tímans. Þú getur orðið enn fljótari en það! Öll mikilvægustu forritin eru bundin beint við einstaka flýtilykla. Þú ræsir útstöðina með `Super + Return` og vafra með `Super + Shift + Return`. Prófaðu að gera annað á eftir hinu, og þú sérð töfra flísalögnunar Hyprland í verki:

![Vafri og útstöð flísalögð hlið við hlið](images/navigation-browser-terminal.webp)

Þú getur síðan ýtt á `Super + J` til að stafla þeim hvorn ofan á annan í stað þess að hafa þá hlið við hlið:

![Vafrinn staflaður ofan á útstöðina](images/navigation-stacked.webp)

Ýttu aftur á `Super + J` til að færa þá aftur í hlið við hlið stöðuna. Prófaðu síðan `Super + Shift + Arrow Right` á meðan þú ert í vafranum til að víxla gluggunum.

Prófaðu núna `Super + Shift + T` til að ræsa Activity Monitor. Hann birtist sem fljótandi gluggi, með titilstiku til að draga hann til og hnöppum til að lágmarka, hámarka, flísaleggja og loka honum. Sérhver fljótandi gluggi fær slíka, hvar sem hann er. Þú getur flísalagt hann með flísalögnunarhnappinum eða `Super + T` (og ýtt aftur á það til að gera hann fljótandi aftur, því flísalagður gluggi hefur enga titilstiku). Ýttu núna á `Super + Shift + F` til að opna skráarstjórann. Þú verður með snyrtilega fjórskipta uppsetningu:

![Fjórir flísalagðir gluggar: vafri, útstöð, activity monitor og skráarstjóri](images/navigation-fourway-tiling.webp)

### Að færa sig um

Þetta eru flýtilyklarnir sem þú notar allan daginn. Heildarlistinn er í [flýtilyklar](10-hotkeys.md), og `Super + K` sýnir hann á skjánum.

| Flýtilykill | Virkni |
| --- | --- |
| `Super + Arrow` | Færa fókusinn í gluggann í þá átt. Bendillinn færist í miðju hans, og við brún skjás heldur fókusinn áfram á skjáinn þeim megin |
| `Super + Shift + Arrow` | Víxla glugganum við þann í þá átt |
| `Super + 2` | Fara á annað vinnusvæðið |
| `Super + Shift + 2` | Færa gluggann í fókus á annað vinnusvæðið (`Super + Shift + 1` færir hann til baka) |
| `Super + Shift + Alt + 2` | Færa gluggann í fókus á annað vinnusvæðið án þess að skipta yfir á það |
| `Super + W` eða `Super + Q` | Loka glugganum |
| `Ctrl + Alt + Delete` | Loka öllum gluggum |
| `Super + F` | Í fullum skjá |
| `Super + Alt + F` | Í fullri breidd, með efstu stikuna áfram sýnilega |
| `Super + Ctrl + F` | Í fullum skjá innan gluggans (gott fyrir YouTube!) |

Ef þú heldur niðri `Super` og notar músina til að smella á glugga geturðu endurraðað því hvar hann situr. Ef þú heldur niðri `Super` og notar hægri hnappinn á músinni geturðu breytt stærð gluggans frjálst.

### Fleiri en einn skjár

Með fleiri en einum skjá hefur sérhver skjár vinnusvæði 1 til 10 út af fyrir sig, og efsta stika sérhvers skjás sýnir vinnusvæði hans sjálfs og það sem hann sýnir.

- `Super + 2` fer á annað vinnusvæði skjásins sem þú ert á.
- `Super + Tab` fer í gegnum vinnusvæðin á skjánum sem þú ert á.
- `Super + Shift + Ctrl + Arrows` færir gluggann sem þú ert á á skjáinn í þá átt, á vinnusvæðið sem hann sýnir.
- `Super + Shift + Alt + Arrows` færir vinnusvæðið sem þú ert á yfir á skjáinn í þá átt, þar sem það tekur sama númer ef það er laust.

Skjár heldur vinnusvæðum sínum þegar þú tekur hann úr sambandi: þau sameinast vinnusvæðum annars skjás, númeruð á eftir þeim sem hann hefur þegar, og fara aftur undir gömlu númerin sín þegar skjárinn kemur til baka.

### Dwindle á móti skrunskipulagi

Sjálfgefið skipulag Omarchy heitir dwindle. Það heldur öllum gluggunum sem þú opnar á einu vinnusvæði sýnilegum á öllum tímum, jafnvel þótt það þurfi að minnka þá.

![Dwindle-skipulagið með þremur gluggum sem deila einu vinnusvæði](images/navigation-dwindle-layout.webp)

En þú getur líka valið að breyta vinnusvæði í skrunskipulagið þar sem gluggar eru stilltir upp hlið við hlið, út fyrir sýnilega brún skjásins. Eða þú getur gert það fljótandi, þar sem gluggar skarast frjálst og þú setur þá niður sjálfur.

![Skrunskipulagið með tveimur gluggum í fullri hæð og tilkynningu um að skipulag vinnusvæðisins sé stillt á skrun](images/navigation-scrolling-layout.webp)

Að ýta á `Super + L` gerir eitt vinnusvæði fljótandi, að ýta aftur gerir það að skrunskipulagi, og þriðji smellurinn færir það aftur í dwindle. `Super + Alt + L` fer í gegnum þau í hina áttina.

Efsta stikan merkir vinnusvæðið sem þú ert á með skipulagi þess: ferningur fyrir dwindle, þríhyrningur fyrir fljótandi og hringur fyrir skrun. Að smella á það merki fer líka í gegnum skipulögin, og það sama gerir skjálykillinn á fartölvum sem hafa hann.

Valið gildir fyrir hvert vinnusvæði, og það helst. Svo þú getur haft vinnusvæði 1 á dwindle til að vafra og vinnusvæði 2 á skrun fyrir kóða, og þau koma þannig til baka eftir endurræsingu.

Gluggi sem flýtur hvort sem er (einn sem þú sprattir út með `Super + T`, eða forrit sem opnast alltaf fljótandi) heldur áfram að fljóta þegar vinnusvæðið fer aftur í flísalögn.

### Sjálfgefið skipulag

Ný vinnusvæði, og öll sem þú hefur ekki gefið eigið skipulag með `Super + L`, nota sjálfgefna skipulagið. Veldu það undir _Appearance > Workspace Layout_: Tiling, Floating eða Scrolling. `omarchy hyprland workspace layout default scrolling` stillir það frá útstöð.

Að breyta sjálfgefna skipulaginu endurstillir sérhvert vinnusvæði án glugga yfir í það, en vinnusvæði með glugga á heldur skipulaginu sem það hefur. Gluggi sem er lágmarkaður í dokkuna telst samt sem gluggi á vinnusvæðinu sem hann fór frá.

### Fljótandi vinnusvæði

Fljótandi vinnusvæði virkar eins og hefðbundið skjáborð: gluggar skarast, og þú færir þá og breytir stærð þeirra sjálfur. Sérhver gluggi fær titilstiku í litum þemans þíns, með hnöppum til að lágmarka, hámarka, flísaleggja og loka.

![Fljótandi vinnusvæði með skarandi gluggum, hver með titilstiku og hnöppum til að lágmarka, hámarka, flísaleggja og loka](images/navigation-floating-workspace.webp)

- Smelltu á glugga til að færa hann fram.
- Breyttu stærð hans frá hvaða brún eða horni sem er.
- Tvísmelltu á titilstiku til að hámarka gluggann en halda efstu stikunni sýnilegri, og aftur til að fá gömlu stærðina hans til baka.
- `Super + M` lágmarkar gluggann í fókus líka. Lágmarkaður gluggi bíður í dokkunni; smelltu á forritið hans til að fá hann til baka.

Chrome og aðrir vafrar byggðir á Chromium fá sömu titilstikuna, því Omarchy stillir þá á að nota titilstiku kerfisins. Vafri sem þú hefur skipt aftur yfir í eigin ramma sleppir titilstikunni og notar eigin haus í staðinn; `Super + Alt + F` hámarkar hann, og `Super + M` lágmarkar hann.

### Dokkan

Sérhvert vinnusvæði hefur dokku, með festu forritunum þínum, öllu sem er í gangi, og forritahnappi sem opnar rúðunet með sérhverju forriti. `Super + Alt + Space` og _Apps_ í Omarchy-valmyndinni opna það rúðunet líka. Dokkan helst úti á meðan vinnusvæði er tómt, og um leið og vinnusvæðið hefur glugga felur hún sig þar til bendillinn nær brún hennar. Gluggi í fullum skjá felur hana alveg.

![Dokkan sýnd yfir tveimur flísalögðum gluggum, skráarstjóranum og Neovim](images/navigation-dock-windows.webp)

![Forritarúðunetið með leitarreit og tákni fyrir sérhvert uppsett forrit](images/navigation-apps-grid.webp)

| Gerðu þetta | Til að |
| --- | --- |
| Smella á forrit | Opna það, eða færa gluggann þess fram. Smelltu aftur til að fara í gegnum glugga þess |
| Miðsmella á forrit | Opna nýjan glugga |
| Hægrismella á forrit | Halda því í dokkunni, taka það út, eða hætta í því |
| Draga tákn eftir dokkunni | Færa það. Að draga forrit í gangi inn á meðal hinna heldur því þar |
| Draga forritahnappinn í átt að annarri brún skjásins | Færa dokkuna þangað |
| Hægrismella á forritahnappinn | Stilla _Position_, _Layout_, _Visibility_ og _Background_ |
| Hægrismella á forrit á rúðunetinu, eða ýta á `Delete` | Fjarlægja það |

Nokkur forrit svara smelli öðruvísi. Files færir aðeins glugga til baka frá vinnusvæðinu sem þú ert á og opnar annars nýjan. Terminal og Agent ræsa alltaf annan glugga, þótt lágmarkaður gluggi komi fyrst til baka. Forrit sem þú heldur í dokkunni eru dauf á meðan þau eru ekki í gangi.

Valmynd forritahnappins, _Appearance_ í Omarchy-valmyndinni og skipanir í útstöð breyta öll sömu stillingunum:

| Stilling | Hvað hún gerir | Í Omarchy-valmyndinni | Frá útstöð |
| --- | --- | --- | --- |
| _Position_ | Velur brún skjásins sem dokkan situr á | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Stillir [sjálfgefið skipulag](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Heldur dokkunni alltaf á, lætur fyrsta forritið fela hana, eða heldur henni alltaf falinni | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Heldur táknunum _Glassy_ eða _Clear_ alltaf | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Nema þú stillir bakgrunn standa táknin ber á tómu vinnusvæði, og á glerkenndri hillu sem þokar það sem er fyrir aftan þau um leið og vinnusvæðið hefur glugga.

Til að slökkva á dokkunni skaltu nota _Appearance > Dock > Visibility > Disable_ eða `omarchy dock visibility off`.

### Tákn á skjáborði

Skjáborðið er bert eins og það kemur. _Appearance > Desktop Icons_ setur tákn niður vinstra eða hægra megin á því, fyrir tölvuna þína, heimamöppuna, skjöl, disk, net, vafra, útstöð, stillingar og rusl. Tvísmelltu á eitt til að opna það.

Til að hafa aðeins sum þeirra skaltu nefna þau sem þú vilt, í röð:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Að hópa glugga

Hópur er nokkrir gluggar sem deila einni flís, eins og flipar. Þú hópar glugga með `Super + G`. Þegar þú ert kominn í hóp mun sérhver gluggi sem þú ræsir á meðan það er virkt tilheyra hópnum. Þú getur fært þig á milli þessara hópuðu glugga með `Super + Ctrl + Arrow Left/Right` eða `Super + Alt + 1/2/3/4` til að fara beint á hópaða glugga í röð.

Þú getur fært glugga út úr hópnum með `Super + Alt + G` eða tekið allan hópinn í sundur með því að ýta aftur á `Super + G`. Að lokum geturðu fært glugga utan hópsins inn í hann með `Super + Alt + Arrows`.

### Að spretta út gluggum

Þú getur spratt glugga út úr úthlutun vinnusvæðis hans með `Super + O`. Það festir hann sem fljótandi glugga sem fylgir þér á hvaða vinnusvæði sem þú ferð á. Frábært fyrir myndbandsspilar og þess háttar.

![Activity monitor spratt út og flýtur yfir tveimur flísalögðum gluggum](images/navigation-popped-window.webp)

### Kladdavinnusvæði

Það er sérstakt kladdavinnusvæði í fullri stærð sem leggst yfir vinnusvæðið sem þú ert á hverju sinni. Þú nálgast það sem er á því með `Super + S`, og þú setur glugga þar með `Super + Alt + S`.

Það virkar vel fyrir stýringar eða útstöð sem þú vilt nota hratt án þess að yfirgefa núverandi vinnusvæði.

### Quake-stjórnborð

Að lokum er Quake-stjórnborð í hálfri hæð sem fellur niður yfir vinnusvæðið sem þú ert á hverju sinni. Kveiktu og slökktu á því með `Super + the key above Tab` (grave á US skipulögum), og settu glugga þar með `Super + Shift + the key above Tab`.

Í fyrsta skipti sem það opnast ræsir það sjálfgefna [agent](32-ai.md) þinn, eða biður þig að velja einn ef þú hefur ekki valið enn. Á meðan stjórnborðið heldur einum glugga fellur það niður sem miðjusett spjald frekar en að spanna skjáinn. Settu annað forrit á það og það fer aftur í fulla breidd, svo þau tvö hafi pláss til að sitja hlið við hlið.

Til að færa glugga af annaðhvort kladdanum eða stjórnborðinu skaltu senda hann beint á annað vinnusvæði með einhverju eins og `Super + Shift + 1`.

### Það tekur smá tíma að venjast þessu!

Það tekur smá stund að venjast því að færa sig um skjáborðið þitt svona, en þegar þú gerir það verður erfitt að fara aftur í hefðbundna upplifun á skjáborði sem er stjórnað með músinni!
