# Webalkalmazások

Egy webalkalmazás egy weboldal a saját keret nélküli ablakában, saját bejegyzéssel az Omarchy menüben és az alkalmazásrácsban, és ha szeretnéd, saját gyorsbillentyűvel. Olyan, mint egy alkalmazás, de alatta a böngésződ fut. Az Omarchy egy készlettel érkezik belőlük, és bármilyen oldalt hozzáadhatsz.

## Saját hozzáadása

Adj hozzá webalkalmazást az Omarchy menü _Install > Web App_ pontjával (`Super + Space`). Meg fogja kérdezni az alkalmazás nevét, az alkalmazás URL-jét és az ikon URL-jét, ha nem tudja lekérni az ikont magáról az oldalról. Sok népszerű webalkalmazáshoz remek PNG ikonokat találsz a [Dashboard Icons](https://dashboardicons.com) oldalon.

Ezután elérhető lesz az Omarchy menüből (`Super + Space`). Ha gyorsbillentyűt adnál neki, vagy módosítanál egy meglévőt, menj a _Setup > Keyboard > Keybindings_ pontra.

Ha el szeretnél távolítani egy webalkalmazást, csak menj az Omarchy menü _Remove > Web App_ pontjára.

Két dolgot érdemes tudni:

- A legjobb, ha minden fiókodba egy hagyományos böngészővel jelentkezel be, mielőtt használnád a webalkalmazásokat. A keret nélküli ablak nem működik jól a 1Password alkalmazással, ezért könnyebb, ha már be vagy jelentkezve.
- Amikor egy webalkalmazásban vagy, az aktuális URL-t a vágólapra másolhatod az `Alt + Shift + L` billentyűkombinációval.

## Az előre telepített webalkalmazások

| Webalkalmazás | Gyorsbillentyű | Mi ez |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` egy új emailhez) | Egy emailszolgáltatás, amely remek alternatíva azoknak, akiknek elegük van a Gmailből, az Outlookból vagy az Apple Mailből. A [37signals](https://37signals.com/) készíti, ahonnan az Omarchy is származik |
| HEY Calendar | `Super + Shift + C` | A naptár, amely a HEY mellé jár |
| [Basecamp](https://basecamp.com/) | Omarchy menü | Egy projektmenedzsment-szolgáltatás, amely segít a kis csapatoknak gyorsabban haladni, mindennel egy helyen, a Trello, Slack, Asana, Notion vagy bármi más katyvasza helyett. Szintén a 37signals készíti |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | A világ legnépszerűbb AI chatbotja |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Az xAI chatbotja |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | A világ egyik legnépszerűbb üzenetküldő szolgáltatása. Az Omarchy WhatsApp Slim bővítményével nyílik meg, amely a témádhoz igazítja, és összecsukja a csevegési listát, amikor az ablak keskeny |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Omarchy menü | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` egy új bejegyzéshez) | Ahol a hírek berobbannak |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | A világ legnépszerűbb videóplatformja |
| [Netflix](https://www.netflix.com/) | Omarchy menü | Új telepítésekben benne van |
| [Zoom](https://zoom.us/) | Omarchy menü | Az Egyesült Államokban használt legnépszerűbb videócsevegő-rendszer. Az Omarchy a Zoom webes kliensét csomagolja be, és a Zoom-megbeszélések linkjei egyenesen abban nyílnak meg. 40 perces megbeszélések fizetős fiók nélkül is tarthatók |
| [Discord](https://discord.com/) | Omarchy menü | Ahol a legtöbb gaming és nyílt forráskódú közösség lóg, köztük [az Omarchy sajátja](https://discord.gg/tXFUdasqhY) |

A [Spotify](22-commercial-apps-services.md#spotify) is webalkalmazás, a `Super + Shift + M` billentyűkombinációval. A kínai kiadás a Kína szárazföldi részén nem működő szolgáltatásokat helyi alternatívákra cseréli; lásd az [alkalmazások indítása](10-hotkeys.md#launching-apps) részt.

## Microsoft-alkalmazások

Válaszd az _Install > Service > Microsoft_ pontot az Outlook, Word, Excel, PowerPoint, Teams és OneDrive webalkalmazásként való hozzáadásához. Minden alkalmazásnak saját indítója van, és közvetlenül nyílik meg, a kereskedelmi Microsoft 365 URL-eket és a meglévő böngészőprofilodat használva. Ugyanazokban a keret nélküli ablakokban nyílnak meg, mint az Omarchy többi webalkalmazása; nem telepítik a külön Teams for Linux klienst.

Távolítsd el a csomagot a _Remove > Services > Microsoft_ ponttal, vagy távolíts el egyes alkalmazásokat a _Remove > Web App_ ponttal. Csak a kívánt alkalmazásokat is telepítheted az _Install > Web App_ ponton keresztül.

### Más Microsoft-felhők és munkaprofilok

Kormányzati vagy szuverén felhő esetén szerkeszd az URL-t a vonatkozó indító `Exec=` sorában a `~/.local/share/applications/` alatt, például a `Microsoft Teams.desktop` fájlban, a szervezeted által megadott URL használatával. Minden szó szerinti `%` karaktert `%%` formában írj abban a sorban. A módosítások a következő indításkor lépnek érvénybe. A csomag telepítőjének újrafuttatása az indítóit az alapértelmezett URL-ekre cseréli.

Hogy a munkahelyi bejelentkezéseket elkülönítve tartsd, fűzz hozzá egy böngészőadat-könyvtárat minden indító `Exec=` sorához:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Cseréld le a példakönyvtárat egy általad választott abszolút elérési útra, és mind a hat indítónál ugyanazt az elérési utat használd, hogy megoszd közöttük a munkahelyi bejelentkezéseket. A webalkalmazások az Omarchy által kiválasztott támogatott böngészőt használják, és ha az alapértelmezett böngésző nem támogatott, a Chrome, majd a Chromium böngészőre állnak vissza.
