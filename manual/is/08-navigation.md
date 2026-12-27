# Gluggar og vinnusvæði

Omarchy er flísaskrifborð: gluggar raða sér sjálfir til að fylla skjáinn í stað þess að skarast, og þú færir þig á milli þeirra, og á milli vinnusvæða (sýndarskrifborða), með lyklaborðinu. Allt í Omarchy gerist með lyklaborðinu. _ALLT!_

Þegar kerfið ræsist í fyrsta skipti færðu tómt vinnusvæði með efstu stikunni og bryggjunni, og þú getur smellt á forrit í bryggjunni eða á Omarchy-merkið í efstu stikunni. En fljótlega leiðin er að ýta á `Super + Space` til að birta Omarchy-valmyndina, og þaðan geturðu gert nánast allt.

![Tómt vinnusvæði með efstu stikuna fyrir ofan og bryggjuna með festum forritum fyrir neðan](images/navigation-dock.webp)

En Omarchy-valmyndin er ekki einu sinni ætluð sem aðalleiðin til að stjórna kerfinu mestan tímann. Þú getur orðið enn hraðari en það! Öll mikilvægustu forritin eru bundin beint við einstaka flýtilykla. Þú ræsir skjáherminn með `Super + Return` og vafra með `Super + Shift + Return`. Prófaðu að gera annað á eftir hinu, og þú munt sjá töfra Hyprland-flísalagsins í verki:

![Vafri og skjáhermir flísalagðir hlið við hlið](images/navigation-browser-terminal.webp)

Þú getur síðan ýtt á `Super + J` til að stafla þeim hverjum ofan á annan í stað þess að hafa þá hlið við hlið:

![Vafrinn staflaður ofan á skjáherminn](images/navigation-stacked.webp)

Ýttu aftur á `Super + J` til að færa þá aftur í stöðuna hlið við hlið. Prófaðu síðan `Super + Shift + Arrow Right` á meðan þú ert í vafranum til að víxla gluggunum.

Prófaðu nú `Super + Shift + T` til að ræsa Activity Monitor. Hann birtist sem fljótandi gluggi, með titilstiku til að draga hann til og hnöppum til að lágmarka, hámarka, flísaleggja og loka honum. Sérhver fljótandi gluggi fær eina slíka, hvar sem hann er. Þú getur flísalagt hann með flísahnappinum eða `Super + T` (og ýtt aftur á það til að gera hann aftur fljótandi, því flísalagður gluggi hefur enga titilstiku). Ýttu nú á `Super + Shift + F` til að opna skráarstjórann. Þú verður með snyrtilega fjórskipta uppsetningu:

![Fjórir flísalagðir gluggar: vafri, skjáhermir, Activity Monitor og skráarstjóri](images/navigation-fourway-tiling.webp)

### Að færa sig um

Þetta eru flýtilyklarnir sem þú notar allan daginn. Heildarlistinn er í [flýtilyklar](10-hotkeys.md), og `Super + K` sýnir hann á skjánum.

| Flýtilykill | Virkni |
| --- | --- |
| `Super + Arrow` | Færa fókusinn að glugganum í þá átt. Bendillinn færist að miðju hans, og við brún skjás heldur fókusinn áfram yfir á skjáinn þeim megin |
| `Super + Shift + Arrow` | Víxla glugganum við þann sem er í þá átt |
| `Super + 2` | Fara á annað vinnusvæðið |
| `Super + Shift + 2` | Færa gluggann með fókus á annað vinnusvæðið (`Super + Shift + 1` færir hann til baka) |
| `Super + Shift + Alt + 2` | Færa gluggann með fókus á annað vinnusvæðið án þess að skipta yfir á það |
| `Super + W` eða `Super + Q` | Loka glugganum |
| `Ctrl + Alt + Delete` | Loka öllum gluggum |
| `Super + F` | Fullur skjár |
| `Super + Alt + F` | Full breidd, með efstu stikunni áfram sýnilegri |
| `Super + Ctrl + F` | Fullur skjár innan gluggans (gott fyrir YouTube!) |

