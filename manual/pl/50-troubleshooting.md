# Rozwiązywanie problemów

Ten rozdział jest na wypadek, gdy coś się zepsuło. Znajdź poniżej swój objaw. W przypadku pytań „jak zrobić...” zobacz [FAQ](51-faq.md).

Jeśli Twojego problemu tutaj nie ma, uruchom `omarchy debug` w terminalu. Wybierz _Upload log_ i udostępnij link w #omarchy-help na [Discordzie](https://omarchy.org/discord). Jeśli jesteś offline, wybierz _Save in current directory_ i udostępnij log, gdy znów będziesz online.

## Instalacja i uruchamianie

### Pendrive USB się nie uruchamia

Wyłącz **Secure Boot** w ustawieniach UEFI (ekran konfiguracji firmware, nazywany też BIOS-em) przed uruchomieniem z pendrive'a, ale zostaw włączone **TPM 2.0**. Instalator nie może się uruchomić przy włączonym Secure Boot. [Ponownie skonfigurujesz Secure Boot](49-security.md#secure-boot), gdy Omarchy będzie już zainstalowane. Zobacz [Instalowanie Omarchy](02-getting-started.md).

### Nie mogę wpisać hasła dysku przy starcie

Prawdopodobnie używasz klawiatury Bluetooth. Hasła dysku nie da się na niej wpisać przy starcie, tak samo jak na PC nie da się użyć klawiatury Bluetooth do wejścia do BIOS-u. Użyj klawiatury z kablem albo z odbiornikiem 2.4GHz. Zobacz [Instalowanie Omarchy](02-getting-started.md).

### Windows zniknął z menu rozruchu

