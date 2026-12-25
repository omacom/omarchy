# Webové aplikace

Webová aplikace je webová stránka ve vlastním okně bez rámečku, s vlastní položkou v nabídce Omarchy a v mřížce aplikací a, pokud chcete, i s vlastní klávesovou zkratkou. Působí jako aplikace, ale pod ní je váš prohlížeč. Omarchy jich několik obsahuje a můžete si přidat jakoukoli stránku.

## Přidání vlastní

Webovou aplikaci přidáte pomocí _Install > Web App_ v nabídce Omarchy (`Super + Space`). Zeptá se vás na název aplikace, URL aplikace a URL ikony, pokud ikonu nedokáže získat přímo ze stránky. Skvělé ikony PNG pro mnoho populárních webových aplikací najdete na [Dashboard Icons](https://dashboardicons.com).

Poté bude dostupná přes nabídku Omarchy (`Super + Space`). Chcete-li jí přiřadit klávesovou zkratku nebo změnit některou ze stávajících, přejděte do _Setup > Keyboard > Keybindings_.

Pokud chcete webovou aplikaci odebrat, stačí přejít do _Remove > Web App_ v nabídce Omarchy.

Dvě věci, které je dobré vědět:

- Nejlepší je přihlásit se ke všem svým účtům v běžném prohlížeči, než začnete webové aplikace používat. Okno bez rámečku si s 1Password moc nerozumí, takže je snazší být už přihlášený.
- Když jste ve webové aplikaci, můžete aktuální URL zkopírovat do schránky pomocí `Alt + Shift + L`.

## Webové aplikace, které jsou nainstalované od začátku

| Webová aplikace | Klávesová zkratka | Co to je |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` pro nový e-mail) | E-mailová služba, která je skvělou alternativou pro lidi, které už unavuje Gmail, Outlook nebo Apple Mail. Vytváří ji [37signals](https://37signals.com/), odkud Omarchy pochází |
| HEY Calendar | `Super + Shift + C` | Kalendář, který je součástí HEY |
| [Basecamp](https://basecamp.com/) | Nabídka Omarchy | Služba pro řízení projektů, která pomáhá malým týmům postupovat rychleji, se vším na jednom místě místo změti Trella, Slacku, Asany, Notionu nebo čehokoli jiného. Také od 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Nejpopulárnější AI chatbot na světě |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Chatbot od xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Jedna z nejpopulárnějších služeb pro zasílání zpráv na světě. Otevírá se s rozšířením WhatsApp Slim od Omarchy, díky kterému se řídí vaším motivem a sbalí seznam chatů, když je okno úzké |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Nabídka Omarchy | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` pro nový příspěvek) | Kde se jako první objevují zprávy |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Nejpopulárnější videoplatforma na světě |
| [Netflix](https://www.netflix.com/) | Nabídka Omarchy | Součást nových instalací |
| [Zoom](https://zoom.us/) | Nabídka Omarchy | Nejpopulárnější systém pro videochat používaný v USA. Omarchy obaluje webového klienta Zoomu a odkazy na schůzky Zoom se v něm otevírají přímo. 40minutové schůzky můžete pořádat i bez placeného účtu |
| [Discord](https://discord.com/) | Nabídka Omarchy | Kde se schází většina herních a open source komunit, včetně [vlastní komunity Omarchy](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) je také webová aplikace, na `Super + Shift + M`. Čínská edice vyměňuje služby, které v pevninské Číně nefungují, za místní; viz [spouštění aplikací](10-hotkeys.md#launching-apps).

## Aplikace Microsoft

Vyberte _Install > Service > Microsoft_ a přidejte Outlook, Word, Excel, PowerPoint, Teams a OneDrive jako webové aplikace. Každá aplikace má vlastní spouštěč a otevírá se přímo, pomocí komerčních URL Microsoft 365 a vašeho stávajícího profilu prohlížeče. Otevírají se ve stejných oknech bez rámečku jako ostatní webové aplikace Omarchy; neinstalují samostatného klienta Teams for Linux.

Balíček odeberete pomocí _Remove > Service > Microsoft_, nebo jednotlivé aplikace odeberete pomocí _Remove > Web App_. Můžete si také nainstalovat jen aplikace, které chcete, přes _Install > Web App_.

### Jiné cloudy Microsoftu a pracovní profily

Pro vládní nebo suverénní cloud upravte URL na řádku `Exec=` v příslušném spouštěči v `~/.local/share/applications/`, například `Microsoft Teams.desktop`, pomocí URL, kterou vám poskytla vaše organizace. Každé doslovné `%` na tomto řádku zapište jako `%%`. Změny se projeví při příštím spuštění. Opětovné spuštění instalátoru balíčku nahradí jeho spouštěče výchozími URL.

Chcete-li pracovní přihlášení držet odděleně, připojte k řádku `Exec=` každého spouštěče adresář dat prohlížeče:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Nahraďte ukázkový adresář absolutní cestou podle vaší volby a stejnou cestu použijte pro všech šest spouštěčů, aby mezi nimi sdílely pracovní přihlášení. Webové aplikace používají vybraný podporovaný prohlížeč Omarchy, a když výchozí prohlížeč není podporovaný, sáhnou po Chrome, poté po Chromiu.
