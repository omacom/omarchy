# Að koma frá Mac eða Windows

Ef þú hefur eytt árum á macOS eða Windows þekkja fingurnir þínir hundrað hluti sem heilinn hefur gleymt að hann hafi nokkurn tíma lært. Þessi kafli er þýðingarlagið: hvert þessi eðlishvöt fer í Omarchy. Eiginleikarnir sjálfir eru ræddir ítarlega annars staðar. Þetta er bara kortið.

### Super er miðpunktur alls

Öll vöðvaminni sem þú hefur byggt upp í kringum Cmd eða Windows-lykilinn flytjast yfir á einn lykil: Super. Það er Windows-lykillinn á PC-lyklaborði, og hann er akkerið fyrir næstum alla flýtilykla í Omarchy.

Spotlight eða Raycast eða Start-valmyndarviðbragðið þitt verður `Super + Space`. Það opnar Omarchy-valmyndina, sem ræsir forrit, breytir stillingum, setur upp hugbúnað, tekur skjáskot og gerir nánast allt annað. Byrjaðu að skrifa til að sía. `Super + Alt + Space` sýnir öll forrit á einu neti, eins og Launchpad gerir. Sjá [gluggar og vinnusvæði](08-navigation.md).

### Engin tákn á skjáborði, og dokkan heldur sig til hlés