Ef þú heldur niðri `Super` og notar músina til að smella á glugga geturðu endurraðað því hvar hann situr. Ef þú heldur niðri `Super` og notar hægri hnappinn á músinni geturðu breytt stærð gluggans að vild.

### Fleiri en einn skjár

Með fleiri en einum skjá hefur sérhver skjár vinnusvæði 1 til 10 út af fyrir sig, og efsta stika hvers skjás sýnir vinnusvæði hans og það sem hann sýnir.

- `Super + 2` fer á annað vinnusvæði skjásins sem þú ert á.
- `Super + Tab` fer í gegnum vinnusvæðin á skjánum sem þú ert á.
- `Super + Shift + Ctrl + Arrows` færir gluggann sem þú ert á yfir á skjáinn í þá átt, inn á vinnusvæðið sem hann sýnir.
- `Super + Shift + Alt + Arrows` færir vinnusvæðið sem þú ert á yfir á skjáinn í þá átt, þar sem það tekur sama númer ef það er laust.

Skjár heldur vinnusvæðum sínum þegar þú tekur hann úr sambandi: þau sameinast vinnusvæðum annars skjás, númeruð á eftir þeim sem hann hefur þegar, og fara aftur undir gömlu númerin sín þegar skjárinn kemur til baka.

### Dwindle á móti skrunskipulagi

Sjálfgefið skipulag Omarchy heitir dwindle. Það heldur öllum gluggunum sem þú opnar á einu vinnusvæði sýnilegum öllum stundum, jafnvel þótt það þurfi að minnka þá.

![Dwindle-skipulagið með þrjá glugga sem deila einu vinnusvæði](images/navigation-dwindle-layout.webp)

En þú getur líka valið að breyta vinnusvæði í skrunskipulagið þar sem gluggar raða sér hlið við hlið, út fyrir sýnilega brún skjásins. Eða þú getur gert það fljótandi, þar sem gluggar skarast frjálst og þú setur þá niður sjálfur.

![Skrunskipulagið með tveimur gluggum í fullri hæð og tilkynningu um að skipulag vinnusvæðisins sé stillt á skrun](images/navigation-scrolling-layout.webp)

Með því að ýta á `Super + L` verður eitt vinnusvæði fljótandi, með því að ýta aftur verður það skrun, og með þriðja ýtingunni fer það aftur í dwindle. `Super + Alt + L` fer í gegnum þau í hina áttina.

Efsta stikan merkir vinnusvæðið sem þú ert á með skipulagi þess: ferningur fyrir dwindle, þríhyrningur fyrir fljótandi og hringur fyrir skrun. Með því að smella á það merki ferðu líka í gegnum skipulögin, og það gerir skjáhnappurinn á fartölvum sem hafa einn slíkan líka.

Valið gildir fyrir hvert vinnusvæði fyrir sig, og það helst. Þannig geturðu haft vinnusvæði 1 á dwindle fyrir vafur og vinnusvæði 2 á skrun fyrir kóða, og þau munu koma þannig til baka eftir endurræsingu.

Gluggi sem flýtur hvort sem er (einn sem þú sprattir út með `Super + T`, eða forrit sem opnast alltaf fljótandi) heldur áfram að fljóta þegar vinnusvæðið fer aftur í flísalag.

### Sjálfgefna skipulagið

Ný vinnusvæði, og öll sem þú hefur ekki gefið eigið skipulag með `Super + L`, nota sjálfgefna skipulagið. Veldu það undir _Útlit > Skipulag vinnusvæðis_: Flísalag, Fljótandi eða Skrun. `omarchy hyprland workspace layout default scrolling` stillir það úr skjáhermi.

Með því að breyta sjálfgefna skipulaginu endurstillast öll vinnusvæði án glugga yfir í það, en vinnusvæði með gluggum á heldur skipulaginu sem það hefur. Gluggi sem hefur verið lágmarkaður í bryggjuna telst enn vera gluggi á vinnusvæðinu sem hann fór frá.

### Fljótandi vinnusvæði

