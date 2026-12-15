# Prelazak s Maca ili Windowsa

Ako ste godinama proveli na macOS-u ili Windowsima, vaši prsti znaju stotinu stvari za koje je vaš mozak zaboravio da ih je ikada naučio. Ovo poglavlje je sloj prijevoda: kamo ti instinkti odlaze u Omarchyju. Same značajke detaljno su obrađene drugdje. Ovo je samo karta.

### Super je središte svega

Sva mišićna memorija koju ste izgradili oko Cmd ili tipke Windows prenosi se na jednu tipku: Super. To je tipka Windows na PC tipkovnici i sidro je za gotovo svaki prečac u Omarchyju.

Vaš refleks za Spotlight ili Raycast ili izbornik Start postaje `Super + Space`. To otvara izbornik Omarchyja, koji pokreće aplikacije, mijenja postavke, instalira softver, snima zaslon i radi gotovo sve ostalo. Počnite tipkati za filtriranje. `Super + Alt + Space` prikazuje svaku aplikaciju na jednoj mreži, onako kako to radi Launchpad. Pogledajte [prozori i radni prostori](08-navigation.md).

### Nema ikona na radnoj površini, a dock se drži po strani

Nema ikona za raspoređivanje po radnoj površini. Dock postoji, ali se skriva čim radni prostor ima prozor, sve dok pokazivač ne gurnete do njegova ruba zaslona (donjeg, osim ako ga ne premjestite). Pogledajte [dock](08-navigation.md#the-dock).

Aplikacije se pokreću prečacem ili iz izbornika: `Super + Return` za terminal, `Super + Shift + Return` za preglednik i `Super + K` za popis svega što je mapirano.

Jedini stalni dio sučelja je [gornja traka](09-the-top-bar.md), koja pokriva ono što su za vas prije radili traka izbornika, sistemska ladica i Notification Center. Gotovo svaki widget na njoj nešto radi na lijevi, desni i srednji klik.

### Prozori se sami smještaju

Najveća promjena u načinu razmišljanja: ne vučete prozore uokolo niti ih lijepite za polovice zaslona. Otvorite prozor i on zauzme cijeli zaslon. Otvorite drugi i oni ga podijele. Nikada ne izvlačite prozor ispod drugoga, jer se prozori ne preklapaju.

Kada vam doista treba plutajući prozor, `Super + T` aktivni prozor izbacuje iz popločenog rasporeda (i vraća ga natrag). Ali prvo dajte popločenom rasporedu pravu priliku. To je srce cijele stvari. [Prozori i radni prostori](08-navigation.md) provest će vas kroz to.

Radni prostori djelovat će poznato: to su macOS Spaces ili virtualne radne površine u Windowsima, samo što ćete ih ovdje doista koristiti, jer `Super + 1/2/3/4` skače ravno na jedan, a `Super + Shift + 1/2/3/4` tamo šalje aktivni prozor. Nema odgode animacije, samo trenutni skokovi. To znači da vam možda neće ni trebati više monitora, ako ste na to bili navikli.

### Kopiranje i lijepljenje jednostavno rade

Na Macu ste svugdje imali Cmd + C. Na Windowsima ste svugdje imali Ctrl + C, osim u terminalu, gdje vam to ubije program. Omarchy vam daje `Super + C`, `Super + X` i `Super + V`, i oni rade svugdje, uključujući terminal. Nema zasebnog refleksa koji treba učiti za ljusku.

Ljudi s Windowsa: vaša povijest međuspremnika s Win + V živi na `Super + Ctrl + V` i drži slike kao i tekst. Pogledajte [međuspremnik](11-unified-clipboard-history.md).

### Tablica prijevoda

| Posežete za | U Omarchyju |
| ------------- | ---------- |
| Spotlight / Raycast / izbornik Start | `Super + Space`, izbornik Omarchyja |
| AirDrop | LocalSend, putem `Super + Ctrl + S`. Pogledajte [aplikacije za radnu površinu](20-guis.md#localsend) |
| Cmd + Shift + 4 / Win + Shift + S | `Super + Ctrl + Alt + C` ili `Print Screen`. Pogledajte [snimke zaslona i snimanje](14-screenshots-recording.md) |
| Dijeljenje zaslona u pozivu | Pokrenite ga iz poziva, zatim odaberite zaslon, prozor ili područje. Pogledajte [dijeljenje zaslona](14-screenshots-recording.md#sharing-your-screen-in-a-call) |
| Pisači i skeneri | _Print Settings_ u mreži aplikacija (`Super + Alt + Space`). Pogledajte [kako dodati pisač?](51-faq.md#how-do-i-add-a-printer) |
| Notification Center | Povijest obavijesti na `Super + Shift + Alt + ,` |
| Time Machine (za sustav) | Automatske [snimke sustava](48-system-snapshots.md) pri svakom ažuriranju |
| App Store / preuzimanje instalacijskog programa | _Install_ u izborniku, ili `omarchy pkg add`. Pogledajte [ostali paketi](17-other-packages.md) |
| Postavke sustava / Upravljačka ploča | _Setup_ u izborniku, koji uređuje obične konfiguracijske datoteke. Pogledajte [dotfiles](44-dotfiles.md) |
| Finder / File Explorer | Files, na `Super + Shift + F`. Pogledajte [aplikacije za radnu površinu](20-guis.md#files) |
| Safari / Edge | Google Chrome na `Super + Shift + Return`; odaberite drugi pod _Setup > Defaults > Browser_. Pogledajte [preglednici](18-browsers.md) |
| Preview / Photos | Omaview za slike, video i glazbu, Document Viewer za PDF-ove. Pogledajte [aplikacije za radnu površinu](20-guis.md#omaview) |
| TextEdit / Notepad | Plain, na `Super + Shift + N`; odaberite drugi pod _Setup > Defaults > Editor_ |

### Neke stvari doista jesu drukčije

Mnogo postavki živi u tekstualnim datotekama koje uređujete, a ne u pločama kroz koje klikate. To zvuči primitivno dok ne shvatite da to znači da se svaka prilagodba može vidjeti, kopirati na vaš sljedeći stroj i staviti pod kontrolu verzija. Izbornik _Setup_ baca vas ravno u pravu datoteku i ponovno pokreće sve što treba ponovno pokrenuti kada završite.

Ažuriranja dolaze kroz jednu naredbu, _Update > Omarchy_, koja ažurira sam Omarchy i svaki paket na sustavu, a prvo napravi snimku. Nema programa za ažuriranje pojedinih aplikacija koji vas gnjave nasumce. Pogledajte [ažuriranja](47-updates.md).

Softver dolazi iz upravitelja paketa, a ne iz preuzetih instalacijskih programa. Pogledajte [ostali paketi](17-other-packages.md).

I kada zatvorite prozor, aplikacija se doista ugasi. Nema macOS limba u kojem program nastavlja raditi bez prozora. `Super + W` (ili `Super + Q`, ako ste s tom memorijom prstiju došli) znači nestalo.

### Na Mac hardveru

Omarchy dobro radi na Intel Macovima te na M1, M2 i M3 Macovima s Omarchyjem za Apple Silicon. Pogledajte [podrška za Mac](05-mac-support.md). A tipkovnica je ljubazna prema vama: Omarchy ništa ne remapira, a Linux tipku Command tretira kao Super, pa Super sjedi točno ondje gdje je Cmd oduvijek bio. Vaš palac neće ni primijetiti selidbu.

### Dajte mu dva tjedna

Instinkti se prenesu brže nego što mislite. Jednom letimično prođite poglavlje [prečaci](10-hotkeys.md), i kad god vam kombinacija ispari iz glave, pritisnite `Super + K`. Pokazat će vam ih sve. To je jedini prečac koji doista morate zapamtiti.