Það eru engin tákn til að raða á skjáborðið. Það er dokka, en hún felur sig um leið og vinnusvæði hefur glugga, þar til þú ýtir bendlinum að brún skjásins hennar (þeirri neðstu nema þú færir hana). Sjá [dokkan](08-navigation.md#the-dock).

Forrit ræsast með flýtilykli eða úr valmyndinni: `Super + Return` fyrir skjáherminn, `Super + Shift + Return` fyrir vafrann, og `Super + K` fyrir lista yfir allt sem hefur verið úthlutað lykli.

Eini varanlegi viðmótshlutinn er [efri stikan](09-the-top-bar.md), sem nær yfir það sem valmyndastikan, kerfisbakinn og Notification Center gerðu fyrir þig áður. Næstum hver einasta græja á henni gerir eitthvað við vinstri, hægri og miðjusmell.

### Gluggar staðsetja sig sjálfir

Stærsta hugarfarsbreytingin: þú dregur ekki glugga um eða smellir þeim í skjáhelminga. Opnaðu glugga og hann tekur allan skjáinn. Opnaðu annan og þeir skipta honum. Þú veiðir aldrei glugga undan öðrum, því gluggar skarast ekki.

Þegar þú þarft virkilega á fljótandi glugga að halda skiptir `Super + T` virka glugganum út úr flísalagningunni (og til baka). En gefðu flísalagningunni alvöru séns fyrst. Hún er hjartað í öllu saman. [Gluggar og vinnusvæði](08-navigation.md) leiðir þig í gegnum það.

Vinnusvæði munu virðast kunnugleg: þau eru macOS Spaces eða Windows sýndarskjáborð, nema þú munt í alvörunni nota þau, því `Super + 1/2/3/4` hoppar beint á eitt og `Super + Shift + 1/2/3/4` sendir virka gluggann þangað. Engin töf vegna hreyfingar, bara stökk samstundis. Þetta þýðir að þú gætir ekki einu sinni þurft marga skjái, ef þú varst vanur því áður.

### Afrita og líma virkar bara

Á Mac hafðir þú Cmd + C alls staðar. Á Windows hafðir þú Ctrl + C alls staðar, nema í skjáherminum, þar sem það drepur forritið þitt. Omarchy gefur þér `Super + C`, `Super + X` og `Super + V`, og þau virka alls staðar, líka í skjáherminum. Engin sérstök viðbrögð að læra fyrir skelina.

Windows-fólk: Win + V klemmuspjaldsagan þín býr á `Super + Ctrl + V`, og hún geymir myndir jafnt sem texta. Sjá [klemmuspjald](11-unified-clipboard-history.md).

### Þýðingartaflan

| Þú nærð í | Í Omarchy |
| ------------- | ---------- |
| Spotlight / Raycast / Start menu | `Super + Space`, Omarchy-valmyndin |
| AirDrop | LocalSend, með `Super + Ctrl + S`. Sjá [skrifborðsforrit](20-guis.md#localsend) |
| Cmd + Shift + 4 / Win + Shift + S | `Super + Ctrl + Alt + C` eða `Print Screen`. Sjá [skjáskot og upptaka](14-screenshots-recording.md) |
| Deila skjá í símtali | Byrjaðu það úr símtalinu, veldu síðan skjá, glugga eða svæði. Sjá [skjádeiling](14-screenshots-recording.md#sharing-your-screen-in-a-call) |
| Printers & Scanners | _Print Settings_ í forritanetinu (`Super + Alt + Space`). Sjá [hvernig bæti ég við prentara?](51-faq.md#how-do-i-add-a-printer) |
| Notification Center | Tilkynningasaga á `Super + Shift + Alt + ,` |
| Time Machine (fyrir kerfið) | Sjálfvirkar [kerfisskyndimyndir](48-system-snapshots.md) við hverja uppfærslu |
| App Store / að hlaða niður uppsetningarforriti | _Install_ í valmyndinni, eða `omarchy pkg add`. Sjá [aðrir pakkar](17-other-packages.md) |
| System Settings / Control Panel | _Setup_ í valmyndinni, sem breytir venjulegum stillingarskrám. Sjá [dotfiles](44-dotfiles.md) |
| Finder / File Explorer | Files, á `Super + Shift + F`. Sjá [skrifborðsforrit](20-guis.md#files) |
| Safari / Edge | Google Chrome á `Super + Shift + Return`; veldu annan undir _Setup > Defaults > Browser_. Sjá [vafrar](18-browsers.md) |
| Preview / Photos | Omaview fyrir myndir, myndbönd og tónlist, Document Viewer fyrir PDF. Sjá [skrifborðsforrit](20-guis.md#omaview) |
| TextEdit / Notepad | Plain, á `Super + Shift + N`; veldu annan undir _Setup > Defaults > Editor_ |

### Sumir hlutir eru virkilega öðruvísi

Margar stillingar búa í textaskrám sem þú breytir, ekki spjöldum sem þú smellir í gegnum. Það hljómar frumstætt þar til þú áttar þig á að það þýðir að hægt er að sjá hverja smábreytingu, afrita hana á næstu vélina þína og setja hana í útgáfustjórnun. _Setup_-valmyndin setur þig beint í rétta skrá og endurræsir það sem þarf að endurræsa þegar þú ert búinn.

Uppfærslur koma í gegnum eina skipun, _Update > Omarchy_, sem uppfærir Omarchy sjálft og hvern pakka á kerfinu, og tekur skyndimynd fyrst. Engir uppfærslumátar fyrir hvert forrit að nöldra í þér af handahófi. Sjá [uppfærslur](47-updates.md).

Hugbúnaður kemur frá pakkastjóra, ekki frá niðurhölduðum uppsetningarforritum. Sjá [aðrir pakkar](17-other-packages.md).

Og þegar þú lokar glugga hættir forritið í alvörunni. Það er ekkert macOS-limbó þar sem forritið keyrir áfram án glugga. `Super + W` (eða `Super + Q`, ef það er fingraminnið sem þú komst með) þýðir farið.

### Á Mac-vélbúnaði

Omarchy keyrir vel á Intel Macs, og á M1, M2 og M3 Macs með Omarchy for Apple Silicon. Sjá [Mac-stuðningur](05-mac-support.md). Og lyklaborðið er gott við þig: Omarchy endurtengir ekkert, og Linux meðhöndlar Command-lykilinn sem Super, svo Super situr nákvæmlega þar sem Cmd var alltaf. Þumallinn þinn mun ekki taka eftir flutningnum.

### Gefðu því tvær vikur

Eðlishvötin flytjast hraðar en þú heldur. Skoðaðu [flýtilykla](10-hotkeys.md) kaflann einu sinni, og alltaf þegar þú manst ekki eftir tengingu, ýttu á `Super + K`. Hann sýnir þér þær allar. Það er eini flýtilykillinn sem þú þarft í raun að leggja á minnið.
