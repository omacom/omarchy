# Webové aplikace

Webová aplikace je webová stránka ve vlastním okně bez rámu, s vlastní položkou v menu Omarchy a v mřížce aplikací a, pokud chcete, s vlastní klávesovou zkratkou. Působí jako aplikace, ale pod povrchem je váš prohlížeč. Omarchy se dodává se sadou takových aplikací a vy si můžete přidat jakýkoli web.

## Přidání vlastní aplikace

Webovou aplikaci přidáte pomocí _Install > Web App_ v menu Omarchy (`Super + Space`). Požádá vás o název aplikace, URL aplikace a URL ikony, pokud ikonu nedokáže získat ze samotného webu. Skvělé ikony PNG pro mnoho populárních webových aplikací najdete na [Dashboard Icons](https://dashboardicons.com).

Poté bude přístupná přes menu Omarchy (`Super + Space`). Chcete-li jí přiřadit klávesovou zkratku nebo změnit některou ze stávajících, přejděte do _Setup > Keyboard > Keybindings_.

Pokud chcete webovou aplikaci odebrat, stačí přejít do _Remove > Web App_ v menu Omarchy.

Dvě věci, které byste měli vědět:

- Nejlepší je přihlásit se ke všem svým účtům v běžném prohlížeči, než začnete webové aplikace používat. Okno bez rámu si dobře nerozumí s 1Password, takže je snazší být už přihlášený.
- Když jste ve webové aplikaci, můžete aktuální URL zkopírovat do schránky pomocí `Alt + Shift + L`.

## Webové aplikace, které jsou nainstalované

| Webová aplikace | Klávesová zkratka | Co to je |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` pro nový e-mail) | E-mailová služba, která je skvělou alternativou pro lidi, které už nebaví Gmail, Outlook nebo Apple Mail. Vytváří ji [37signals](https://37signals.com/), odkud Omarchy pochází |
| HEY Calendar | `Super + Shift + C` | Kalendář, který je součástí HEY |
| [Basecamp](https://basecamp.com/) | Menu Omarchy | Služba pro řízení projektů, která pomáhá malým týmům postupovat rychleji, se vším na jednom místě místo změti Trello, Slack, Asana, Notion nebo čehokoli jiného. Také od 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Nejpopulárnější AI chatbot na světě |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Chatbot od xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Jedna z nejpopulárnějších služeb pro zasílání zpráv na světě. Otevírá se s rozšířením WhatsApp Slim od Omarchy, díky kterému se řídí vaším motivem a sbalí seznam chatů, když je okno úzké |
| Google Maps | `Super + Shift + S` | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` pro nový příspěvek) | Kde se zprávy objevují jako první |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Nejpopulárnější videoplatforma na světě |
| [Netflix](https://www.netflix.com/) | Menu Omarchy | Součást nových instalací |
| [Zoom](https://zoom.us/) | Menu Omarchy | Nejpopulárnější systém pro videohovory používaný v USA. Omarchy zabaluje webového klienta Zoom a odkazy na schůzky Zoom se v něm otevírají přímo. 40minutové schůzky můžete pořádat i bez placeného účtu |
| [Discord](https://discord.com/) | Menu Omarchy | Kde se schází většina herních a open source komunit, včetně [té od Omarchy](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) je také webová aplikace, na `Super + Shift + M`. Edice pro Čínu vyměňuje služby, které v pevninské Číně nefungují, za místní; viz [spouštění aplikací](10-hotkeys.md#launching-apps).

## Aplikace Google

Nové instalace obsahují v menu Omarchy spouštěč _Google Services_. Otevřete ho a nahradí ho níže uvedené webové aplikace.

Vyberte _Install > Service > Google_ a přidáte Gmail, Calendar, Contacts, Docs, Drive, Meet, Messages, Photos, Sheets a Slides jako webové aplikace. Balíček odeberete pomocí _Remove > Service > Google_, nebo jednotlivé aplikace odeberete pomocí _Remove > Web App_. _Remove > Preinstalls_ balíček ponechá na místě.

Dvě z nich mají klávesové zkratky, které web otevřou bez ohledu na to, zda jste balíček nainstalovali: `Super + Shift + Ctrl + G` pro Messages a `Super + Shift + P` pro Photos.

## Aplikace Microsoft

Vyberte _Install > Service > Microsoft_ a přidáte Outlook, Word, Excel, PowerPoint, Teams a OneDrive jako webové aplikace. Každá aplikace má vlastní spouštěč a otevírá se přímo, s použitím komerčních URL Microsoft 365 a vašeho stávajícího profilu prohlížeče. Otevírají se ve stejných oknech bez rámu jako ostatní webové aplikace Omarchy; neinstalují samostatného klienta Teams for Linux.

Balíček odeberete pomocí _Remove > Service > Microsoft_, nebo jednotlivé aplikace odeberete pomocí _Remove > Web App_. Můžete si také nainstalovat jen aplikace, které chcete, přes _Install > Web App_.

### Jiné cloudy Microsoft a pracovní profily

Pro vládní nebo suverénní cloud upravte URL na řádku `Exec=` v příslušném spouštěči v `~/.local/share/applications/`, například `Microsoft Teams.desktop`, a použijte URL, kterou vám poskytla vaše organizace. Každé doslovné `%` na tomto řádku zapište jako `%%`. Změny se projeví při příštím spuštění. Opětovné spuštění instalátoru balíčku nahradí jeho spouštěče výchozími URL.

Chcete-li pracovní přihlášení držet odděleně, připojte ke každému řádku `Exec=` spouštěče adresář dat prohlížeče:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Nahraďte ukázkový adresář absolutní cestou podle své volby a stejnou cestu použijte pro všech šest spouštěčů, aby mezi nimi sdílely pracovní přihlášení. Webové aplikace používají vybraný podporovaný prohlížeč Omarchy, a když výchozí prohlížeč není podporovaný, sáhnou postupně po Chrome a poté po Chromium.
