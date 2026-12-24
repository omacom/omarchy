# Webové aplikácie

Webová aplikácia je webová stránka vo vlastnom okne bez rámu, s vlastnou položkou v menu Omarchy a v mriežke aplikácií a, ak chcete, aj s vlastnou klávesovou skratkou. Pôsobí ako aplikácia, ale pod ňou je váš prehliadač. Omarchy ich dodáva celý rad a pridať môžete akúkoľvek stránku.

## Pridanie vlastnej

Webovú aplikáciu pridáte cez _Inštalovať > Webová aplikácia_ v menu Omarchy (`Super + Space`). Požiada vás o názov aplikácie, URL aplikácie a URL ikony, ak ikonu nedokáže získať zo samotnej stránky. Skvelé ikony vo formáte PNG pre mnohé populárne webové aplikácie nájdete na [Dashboard Icons](https://dashboardicons.com).

Potom bude dostupná cez menu Omarchy (`Super + Space`). Ak jej chcete priradiť klávesovú skratku alebo zmeniť niektorú z existujúcich, prejdite na _Nastavenie > Klávesnica > Klávesové skratky_.

Ak chcete webovú aplikáciu odstrániť, jednoducho prejdite na _Odstrániť > Webová aplikácia_ v menu Omarchy.

Dve veci, ktoré treba vedieť:

- Najlepšie je prihlásiť sa do všetkých svojich účtov v bežnom prehliadači ešte pred použitím webových aplikácií. Okno bez rámu nefunguje dobre s 1Password, takže je jednoduchšie byť už prihlásený.
- Keď ste vo webovej aplikácii, aktuálnu URL môžete skopírovať do schránky pomocou `Alt + Shift + L`.

## Webové aplikácie, ktoré sú nainštalované

| Webová aplikácia | Klávesová skratka | Čo to je |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` pre nový e-mail) | E-mailová služba, ktorá je skvelou alternatívou pre ľudí, ktorých už unavuje Gmail, Outlook alebo Apple Mail. Vyrába ju [37signals](https://37signals.com/), odkiaľ Omarchy pochádza |
| HEY Calendar | `Super + Shift + C` | Kalendár, ktorý je súčasťou HEY |
| [Basecamp](https://basecamp.com/) | Menu Omarchy | Služba na riadenie projektov, ktorá pomáha malým tímom napredovať rýchlejšie, so všetkým na jednom mieste namiesto zmesi Trello, Slack, Asana, Notion alebo čohokoľvek iného. Tiež ju vyrába 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Najpopulárnejší AI chatbot na svete |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Chatbot od xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Jedna z najpopulárnejších služieb na posielanie správ na svete. Otvára sa s rozšírením WhatsApp Slim od Omarchy, vďaka ktorému nasleduje vašu tému a zbalí zoznam chatov, keď je okno úzke |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Menu Omarchy | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` pre nový príspevok) | Kde sa ako prvé objavia správy |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Najpopulárnejšia videoplatforma na svete |
| [Netflix](https://www.netflix.com/) | Menu Omarchy | Zahrnutý v nových inštaláciách |
| [Zoom](https://zoom.us/) | Menu Omarchy | Najpopulárnejší systém na videochat používaný v US. Omarchy obaľuje webového klienta Zoom a odkazy na stretnutia v Zoom sa otvárajú priamo v ňom. 40-minútové stretnutia môžete usporiadať bez plateného účtu |
| [Discord](https://discord.com/) | Menu Omarchy | Kde sa stretáva väčšina herných a open source komunít vrátane [tej od Omarchy](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) je tiež webová aplikácia, na `Super + Shift + M`. Čínska edícia nahrádza služby, ktoré v pevninskej Číne nefungujú, miestnymi; pozri [spúšťanie aplikácií](10-hotkeys.md#launching-apps).

## Aplikácie Microsoftu

Výberom _Inštalovať > Služba > Microsoft_ pridáte Outlook, Word, Excel, PowerPoint, Teams a OneDrive ako webové aplikácie. Každá aplikácia má vlastný spúšťač a otvára sa priamo, pričom používa komerčné URL Microsoft 365 a váš existujúci profil prehliadača. Otvárajú sa v rovnakých oknách bez rámu ako ostatné webové aplikácie Omarchy; neinštalujú samostatného klienta Teams for Linux.

Balík odstránite cez _Odstrániť > Služba > Microsoft_ alebo jednotlivé aplikácie odstránite cez _Odstrániť > Webová aplikácia_. Cez _Inštalovať > Webová aplikácia_ môžete nainštalovať aj len tie aplikácie, ktoré chcete.

### Ďalšie cloudy Microsoftu a pracovné profily

Pre vládny alebo suverénny cloud upravte URL na riadku `Exec=` v príslušnom spúšťači v `~/.local/share/applications/`, napríklad `Microsoft Teams.desktop`, pomocou URL, ktorú vám poskytne vaša organizácia. Každé doslovné `%` na tomto riadku zapíšte ako `%%`. Zmeny sa prejavia pri ďalšom spustení. Opätovné spustenie inštalátora balíka nahradí jeho spúšťače predvolenými URL.

Ak chcete zachovať pracovné prihlásenia oddelené, pripojte adresár s údajmi prehliadača na riadok `Exec=` každého spúšťača:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Nahraďte ukážkový adresár absolútnou cestou podľa vlastného výberu a použite rovnakú cestu pre všetkých šesť spúšťačov, aby medzi nimi zdieľali pracovné prihlásenia. Webové aplikácie používajú podporovaný prehliadač vybraný v Omarchy, pričom prejdú na záložný Chrome a potom na Chromium, keď predvolený prehliadač nie je podporovaný.
