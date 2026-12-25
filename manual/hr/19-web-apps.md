# Web-aplikacije

Web-aplikacija je web-mjesto u vlastitom prozoru bez okvira, s vlastitim unosom u izborniku Omarchy i mreži aplikacija te, ako želite, vlastitim prečacom. Djeluje kao aplikacija, ali ispod nje je vaš preglednik. Omarchy dolazi s nizom njih, a možete dodati bilo koje web-mjesto.

## Dodavanje vlastitih

Dodajte web-aplikaciju pomoću _Instaliraj > Web-aplikacija_ u izborniku Omarchy (`Super + Space`). Pitat će vas za naziv aplikacije, URL aplikacije i URL ikone, ako ikonu ne može dohvatiti sa samog web-mjesta. Izvrsne PNG ikone za mnoge popularne web-aplikacije možete pronaći na [Dashboard Icons](https://dashboardicons.com).

Zatim će joj se moći pristupiti putem izbornika Omarchy (`Super + Space`). Da biste joj dodijelili prečac ili promijenili neki od postojećih, idite na _Postavljanje > Tipkovnica > Prečaci tipkovnice_.

Ako želite ukloniti web-aplikaciju, samo idite na _Ukloni > Web-aplikacija_ u izborniku Omarchy.

Dvije stvari koje trebate znati:

- Najbolje je da se u sve svoje račune prijavite pomoću običnog preglednika prije korištenja web-aplikacija. Prozor bez okvira ne radi dobro s 1Password, pa je lakše ako ste već prijavljeni.
- Kad ste u web-aplikaciji, trenutni URL možete kopirati u međuspremnik pomoću `Alt + Shift + L`.

## Web-aplikacije koje dolaze instalirane

| Web-aplikacija | Prečac | Što je to |
| --- | --- | --- |
| [HEY](https://www.hey.com/) e-pošta | `Super + Shift + E` (`Super + Shift + Alt + E` za novu e-poštu) | Usluga e-pošte koja je izvrsna alternativa za ljude kojima je dosta Gmaila, Outlooka ili Apple Maila. Izradio ju je [37signals](https://37signals.com/), odakle je Omarchy potekao |
| HEY Calendar | `Super + Shift + C` | Kalendar koji dolazi uz HEY |
| [Basecamp](https://basecamp.com/) | Izbornik Omarchy | Usluga za upravljanje projektima koja malim timovima pomaže da rade brže, sa svime na jednom mjestu umjesto zbrke Trella, Slacka, Asane, Notiona ili čega već. Također ju je izradio 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Najpopularniji AI chatbot na svijetu |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI-jev chatbot |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Jedna od najpopularnijih usluga za razmjenu poruka na svijetu. Otvara se s Omarchyjevim proširenjem WhatsApp Slim, zbog kojeg slijedi vašu temu i sažima popis razgovora kad je prozor uzak |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Izbornik Omarchy | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` za novu objavu) | Mjesto na kojem vijesti prvo izbijaju |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Najpopularnija videoplatforma na svijetu |
| [Netflix](https://www.netflix.com/) | Izbornik Omarchy | Uključen u nove instalacije |
| [Zoom](https://zoom.us/) | Izbornik Omarchy | Najpopularniji sustav za videorazgovore koji se koristi u SAD-u. Omarchy obavija Zoomov web-klijent, a poveznice na Zoom sastanke otvaraju se izravno u njemu. Sastanci od 40 minuta mogu se održavati bez plaćenog računa |
| [Discord](https://discord.com/) | Izbornik Omarchy | Mjesto gdje se okuplja većina zajednica gejmera i otvorenog koda, uključujući i [vlastitu zajednicu Omarchyja](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) je također web-aplikacija, na `Super + Shift + M`. Izdanje za Kinu zamjenjuje usluge koje ne rade u kontinentalnoj Kini lokalnima; pogledajte [pokretanje aplikacija](10-hotkeys.md#launching-apps).

## Microsoftove aplikacije

Odaberite _Instaliraj > Usluga > Microsoft_ da biste dodali Outlook, Word, Excel, PowerPoint, Teams i OneDrive kao web-aplikacije. Svaka aplikacija ima vlastiti pokretač i otvara se izravno, koristeći komercijalne URL-ove za Microsoft 365 i vaš postojeći profil preglednika. Otvaraju se u istim prozorima bez okvira kao i ostale Omarchyjeve web-aplikacije; ne instaliraju zaseban klijent Teams for Linux.

Uklonite paket pomoću _Ukloni > Usluga > Microsoft_ ili uklonite pojedinačne aplikacije pomoću _Ukloni > Web-aplikacija_. Samo aplikacije koje želite možete instalirati i pomoću _Instaliraj > Web-aplikacija_.

### Ostali Microsoftovi oblaci i poslovni profili

Za državni ili suvereni oblak uredite URL u retku `Exec=` u odgovarajućem pokretaču pod `~/.local/share/applications/`, kao što je `Microsoft Teams.desktop`, koristeći URL koji vam je dala vaša organizacija. Svaki doslovni `%` u tom retku napišite kao `%%`. Promjene se primjenjuju pri sljedećem pokretanju. Ponovnim pokretanjem instalacijskog programa paketa njegovi se pokretači zamjenjuju zadanim URL-ovima.

Da biste poslovne prijave držali odvojeno, dodajte direktorij s podacima preglednika u redak `Exec=` svakog pokretača:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Zamijenite ogledni direktorij apsolutnom putanjom po vlastitom izboru i koristite istu putanju za svih šest pokretača da biste među njima dijelili poslovne prijave. Web-aplikacije koriste odabrani podržani preglednik Omarchyja, a ako zadani preglednik nije podržan, prelaze na Chrome, pa na Chromium.
