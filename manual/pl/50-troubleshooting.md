# Rozwiązywanie problemów

Ten rozdział jest na wypadek, gdy coś nie działa. Znajdź poniżej swój objaw. Pytania typu „jak coś zrobić...” znajdziesz w [FAQ](51-faq.md).

Jeśli Twojego problemu tutaj nie ma, uruchom `omarchy debug` w terminalu. Wybierz _Upload log_ i udostępnij link na kanale #omarchy-help na [Discord](https://omarchy.org/discord). Jeśli jesteś offline, wybierz _Save in current directory_ i udostępnij dziennik, gdy znów będziesz online.

## Instalacja i uruchamianie

### Pamięć USB nie chce się uruchomić

Wyłącz **Secure Boot** w ustawieniach UEFI (na ekranie konfiguracji firmware, zwanym też BIOS) przed uruchomieniem z pamięci, ale zostaw włączone **TPM 2.0**. Instalator nie może się uruchomić przy włączonym Secure Boot. Secure Boot możesz [skonfigurować ponownie](49-security.md#secure-boot), gdy Omarchy będzie już zainstalowane. Zobacz [Instalacja Omarchy](02-getting-started.md).

### Nie mogę wpisać hasła do dysku przy uruchamianiu

Prawdopodobnie używasz klawiatury Bluetooth. Hasła do dysku nie da się wpisać z takiej klawiatury przy uruchamianiu, tak samo jak nie da się wejść klawiaturą Bluetooth do BIOS na PC. Użyj klawiatury z kablem albo z odbiornikiem 2.4GHz. Zobacz [Instalacja Omarchy](02-getting-started.md).

### Windows zniknął z menu rozruchu

Uruchom `omarchy boot backend`, aby zobaczyć, który bootloader masz. Przy `systemd-boot` przytrzymaj `Space` podczas uruchamiania komputera, aby pokazać menu, a jeśli Windows nie jest na liście, wybierz zamiast tego Windows Boot Manager z własnego menu rozruchu komputera. Przy `limine` uruchom `limine-scan`, aby dodać Windows. Zobacz [podwójny rozruch](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows prosi o klucz odzyskiwania BitLocker

Dzieje się tak, gdy Windows z BitLocker jest uruchamiany z menu rozruchu Omarchy. Uruchom go zamiast tego z własnego menu rozruchu komputera. Zobacz [podwójny rozruch](04-dual-boot-install.md#turning-bitlocker-back-on).

### Konfiguracja Secure Boot kończy się niepowodzeniem lub zgłasza błąd

Zobacz [tabelę rozwiązywania problemów z Secure Boot](49-security.md#troubleshooting).

## Aktualizacje

### Aktualizacja zepsuła mój system

Przywróć migawkę wykonaną tuż przed aktualizacją: zobacz [migawki systemu](48-system-snapshots.md). Jeśli to nie pomoże, uruchom `omarchy debug`, wybierz _Upload log_ i udostępnij link na kanale #omarchy-help na [Discord](https://omarchy.org/discord). W ostateczności `omarchy reinstall` przywraca każdy domyślny pakiet i konfigurację oraz nadpisuje Twoje własne zmiany w konfiguracji. Zobacz [przywracanie ustawień domyślnych](44-dotfiles.md#resetting-to-the-defaults).

## Logowanie

### Moje hasło jest odrzucane przy logowaniu lub przy sudo

Prawdopodobnie wpisałeś je źle dziesięć razy i zostałeś zablokowany. Blokada znika sama po dwóch minutach.

Jeśli masz inne konto administratora, naciśnij `Ctrl + Alt + F2`, aby zalogować się na nie w konsoli tekstowej, i uruchom `sudo faillock --reset --user <your-username>`. W przeciwnym razie poczekaj, aż blokada zniknie, zanim spróbujesz ponownie.

### Moje hasło jest akceptowane, ale wracam do ekranu logowania

Uszkodzony plik środowiska sesji może uniemożliwić uruchomienie pulpitu, nawet gdy hasło jest poprawne. Warto to sprawdzić zwłaszcza po edycji `~/.config/uwsm/env.d/`.

Naciśnij `Ctrl + Alt + F2`, zaloguj się swoją zwykłą nazwą użytkownika i hasłem oraz sprawdź dziennik użytkownika z bieżącego uruchomienia:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Poszukaj błędu wskazującego jeden z Twoich plików środowiska i przenieś ten plik poza `env.d`, zanim spróbujesz zalogować się ponownie. Na przykład, jeśli błąd wskazuje `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Błąd krytyczny podczas działania nadpisania może uniemożliwić uruchomienie pulpitu. Przywrócenie migawki systemu zostawia te pliki w `/home` bez zmian.

Gdy już będziesz mógł się zalogować, napraw zapisaną kopię, zanim przeniesiesz ją z powrotem. `bash -n` wyłapuje błędy składni bez uruchamiania pliku. Podczas testowania zmian trzymaj otwarty działający terminal.

### Pulpit nie chce się uruchomić albo maszyna ma na niego za mało pamięci

Tiny to Omarchy, z którego usunięto wszystko poza menedżerem okien. Dostajesz Hyprland ze swoimi skrótami klawiszowymi i prawdziwymi oknami, mały pasek stanu z obszarami roboczymi, zegarem i baterią oraz mały launcher pod `Super + Space`, który otwiera aplikacje i restartuje lub wyłącza maszynę. Górny pasek, panele, powiadomienia i animacje pozostają wyłączone.

Przyda Ci się w dwóch przypadkach: jako droga powrotu, gdy pełny pulpit nie chce się uruchomić, albo do pracy na maszynie z bardzo małą ilością pamięci (laptop z 2 GB, Raspberry Pi) lub takiej, która powinna oddać całą pamięć jednemu zadaniu, na przykład lokalnemu modelowi.

Aby wejść na jedno uruchomienie, gdy pulpit jest zepsuty:

1. Wywołaj menu rozruchu podczas uruchamiania komputera. Przy systemd-boot przytrzymaj `Space`. Przy Limine naciśnij dowolny klawisz, gdy tylko się pojawi. (Polecenie `omarchy boot backend` powiedziało Ci, który masz, gdy wszystko jeszcze działało; jeśli nie wiesz, spróbuj obu.)
2. Przy systemd-boot wybierz _Tiny Omarchy_. Przy Limine naciśnij `e` przy wpisie Omarchy i dopisz `omarchy.tiny` na końcu linii poleceń jądra.
3. Zaloguj się, otwórz terminal i napraw to, co jest zepsute. Przy następnym uruchomieniu znów pojawi się pełny pulpit.

Aby pozostać w Tiny, dopóki nie zdecydujesz inaczej:

1. Otwórz menu System (`Super + Escape`), przytrzymaj `Ctrl`, a _Reboot_ zamieni się w _Reboot into Tiny_. Albo uruchom `omarchy system tiny on`.
2. Aby wrócić, uruchom `omarchy system tiny off`, co zrestartuje system do pełnego pulpitu.

`omarchy system tiny status` mówi Ci, w którym trybie jesteś i który pojawi się przy następnym uruchomieniu.

Kilka rzeczy działa w Tiny inaczej, ponieważ części, które normalnie je obsługują, nie działają:

- Blokowanie za pomocą `Super + Ctrl + L`, zamykanie pokrywy lub usypianie wylogowuje Cię do ekranu logowania. Nic się nie blokuje, gdy maszyna stoi bezczynnie, ale na laptopie ekran wyłącza się po dziesięciu minutach bez pisania lub poruszania wskaźnikiem (samo przewijanie, klikanie lub dotykanie się nie liczy), a dowolny klawisz włącza go z powrotem. Filmy i gry utrzymują go włączonym.
- Nie ma powiadomień.
- Wi-Fi i Bluetooth konfiguruje się z terminala: `nmtui` dla Wi-Fi oraz `omarchy bluetooth start`, aby włączyć Bluetooth, zanim użyjesz `omarchy bluetooth`.
- Wszystko, co normalnie pokazałoby monit o hasło, wymaga zamiast tego `sudo` w terminalu.
- Motywy zmienia się za pomocą `omarchy theme set`.

## Klawiatura i ekran

### Wszystkie moje skróty z Super przestały działać

Na niektórych laptopach ASUS ROG i TUF `Fn + Super` to łatwy do przeoczenia akord, który przełącza blokadę klawisza Windows w firmware (przeznaczoną do gier, abyś przypadkiem nie wyszedł z gry). Nic na ekranie nie mówi Ci, że to się stało. Gdy blokada jest włączona, Super nie wysyła zupełnie nic, więc każdy skrót Omarchy używający Super po prostu przestaje działać i wygląda to tak, jakby zepsuł się Hyprland.

Naciśnij raz `Fn + Super`, zanim zaczniesz grzebać w `~/.config/hypr/`, a jeśli to nie przywróci Super, naciśnij to ponownie, aby nie zostawić włączonej blokady. To nie jest Fn-lock, który zmienia tylko działanie rzędu klawiszy F.

### Niektóre aplikacje są ogromne na moim ekranie

Aplikacje GTK i X11 na początku są rysowane dla ekranu 2x. Jeśli masz ekran 1x, wybierz dla niego 1x w panelu ekranu (`Super + Ctrl + D`), a potem zrestartuj każdą aplikację, która jest za duża. Zobacz [monitory](34-monitors.md#when-some-apps-come-out-oversized).

W przypadku Spotify możesz użyć `Ctrl + Minus`, aby zmniejszyć interfejs (oraz `Ctrl + Plus`, aby go powiększyć).

## Sprzęt

### Czy cały mój sprzęt działa?

Uruchom `omarchy rollcall` w terminalu. Sprawdza to rzeczy, których zwykle brakuje na nowym lub nietypowym sprzęcie, i dla każdej mówi pass, fail lub skip wraz z powodem:

| Kontrola | Zaliczona, gdy |
| --- | --- |
| `wifi` | Adapter Wi-Fi ma sterownik i NetworkManager może go używać |
| `bluetooth` | Kontroler Bluetooth ma sterownik i jest włączony |
| `audio-output` | Głośniki lub słuchawki docierają do systemu dźwięku |
| `audio-input` | Wbudowany mikrofon też (laptopy) |
| `panel` | Wbudowany ekran jest podłączony (laptopy) |
| `backlight` | Można ustawić jasność wbudowanego ekranu (laptopy) |
| `touchpad` | Wbudowany touchpad jest wykrywany (laptopy) |
| `graphics` | Pulpit jest rysowany przez GPU, a nie przez CPU |
| `battery` | Można odczytać poziom naładowania i kondycję baterii |
| `services` | Żadna usługa systemowa nie uległa awarii |

Sprzęt, którego Twoja maszyna nie ma, jest pomijany, podobnie jak moduł bezprzewodowy, który sam wyłączyłeś. Sprzęt, który jest obecny, ale nie ma działającego sterownika, to niepowodzenie.

Podaj nazwy kontroli, aby uruchomić tylko niektóre, na przykład `omarchy rollcall wifi bluetooth`. Nic to nie zmienia i nie wymaga hasła.

Raport pomija wszystko, co osobiste, jak nazwy sieci, numery seryjne i Twoją nazwę użytkownika, więc możesz wkleić go od razu do [zgłoszenia na GitHub](https://github.com/omacom/omarchy/issues) lub na kanał #omarchy-help na Discord.

### Wi-Fi, Bluetooth, dźwięk lub trackpad właśnie przestały działać

Zanim zrestartujesz komputer, spróbuj zrestartować osobno element, który sprawia problemy. _Update > Hardware_ w menu Omarchy (`Super + Space`) zawiera Wi-Fi, Bluetooth, Audio i Trackpad, a ponowne załadowanie jednego z nich rozwiązuje większość sytuacji typu „działało pięć minut temu”: zestaw słuchawkowy Bluetooth, który nie chce się ponownie połączyć, trackpad, który przestał działać po uśpieniu, dźwięk, który zniknął po odłączeniu monitora.

### Moje głośniki zewnętrzne nie grają

Prawdopodobnie dlatego, że nie są ustawione jako główne wyjście. Kliknij ikonę głośnika po prawej stronie górnego paska, a otworzy się panel głośności, w którym możesz wybrać urządzenie wyjściowe (i miksować też głośność poszczególnych aplikacji).

### Głośniki mojego laptopa brzmią źle

Na niektórych laptopach Omarchy automatycznie stosuje strojenie głośników, które koryguje charakterystykę częstotliwościową wbudowanych głośników. `omarchy audio tuning status` mówi Ci, czy takie strojenie jest aktywne na Twojej maszynie, a `omarchy audio tuning off` je wyłącza, jeśli wolisz słyszeć głośniki bez korekcji.

### Uśpienie lub hibernacja nie działa niezawodnie

Nie każdy sprzęt dobrze śpi. Możesz ukryć uśpienie za pomocą `omarchy toggle suspend` i usunąć hibernację za pomocą `omarchy hibernation remove`. Zobacz [zasilanie, uśpienie i hibernacja](37-system-sleep.md).

### Kamera w moim Macu z procesorem Intel się nie pojawia

Jej firmware jest pobierane, gdy Mac będzie online. Zobacz [kamerę FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplikacje

### Monity autoryzacji 1Password dla agenta SSH lub CLI się nie pojawiają

Są dwie możliwe przyczyny:

1. Akceleracja sprzętowa jest wyłączona. Aby pojawił się rozbudowany monit o zatwierdzenie, w 1Password musi być włączone _Settings > Advanced > Use Hardware Acceleration_. Wymaga to restartu, aby zaczęło działać.
2. Nie uruchomiłeś 1Password od czasu uruchomienia systemu. Uruchom go, a monity się pojawią.

![Ustawienia zaawansowane 1Password z zaznaczoną opcją Use Hardware Acceleration](images/troubleshooting-1password.webp)
