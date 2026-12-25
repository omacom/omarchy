# Webalkalmazások

A webalkalmazás egy webhely a saját keret nélküli ablakában, saját bejegyzéssel az Omarchy menüben és az alkalmazások rácsában, és ha szeretnéd, saját gyorsbillentyűvel. Alkalmazásnak érződik, de alatta a böngésződ fut. Az Omarchy egy készlettel érkezik belőlük, és bármilyen webhelyet hozzáadhatsz.

## Saját hozzáadása

Webalkalmazást az Omarchy menü _Telepítés > Webalkalmazás_ pontjában adhatsz hozzá (`Super + Space`). Meg fogja kérni az alkalmazás nevét, az alkalmazás URL-jét és az ikon URL-jét, ha az ikont nem tudja lekérni magáról a webhelyről. Sok népszerű webalkalmazáshoz remek PNG-ikonokat találsz a [Dashboard Icons](https://dashboardicons.com) oldalon.

Ezután az Omarchy menüből (`Super + Space`) érheted el. Ha gyorsbillentyűt adnál neki, vagy módosítanál egy meglévőt, menj a _Beállítás > Billentyűzet > Billentyűparancsok_ pontba.

Ha el szeretnél távolítani egy webalkalmazást, csak menj az Omarchy menü _Eltávolítás > Webalkalmazás_ pontjába.

Két dolgot érdemes tudni:

- A legjobb, ha a webalkalmazások használata előtt egy hagyományos böngészőben jelentkezel be az összes fiókodba. A keret nélküli ablak nem működik jól a 1Password szolgáltatással, ezért könnyebb, ha már be vagy jelentkezve.
- Amikor egy webalkalmazásban vagy, az `Alt + Shift + L` billentyűkombinációval a vágólapra másolhatod az aktuális URL-t.

## Az előre telepített webalkalmazások

| Webalkalmazás | Gyorsbillentyű | Mi ez |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` új e-mailhez) | Egy e-mail-szolgáltatás, amely remek alternatíva azoknak, akik belefáradtak a Gmail, az Outlook vagy az Apple Mail használatába. A [37signals](https://37signals.com/) készíti, ahonnan az Omarchy is származik |
| HEY Calendar | `Super + Shift + C` | A HEY szolgáltatáshoz tartozó naptár |
| [Basecamp](https://basecamp.com/) | Omarchy menü | Egy projektmenedzsment-szolgáltatás, amely segít a kis csapatoknak gyorsabban haladni, mert minden egy helyen van, nem pedig a Trello, a Slack, az Asana, a Notion vagy bármi más kusza egyvelegeként. Szintén a 37signals készíti |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | A világ legnépszerűbb AI-csevegőbotja |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Az xAI csevegőbotja |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | A világ egyik legnépszerűbb üzenetküldő szolgáltatása. Az Omarchy WhatsApp Slim bővítményével nyílik meg, amely a témádhoz igazítja, és összecsukja a csevegések listáját, ha az ablak keskeny |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Omarchy menü | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` új bejegyzéshez) | Ahol berobbannak a hírek |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | A világ legnépszerűbb videóplatformja |
| [Netflix](https://www.netflix.com/) | Omarchy menü | Az új telepítések tartalmazzák |
| [Zoom](https://zoom.us/) | Omarchy menü | Az Egyesült Államokban használt legnépszerűbb videócsevegő-rendszer. Az Omarchy a Zoom webes kliensét csomagolja be, és a Zoom-megbeszélések linkjei egyenesen abban nyílnak meg. 40 perces megbeszélések fizetős fiók nélkül is tarthatók |
| [Discord](https://discord.com/) | Omarchy menü | Ahol a legtöbb játékos és nyílt forráskódú közösség lóg, köztük [az Omarchy sajátja](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) szintén webalkalmazás, a `Super + Shift + M` billentyűkombinációval. A kínai kiadás azokra a helyi szolgáltatásokra cseréli le azokat a szolgáltatásokat, amelyek Kína szárazföldi területén nem működnek; lásd az [alkalmazások indítása](10-hotkeys.md#launching-apps) részt.

## Microsoft-alkalmazások

Válaszd a _Telepítés > Szolgáltatás > Microsoft_ pontot az Outlook, a Word, az Excel, a PowerPoint, a Teams és a OneDrive webalkalmazásként való hozzáadásához. Minden alkalmazásnak saját indítója van, és közvetlenül megnyílik, a kereskedelmi Microsoft 365 URL-eket és a meglévő böngészőprofilodat használva. Ugyanazokban a keret nélküli ablakokban nyílnak meg, mint az Omarchy többi webalkalmazása; nem telepítik a külön Teams for Linux klienst.

A csomagot az _Eltávolítás > Szolgáltatás > Microsoft_ ponttal távolíthatod el, az egyes alkalmazásokat pedig az _Eltávolítás > Webalkalmazás_ ponttal. Csak a kívánt alkalmazásokat is telepítheted a _Telepítés > Webalkalmazás_ ponton keresztül.

### Egyéb Microsoft-felhők és munkaprofilok

Kormányzati vagy szuverén felhő esetén szerkeszd az URL-t a megfelelő indító `Exec=` sorában a `~/.local/share/applications/` alatt, például a `Microsoft Teams.desktop` fájlban, a szervezeted által megadott URL használatával. Minden szó szerinti `%` jelet `%%` formában írj be abba a sorba. A módosítások a következő indításkor lépnek érvénybe. A csomagtelepítő újbóli futtatása az alapértelmezett URL-ekre cseréli az indítóit.

A munkahelyi bejelentkezések elkülönítéséhez fűzz hozzá egy böngészőadat-könyvtárat minden indító `Exec=` sorához:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Cseréld le a példakönyvtárat egy általad választott abszolút elérési útra, és mind a hat indítóhoz ugyanazt az elérési utat használd, hogy megoszd közöttük a munkahelyi bejelentkezéseket. A webalkalmazások az Omarchy kiválasztott támogatott böngészőjét használják, és ha az alapértelmezett böngésző nem támogatott, visszaesnek a Chrome böngészőre, majd a Chromium böngészőre.
