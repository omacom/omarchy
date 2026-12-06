# Web aplikacije

Web aplikacija je web stranica u vlastitom prozoru bez okvira, s vlastitim unosom u Omarchy izborniku i mreži aplikacija te, ako želite, vlastitim prečacom. Doima se kao aplikacija, ali ispod nje je vaš preglednik. Omarchy dolazi s nizom takvih aplikacija, a možete dodati bilo koju stranicu.

## Dodavanje vlastitih

Dodajte web aplikaciju pomoću _Install > Web App_ u Omarchy izborniku (`Super + Space`). Tražit će od vas naziv aplikacije, URL aplikacije i URL ikone, ako ikonu ne može preuzeti sa same stranice. Odlične PNG ikone za mnoge popularne web aplikacije možete pronaći na [Dashboard Icons](https://dashboardicons.com).

Zatim će biti dostupna putem Omarchy izbornika (`Super + Space`). Da biste joj dodijelili prečac ili promijenili neki od postojećih, idite na _Setup > Keyboard > Keybindings_.

Ako želite ukloniti web aplikaciju, samo idite na _Remove > Web App_ u Omarchy izborniku.

Dvije stvari koje trebate znati:

- Najbolje je da se u sve svoje račune prijavite pomoću običnog preglednika prije korištenja web aplikacija. Prozor bez okvira ne radi dobro s 1Passwordom, pa je lakše ako ste već prijavljeni.
- Kada ste u web aplikaciji, trenutni URL možete kopirati u međuspremnik pomoću `Alt + Shift + L`.

## Web aplikacije koje dolaze instalirane

| Web aplikacija | Prečac | Što je to |
| --- | --- | --- |
| [HEY](https://www.hey.com/) E-pošta | `Super + Shift + E` (`Super + Shift + Alt + E` za novu e-poštu) | Usluga e-pošte koja je sjajna alternativa za ljude kojima je dosta Gmaila, Outlooka ili Apple Maila. Izradio ju je [37signals](https://37signals.com/), odakle je Omarchy potekao |
| HEY Calendar | `Super + Shift + C` | Kalendar koji dolazi uz HEY |
| [Basecamp](https://basecamp.com/) | Omarchy izbornik | Usluga za upravljanje projektima koja malim timovima pomaže da rade brže, sa svime na jednom mjestu umjesto zbrke od Trella, Slacka, Asane, Notiona ili čega već. Također ju je izradio 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Najpopularniji AI chatbot na svijetu |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | xAI-jev chatbot |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Jedna od najpopularnijih usluga za razmjenu poruka na svijetu. Otvara se s Omarchyjevim proširenjem WhatsApp Slim, zahvaljujući kojem prati vašu temu i sažima popis razgovora kada je prozor uzak |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Omarchy izbornik | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` za novu objavu) | Gdje se vijesti prve pojavljuju |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Najpopularnija videoplatforma na svijetu |
| [Netflix](https://www.netflix.com/) | Omarchy izbornik | Uključen u novim instalacijama |
| [Zoom](https://zoom.us/) | Omarchy izbornik | Najpopularniji sustav za videorazgovore koji se koristi u SAD-u. Omarchy obavija Zoomov web klijent, a poveznice na Zoom sastanke otvaraju se izravno u njemu. Sastanci od 40 minuta mogu se održavati bez plaćenog računa |
| [Discord](https://discord.com/) | Omarchy izbornik | Gdje se okuplja većina zajednica igrača i otvorenog koda, uključujući [vlastitu Omarchyjevu](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) je također web aplikacija, na `Super + Shift + M`. Kinesko izdanje zamjenjuje usluge koje ne rade u kontinentalnoj Kini lokalnima; pogledajte [pokretanje aplikacija](10-hotkeys.md#launching-apps).

## Microsoft aplikacije

Odaberite _Install > Service > Microsoft_ da biste dodali Outlook, Word, Excel, PowerPoint, Teams i OneDrive kao web aplikacije. Svaka aplikacija ima vlastiti pokretač i otvara se izravno, koristeći komercijalne Microsoft 365 URL-ove i vaš postojeći profil preglednika. Otvaraju se u istim prozorima bez okvira kao i ostale Omarchyjeve web aplikacije; ne instaliraju zaseban klijent Teams for Linux.

Uklonite paket pomoću _Remove > Services > Microsoft_ ili uklonite pojedinačne aplikacije pomoću _Remove > Web App_. Možete instalirati i samo aplikacije koje želite putem _Install > Web App_.

### Ostali Microsoft oblaci i radni profili

Za državni ili suvereni oblak uredite URL na retku `Exec=` u odgovarajućem pokretaču pod `~/.local/share/applications/`, kao što je `Microsoft Teams.desktop`, koristeći URL koji vam je dala vaša organizacija. Svaki doslovni `%` u tom retku napišite kao `%%`. Promjene se primjenjuju pri sljedećem pokretanju. Ponovno pokretanje instalacijskog programa paketa zamjenjuje njegove pokretače zadanim URL-ovima.

Da biste prijave za posao držali odvojenima, dodajte direktorij podataka preglednika na kraj retka `Exec=` svakog pokretača:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Zamijenite primjer direktorija apsolutnom putanjom po vlastitom izboru i koristite istu putanju za svih šest pokretača kako bi međusobno dijelili prijave za posao. Web aplikacije koriste podržani preglednik koji je odabrao Omarchy, a ako zadani preglednik nije podržan, prelaze na Chrome, zatim na Chromium.