Uruchom `omarchy boot backend`, aby zobaczyć, jaki masz bootloader. Przy `systemd-boot` przytrzymaj `Space` podczas uruchamiania komputera, aby wyświetlić menu, a jeśli Windows nie znajduje się na liście, wybierz zamiast tego Windows Boot Manager z własnego menu rozruchu komputera. Przy `limine` uruchom `limine-scan`, aby dodać Windows. Zobacz [podwójny rozruch](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows prosi o klucz odzyskiwania BitLocker

Dzieje się tak, gdy Windows z BitLocker jest uruchamiany z menu rozruchu Omarchy. Uruchamiaj go zamiast tego z własnego menu rozruchu komputera. Zobacz [podwójny rozruch](04-dual-boot-install.md#turning-bitlocker-back-on).

### Konfiguracja Secure Boot kończy się niepowodzeniem lub zgłasza błąd

Zobacz [tabelę rozwiązywania problemów z Secure Boot](49-security.md#troubleshooting).

## Aktualizacje

### Aktualizacja zepsuła mi system

Wycofaj system do migawki wykonanej tuż przed aktualizacją: zobacz [migawki systemu](48-system-snapshots.md). Jeśli to nie pomoże, uruchom `omarchy debug`, wybierz _Upload log_ i udostępnij link w #omarchy-help na [Discordzie](https://omarchy.org/discord). W ostateczności `omarchy reinstall` przywraca każdy domyślny pakiet i konfigurację oraz nadpisuje Twoje własne zmiany w konfiguracji. Zobacz [przywracanie ustawień domyślnych](44-dotfiles.md#resetting-to-the-defaults).

## Logowanie

### Moje hasło jest odrzucane przy logowaniu lub sudo

Prawdopodobnie wpisałeś je źle dziesięć razy i zostałeś zablokowany. Blokada znika sama po dwóch minutach.

Jeśli masz inne konto administratora, naciśnij `Ctrl + Alt + F2`, aby zalogować się na nie w konsoli tekstowej, i uruchom `sudo faillock --reset --user <your-username>`. W przeciwnym razie poczekaj, aż blokada zniknie, zanim spróbujesz ponownie.

### Moje hasło jest akceptowane, ale wracam do ekranu logowania

Uszkodzony plik środowiska sesji może uniemożliwić uruchomienie pulpitu, nawet gdy hasło jest poprawne. Warto to sprawdzić zwłaszcza po edycji `~/.config/uwsm/env.d/`.

Naciśnij `Ctrl + Alt + F2`, zaloguj się przy użyciu swojej zwykłej nazwy użytkownika i hasła oraz sprawdź dziennik użytkownika z bieżącego uruchomienia:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Poszukaj błędu wskazującego jeden z Twoich plików środowiska, na przykład `bad substitution`, tuż przed komunikatem, że nie znaleziono znacznika wyjścia env. Przenieś ten plik z `env.d`, zanim ponownie spróbujesz się zalogować. Na przykład, jeśli błąd wskazuje `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, menedżer sesji uruchamiający pulpit, pomija plik z błędem składni, ale błąd krytyczny, który ujawnia się dopiero podczas działania pliku, jak `bad substitution`, nadal może uniemożliwić uruchomienie pulpitu. Wycofanie migawki systemu nie naprawia tych plików, ponieważ `/home` nie jest wycofywane.

Gdy już będziesz mógł się zalogować, napraw zapisaną kopię przed przeniesieniem jej z powrotem. `sh -n` wyłapuje błędy składni bez uruchamiania pliku, ale nie wyłapie każdego błędu występującego, gdy plik jest wczytywany. Podczas testowania zmian trzymaj otwarty działający terminal.

### Pulpit się nie uruchamia albo komputer ma na niego za mało pamięci

Tiny to Omarchy, z którego usunięto wszystko poza menedżerem okien. Dostajesz Hyprland ze swoimi skrótami klawiszowymi i prawdziwymi oknami, mały pasek stanu z obszarami roboczymi, zegarem i baterią oraz mały launcher pod `Super + Space`, który otwiera aplikacje i restartuje lub wyłącza komputer. Górny pasek, panele, powiadomienia i animacje pozostają wyłączone.

Przydaje się w dwóch przypadkach: jako droga powrotu, gdy pełny pulpit nie chce się uruchomić, albo do pracy na komputerze z bardzo małą ilością pamięci (laptop z 2 GB, Raspberry Pi) lub takim, który powinien oddać całą pamięć jednemu zadaniu, jak lokalny model.

Aby wejść na jedno uruchomienie, gdy pulpit jest zepsuty:

1. Wyświetl menu rozruchu podczas uruchamiania komputera. Przy systemd-boot przytrzymaj `Space`. Przy Limine naciśnij dowolny klawisz, gdy tylko się pojawi. (`omarchy boot backend` mówił Ci, który masz, gdy jeszcze wszystko działało; jeśli nie wiesz, spróbuj obu.)
2. Przy systemd-boot wybierz _Tiny Omarchy_. Przy Limine naciśnij `e` na wpisie Omarchy i dodaj `omarchy.tiny` na końcu linii poleceń jądra.
3. Zaloguj się, otwórz terminal i napraw to, co się zepsuło. Przy następnym uruchomieniu znów będzie pełny pulpit.

Aby pozostać w Tiny, dopóki nie zdecydujesz inaczej:

1. Otwórz menu System (`Super + Escape`), przytrzymaj `Ctrl`, a _Reboot_ zamieni się w _Reboot into Tiny_. Albo uruchom `omarchy system tiny on`.
2. Aby wrócić, uruchom `omarchy system tiny off`, co zrestartuje komputer do pełnego pulpitu.

`omarchy system tiny status` mówi Ci, w którym trybie jesteś i który będzie przy następnym uruchomieniu.

Kilka rzeczy działa w Tiny inaczej, ponieważ części, które normalnie się nimi zajmują, nie działają:

- Blokowanie za pomocą `Super + Ctrl + L`, zamknięcie pokrywy lub uśpienie wylogowuje Cię do ekranu logowania. Nic się nie blokuje, gdy komputer stoi bezczynnie.
- Nie ma powiadomień.
- Wi-Fi i Bluetooth konfiguruje się z terminala: `nmtui` dla Wi-Fi oraz `omarchy bluetooth start`, aby włączyć Bluetooth przed użyciem `omarchy bluetooth`.
- Wszystko, co normalnie wyświetliłoby prośbę o hasło, wymaga zamiast tego `sudo` w terminalu.
- Motywy zmienia się za pomocą `omarchy theme set`.

## Klawiatura i wyświetlacz

### Wszystkie moje skróty z Super przestały działać

Na niektórych laptopach ASUS ROG i TUF `Fn + Super` to łatwa do przeoczenia kombinacja, która przełącza sprzętową blokadę klawisza Windows (przeznaczoną do gier, żeby nie wyjść z gry przez przypadek). Nic na ekranie nie mówi Ci, że to się stało. Gdy blokada jest włączona, Super nie wysyła absolutnie nic, więc każdy skrót Omarchy używający Super po prostu przestaje działać i wygląda to tak, jakby zepsuł się Hyprland.

Naciśnij raz `Fn + Super`, zanim zaczniesz grzebać w `~/.config/hypr/`, a jeśli to nie przywróci Super, naciśnij ponownie, aby nie zostawić włączonej blokady. To nie jest Fn-lock, który zmienia jedynie działanie rzędu klawiszy F.

### Niektóre aplikacje są ogromne na moim wyświetlaczu

Aplikacje GTK i X11 początkowo są rysowane dla wyświetlacza 2x. Jeśli używasz wyświetlacza 1x, wybierz dla niego 1x w panelu wyświetlacza (`Super + Ctrl + D`), a potem zrestartuj każdą aplikację, która jest za duża. Zobacz [monitory](34-monitors.md#when-some-apps-come-out-oversized).

W Spotify możesz użyć `Ctrl + Minus`, aby zmniejszyć interfejs (oraz `Ctrl + Plus`, aby go powiększyć).

## Sprzęt

### Czy cały mój sprzęt działa?

Uruchom `omarchy rollcall` w terminalu. Sprawdza on rzeczy, których zwykle brakuje na nowym lub nietypowym sprzęcie, i dla każdej podaje pass, fail lub skip wraz z powodem:

| Kontrola | Zaliczona, gdy |
| --- | --- |
| `wifi` | Adapter Wi-Fi ma sterownik i NetworkManager może go używać |
| `bluetooth` | Kontroler Bluetooth ma sterownik i jest włączony |
| `audio-output` | Głośniki lub słuchawki mają połączenie z systemem dźwięku |
| `audio-input` | Wbudowany mikrofon też (laptopy) |
| `panel` | Wbudowany ekran jest podłączony (laptopy) |
| `backlight` | Można ustawić jasność wbudowanego ekranu (laptopy) |
| `touchpad` | Wbudowany touchpad jest wykrywany (laptopy) |
| `graphics` | Pulpit jest rysowany przez GPU, a nie CPU |
| `battery` | Można odczytać poziom naładowania i kondycję baterii |
| `services` | Żadna usługa systemowa nie uległa awarii |

Sprzęt, którego Twój komputer nie ma, jest pomijany, podobnie jak moduł radiowy, który sam wyłączyłeś. Sprzęt, który jest obecny, ale nie ma działającego sterownika, to niepowodzenie.

Podaj nazwy kontroli, aby uruchomić tylko niektóre, na przykład `omarchy rollcall wifi bluetooth`. Nic to nie zmienia i nie wymaga hasła.

Raport pomija wszelkie dane osobowe, takie jak nazwy sieci, numery seryjne i Twoją nazwę użytkownika, więc możesz wkleić go bezpośrednio do [zgłoszenia na GitHubie](https://github.com/omacom/omarchy/issues) lub w #omarchy-help na Discordzie.

### Wi-Fi, Bluetooth, dźwięk lub trackpad po prostu przestały działać

Zanim zrestartujesz komputer, spróbuj zrestartować sam sprawiający problemy element. _Update > Hardware_ w menu Omarchy (`Super + Space`) zawiera Wi-Fi, Bluetooth, Audio i Trackpad, a ponowne załadowanie jednego z nich rozwiązuje większość sytuacji typu „pięć minut temu działało”: zestaw słuchawkowy Bluetooth, który nie chce się ponownie połączyć, trackpad, który przestał działać po uśpieniu, dźwięk, który zniknął po odłączeniu monitora.

### Moje zewnętrzne głośniki nie grają

Prawdopodobnie dlatego, że nie są ustawione jako główne wyjście. Kliknij ikonę głośnika po prawej stronie górnego paska, a otworzy się panel głośności, w którym możesz wybrać urządzenie wyjściowe (i też miksować głośność poszczególnych aplikacji).

### Głośniki mojego laptopa brzmią dziwnie

Na niektórych laptopach Omarchy automatycznie stosuje dostrojenie głośników, które koryguje pasmo przenoszenia wbudowanych głośników. `omarchy audio tuning status` mówi Ci, czy takie dostrojenie jest aktywne na Twoim komputerze, a `omarchy audio tuning off` wyłącza je, jeśli wolisz słyszeć głośniki bez korekcji.

### Uśpienie lub hibernacja nie działa niezawodnie

Nie każdy sprzęt dobrze śpi. Możesz ukryć uśpienie za pomocą `omarchy toggle suspend` i usunąć hibernację za pomocą `omarchy hibernation remove`. Zobacz [zasilanie, sen i hibernacja](37-system-sleep.md).

### Kamera na moim Macu z Intelem się nie pojawia

Jej firmware jest pobierany, gdy Mac będzie online. Zobacz [kamerę FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplikacje

### Monity autoryzacji 1Password dla agenta SSH lub CLI się nie pojawiają

Są dwa możliwe powody:

1. Akceleracja sprzętowa jest wyłączona. Aby pojawił się rozbudowany monit o zatwierdzenie, w 1Password musi być włączone _Settings > Advanced > Use Hardware Acceleration_. Wymaga to restartu, aby zaczęło działać.
2. Nie uruchomiłeś 1Password od uruchomienia komputera. Uruchom go, a monity się pojawią.

![Zaawansowane ustawienia 1Password z zaznaczoną opcją Use Hardware Acceleration](images/troubleshooting-1password.webp)
