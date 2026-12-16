# Spletne aplikacije

Spletna aplikacija je spletno mesto v lastnem oknu brez okvirja, z lastnim vnosom v meniju Omarchy in mreži aplikacij ter, če želite, z lastno bližnjico. Deluje kot aplikacija, a v ozadju je vaš brskalnik. Omarchy jih ima nekaj že vključenih, dodate pa lahko katerokoli spletno mesto.

## Dodajanje lastnih

Spletno aplikacijo dodate z _Namesti > Spletna aplikacija_ v meniju Omarchy (`Super + Space`). Vprašala vas bo po imenu aplikacije, URL-ju aplikacije in URL-ju ikone, če ikone ne more pridobiti s spletnega mesta samega. Odlične ikone PNG za številne priljubljene spletne aplikacije najdete na [Dashboard Icons](https://dashboardicons.com).

Nato bo dostopna prek menija Omarchy (`Super + Space`). Če ji želite dodeliti bližnjico ali spremeniti katero od obstoječih, pojdite v _Nastavitev > Tipkovnica > Bližnjice_.

Če želite spletno aplikacijo odstraniti, v meniju Omarchy preprosto pojdite v _Odstrani > Spletna aplikacija_.

Dve stvari, ki ju morate vedeti:

- Najbolje je, da se v vse svoje račune prijavite z običajnim brskalnikom, preden začnete uporabljati spletne aplikacije. Okno brez okvirja ne deluje dobro z 1Password, zato je lažje, če ste že prijavljeni.
- Ko ste v spletni aplikaciji, lahko trenutni URL kopirate v odložišče z `Alt + Shift + L`.

## Spletne aplikacije, ki so že nameščene

| Spletna aplikacija | Bližnjica | Kaj je |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` za novo e-poštno sporočilo) | E-poštna storitev, ki je odlična alternativa za ljudi, ki imajo dovolj Gmaila, Outlooka ali Apple Maila. Izdelalo jo je podjetje [37signals](https://37signals.com/), kjer je nastal Omarchy |
| HEY Calendar | `Super + Shift + C` | Koledar, ki ga dobite ob HEY |
| [Basecamp](https://basecamp.com/) | meni Omarchy | Storitev za vodenje projektov, ki majhnim ekipam pomaga delati hitreje, z vsem na enem mestu namesto zmešnjave Trella, Slacka, Asane, Notiona ali česarkoli že. Prav tako jo je izdelal 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Najbolj priljubljen klepetalni robot z umetno inteligenco na svetu |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Klepetalni robot podjetja xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Ena najbolj priljubljenih storitev za sporočanje na svetu. Odpre se z Omarchyjevo razširitvijo WhatsApp Slim, zaradi katere sledi vaši temi in strne seznam klepetov, ko je okno ozko |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | meni Omarchy | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` za novo objavo) | Kjer novice nastajajo |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Najbolj priljubljena video platforma na svetu |
| [Netflix](https://www.netflix.com/) | meni Omarchy | Vključen pri novih namestitvah |
| [Zoom](https://zoom.us/) | meni Omarchy | Najbolj priljubljen sistem za videoklepet, ki se uporablja v ZDA. Omarchy ovije Zoomov spletni odjemalec in povezave do Zoomovih sestankov se odprejo neposredno vanj. 40-minutne sestanke lahko vodite brez plačljivega računa |
| [Discord](https://discord.com/) | meni Omarchy | Kjer se družijo številne igralniške in odprtokodne skupnosti, vključno z [Omarchyjevo](https://discord.gg/tXFUdasqhY) |

Tudi [Spotify](22-commercial-apps-services.md#spotify) je spletna aplikacija, na `Super + Shift + M`. Kitajska izdaja storitve, ki na celinski Kitajski ne delujejo, zamenja z lokalnimi; glejte [zagon aplikacij](10-hotkeys.md#launching-apps).

## Microsoftove aplikacije

Izberite _Namesti > Storitev > Microsoft_, da dodate Outlook, Word, Excel, PowerPoint, Teams in OneDrive kot spletne aplikacije. Vsaka aplikacija ima svoj zaganjalnik in se odpre neposredno, pri čemer uporablja komercialne URL-je za Microsoft 365 in vaš obstoječi profil brskalnika. Odprejo se v istih oknih brez okvirja kot druge Omarchyjeve spletne aplikacije; ne namestijo ločenega odjemalca Teams for Linux.

Paket odstranite z _Odstrani > Storitve > Microsoft_ ali posamezne aplikacije z _Odstrani > Spletna aplikacija_. Prek _Namesti > Spletna aplikacija_ lahko namestite tudi samo aplikacije, ki jih želite.

### Drugi Microsoftovi oblaki in delovni profili

Za vladni ali suvereni oblak uredite URL v vrstici `Exec=` v ustreznem zaganjalniku v `~/.local/share/applications/`, na primer `Microsoft Teams.desktop`, pri čemer uporabite URL, ki vam ga posreduje vaša organizacija. Vsak dobesedni `%` v tej vrstici zapišite kot `%%`. Spremembe začnejo veljati ob naslednjem zagonu. Če znova zaženete namestitveni program paketa, bo njegove zaganjalnike zamenjal s privzetimi URL-ji.

Če želite prijave v službene račune ohraniti ločene, vsaki vrstici `Exec=` zaganjalnika pripnite imenik s podatki brskalnika:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Primer imenika zamenjajte z absolutno potjo po svoji izbiri in isto pot uporabite za vseh šest zaganjalnikov, da si bodo med seboj delili prijave v službene račune. Spletne aplikacije uporabljajo podprti brskalnik, ki ga izbere Omarchy, in če privzeti brskalnik ni podprt, preklopijo na Chrome, nato na Chromium.
