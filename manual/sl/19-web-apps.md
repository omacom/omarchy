# Spletne aplikacije

Spletna aplikacija je spletno mesto v lastnem oknu brez okvirja, z lastnim vnosom v meniju Omarchy in mreži aplikacij ter, če želite, z lastno bližnjico. Deluje kot aplikacija, a pod njo je vaš brskalnik. Omarchy je dobavljen z naborom takšnih aplikacij, dodate pa lahko katero koli spletno mesto.

## Dodajanje lastnih

Spletno aplikacijo dodajte z _Namesti > Spletna aplikacija_ v meniju Omarchy (`Super + Space`). Vprašala vas bo po imenu aplikacije, URL-ju aplikacije in URL-ju ikone, če ikone ne more pridobiti s spletnega mesta samega. Odlične ikone PNG za številne priljubljene spletne aplikacije lahko dobite na [Dashboard Icons](https://dashboardicons.com).

Nato bo dostopna prek menija Omarchy (`Super + Space`). Če ji želite dodeliti bližnjico ali spremeniti katero od obstoječih, pojdite v _Nastavitev > Tipkovnica > Bližnjice_.

Če želite spletno aplikacijo odstraniti, v meniju Omarchy preprosto pojdite v _Odstrani > Spletna aplikacija_.

Dve stvari, ki ju morate vedeti:

- Najbolje je, da se v vse svoje račune prijavite z običajnim brskalnikom, preden uporabite spletne aplikacije. Okno brez okvirja ne deluje dobro z 1Password, zato je lažje, če ste že prijavljeni.
- Ko ste v spletni aplikaciji, lahko trenutni URL kopirate v odložišče z `Alt + Shift + L`.

## Spletne aplikacije, ki so že nameščene

| Spletna aplikacija | Bližnjica | Kaj je to |
| --- | --- | --- |
| [HEY](https://www.hey.com/) E-pošta | `Super + Shift + E` (`Super + Shift + Alt + E` za novo e-poštno sporočilo) | E-poštna storitev, ki je odlična alternativa za ljudi, ki so naveličani Gmail, Outlook ali Apple Mail. Izdelalo jo je podjetje [37signals](https://37signals.com/), kjer je nastal Omarchy |
| HEY Calendar | `Super + Shift + C` | Koledar, ki ga dobite z HEY |
| [Basecamp](https://basecamp.com/) | Meni Omarchy | Storitev za vodenje projektov, ki majhnim ekipam pomaga delati hitreje, z vsem na enem mestu namesto zmešnjave Trello, Slack, Asana, Notion ali česar koli drugega. Prav tako jo je izdelalo podjetje 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Najbolj priljubljen klepetalni robot z umetno inteligenco na svetu |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Klepetalni robot podjetja xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Ena najbolj priljubljenih storitev za sporočanje na svetu. Odpre se z razširitvijo WhatsApp Slim za Omarchy, zaradi katere sledi vaši temi in zloži seznam klepetov, ko je okno ozko |
| Google Maps | `Super + Shift + S` | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` za novo objavo) | Kjer se novice pojavijo najprej |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Najbolj priljubljena video platforma na svetu |
| [Netflix](https://www.netflix.com/) | Meni Omarchy | Vključeno v novih namestitvah |
| [Zoom](https://zoom.us/) | Meni Omarchy | Najbolj priljubljen sistem za videoklepet, ki se uporablja v ZDA. Omarchy ovije spletnega odjemalca Zoom, povezave do sestankov Zoom pa se odprejo neposredno vanj. 40-minutne sestanke je mogoče imeti brez plačljivega računa |
| [Discord](https://discord.com/) | Meni Omarchy | Kjer se družijo večina skupnosti igralcev in odprtokodnih skupnosti, vključno z [lastno skupnostjo Omarchy](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) je tudi spletna aplikacija, na `Super + Shift + M`. Kitajska izdaja zamenja storitve, ki ne delujejo v celinski Kitajski, z lokalnimi; glejte [zaganjanje aplikacij](10-hotkeys.md#launching-apps).

## Googlove aplikacije

Nove namestitve imajo v meniju Omarchy zaganjalnik _Google Services_. Odprite ga in zamenjale ga bodo spodnje spletne aplikacije.

Izberite _Namesti > Storitev > Google_, da dodate Gmail, Calendar, Contacts, Docs, Drive, Meet, Messages, Photos, Sheets in Slides kot spletne aplikacije. Paket odstranite z _Odstrani > Storitev > Google_ ali posamezne aplikacije odstranite z _Odstrani > Spletna aplikacija_. _Odstrani > Prednameščene_ pusti paket na mestu.

Dve od njih imata bližnjici, ki odpreta spletno mesto, ne glede na to, ali ste paket namestili ali ne: `Super + Shift + Ctrl + G` za Messages in `Super + Shift + P` za Photos.

## Microsoftove aplikacije

Izberite _Namesti > Storitev > Microsoft_, da dodate Outlook, Word, Excel, PowerPoint, Teams in OneDrive kot spletne aplikacije. Vsaka aplikacija ima svoj zaganjalnik in se odpre neposredno, pri čemer uporablja komercialne URL-je za Microsoft 365 in vaš obstoječi profil brskalnika. Odprejo se v istih oknih brez okvirja kot druge spletne aplikacije Omarchy; ne namestijo ločenega odjemalca Teams for Linux.

Paket odstranite z _Odstrani > Storitev > Microsoft_ ali posamezne aplikacije odstranite z _Odstrani > Spletna aplikacija_. Namestite lahko tudi samo aplikacije, ki jih želite, prek _Namesti > Spletna aplikacija_.

### Drugi Microsoftovi oblaki in delovni profili

Za vladni ali suvereni oblak uredite URL v vrstici `Exec=` v ustreznem zaganjalniku pod `~/.local/share/applications/`, kot je `Microsoft Teams.desktop`, pri čemer uporabite URL, ki ga je posredovala vaša organizacija. Vsak dobesedni `%` v tej vrstici zapišite kot `%%`. Spremembe začnejo veljati ob naslednjem zagonu. Če znova zaženete namestitveni program paketa, bo njegove zaganjalnike zamenjal s privzetimi URL-ji.

Če želite delovne prijave ohraniti ločene, vsaki vrstici `Exec=` zaganjalnika dodajte imenik s podatki brskalnika:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Primer imenika zamenjajte z absolutno potjo po vaši izbiri in isto pot uporabite za vseh šest zaganjalnikov, da si bodo med seboj delili delovne prijave. Spletne aplikacije uporabljajo podprti brskalnik, ki ga je izbral Omarchy, in se vrnejo na Chrome, nato na Chromium, kadar privzeti brskalnik ni podprt.
