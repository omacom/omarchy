# Webalkalmazások

A webalkalmazás egy webhely a saját keret nélküli ablakában, saját bejegyzéssel az Omarchy menüben és az alkalmazásrácsban, és ha szeretnéd, saját gyorsbillentyűvel. Olyan, mint egy alkalmazás, de alatta a böngésződ fut. Az Omarchy egy készlettel érkezik belőlük, és bármilyen webhelyet hozzáadhatsz.

## Saját hozzáadása

Webalkalmazást az Omarchy menü _Install > Web App_ pontjával adhatsz hozzá (`Super + Space`). Megkérdezi az alkalmazás nevét, az alkalmazás URL-jét és az ikon URL-jét, ha nem tudja lekérni az ikont magáról a webhelyről. Sok népszerű webalkalmazáshoz remek PNG ikonokat találsz a [Dashboard Icons](https://dashboardicons.com) oldalon.

Ezután elérhető lesz az Omarchy menüben (`Super + Space`). Ha gyorsbillentyűt szeretnél adni neki, vagy módosítani szeretnél egy meglévőt, menj a _Setup > Keyboard > Keybindings_ pontra.

Ha el szeretnél távolítani egy webalkalmazást, csak menj az Omarchy menü _Remove > Web App_ pontjára.

Két dolgot érdemes tudni:

- A legjobb, ha a webalkalmazások használata előtt egy hagyományos böngészőben bejelentkezel az összes fiókodba. A keret nélküli ablak nem működik jól a 1Password alkalmazással, ezért könnyebb, ha már bejelentkeztél.
- Amikor egy webalkalmazásban vagy, az `Alt + Shift + L` billentyűkombinációval a vágólapra másolhatod az aktuális URL-t.

## A gyárilag telepített webalkalmazások

| Webalkalmazás | Gyorsbillentyű | Mi ez |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` egy új e-mailhez) | Egy e-mail-szolgáltatás, ami remek alternatíva azoknak, akik belefáradtak a Gmailbe, az Outlookba vagy az Apple Mailbe. A [37signals](https://37signals.com/) készíti, ahonnan az Omarchy is származik |
| HEY Calendar | `Super + Shift + C` | A naptár, ami a HEY-hez jár |
| [Basecamp](https://basecamp.com/) | Omarchy menü | Projektmenedzsment-szolgáltatás, ami segít a kis csapatoknak gyorsabban haladni, mindent egy helyen tartva, a Trello, Slack, Asana, Notion vagy bármi más katyvasza helyett. Szintén a 37signals készíti |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | A világ legnépszerűbb AI-chatbotja |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Az xAI chatbotja |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | A világ egyik legnépszerűbb üzenetküldő szolgáltatása. Az Omarchy WhatsApp Slim kiterjesztésével nyílik meg, amitől követi a témádat, és összecsukja a chatlistát, ha az ablak keskeny |
| Google Maps | `Super + Shift + S` | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` egy új bejegyzéshez) | Ahol elsőként jelennek meg a hírek |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | A világ legnépszerűbb videóplatformja |
| [Netflix](https://www.netflix.com/) | Omarchy menü | Új telepítések része |
| [Zoom](https://zoom.us/) | Omarchy menü | Az Egyesült Államokban használt legnépszerűbb videóchat-rendszer. Az Omarchy a Zoom webes kliensét csomagolja be, és a Zoom-megbeszélések hivatkozásai közvetlenül abban nyílnak meg. 40 perces megbeszélések fizetős fiók nélkül is tarthatók |
| [Discord](https://discord.com/) | Omarchy menü | Ahol a legtöbb gaming és nyílt forráskódú közösség lóg, beleértve [az Omarchy sajátját](https://discord.gg/tXFUdasqhY) is |

A [Spotify](22-commercial-apps-services.md#spotify) is webalkalmazás, a `Super + Shift + M` billentyűkombinációval. A kínai kiadás a Kína szárazföldi részén nem működő szolgáltatásokat helyi szolgáltatásokra cseréli; lásd az [alkalmazások indítása](10-hotkeys.md#launching-apps) részt.

## Google-alkalmazások

Az új telepítésekhez egy _Google Services_ indító jár az Omarchy menüben. Nyisd meg, és az alábbi webalkalmazások váltják fel.

Válaszd az _Install > Service > Google_ lehetőséget, hogy webalkalmazásként hozzáadd a Gmail, Calendar, Contacts, Docs, Drive, Meet, Messages, Photos, Sheets és Slides alkalmazásokat. A csomagot a _Remove > Service > Google_ lehetőséggel távolíthatod el, az egyes alkalmazásokat pedig a _Remove > Web App_ lehetőséggel. A _Remove > Preinstalls_ érintetlenül hagyja a csomagot.

Kettőnek gyorsbillentyűje is van, ami akkor is megnyitja a webhelyet, ha nem telepítetted a csomagot: a `Super + Shift + Ctrl + G` a Messages, a `Super + Shift + P` pedig a Photos alkalmazáshoz.

## Microsoft-alkalmazások

Válaszd az _Install > Service > Microsoft_ lehetőséget, hogy webalkalmazásként hozzáadd az Outlook, Word, Excel, PowerPoint, Teams és OneDrive alkalmazásokat. Minden alkalmazásnak saját indítója van, és közvetlenül nyílik meg, a kereskedelmi Microsoft 365 URL-eket és a meglévő böngészőprofilodat használva. Ugyanazokban a keret nélküli ablakokban nyílnak meg, mint az Omarchy többi webalkalmazása; nem telepítik a külön Teams for Linux klienst.

A csomagot a _Remove > Service > Microsoft_ lehetőséggel távolíthatod el, az egyes alkalmazásokat pedig a _Remove > Web App_ lehetőséggel. Azt is megteheted, hogy az _Install > Web App_ lehetőséggel csak a kívánt alkalmazásokat telepíted.

### Egyéb Microsoft-felhők és munkaprofilok

Kormányzati vagy szuverén felhő esetén szerkeszd az URL-t a megfelelő indító `Exec=` sorában a `~/.local/share/applications/` könyvtárban, például a `Microsoft Teams.desktop` fájlban, a szervezeted által megadott URL használatával. Minden szó szerinti `%` jelet `%%` formában írj abban a sorban. A módosítások a következő indításkor lépnek érvénybe. A csomagtelepítő újbóli futtatása az alapértelmezett URL-ekre cseréli az indítóit.

A munkahelyi bejelentkezések elkülönítéséhez fűzz hozzá egy böngészőadat-könyvtárat minden indító `Exec=` sorához:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Cseréld le a példakönyvtárat egy általad választott abszolút elérési útra, és mind a hat indítónál ugyanazt az elérési utat használd, hogy megoszd közöttük a munkahelyi bejelentkezéseket. A webalkalmazások az Omarchy kiválasztott támogatott böngészőjét használják, és ha az alapértelmezett böngésző nem támogatott, a Chrome, majd a Chromium böngészőre esnek vissza.
