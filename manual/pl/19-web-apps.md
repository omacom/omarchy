# Aplikacje internetowe

Aplikacja internetowa to witryna we własnym oknie bez ramki, z własną pozycją w menu Omarchy i w siatce aplikacji oraz, jeśli chcesz, z własnym skrótem klawiszowym. Działa jak aplikacja, ale pod spodem jest twoja przeglądarka. Omarchy jest dostarczane z zestawem takich aplikacji, a możesz dodać dowolną witrynę.

## Dodawanie własnych

Dodaj aplikację internetową za pomocą _Install > Web App_ w menu Omarchy (`Super + Space`). Zapyta cię o nazwę aplikacji, adres URL aplikacji oraz adres URL ikony, jeśli nie będzie mógł pobrać ikony z samej witryny. Świetne ikony PNG dla wielu popularnych aplikacji internetowych znajdziesz w [Dashboard Icons](https://dashboardicons.com).

Będzie ona potem dostępna przez menu Omarchy (`Super + Space`). Aby nadać jej skrót klawiszowy albo zmienić jeden z istniejących, przejdź do _Setup > Keyboard > Keybindings_.

Jeśli chcesz usunąć aplikację internetową, po prostu przejdź do _Remove > Web App_ w menu Omarchy.

Dwie rzeczy, które warto wiedzieć:

- Najlepiej zalogować się na wszystkie swoje konta w zwykłej przeglądarce, zanim zaczniesz używać aplikacji internetowych. Okno bez ramki nie współpracuje dobrze z 1Password, więc łatwiej jest być już zalogowanym.
- Gdy jesteś w aplikacji internetowej, możesz skopiować bieżący adres URL do schowka za pomocą `Alt + Shift + L`.

## Aplikacje internetowe dostarczane po instalacji

| Aplikacja internetowa | Skrót klawiszowy | Co to jest |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` dla nowej wiadomości e-mail) | Usługa poczty e-mail, która jest świetną alternatywą dla osób zmęczonych Gmailem, Outlookiem lub Apple Mail. Tworzy ją [37signals](https://37signals.com/), skąd wywodzi się Omarchy |
| HEY Calendar | `Super + Shift + C` | Kalendarz dostarczany z HEY |
| [Basecamp](https://basecamp.com/) | Menu Omarchy | Usługa do zarządzania projektami, która pomaga małym zespołom działać szybciej, ze wszystkim w jednym miejscu zamiast mieszanki Trello, Slack, Asana, Notion lub czegokolwiek innego. Również tworzona przez 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Najpopularniejszy chatbot AI na świecie |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Chatbot xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Jedna z najpopularniejszych usług do przesyłania wiadomości na świecie. Otwiera się z rozszerzeniem WhatsApp Slim od Omarchy, dzięki któremu dopasowuje się do twojego motywu i zwija listę czatów, gdy okno jest wąskie |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Menu Omarchy | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` dla nowego posta) | Miejsce, w którym jako pierwsze pojawiają się najnowsze wiadomości |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Najpopularniejsza platforma wideo na świecie |
| [Netflix](https://www.netflix.com/) | Menu Omarchy | Dołączony w nowych instalacjach |
| [Zoom](https://zoom.us/) | Menu Omarchy | Najpopularniejszy system wideoczatów używany w USA. Omarchy opakowuje klienta internetowego Zoom, a linki do spotkań Zoom otwierają się bezpośrednio w nim. 40-minutowe spotkania można prowadzić bez płatnego konta |
| [Discord](https://discord.com/) | Menu Omarchy | Miejsce, w którym przebywa większość społeczności gamingowych i open source, w tym [własna społeczność Omarchy](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) też jest aplikacją internetową, na `Super + Shift + M`. Edycja chińska zamienia usługi, które nie działają w Chinach kontynentalnych, na lokalne; zobacz [uruchamianie aplikacji](10-hotkeys.md#launching-apps).

## Aplikacje Microsoft

Wybierz _Install > Service > Microsoft_, aby dodać Outlook, Word, Excel, PowerPoint, Teams i OneDrive jako aplikacje internetowe. Każda aplikacja ma własny program uruchamiający i otwiera się bezpośrednio, używając komercyjnych adresów URL Microsoft 365 i twojego istniejącego profilu przeglądarki. Otwierają się w tych samych oknach bez ramki co pozostałe aplikacje internetowe Omarchy; nie instalują oddzielnego klienta Teams for Linux.

Usuń pakiet za pomocą _Remove > Service > Microsoft_ albo usuń pojedyncze aplikacje za pomocą _Remove > Web App_. Możesz też zainstalować tylko te aplikacje, które chcesz, przez _Install > Web App_.

### Inne chmury Microsoft i profile służbowe

W przypadku chmury rządowej lub suwerennej edytuj adres URL w linii `Exec=` w odpowiednim programie uruchamiającym w `~/.local/share/applications/`, na przykład `Microsoft Teams.desktop`, używając adresu URL dostarczonego przez twoją organizację. Każdy dosłowny znak `%` w tej linii zapisz jako `%%`. Zmiany zaczną obowiązywać przy następnym uruchomieniu. Ponowne uruchomienie instalatora pakietu zastąpi jego programy uruchamiające domyślnymi adresami URL.

Aby oddzielić logowania służbowe, dopisz katalog danych przeglądarki do linii `Exec=` każdego programu uruchamiającego:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Zastąp przykładowy katalog wybraną przez siebie ścieżką bezwzględną i używaj tej samej ścieżki dla wszystkich sześciu programów uruchamiających, aby współdzieliły one logowania służbowe. Aplikacje internetowe używają wybranej obsługiwanej przeglądarki Omarchy, a gdy domyślna przeglądarka nie jest obsługiwana, sięgają kolejno po Chrome, a potem Chromium.
