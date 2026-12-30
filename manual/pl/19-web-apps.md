# Aplikacje webowe

Aplikacja webowa to strona internetowa we własnym oknie bez ramki, z własnym wpisem w menu Omarchy i siatce aplikacji oraz, jeśli chcesz, z własnym skrótem klawiszowym. Działa jak aplikacja, ale pod spodem jest twoja przeglądarka. Omarchy zawiera zestaw takich aplikacji, a ty możesz dodać dowolną stronę.

## Dodawanie własnych

Dodaj aplikację webową, używając _Zainstaluj > Aplikacja webowa_ w menu Omarchy (`Super + Space`). Poprosi o podanie nazwy aplikacji, adresu URL aplikacji oraz adresu URL ikony, jeśli nie uda się pobrać ikony z samej strony. Świetne ikony PNG dla wielu popularnych aplikacji webowych znajdziesz na [Dashboard Icons](https://dashboardicons.com).

Będzie ona wtedy dostępna z menu Omarchy (`Super + Space`). Aby nadać jej skrót klawiszowy lub zmienić jeden z istniejących, przejdź do _Konfiguracja > Klawiatura > Przypisania klawiszy_.

Jeśli chcesz usunąć aplikację webową, po prostu przejdź do _Usuń > Aplikacja webowa_ w menu Omarchy.

Dwie rzeczy, które warto wiedzieć:

- Najlepiej zalogować się na wszystkie konta w zwykłej przeglądarce, zanim zaczniesz używać aplikacji webowych. Okno bez ramki nie współpracuje dobrze z 1Password, więc łatwiej jest być już zalogowanym.
- Gdy jesteś w aplikacji webowej, możesz skopiować bieżący adres URL do schowka, używając `Alt + Shift + L`.

## Aplikacje webowe instalowane domyślnie

| Aplikacja webowa | Skrót klawiszowy | Czym jest |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E`, aby utworzyć nową wiadomość e-mail) | Usługa poczty e-mail, która jest świetną alternatywą dla osób zmęczonych Gmailem, Outlookiem lub Apple Mail. Tworzy ją [37signals](https://37signals.com/), gdzie powstało Omarchy |
| HEY Calendar | `Super + Shift + C` | Kalendarz dołączony do HEY |
| [Basecamp](https://basecamp.com/) | Menu Omarchy | Usługa do zarządzania projektami, która pomaga małym zespołom działać szybciej, ze wszystkim w jednym miejscu zamiast miszmaszu Trello, Slack, Asana, Notion czy czegokolwiek innego. Również tworzona przez 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Najpopularniejszy chatbot AI na świecie |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Chatbot xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Jedna z najpopularniejszych usług do przesyłania wiadomości na świecie. Otwiera się z rozszerzeniem WhatsApp Slim dla Omarchy, które sprawia, że dopasowuje się ona do twojego motywu i zwija listę czatów, gdy okno jest wąskie |
| Google Maps | `Super + Shift + S` | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X`, aby utworzyć nowy post) | Miejsce, w którym wiadomości pojawiają się jako pierwsze |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Najpopularniejsza platforma wideo na świecie |
| [Netflix](https://www.netflix.com/) | Menu Omarchy | Dołączany przy nowych instalacjach |
| [Zoom](https://zoom.us/) | Menu Omarchy | Najpopularniejszy system wideoczatów używany w USA. Omarchy opakowuje klienta webowego Zoom, a linki do spotkań Zoom otwierają się bezpośrednio w nim. 40-minutowe spotkania można prowadzić bez płatnego konta |
| [Discord](https://discord.com/) | Menu Omarchy | Miejsce, w którym przebywa większość społeczności gamingowych i open source, w tym [własna społeczność Omarchy](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) też jest aplikacją webową, pod `Super + Shift + M`. Edycja chińska zamienia usługi, które nie działają w Chinach kontynentalnych, na lokalne; zobacz [uruchamianie aplikacji](10-hotkeys.md#launching-apps).

## Aplikacje Google

Nowe instalacje zawierają w menu Omarchy program uruchamiający _Usługi Google_. Otwórz go, a zostanie zastąpiony poniższymi aplikacjami webowymi.

Wybierz _Zainstaluj > Usługa > Google_, aby dodać Gmail, Calendar, Contacts, Docs, Drive, Meet, Messages, Photos, Sheets i Slides jako aplikacje webowe. Usuń pakiet za pomocą _Usuń > Usługa > Google_ lub usuń poszczególne aplikacje za pomocą _Usuń > Aplikacja webowa_. _Usuń > Preinstalowane_ pozostawia pakiet na miejscu.

Dwie z nich mają skróty klawiszowe, które otwierają stronę niezależnie od tego, czy pakiet został zainstalowany: `Super + Shift + Ctrl + G` dla Messages i `Super + Shift + P` dla Photos.

## Aplikacje Microsoft

Wybierz _Zainstaluj > Usługa > Microsoft_, aby dodać Outlook, Word, Excel, PowerPoint, Teams i OneDrive jako aplikacje webowe. Każda aplikacja ma własny program uruchamiający i otwiera się bezpośrednio, używając komercyjnych adresów URL Microsoft 365 oraz twojego istniejącego profilu przeglądarki. Otwierają się w tych samych oknach bez ramki co inne aplikacje webowe Omarchy; nie instalują osobnego klienta Teams for Linux.

Usuń pakiet za pomocą _Usuń > Usługa > Microsoft_ lub usuń poszczególne aplikacje za pomocą _Usuń > Aplikacja webowa_. Możesz też zainstalować tylko te aplikacje, które chcesz, za pomocą _Zainstaluj > Aplikacja webowa_.

### Inne chmury Microsoft i profile służbowe

W przypadku chmury rządowej lub suwerennej edytuj adres URL w linii `Exec=` w odpowiednim programie uruchamiającym w `~/.local/share/applications/`, takim jak `Microsoft Teams.desktop`, używając adresu URL dostarczonego przez twoją organizację. Każdy dosłowny znak `%` w tej linii zapisz jako `%%`. Zmiany zaczną obowiązywać przy następnym uruchomieniu. Ponowne uruchomienie instalatora pakietu zastąpi jego programy uruchamiające domyślnymi adresami URL.

Aby oddzielić logowania służbowe, dopisz katalog danych przeglądarki do linii `Exec=` każdego programu uruchamiającego:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Zastąp przykładowy katalog wybraną przez siebie ścieżką bezwzględną i używaj tej samej ścieżki dla wszystkich sześciu programów uruchamiających, aby współdzieliły logowania służbowe. Aplikacje webowe używają obsługiwanej przeglądarki wybranej przez Omarchy, a gdy domyślna przeglądarka nie jest obsługiwana, sięgają najpierw po Chrome, a potem po Chromium.
