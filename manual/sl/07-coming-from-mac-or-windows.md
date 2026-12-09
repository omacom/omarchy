# Prihod z Maca ali Windowsa

Če ste leta preživeli na macOS ali Windows, vaši prsti znajo sto stvari, za katere so vaši možgani pozabili, da so se jih sploh kdaj naučili. To poglavje je prevajalna plast: kam gredo ti nagoni v Omarchy. Same funkcije so podrobno obravnavane drugje. To je samo zemljevid.

### Super je središče vsega

Ves mišični spomin, ki ste ga zgradili okoli Cmd ali tipke Windows, se prenese na eno tipko: Super. To je tipka Windows na tipkovnici PC in je sidro za skoraj vsako bližnjico na tipkovnici v Omarchy.

Vaš refleks za Spotlight, Raycast ali meni Start postane `Super + Space`. To odpre meni Omarchy, ki zažene aplikacije, spremeni nastavitve, namesti programsko opremo, zajame zaslon in skoraj vse drugo. Začnite tipkati za filtriranje. `Super + Alt + Space` pokaže vsako aplikacijo na eni mreži, tako kot to počne Launchpad. Glejte [okna in delovni prostori](08-navigation.md).

### Brez ikon na namizju in dock se umika s poti

Na namizju ni ikon za razporejanje. Dock obstaja, vendar se skrije, ko ima delovni prostor okno, dokler kazalca ne potisnete do njegovega roba zaslona (spodnjega, razen če ga premaknete). Glejte [dock](08-navigation.md#the-dock).

Aplikacije se zaženejo z bližnjico na tipkovnici ali iz menija: `Super + Return` za terminal, `Super + Shift + Return` za brskalnik in `Super + K` za seznam vsega, kar je preslikano.

Edini stalni del uporabniškega vmesnika je [zgornja vrstica](09-the-top-bar.md), ki pokriva to, kar so prej za vas počeli menijska vrstica, sistemska vrstica in Notification Center. Skoraj vsak gradnik na njej nekaj naredi ob levem, desnem in srednjem kliku.

### Okna se postavijo sama

Največji miselni premik: oken ne vlečete naokoli in jih ne pritrjujete na polovice zaslona. Odprite okno in zavzame cel zaslon. Odprite drugo in si ga razdelita. Nikoli ne ribarite okna izpod drugega, ker se okna ne prekrivajo.

Ko resnično potrebujete plavajoče okno, `Super + T` aktivno okno preklopi iz ploščic (in nazaj). Ampak najprej dajte ploščicam resnično priložnost. To je srce vsega. [Okna in delovni prostori](08-navigation.md) vas vodijo skozi to.

Delovni prostori se bodo zdeli domači: so macOS Spaces ali navidezna namizja v Windows, le da jih boste dejansko uporabljali, ker `Super + 1/2/3/4` skoči naravnost na enega in `Super + Shift + 1/2/3/4` tja pošlje aktivno okno. Brez zakasnitve animacije, samo takojšnji skoki. To pomeni, da morda sploh ne boste potrebovali več monitorjev, če ste bili tega navajeni prej.

### Kopiranje in lepljenje preprosto delujeta

Na Macu ste povsod imeli Cmd + C. Na Windows ste povsod imeli Ctrl + C, razen v terminalu, kjer ubije vaš program. Omarchy vam da `Super + C`, `Super + X` in `Super + V` in delujejo povsod, vključno s terminalom. Za lupino se ni treba učiti ločenega refleksa.

Uporabniki Windows: vaša zgodovina odložišča z Win + V živi na `Super + Ctrl + V` in hrani slike ter besedilo. Glejte [odložišče](11-unified-clipboard-history.md).

### Prevajalna tabela

| Posežete po | V Omarchy |
| ------------- | ---------- |
| Spotlight / Raycast / meni Start | `Super + Space`, meni Omarchy |
| AirDrop | LocalSend, prek `Super + Ctrl + S`. Glejte [namizne aplikacije](20-guis.md#localsend) |
| Cmd + Shift + 4 / Win + Shift + S | `Super + Ctrl + Alt + C` ali `Print Screen`. Glejte [posnetki zaslona in snemanje](14-screenshots-recording.md) |
| Deljenje zaslona v klicu | Začnite ga iz klica, nato izberite zaslon, okno ali območje. Glejte [deljenje zaslona](14-screenshots-recording.md#sharing-your-screen-in-a-call) |
| Printers & Scanners | _Print Settings_ v mreži aplikacij (`Super + Alt + Space`). Glejte [kako dodam tiskalnik?](51-faq.md#how-do-i-add-a-printer) |
| Notification Center | Zgodovina obvestil na `Super + Shift + Alt + ,` |
| Time Machine (za sistem) | Samodejni [sistemski posnetki](48-system-snapshots.md) ob vsaki posodobitvi |
| App Store / prenos namestitvenega programa | _Install_ v meniju ali `omarchy pkg add`. Glejte [drugi paketi](17-other-packages.md) |
| System Settings / Control Panel | _Setup_ v meniju, ki ureja navadne konfiguracijske datoteke. Glejte [dotfiles](44-dotfiles.md) |
| Finder / File Explorer | Files, na `Super + Shift + F`. Glejte [namizne aplikacije](20-guis.md#files) |
| Safari / Edge | Google Chrome na `Super + Shift + Return`; izberite drugega pod _Setup > Defaults > Browser_. Glejte [brskalniki](18-browsers.md) |
| Preview / Photos | Omaview za slike, video in glasbo, Document Viewer za PDF-je. Glejte [namizne aplikacije](20-guis.md#omaview) |
| TextEdit / Notepad | Plain, na `Super + Shift + N`; izberite drugega pod _Setup > Defaults > Editor_ |

### Nekatere stvari so res drugačne

Veliko nastavitev živi v besedilnih datotekah, ki jih urejate, ne v ploščah, skozi katere klikate. To se sliši primitivno, dokler ne ugotovite, da to pomeni, da je vsako prilagoditev mogoče videti, kopirati na vaš naslednji računalnik in dati v nadzor različic. Meni _Setup_ vas spusti naravnost v pravo datoteko in znova zažene vse, kar je treba znova zagnati, ko končate.

Posodobitve pridejo prek enega ukaza, _Update > Omarchy_, ki posodobi sam Omarchy in vsak paket v sistemu, pri čemer najprej naredi posnetek. Brez ločenih posodabljalnikov za vsako aplikacijo, ki bi vas nadlegovali ob naključnih trenutkih. Glejte [posodobitve](47-updates.md).

Programska oprema prihaja iz upravitelja paketov, ne iz prenesenih namestitvenih programov. Glejte [drugi paketi](17-other-packages.md).

In ko zaprete okno, se aplikacija dejansko zapre. Ni macOS limba, kjer program še naprej teče brez oken. `Super + W` (ali `Super + Q`, če je to spomin prstov, s katerim ste prišli) pomeni, da je ni več.

### Na strojni opremi Mac

Omarchy dobro teče na Intel Macih ter na Macih M1, M2 in M3 z Omarchy for Apple Silicon. Glejte [podpora za Mac](05-mac-support.md). In tipkovnica je prijazna do vas: Omarchy ničesar ne preslika na novo, Linux pa tipko Command obravnava kot Super, zato Super sedi točno tam, kjer je vedno bil Cmd. Vaš palec premika ne bo opazil.

### Dajte temu dva tedna

Nagoni se prenesejo hitreje, kot bi si mislili. Enkrat preletite poglavje [bližnjice na tipkovnici](10-hotkeys.md) in kadar koli vam zmanjka vezave, pritisnite `Super + K`. Pokaže vam vse. To je edina bližnjica na tipkovnici, ki si jo dejansko morate zapomniti.
