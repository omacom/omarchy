# Aplikacje webowe

Aplikacja webowa to witryna we własnym oknie bez obramowania, z własną pozycją w menu Omarchy i siatce aplikacji oraz, jeśli chcesz, z własnym skrótem klawiszowym. Działa jak aplikacja, ale pod spodem jest twoja przeglądarka. Omarchy jest dostarczane z zestawem takich aplikacji, a ty możesz dodać dowolną witrynę.

## Dodawanie własnych aplikacji

Dodaj aplikację webową, korzystając z _Zainstaluj > Aplikacja webowa_ w menu Omarchy (`Super + Space`). Zapyta cię o nazwę aplikacji, adres URL aplikacji oraz adres URL ikony, jeśli nie będzie mógł pobrać ikony z samej witryny. Świetne ikony PNG dla wielu popularnych aplikacji webowych znajdziesz w [Dashboard Icons](https://dashboardicons.com).

Będzie ona następnie dostępna z menu Omarchy (`Super + Space`). Aby nadać jej skrót klawiszowy albo zmienić jeden z istniejących, przejdź do _Konfiguracja > Klawiatura > Skróty klawiszowe_.

Jeśli chcesz usunąć aplikację webową, po prostu przejdź do _Usuń > Aplikacja webowa_ w menu Omarchy.

Dwie rzeczy, które warto wiedzieć:

- Najlepiej zalogować się na wszystkie swoje konta w zwykłej przeglądarce, zanim zaczniesz używać aplikacji webowych. Okno bez obramowania nie współpracuje dobrze z 1Password, więc łatwiej jest być już zalogowanym.
- Gdy jesteś w aplikacji webowej, możesz skopiować bieżący adres URL do schowka za pomocą `Alt + Shift + L`.

## Aplikacje webowe zainstalowane domyślnie

| Aplikacja webowa | Skrót klawiszowy | Czym jest |
| --- | --- | --- |
| [HEY](https://www.hey.com/) E-mail | `Super + Shift + E` (`Super + Shift + Alt + E` na nową wiadomość e-mail) | Usługa e-mail, która jest świetną alternatywą dla osób zmęczonych Gmailem, Outlookiem czy Apple Mail. Tworzy ją [37signals](https://37signals.com/), skąd wywodzi się Omarchy |
| HEY Calendar | `Super + Shift + C` | Kalendarz dołączony do HEY |
| [Basecamp](https://basecamp.com/) | Menu Omarchy | Usługa do zarządzania projektami, która pomaga małym zespołom działać szybciej, ze wszystkim w jednym miejscu zamiast miszmaszu Trello, Slack, Asana, Notion czy czegokolwiek innego. Również tworzona przez 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Najpopularniejszy czatbot AI na świecie |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Czatbot xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Jedna z najpopularniejszych usług do przesyłania wiadomości na świecie. Otwiera się z rozszerzeniem WhatsApp Slim od Omarchy, dzięki któremu dopasowuje się do twojego motywu i zwija listę czatów, gdy okno jest wąskie |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Menu Omarchy | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` na nowy post) | Gdzie pojawiają się najnowsze wiadomości |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Najpopularniejsza platforma wideo na świecie |
| [Netflix](https://www.netflix.com/) | Menu Omarchy | Dołączany w nowych instalacjach |
| [Zoom](https://zoom.us/) | Menu Omarchy | Najpopularniejszy system wideorozmów używany w USA. Omarchy opakowuje webowego klienta Zoom, a linki do spotkań Zoom otwierają się bezpośrednio w nim. 40-minutowe spotkania można prowadzić bez płatnego konta |
| [Discord](https://discord.com/) | Menu Omarchy | Gdzie przesiaduje większość społeczności gamingowych i open source, w tym [własna społeczność Omarchy](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) też jest aplikacją webową, pod `Super + Shift + M`. W wydaniu dla Chin usługi, które nie działają w Chinach kontynentalnych, zastąpiono lokalnymi; zobacz [uruchamianie aplikacji](10-hotkeys.md#launching-apps).

## Aplikacje Microsoft

Wybierz _Zainstaluj > Usługa > Microsoft_, aby dodać Outlook, Word, Excel, PowerPoint, Teams i OneDrive jako aplikacje webowe. Każda aplikacja ma własny program uruchamiający i otwiera się bezpośrednio, korzystając z komercyjnych adresów URL Microsoft 365 i twojego istniejącego profilu przeglądarki. Otwierają się w tych samych oknach bez obramowania co pozostałe aplikacje webowe Omarchy; nie instalują osobnego klienta Teams for Linux.

Usuń pakiet za pomocą _Usuń > Usługi > Microsoft_ albo usuń poszczególne aplikacje za pomocą _Usuń > Aplikacja webowa_. Możesz też zainstalować tylko te aplikacje, które chcesz, za pomocą _Zainstaluj > Aplikacja webowa_.

### Inne chmury Microsoft i profile służbowe

W przypadku chmury rządowej lub suwerennej edytuj adres URL w linii `Exec=` w odpowiednim programie uruchamiającym w `~/.local/share/applications/`, na przykład `Microsoft Teams.desktop`, używając adresu URL dostarczonego przez twoją organizację. Każdy dosłowny znak `%` w tej linii zapisz jako `%%`. Zmiany zaczną obowiązywać przy następnym uruchomieniu. Ponowne uruchomienie instalatora pakietu zastępuje jego programy uruchamiające domyślnymi adresami URL.

Aby oddzielić logowania służbowe, dopisz katalog danych przeglądarki do linii `Exec=` każdego programu uruchamiającego:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Zastąp przykładowy katalog wybraną przez siebie ścieżką bezwzględną i użyj tej samej ścieżki dla wszystkich sześciu programów uruchamiających, aby współdzieliły logowania służbowe między sobą. Aplikacje webowe korzystają z wybranej obsługiwanej przeglądarki Omarchy, a gdy domyślna przeglądarka jest nieobsługiwana, wracają najpierw do Chrome, a potem do Chromium.
