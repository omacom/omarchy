# Web-aplikacije

Web-aplikacija je web-mjesto u vlastitom prozoru bez okvira, s vlastitim unosom u izborniku Omarchy i mreži aplikacija te, ako želite, vlastitim tipkovnim prečacem. Doima se kao aplikacija, ali ispod je vaš preglednik. Omarchy dolazi s kompletom njih, a možete dodati bilo koje web-mjesto.

## Dodavanje vlastitih

Web-aplikaciju dodajte pomoću _Instaliraj > Web-aplikacija_ u izborniku Omarchy (`Super + Space`). Pitat će vas za naziv aplikacije, URL aplikacije i URL ikone, ako ikonu ne može dohvatiti sa samog web-mjesta. Odlične PNG ikone za mnoge popularne web-aplikacije možete pronaći na [Dashboard Icons](https://dashboardicons.com).

Zatim će biti dostupna putem izbornika Omarchy (`Super + Space`). Da biste joj dodijelili tipkovni prečac ili promijenili neki od postojećih, idite na _Postavke > Tipkovnica > Tipkovni prečaci_.

Ako želite ukloniti web-aplikaciju, samo idite na _Ukloni > Web-aplikacija_ u izborniku Omarchy.

Dvije stvari koje trebate znati:

- Najbolje je prijaviti se na sve svoje račune pomoću običnog preglednika prije korištenja web-aplikacija. Prozor bez okvira ne radi dobro s 1Password, pa je lakše ako ste već prijavljeni.
- Kad ste u web-aplikaciji, trenutačni URL možete kopirati u međuspremnik pomoću `Alt + Shift + L`.

## Web-aplikacije koje dolaze instalirane

| Web-aplikacija | Tipkovni prečac | Što je to |
| --- | --- | --- |
| [HEY](https://www.hey.com/) E-pošta | `Super + Shift + E` (`Super + Shift + Alt + E` za novu e-poštu) | Usluga e-pošte koja je odlična alternativa za ljude kojima je dosta Gmail, Outlook ili Apple Mail. Izradio ju je [37signals](https://37signals.com/), odakle Omarchy potječe |
| HEY Calendar | `Super + Shift + C` | Kalendar koji dolazi uz HEY |
| [Basecamp](https://basecamp.com/) | Izbornik Omarchy | Usluga za upravljanje projektima koja malim timovima pomaže da se kreću brže, sa svime na jednom mjestu umjesto zbrke od Trello, Slack, Asana, Notion ili čega već. Također ju je izradio 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Najpopularniji AI chatbot na svijetu |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI-jev chatbot |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Jedna od najpopularnijih usluga za razmjenu poruka na svijetu. Otvara se s proširenjem WhatsApp Slim za Omarchy, zahvaljujući kojem slijedi vašu temu i sažima popis razgovora kad je prozor uzak |
| Google Maps | `Super + Shift + S` | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` za novu objavu) | Gdje vijesti izbijaju |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Najpopularnija videoplatforma na svijetu |
| [Netflix](https://www.netflix.com/) | Izbornik Omarchy | Uključen u novim instalacijama |
| [Zoom](https://zoom.us/) | Izbornik Omarchy | Najpopularniji sustav za videochat koji se koristi u SAD-u. Omarchy obavija Zoomov web-klijent, a poveznice na Zoom sastanke otvaraju se izravno u njemu. Sastanci od 40 minuta mogu se održavati bez računa koji se plaća |
| [Discord](https://discord.com/) | Izbornik Omarchy | Mjesto gdje se druži većina zajednica za igranje i otvoreni kod, uključujući [vlastitu zajednicu Omarchyja](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) je također web-aplikacija, na `Super + Shift + M`. Kinesko izdanje zamjenjuje usluge koje ne rade u kontinentalnoj Kini lokalnima; pogledajte [pokretanje aplikacija](10-hotkeys.md#launching-apps).

## Googleove aplikacije

Nove instalacije dolaze s pokretačem _Google Services_ u izborniku Omarchy. Otvorite ga i zamijenit će ga web-aplikacije u nastavku.

Odaberite _Instaliraj > Usluga > Google_ da biste dodali Gmail, Calendar, Contacts, Docs, Drive, Meet, Messages, Photos, Sheets i Slides kao web-aplikacije. Paket uklonite pomoću _Ukloni > Usluga > Google_, a pojedinačne aplikacije uklonite pomoću _Ukloni > Web-aplikacija_. _Ukloni > Predinstalacije_ ostavlja paket na mjestu.

Dvije od njih imaju tipkovne prečace, koji otvaraju web-mjesto bez obzira na to jeste li instalirali paket: `Super + Shift + Ctrl + G` za Messages i `Super + Shift + P` za Photos.

## Microsoftove aplikacije

Odaberite _Instaliraj > Usluga > Microsoft_ da biste dodali Outlook, Word, Excel, PowerPoint, Teams i OneDrive kao web-aplikacije. Svaka aplikacija ima vlastiti pokretač i otvara se izravno, koristeći komercijalne URL-ove za Microsoft 365 i vaš postojeći profil preglednika. Otvaraju se u istim prozorima bez okvira kao i ostale web-aplikacije Omarchyja; ne instaliraju zasebnog klijenta Teams for Linux.

Paket uklonite pomoću _Ukloni > Usluga > Microsoft_, a pojedinačne aplikacije uklonite pomoću _Ukloni > Web-aplikacija_. Možete instalirati i samo aplikacije koje želite putem _Instaliraj > Web-aplikacija_.

### Drugi Microsoftovi oblaci i radni profili

Za državni ili suvereni oblak uredite URL u retku `Exec=` u odgovarajućem pokretaču pod `~/.local/share/applications/`, kao što je `Microsoft Teams.desktop`, koristeći URL koji vam je dala vaša organizacija. Svaki doslovni `%` u tom retku napišite kao `%%`. Promjene se primjenjuju pri sljedećem pokretanju. Ponovno pokretanje instalacijskog programa paketa zamjenjuje njegove pokretače zadanim URL-ovima.

Da bi radne prijave ostale odvojene, dodajte direktorij podataka preglednika u redak `Exec=` svakog pokretača:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Primjer direktorija zamijenite apsolutnom putanjom po vlastitom izboru i koristite istu putanju za svih šest pokretača da biste među njima dijelili radne prijave. Web-aplikacije koriste podržani preglednik koji je odabrao Omarchy, a ako zadani preglednik nije podržan, vraćaju se na Chrome, zatim na Chromium.
