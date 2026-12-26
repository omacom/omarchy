# Webové aplikácie

Webová aplikácia je webová stránka vo vlastnom okne bez rámu, s vlastnou položkou v ponuke Omarchy a v mriežke aplikácií a, ak chcete, aj s vlastnou klávesovou skratkou. Pôsobí ako aplikácia, ale pod ňou je váš prehliadač. Omarchy sa dodáva so sadou takýchto aplikácií a pridať môžete akúkoľvek stránku.

## Pridanie vlastnej

Webovú aplikáciu pridáte pomocou _Inštalovať > Webová aplikácia_ v ponuke Omarchy (`Super + Space`). Požiada vás o názov aplikácie, URL aplikácie a URL ikony, ak ikonu nedokáže získať zo samotnej stránky. Skvelé ikony vo formáte PNG pre mnohé populárne webové aplikácie nájdete na [Dashboard Icons](https://dashboardicons.com).

Potom bude prístupná cez ponuku Omarchy (`Super + Space`). Ak jej chcete priradiť klávesovú skratku alebo zmeniť niektorú z existujúcich, prejdite na _Nastavenie > Klávesnica > Klávesové skratky_.

Ak chcete webovú aplikáciu odstrániť, jednoducho prejdite na _Odstrániť > Webová aplikácia_ v ponuke Omarchy.

Dve veci, ktoré treba vedieť:

- Najlepšie je prihlásiť sa do všetkých svojich účtov v bežnom prehliadači ešte pred použitím webových aplikácií. Okno bez rámu nefunguje dobre s 1Password, takže je jednoduchšie byť už prihlásený.
- Keď ste vo webovej aplikácii, aktuálnu URL môžete skopírovať do schránky pomocou `Alt + Shift + L`.

## Webové aplikácie, ktoré sa inštalujú predvolene

| Webová aplikácia | Klávesová skratka | Čo to je |
| --- | --- | --- |
| [HEY](https://www.hey.com/) E-mail | `Super + Shift + E` (`Super + Shift + Alt + E` pre nový e-mail) | E-mailová služba, ktorá je skvelou alternatívou pre ľudí unavených z Gmailu, Outlooku alebo Apple Mail. Vytvorila ju [37signals](https://37signals.com/), kde Omarchy vznikol |
| HEY Calendar | `Super + Shift + C` | Kalendár, ktorý je súčasťou HEY |
| [Basecamp](https://basecamp.com/) | Ponuka Omarchy | Služba na riadenie projektov, ktorá pomáha malým tímom postupovať rýchlejšie, so všetkým na jednom mieste namiesto zmesi Trello, Slack, Asana, Notion alebo čohokoľvek iného. Tiež od 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Najpopulárnejší AI chatbot na svete |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Chatbot od xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Jedna z najpopulárnejších služieb na posielanie správ na svete. Otvára sa s rozšírením WhatsApp Slim od Omarchy, vďaka ktorému nasleduje vašu tému a zbalí zoznam chatov, keď je okno úzke |
| Google Maps | `Super + Shift + S` | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` pre nový príspevok) | Miesto, kde sa správy objavia najskôr |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Najpopulárnejšia videoplatforma na svete |
| [Netflix](https://www.netflix.com/) | Ponuka Omarchy | Súčasť nových inštalácií |
| [Zoom](https://zoom.us/) | Ponuka Omarchy | Najpopulárnejší systém na videochat používaný v USA. Omarchy obaľuje webového klienta Zoomu a odkazy na stretnutia v Zoome sa otvárajú priamo v ňom. Stretnutia do 40 minút môžete usporiadať aj bez plateného účtu |
| [Discord](https://discord.com/) | Ponuka Omarchy | Miesto, kde sa stretáva väčšina herných a open source komunít vrátane [tej vlastnej od Omarchy](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) je tiež webová aplikácia, na `Super + Shift + M`. Čínske vydanie vymieňa služby, ktoré v pevninskej Číne nefungujú, za miestne; pozrite si [spúšťanie aplikácií](10-hotkeys.md#launching-apps).

## Aplikácie Google

Nové inštalácie obsahujú v ponuke Omarchy spúšťač _Google Services_. Otvorte ho a nahradia ho webové aplikácie nižšie.

Vyberte _Inštalovať > Služba > Google_, ak chcete pridať Gmail, Calendar, Contacts, Docs, Drive, Meet, Messages, Photos, Sheets a Slides ako webové aplikácie. Balík odstránite pomocou _Odstrániť > Služba > Google_ alebo jednotlivé aplikácie pomocou _Odstrániť > Webová aplikácia_. _Odstrániť > Predinštalované_ ponechá balík na mieste.

Dve z nich majú klávesové skratky, ktoré otvoria stránku bez ohľadu na to, či ste balík nainštalovali: `Super + Shift + Ctrl + G` pre Messages a `Super + Shift + P` pre Photos.

## Aplikácie Microsoft

Vyberte _Inštalovať > Služba > Microsoft_, ak chcete pridať Outlook, Word, Excel, PowerPoint, Teams a OneDrive ako webové aplikácie. Každá aplikácia má vlastný spúšťač a otvára sa priamo, pričom používa komerčné URL adresy Microsoft 365 a váš existujúci profil prehliadača. Otvárajú sa v rovnakých oknách bez rámu ako ostatné webové aplikácie Omarchy; neinštalujú samostatného klienta Teams for Linux.

Balík odstránite pomocou _Odstrániť > Služba > Microsoft_ alebo jednotlivé aplikácie pomocou _Odstrániť > Webová aplikácia_. Prostredníctvom _Inštalovať > Webová aplikácia_ môžete nainštalovať aj len tie aplikácie, ktoré chcete.

### Iné cloudy Microsoft a pracovné profily

Ak používate vládny alebo suverénny cloud, upravte URL na riadku `Exec=` v príslušnom spúšťači v `~/.local/share/applications/`, napríklad `Microsoft Teams.desktop`, a použite URL, ktorú vám poskytla vaša organizácia. Každé doslovné `%` v tomto riadku zapíšte ako `%%`. Zmeny sa prejavia pri ďalšom spustení. Opätovné spustenie inštalátora balíka nahradí jeho spúšťače predvolenými URL adresami.

Ak chcete mať pracovné prihlásenia oddelené, pripojte k riadku `Exec=` každého spúšťača adresár s údajmi prehliadača:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Príkladný adresár nahraďte absolútnou cestou podľa vlastného výberu a rovnakú cestu použite pre všetkých šesť spúšťačov, aby medzi sebou zdieľali pracovné prihlásenia. Webové aplikácie používajú vybraný podporovaný prehliadač Omarchy, pričom ak predvolený prehliadač nie je podporovaný, použijú ako náhradu Chrome a potom Chromium.
