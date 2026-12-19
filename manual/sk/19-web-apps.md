# Webové aplikácie

Webová aplikácia je webová stránka vo vlastnom okne bez rámu, s vlastnou položkou v ponuke Omarchy a v mriežke aplikácií a, ak chcete, aj s vlastnou klávesovou skratkou. Pôsobí ako aplikácia, ale pod povrchom je to váš prehliadač. Omarchy sa dodáva so sadou takýchto aplikácií a pridať si môžete ľubovoľnú stránku.

## Pridanie vlastnej

Webovú aplikáciu pridáte pomocou _Inštalovať > Webová aplikácia_ v ponuke Omarchy (`Super + Space`). Vyžiada si od vás názov aplikácie, URL aplikácie a URL ikony, ak ikonu nedokáže získať zo samotnej stránky. Skvelé ikony PNG pre mnohé populárne webové aplikácie nájdete na [Dashboard Icons](https://dashboardicons.com).

Bude potom prístupná cez ponuku Omarchy (`Super + Space`). Ak jej chcete priradiť klávesovú skratku alebo zmeniť niektorú z existujúcich, prejdite na _Nastavenie > Klávesnica > Klávesové skratky_.

Ak chcete webovú aplikáciu odstrániť, stačí prejsť na _Odstrániť > Webová aplikácia_ v ponuke Omarchy.

Dve veci, ktoré treba vedieť:

- Najlepšie je prihlásiť sa do všetkých svojich účtov pomocou bežného prehliadača ešte pred použitím webových aplikácií. Okno bez rámu nefunguje dobre s 1Password, takže je jednoduchšie byť už prihlásený.
- Keď ste vo webovej aplikácii, aktuálnu URL môžete skopírovať do schránky pomocou `Alt + Shift + L`.

## Webové aplikácie, ktoré sú predinštalované

| Webová aplikácia | Klávesová skratka | Čo to je |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` pre nový e-mail) | E-mailová služba, ktorá je skvelou alternatívou pre ľudí, ktorých už nebaví Gmail, Outlook alebo Apple Mail. Vytvorila ju spoločnosť [37signals](https://37signals.com/), kde Omarchy vzniklo |
| HEY Calendar | `Super + Shift + C` | Kalendár, ktorý je súčasťou HEY |
| [Basecamp](https://basecamp.com/) | Ponuka Omarchy | Služba na riadenie projektov, ktorá pomáha malým tímom postupovať rýchlejšie, so všetkým na jednom mieste namiesto zmesi Trello, Slack, Asana, Notion alebo čohokoľvek iného. Tiež od 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Najpopulárnejší AI chatbot na svete |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Chatbot od xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Jedna z najpopulárnejších služieb na posielanie správ na svete. Otvára sa s rozšírením WhatsApp Slim od Omarchy, vďaka ktorému nasleduje vašu tému a zbalí zoznam chatov, keď je okno úzke |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Ponuka Omarchy | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` pre nový príspevok) | Kde sa ako prvé objavujú správy |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Najpopulárnejšia videoplatforma na svete |
| [Netflix](https://www.netflix.com/) | Ponuka Omarchy | Súčasť nových inštalácií |
| [Zoom](https://zoom.us/) | Ponuka Omarchy | Najpopulárnejší systém na videochat používaný v USA. Omarchy obaľuje webového klienta Zoom a odkazy na stretnutia Zoom sa otvárajú priamo v ňom. Stretnutia dlhé 40 minút môžete usporiadať aj bez plateného účtu |
| [Discord](https://discord.com/) | Ponuka Omarchy | Kde sa stretáva väčšina herných a open source komunít vrátane [vlastnej komunity Omarchy](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) je tiež webová aplikácia, na `Super + Shift + M`. Čínske vydanie vymieňa služby, ktoré v pevninskej Číne nefungujú, za miestne; pozrite si [spúšťanie aplikácií](10-hotkeys.md#launching-apps).

## Aplikácie Microsoft

Výberom _Inštalovať > Služba > Microsoft_ pridáte Outlook, Word, Excel, PowerPoint, Teams a OneDrive ako webové aplikácie. Každá aplikácia má vlastný spúšťač a otvára sa priamo, pomocou komerčných URL Microsoft 365 a vášho existujúceho profilu prehliadača. Otvárajú sa v rovnakých oknách bez rámu ako ostatné webové aplikácie Omarchy; neinštalujú samostatného klienta Teams for Linux.

Balík odstránite pomocou _Odstrániť > Služby > Microsoft_ alebo jednotlivé aplikácie odstránite pomocou _Odstrániť > Webová aplikácia_. Cez _Inštalovať > Webová aplikácia_ si tiež môžete nainštalovať len tie aplikácie, ktoré chcete.

### Iné cloudy Microsoft a pracovné profily

Pre vládny alebo suverénny cloud upravte URL na riadku `Exec=` v príslušnom spúšťači v `~/.local/share/applications/`, napríklad `Microsoft Teams.desktop`, pomocou URL, ktorú vám poskytla vaša organizácia. Každé doslovné `%` v tomto riadku zapíšte ako `%%`. Zmeny sa prejavia pri ďalšom spustení. Opätovné spustenie inštalátora balíka nahradí jeho spúšťače predvolenými URL.

Ak chcete mať pracovné prihlásenia oddelené, pripojte na riadok `Exec=` každého spúšťača adresár s údajmi prehliadača:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Nahraďte ukážkový adresár absolútnou cestou podľa vlastného výberu a rovnakú cestu použite pre všetkých šesť spúšťačov, aby medzi sebou zdieľali pracovné prihlásenia. Webové aplikácie používajú vybraný podporovaný prehliadač Omarchy, pričom keď predvolený prehliadač nie je podporovaný, vrátia sa najprv k Chrome a potom k Chromium.