Fljótandi vinnusvæði virkar eins og hefðbundið skrifborð: gluggar skarast, og þú færir þá og breytir stærð þeirra sjálfur. Sérhver gluggi fær titilstiku í litum þemans þíns, með hnöppum til að lágmarka, hámarka, flísaleggja og loka.

![Fljótandi vinnusvæði með skarandi gluggum, hver með titilstiku og hnöppum til að lágmarka, hámarka, flísaleggja og loka](images/navigation-floating-workspace.webp)

- Smelltu á glugga til að færa hann fram.
- Breyttu stærð hans frá hvaða brún eða horni sem er.
- Tvísmelltu á titilstiku til að hámarka gluggann en halda efstu stikunni sýnilegri, og aftur til að fá gömlu stærð hans til baka.
- `Super + M` lágmarkar líka gluggann með fókus. Lágmarkaður gluggi bíður í bryggjunni; smelltu á forritið hans til að fá hann til baka.

Chrome og aðrir Chromium-tengdir vafrar fá sömu titilstiku, því Omarchy stillir þá á að nota titilstiku kerfisins. Vafri sem þú hefur skipt aftur yfir á eigin ramma sleppir titilstikunni og notar sinn eigin haus í staðinn; `Super + Alt + F` hámarkar hann, og `Super + M` lágmarkar hann.

### Bryggjan

Sérhvert vinnusvæði hefur bryggju, með festum forritum þínum, öllu sem er í gangi, og forritahnappi sem opnar rist með öllum forritum. `Super + Alt + Space` og _Forrit_ í Omarchy-valmyndinni opna þá rist líka. Bryggjan heldur sig frá á meðan vinnusvæði er tómt, og þegar vinnusvæðið hefur glugga felur hún sig þar til bendillinn nær að brún hennar. Gluggi á fullum skjá felur hana alveg.

![Bryggjan sýnd yfir tveimur flísalögðum gluggum, skráarstjóranum og Neovim](images/navigation-dock-windows.webp)

![Forritaristin með leitarreit og tákni fyrir hvert uppsett forrit](images/navigation-apps-grid.webp)

| Gerðu þetta | Til að |
| --- | --- |
| Smella á forrit | Opna það, eða færa gluggann þess fram. Smella aftur til að fara í gegnum glugga þess |
| Miðsmella á forrit | Opna nýjan glugga |
| Hægrismella á forrit | Geyma það í bryggjunni, taka það úr henni eða hætta í því |
| Draga tákn eftir bryggjunni | Færa það. Með því að draga forrit í gangi inn á milli hinna geymist það þar |
| Draga forritahnappinn að annarri brún skjásins | Færa bryggjuna þangað |
| Hægrismella á forritahnappinn | Stilla _Staðsetningu_, _Skipulag_, _Sýnileika_ og _Bakgrunn_ |
| Hægrismella á forrit á ristinni, eða ýta á `Delete` | Fjarlægja það |

Nokkur forrit svara smelli öðruvísi. Files færir aðeins glugga til baka frá vinnusvæðinu sem þú ert á og opnar annars nýjan. Terminal og Agent ræsa alltaf annan glugga, þótt lágmarkaður gluggi komi fyrst til baka. Forrit sem þú geymir í bryggjunni eru dauf á meðan þau eru ekki í gangi.

Valmynd forritahnapsins, _Útlit_ í Omarchy-valmyndinni og skipanir í skjáhermi breyta öll sömu stillingunum:

