# Spletne aplikacije

Spletna aplikacija je spletno mesto v lastnem oknu brez okvirja, z lastnim vnosom v meniju Omarchy in v mreži aplikacij ter, če želite, z lastno bližnjico. Deluje kot aplikacija, a pod njo je vaš brskalnik. Omarchy jih ima nekaj že nameščenih, vi pa lahko dodate katerokoli mesto.

## Dodajanje lastnih

Spletno aplikacijo dodate z _Namesti > Spletna aplikacija_ v meniju Omarchy (`Super + Space`). Vprašala vas bo po imenu aplikacije, URL-ju aplikacije in URL-ju ikone, če ikone ne more pridobiti s samega mesta. Odlične ikone PNG za številne priljubljene spletne aplikacije lahko dobite na [Dashboard Icons](https://dashboardicons.com).

Nato bo dostopna prek menija Omarchy (`Super + Space`). Če ji želite dodeliti bližnjico ali spremeniti katero od obstoječih, pojdite na _Nastavitve > Tipkovnica > Bližnjice_.

Če želite spletno aplikacijo odstraniti, preprosto pojdite na _Odstrani > Spletna aplikacija_ v meniju Omarchy.

Dve stvari, ki ju morate vedeti:

- Najbolje je, da se v vse svoje račune prijavite z običajnim brskalnikom, preden začnete uporabljati spletne aplikacije. Okno brez okvirja ne deluje dobro z 1Password, zato je lažje, če ste že prijavljeni.
- Ko ste v spletni aplikaciji, lahko trenutni URL kopirate v odložišče z `Alt + Shift + L`.

## Spletne aplikacije, ki so že nameščene

| Spletna aplikacija | Bližnjica | Kaj je to |
| --- | --- | --- |
| [HEY](https://www.hey.com/) E-pošta | `Super + Shift + E` (`Super + Shift + Alt + E` za novo e-pošto) | E-poštna storitev, ki je odlična alternativa za ljudi, ki imajo dovolj Gmaila, Outlooka ali Apple Maila. Izdeluje jo [37signals](https://37signals.com/), od koder izvira Omarchy |
| HEY Calendar | `Super + Shift + C` | Koledar, ki ga dobite z HEY |
| [Basecamp](https://basecamp.com/) | Meni Omarchy | Storitev za vodenje projektov, ki majhnim ekipam pomaga delati hitreje, z vsem na enem mestu namesto zmešnjave Trella, Slacka, Asane, Notiona ali česarkoli že. Prav tako jo izdeluje 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Najbolj priljubljen klepetalnik z umetno inteligenco na svetu |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Klepetalnik podjetja xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Ena najbolj priljubljenih storitev za sporočanje na svetu. Odpre se z Omarchyjevo razširitvijo WhatsApp Slim, zaradi katere sledi vaši temi in strne seznam klepetov, ko je okno ozko |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Meni Omarchy | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` za novo objavo) | Kjer novice pridejo na dan |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Najbolj priljubljena videoplatforma na svetu |
| [Netflix](https://www.netflix.com/) | Meni Omarchy | Vključen pri novih namestitvah |
| [Zoom](https://zoom.us/) | Meni Omarchy | Najbolj priljubljen sistem za videoklepet v ZDA. Omarchy ovije Zoomov spletni odjemalec in povezave do Zoomovih sestankov se odprejo neposredno vanj. 40-minutne sestanke lahko imate brez plačljivega računa |
| [Discord](https://discord.com/) | Meni Omarchy | Kjer se druži večina igralniških in odprtokodnih skupnosti, vključno z [Omarchyjevo](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) je prav tako spletna aplikacija, na `Super + Shift + M`. Kitajska izdaja zamenja storitve, ki ne delujejo v celinski Kitajski, z lokalnimi; glejte [zaganjanje aplikacij](10-hotkeys.md#launching-apps).

## Microsoftove aplikacije

Izberite _Namesti > Storitev > Microsoft_, če želite Outlook, Word, Excel, PowerPoint, Teams in OneDrive dodati kot spletne aplikacije. Vsaka aplikacija ima svoj zaganjalnik in se odpre neposredno, z uporabo komercialnih URL-jev za Microsoft 365 in vašega obstoječega profila brskalnika. Odprejo se v istih oknih brez okvirja kot druge Omarchyjeve spletne aplikacije; ne namestijo ločenega odjemalca Teams for Linux.

Paket odstranite z _Odstrani > Storitev > Microsoft_ ali posamezne aplikacije odstranite z _Odstrani > Spletna aplikacija_. Prek _Namesti > Spletna aplikacija_ lahko namestite tudi samo aplikacije, ki jih želite.

### Drugi Microsoftovi oblaki in delovni profili

Za vladni ali suvereni oblak uredite URL v vrstici `Exec=` v ustreznem zaganjalniku pod `~/.local/share/applications/`, na primer `Microsoft Teams.desktop`, z URL-jem, ki vam ga je posredovala vaša organizacija. Vsak dobesedni `%` v tej vrstici zapišite kot `%%`. Spremembe začnejo veljati ob naslednjem zagonu. Če znova zaženete namestitveni program paketa, bo njegove zaganjalnike zamenjal s privzetimi URL-ji.

Če želite delovne prijave hraniti ločeno, vrstici `Exec=` vsakega zaganjalnika dodajte imenik s podatki brskalnika:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Imenik iz primera zamenjajte z absolutno potjo po svoji izbiri in isto pot uporabite za vseh šest zaganjalnikov, da si bodo med seboj delili delovne prijave. Spletne aplikacije uporabljajo podprti brskalnik, izbran v Omarchyju, in se vrnejo na Chrome, nato na Chromium, kadar privzeti brskalnik ni podprt.
