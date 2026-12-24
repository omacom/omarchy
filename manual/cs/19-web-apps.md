# Webové aplikace

Webová aplikace je webová stránka ve vlastním okně bez rámečku, s vlastní položkou v menu Omarchy a v mřížce aplikací a, pokud chcete, s vlastní klávesovou zkratkou. Působí jako aplikace, ale pod ní je váš prohlížeč. Omarchy se dodává se sadou takových aplikací a přidat můžete jakoukoli stránku.

## Přidání vlastní

Webovou aplikaci přidáte pomocí _Install > Web App_ v menu Omarchy (`Super + Space`). Zeptá se vás na název aplikace, URL aplikace a URL ikony, pokud ikonu nedokáže získat ze samotné stránky. Skvělé PNG ikony pro mnoho populárních webových aplikací najdete na [Dashboard Icons](https://dashboardicons.com).

Poté bude přístupná přes menu Omarchy (`Super + Space`). Chcete-li jí přiřadit klávesovou zkratku nebo změnit některou ze stávajících, přejděte do _Setup > Keyboard > Keybindings_.

Pokud chcete webovou aplikaci odebrat, stačí přejít do _Remove > Web App_ v menu Omarchy.

Dvě věci, které byste měli vědět:

- Nejlepší je přihlásit se ke všem svým účtům v běžném prohlížeči, než začnete webové aplikace používat. Okno bez rámečku si moc nerozumí s 1Password, takže je snazší být už přihlášený.
- Když jste ve webové aplikaci, můžete aktuální URL zkopírovat do schránky pomocí `Alt + Shift + L`.

## Webové aplikace, které máte nainstalované hned od začátku

| Webová aplikace | Klávesová zkratka | Co to je |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` pro nový e-mail) | E-mailová služba, která je skvělou alternativou pro lidi unavené z Gmail, Outlook nebo Apple Mail. Vyrábí ji [37signals](https://37signals.com/), odkud Omarchy pochází |
| HEY Calendar | `Super + Shift + C` | Kalendář, který je součástí HEY |
| [Basecamp](https://basecamp.com/) | Menu Omarchy | Služba pro řízení projektů, která pomáhá malým týmům postupovat rychleji, se vším na jednom místě místo mišmaše Trello, Slack, Asana, Notion nebo čehokoli jiného. Také od 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Nejpopulárnější AI chatbot na světě |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Chatbot od xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Jedna z nejpopulárnějších služeb pro zasílání zpráv na světě. Otevírá se s rozšířením WhatsApp Slim od Omarchy, díky kterému se řídí vaším motivem a sbalí seznam chatů, když je okno úzké |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Menu Omarchy | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` pro nový příspěvek) | Kde se objevují žhavé novinky |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Nejpopulárnější videoplatforma na světě |
| [Netflix](https://www.netflix.com/) | Menu Omarchy | Součást nových instalací |
| [Zoom](https://zoom.us/) | Menu Omarchy | Nejpopulárnější systém pro videohovory používaný v USA. Omarchy obaluje webového klienta Zoom a odkazy na schůzky Zoom se otevírají přímo v něm. Čtyřicetiminutové schůzky lze pořádat i bez placeného účtu |
| [Discord](https://discord.com/) | Menu Omarchy | Kde se schází většina herních a open source komunit, včetně [vlastní komunity Omarchy](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) je také webová aplikace, na `Super + Shift + M`. Čínská edice vyměňuje služby, které v pevninské Číně nefungují, za místní; viz [spouštění aplikací](10-hotkeys.md#launching-apps).

## Aplikace Microsoft

Výběrem _Install > Service > Microsoft_ přidáte Outlook, Word, Excel, PowerPoint, Teams a OneDrive jako webové aplikace. Každá aplikace má vlastní spouštěč a otevírá se přímo, s použitím komerčních URL Microsoft 365 a vašeho stávajícího profilu prohlížeče. Otevírají se ve stejných oknech bez rámečku jako ostatní webové aplikace Omarchy; neinstalují samostatného klienta Teams for Linux.

Balíček odeberete pomocí _Remove > Services > Microsoft_, nebo jednotlivé aplikace pomocí _Remove > Web App_. Přes _Install > Web App_ si také můžete nainstalovat jen ty aplikace, které chcete.

### Další cloudy Microsoft a pracovní profily

U vládního nebo suverénního cloudu upravte URL na řádku `Exec=` v příslušném spouštěči v `~/.local/share/applications/`, například `Microsoft Teams.desktop`, a použijte URL poskytnutou vaší organizací. Každé doslovné `%` na tomto řádku zapište jako `%%`. Změny se projeví při příštím spuštění. Opětovné spuštění instalátoru balíčku nahradí jeho spouštěče výchozími URL.

Chcete-li pracovní přihlášení udržet odděleně, připojte adresář dat prohlížeče na řádek `Exec=` každého spouštěče:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Nahraďte ukázkový adresář absolutní cestou podle vaší volby a stejnou cestu použijte u všech šesti spouštěčů, aby mezi sebou sdílely pracovní přihlášení. Webové aplikace používají podporovaný prohlížeč vybraný v Omarchy, a když výchozí prohlížeč není podporovaný, sáhnou po Chrome a potom po Chromium.
