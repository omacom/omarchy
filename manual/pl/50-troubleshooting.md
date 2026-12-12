# Rozwiązywanie problemów

Ten rozdział jest na wypadek, gdy coś jest zepsute. Znajdź poniżej swój objaw. Pytania typu „jak zrobić...” znajdziesz w [FAQ](51-faq.md).

Jeśli Twojego problemu tu nie ma, uruchom `omarchy debug` w terminalu. Wybierz _Prześlij dziennik_ i udostępnij link w kanale #omarchy-help na [Discordzie](https://omarchy.org/discord). Jeśli jesteś offline, wybierz _Zapisz w bieżącym katalogu_ i udostępnij dziennik, gdy znów będziesz online.

## Instalacja i uruchamianie

### Pamięć USB nie chce się uruchomić

Wyłącz **Secure Boot** w ustawieniach UEFI (na ekranie konfiguracji firmware, zwanym też BIOS-em), zanim uruchomisz pamięć, ale zostaw włączone **TPM 2.0**. Instalator nie uruchomi się przy włączonym Secure Boot. Secure Boot [skonfigurujesz ponownie](49-security.md#secure-boot), gdy Omarchy będzie już zainstalowane. Zobacz [Instalowanie Omarchy](02-getting-started.md).

### Nie mogę wpisać hasła dysku przy starcie

Prawdopodobnie używasz klawiatury Bluetooth. Hasła dysku nie da się wpisać z takiej klawiatury przy starcie, tak jak na PC nie da się wejść klawiaturą Bluetooth do BIOS-u. Użyj klawiatury z kablem albo z odbiornikiem 2.4GHz. Zobacz [Instalowanie Omarchy](02-getting-started.md).

### Windows zniknął z menu rozruchu

Uruchom `omarchy boot backend`, aby zobaczyć, jaki masz bootloader. Przy `systemd-boot` przytrzymaj `Space` podczas uruchamiania komputera, aby pokazać menu, a jeśli Windows nie ma na liście, wybierz zamiast tego Windows Boot Manager z własnego menu rozruchu komputera. Przy `limine` uruchom `limine-scan`, aby dodać Windows. Zobacz [podwójny rozruch](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows prosi o klucz odzyskiwania BitLocker

Dzieje się tak, gdy Windows z BitLocker jest uruchamiany z menu rozruchu Omarchy. Uruchamiaj go zamiast tego z własnego menu rozruchu komputera. Zobacz [podwójny rozruch](04-dual-boot-install.md#turning-bitlocker-back-on).

### Konfiguracja Secure Boot kończy się niepowodzeniem lub zgłasza błąd

Zobacz [tabelę rozwiązywania problemów z Secure Boot](49-security.md#troubleshooting).

## Aktualizacje

### Aktualizacja zepsuła mój system

Wróć do migawki wykonanej tuż przed aktualizacją: zobacz [migawki systemu](48-system-snapshots.md). Jeśli to nie pomoże, uruchom `omarchy debug`, wybierz _Prześlij dziennik_ i udostępnij link w kanale #omarchy-help na [Discordzie](https://omarchy.org/discord). W ostateczności `omarchy reinstall` przywraca każdy domyślny pakiet i konfigurację oraz nadpisuje Twoje własne zmiany w konfiguracji. Zobacz [przywracanie ustawień domyślnych](44-dotfiles.md#resetting-to-the-defaults).

## Logowanie

### Moje hasło jest odrzucane przy logowaniu lub sudo

Prawdopodobnie wpisałeś je źle dziesięć razy i zostałeś zablokowany. Blokada znika sama po dwóch minutach.

Jeśli masz inne konto administratora, naciśnij `Ctrl + Alt + F2`, aby zalogować się na nie w konsoli tekstowej, i uruchom `sudo faillock --reset --user <your-username>`. W przeciwnym razie poczekaj, aż blokada zniknie, zanim spróbujesz ponownie.

### Hasło jest przyjmowane, ale wracam do ekranu logowania

Uszkodzony plik środowiska sesji może uniemożliwić uruchomienie pulpitu, nawet gdy Twoje hasło jest poprawne. Warto to sprawdzić zwłaszcza po edycji `~/.config/uwsm/env.d/`.

Naciśnij `Ctrl + Alt + F2`, zaloguj się swoją zwykłą nazwą użytkownika i hasłem oraz sprawdź dziennik użytkownika z bieżącego rozruchu:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Szukaj błędu wskazującego jeden z Twoich plików środowiska, na przykład `bad substitution`, tuż przed komunikatem, że nie znaleziono znacznika wyjścia środowiska. Przenieś ten plik poza `env.d`, zanim znów spróbujesz się zalogować. Na przykład, jeśli błąd wskazuje `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, menedżer sesji uruchamiający pulpit, pomija plik z błędem składni, ale błąd krytyczny, który ujawnia się dopiero podczas działania pliku, taki jak `bad substitution`, nadal może uniemożliwić uruchomienie pulpitu. Wycofanie migawki systemu nie naprawia tych plików, ponieważ `/home` nie jest wycofywane.

Gdy już będziesz mógł się zalogować, napraw zapisaną kopię, zanim przeniesiesz ją z powrotem. `sh -n` wyłapuje błędy składni bez uruchamiania pliku, ale nie wyłapie każdego błędu występującego, gdy plik jest ładowany. Podczas testowania zmian miej otwarty działający terminal.

### Pulpit nie chce się uruchomić albo maszyna ma na niego za mało pamięci

Tiny to Omarchy, z którego usunięto wszystko poza menedżerem okien. Dostajesz Hyprland ze swoimi skrótami klawiszowymi i prawdziwymi oknami, mały pasek stanu z obszarami roboczymi, zegarem i baterią oraz mały program uruchamiający pod `Super + Space`, który otwiera aplikacje i uruchamia ponownie lub wyłącza komputer. Górny pasek, panele, powiadomienia i animacje pozostają wyłączone.

Warto po niego sięgnąć w dwóch przypadkach: jako sposobu na powrót, gdy pełny pulpit nie chce się uruchomić, albo do pracy na maszynie z bardzo małą ilością pamięci (laptop z 2 GB, Raspberry Pi) bądź takiej, która całą pamięć powinna oddać jednemu zadaniu, na przykład lokalnemu modelowi.

Aby wejść na jeden rozruch, gdy pulpit jest zepsuty:

1. Wywołaj menu rozruchu podczas uruchamiania komputera. Przy systemd-boot przytrzymaj `Space`. Przy Limine naciśnij dowolny klawisz, gdy tylko się pojawi. (`omarchy boot backend` mówił Ci, który masz, gdy wszystko jeszcze działało; jeśli nie wiesz, wypróbuj oba.)
2. Przy systemd-boot wybierz _Tiny Omarchy_. Przy Limine naciśnij `e` na wpisie Omarchy i dodaj `omarchy.tiny` na końcu wiersza poleceń jądra.
3. Zaloguj się, otwórz terminal i napraw to, co jest zepsute. Następny rozruch znów będzie pełnym pulpitem.

Aby pozostać w Tiny, dopóki nie zdecydujesz inaczej:

1. Otwórz menu System (`Super + Escape`), przytrzymaj `Ctrl`, a _Uruchom ponownie_ zmieni się w _Uruchom ponownie w Tiny_. Albo uruchom `omarchy system tiny on`.
2. Aby wrócić, uruchom `omarchy system tiny off`, co uruchomi komputer ponownie do pełnego pulpitu.

`omarchy system tiny status` mówi Ci, w którym trybie jesteś i który będzie przy następnym rozruchu.

Kilka rzeczy działa w Tiny inaczej, ponieważ części, które normalnie je obsługują, nie działają:

- Blokowanie za pomocą `Super + Ctrl + L`, zamknięcie pokrywy lub wstrzymanie wylogowuje Cię do ekranu logowania. Nic nie blokuje się, gdy maszyna stoi bezczynnie, ale na laptopie ekran wyłącza się po dziesięciu minutach bez pisania lub poruszania wskaźnikiem (samo przewijanie, klikanie lub dotykanie się nie liczy), a dowolny klawisz włącza go z powrotem. Filmy i gry utrzymują go włączonym.
- Nie ma powiadomień.
- Wi-Fi i Bluetooth konfiguruje się z terminala: `nmtui` dla Wi-Fi oraz `omarchy bluetooth start`, aby włączyć Bluetooth, zanim użyjesz `omarchy bluetooth`.
- Wszystko, co normalnie pokazałoby prośbę o hasło, wymaga zamiast tego `sudo` w terminalu.
- Motywy zmienia się za pomocą `omarchy theme set`.

## Klawiatura i ekran

### Wszystkie moje skróty z Super przestały działać

Na niektórych laptopach ASUS ROG i TUF `Fn + Super` to łatwy do przeoczenia akord, który przełącza blokadę klawisza Windows w firmware (przeznaczoną do gier, aby nie wyjść z gry przez przypadek). Nic na ekranie nie mówi Ci, że to się stało. Gdy blokada jest włączona, Super nie wysyła zupełnie nic, więc każdy skrót Omarchy używający Super po prostu przestaje działać i wygląda to tak, jakby zepsuł się Hyprland.

Naciśnij raz `Fn + Super`, zanim zaczniesz grzebać w `~/.config/hypr/`, a jeśli to nie przywróci Super, naciśnij to ponownie, aby nie zostawić włączonej blokady. To nie jest Fn-lock, który zmienia tylko działanie rzędu klawiszy F.

### Niektóre aplikacje są ogromne na moim ekranie

Aplikacje GTK i X11 początkowo są rysowane dla ekranu 2x. Jeśli masz ekran 1x, wybierz dla niego 1x w panelu ekranu (`Super + Ctrl + D`), a następnie uruchom ponownie każdą aplikację o zbyt dużym rozmiarze. Zobacz [monitory](34-monitors.md#when-some-apps-come-out-oversized).

W Spotify możesz użyć `Ctrl + Minus`, aby zmniejszyć interfejs (oraz `Ctrl + Plus`, aby go powiększyć).

## Sprzęt

### Czy cały mój sprzęt działa?

Uruchom `omarchy rollcall` w terminalu. Sprawdza to rzeczy, których zwykle brakuje na nowym lub nietypowym sprzęcie, i dla każdej z nich mówi: zaliczone, niezaliczone lub pominięte, wraz z powodem:

| Kontrola | Zaliczona, gdy |
| --- | --- |
| `wifi` | Adapter Wi-Fi ma sterownik i NetworkManager może go używać |
| `bluetooth` | Kontroler Bluetooth ma sterownik i jest włączony |
| `audio-output` | Głośniki lub słuchawki docierają do systemu dźwięku |
| `audio-input` | Wbudowany mikrofon również (laptopy) |
| `panel` | Wbudowany ekran jest podłączony (laptopy) |
| `backlight` | Można ustawić jasność wbudowanego ekranu (laptopy) |
| `touchpad` | Wbudowany touchpad jest wykrywany (laptopy) |
| `graphics` | Pulpit jest rysowany przez GPU, a nie przez CPU |
| `battery` | Można odczytać poziom naładowania i kondycję baterii |
| `services` | Żadna usługa systemowa nie uległa awarii |

Sprzęt, którego Twoja maszyna nie ma, jest pomijany, podobnie jak radio, które sam wyłączyłeś. Sprzęt, który jest obecny, ale nie ma działającego sterownika, jest niezaliczony.

Podaj nazwy kontroli, aby uruchomić tylko niektóre, na przykład `omarchy rollcall wifi bluetooth`. Nic to nie zmienia i nie wymaga hasła.

Raport pomija wszystko osobiste, takie jak nazwy sieci, numery seryjne i Twoją nazwę użytkownika, więc możesz wkleić go wprost do [zgłoszenia na GitHubie](https://github.com/omacom/omarchy/issues) lub na kanał #omarchy-help na Discordzie.

### Wi-Fi, Bluetooth, dźwięk lub trackpad właśnie przestały działać

Zanim uruchomisz ponownie komputer, spróbuj ponownie uruchomić sam sprawiający problemy element. Pozycja _Aktualizacja > Sprzęt_ w menu Omarchy (`Super + Space`) zawiera Wi-Fi, Bluetooth, Audio i Trackpad, a ponowne załadowanie jednego z nich usuwa większość sytuacji typu „działało jeszcze pięć minut temu”: zestaw słuchawkowy Bluetooth, który nie chce się ponownie połączyć, trackpad, który przestał działać po wstrzymaniu, dźwięk, który zniknął po odłączeniu monitora.

### Moje głośniki zewnętrzne nie grają

Prawdopodobnie dlatego, że nie są ustawione jako główne wyjście. Kliknij ikonę głośnika po prawej stronie górnego paska, a otworzy się panel głośności, w którym możesz wybrać urządzenie wyjściowe (a także miksować głośność poszczególnych aplikacji).

### Głośniki mojego laptopa brzmią źle

Na niektórych laptopach Omarchy automatycznie stosuje dostrojenie głośników, które koryguje charakterystykę częstotliwościową wbudowanych głośników. `omarchy audio tuning status` mówi Ci, czy takie dostrojenie jest aktywne na Twojej maszynie, a `omarchy audio tuning off` wyłącza je, jeśli wolisz słyszeć głośniki bez korekcji.

### Wstrzymywanie lub hibernacja nie działają niezawodnie

Nie każdy sprzęt dobrze śpi. Możesz ukryć wstrzymywanie za pomocą `omarchy toggle suspend` i usunąć hibernację za pomocą `omarchy hibernation remove`. Zobacz [zasilanie, uśpienie i hibernacja](37-system-sleep.md).

### Kamera w moim Macu z procesorem Intel się nie pojawia

Jej firmware jest pobierane, gdy Mac będzie online. Zobacz [kamerę FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplikacje

### Monity autoryzacji 1Password dla agenta SSH lub CLI się nie pojawiają

Są dwa możliwe powody:

1. Akceleracja sprzętowa jest wyłączona. Aby pojawił się rozbudowany monit zatwierdzania, w 1Password musi być włączona opcja _Ustawienia > Zaawansowane > Use Hardware Acceleration_. Aby zaczęła działać, wymagane jest ponowne uruchomienie.
2. Nie uruchomiłeś 1Password od czasu uruchomienia komputera. Uruchom go, a monity się pojawią.

![Ustawienia zaawansowane 1Password z zaznaczoną opcją Use Hardware Acceleration](images/troubleshooting-1password.webp)