| Stilling | Hvað hún gerir | Í Omarchy-valmyndinni | Úr skjáhermi |
| --- | --- | --- | --- |
| _Staðsetning_ | Velur brún skjásins sem bryggjan situr á | _Útlit > Bryggja > Staðsetning_ | `omarchy dock position left` |
| _Skipulag_ | Stillir [sjálfgefna skipulagið](#the-default-layout) | _Útlit > Skipulag vinnusvæðis_ | `omarchy hyprland workspace layout default scrolling` |
| _Sýnileiki_ | Heldur bryggjunni alltaf á, lætur fyrsta forritið fela hana, eða heldur henni alltaf falinni | _Útlit > Bryggja > Sýnileiki_ | `omarchy dock visibility always` |
| _Bakgrunnur_ | Heldur táknunum alltaf _Glassy_ eða _Clear_ | _Útlit > Bryggja > Bakgrunnur_ | `omarchy dock background glassy` |

Nema þú stillir bakgrunn standa táknin ber á tómu vinnusvæði, og á glerkenndri hillu sem þokar út það sem er fyrir aftan þau þegar vinnusvæðið hefur glugga.

Til að slökkva á bryggjunni skaltu nota _Útlit > Bryggja > Sýnileiki > Slökkva_ eða `omarchy dock visibility off`.

### Skrifborðstákn

Skrifborðið er bert eins og það kemur. _Útlit > Skrifborðstákn_ setur tákn niður vinstra eða hægra megin við það, fyrir tölvuna þína, heimamöppuna, skjöl, disk, net, vafra, skjáhermi, stillingar og rusl. Tvísmelltu á eitt þeirra til að opna það.

Til að hafa aðeins sum þeirra skaltu nefna þau sem þú vilt, í röð:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Að hópa glugga

Hópur er nokkrir gluggar sem deila einni flís, eins og flipar. Þú hópar glugga með `Super + G`. Þegar þú ert kominn í hóp mun sérhver gluggi sem þú ræsir á meðan það er virkt tilheyra hópnum. Þú getur fært þig á milli þessara hópuðu glugga með `Super + Ctrl + Arrow Left/Right` eða `Super + Alt + 1/2/3/4` til að fara beint að hópuðu gluggunum í röð.

Þú getur fært glugga út úr hópuninni með `Super + Alt + G` eða tekið allan hópinn í sundur með því að ýta aftur á `Super + G`. Að lokum geturðu fært glugga utan hópsins inn í hann með `Super + Alt + Arrows`.

### Að spretta gluggum út

Þú getur spratt glugga út úr úthlutun vinnusvæðisins hans með `Super + O`. Það festir hann sem fljótandi glugga sem fylgir þér á hvaða vinnusvæði sem þú ferð á. Frábært fyrir myndbandsspilarar og þess háttar.

![Activity Monitor sprattur út og fljótandi yfir tveimur flísalögðum gluggum](images/navigation-popped-window.webp)

### Kladdavinnusvæði

Það er sérstakt kladdavinnusvæði í fullri stærð sem leggst yfir hvaða vinnusvæði sem þú ert á. Þú opnar það sem er á því með `Super + S`, og þú setur glugga þar með `Super + Alt + S`.

Það virkar vel fyrir stjórntæki eða skjáhermi sem þú vilt nota fljótt án þess að yfirgefa núverandi vinnusvæði.

### Quake console

Að lokum er Quake console í hálfri hæð sem fellur niður yfir hvaða vinnusvæði sem þú ert á. Kveiktu og slökktu á henni með `Super + the key above Tab` (grafarmerki á bandarískum lyklaborðsum), og settu glugga þar með `Super + Shift + the key above Tab`.

Í fyrsta skipti sem hún opnast ræsir hún skjáhermi. Ef þú vilt frekar hafa sjálfgefna [umboðsmanninn](32-ai.md) þinn þar skaltu velja hann undir _Uppsetning > Lyklaborð > Qconsole_. Vélar sem voru settar upp áður en þessi stilling varð til haldast við umboðsmanninn þar til þú breytir henni.

Á meðan stjórnborðið heldur einum glugga fellur það niður sem miðjuð spjald í stað þess að spanna skjáinn. Settu annað forrit á það og það fer aftur í fulla breidd, svo þau tvö hafi pláss til að sitja hlið við hlið.

Til að færa glugga af annaðhvort kladdavinnusvæðinu eða stjórnborðinu skaltu senda hann beint á annað vinnusvæði með einhverju eins og `Super + Shift + 1`.

### Þetta tekur smá tíma að venjast!

Það tekur smá tíma að venjast því að færa sig um skrifborðið þitt svona, en þegar þú hefur gert það verður erfitt að fara aftur í hefðbundna skrifborðsupplifun sem er drifin áfram með músinni!
