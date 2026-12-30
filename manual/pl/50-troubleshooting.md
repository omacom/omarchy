# Rozwiązywanie problemów

Ten rozdział jest na wypadek, gdy coś się zepsuje. Znajdź poniżej swój objaw. Pytania typu "jak zrobić..." znajdziesz w [częstych pytaniach](51-faq.md).

Jeśli twojego problemu tu nie ma, uruchom `omarchy debug` w terminalu. Wybierz _Upload log_ i udostępnij link w kanale #omarchy-help na [Discordzie](https://omarchy.org/discord). Jeśli jesteś offline, wybierz _Save in current directory_ i udostępnij log, gdy wrócisz do sieci.

## Instalacja i uruchamianie

### Pamięć USB nie chce się uruchomić

Wyłącz **Secure Boot** w ustawieniach UEFI (na ekranie konfiguracji firmware'u, nazywanym też BIOS-em), zanim uruchomisz pamięć USB, ale pozostaw włączone **TPM 2.0**. Instalator nie wystartuje przy włączonym Secure Boot. Po zainstalowaniu Omarchy ponownie [konfigurujesz Secure Boot](49-security.md#secure-boot). Zobacz [Instalowanie Omarchy](02-getting-started.md).

### Nie mogę wpisać hasła dysku przy uruchamianiu

Prawdopodobnie używasz klawiatury Bluetooth. Hasła dysku nie da się wpisać z takiej klawiatury przy uruchamianiu, tak samo jak nie da się użyć klawiatury Bluetooth do wejścia do BIOS-u na PC. Użyj klawiatury z kablem albo z odbiornikiem 2.4GHz. Zobacz [Instalowanie Omarchy](02-getting-started.md).

### Windows zniknął z menu rozruchu

Uruchom `omarchy boot backend`, aby sprawdzić, który bootloader masz. Przy `systemd-boot` przytrzymaj `Space` podczas uruchamiania komputera, aby wyświetlić menu, a jeśli Windows nie ma na liście, wybierz zamiast tego Windows Boot Manager z własnego menu rozruchu komputera. Przy `limine` uruchom `limine-scan`, aby dodać Windows. Zobacz [podwójny rozruch](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows prosi o klucz odzyskiwania BitLocker

Dzieje się tak, gdy Windows z BitLockerem jest uruchamiany z menu rozruchu Omarchy. Uruchamiaj go zamiast tego z własnego menu rozruchu komputera. Zobacz [podwójny rozruch](04-dual-boot-install.md#turning-bitlocker-back-on).

### Konfiguracja Secure Boot kończy się niepowodzeniem lub zgłasza błąd

Zobacz [tabelę rozwiązywania problemów z Secure Boot](49-security.md#troubleshooting).

## Aktualizacje

### Aktualizacja zepsuła mi system

Przywróć migawkę wykonaną tuż przed aktualizacją: zobacz [migawki systemu](48-system-snapshots.md). Jeśli to nie pomoże, uruchom `omarchy debug`, wybierz _Upload log_ i udostępnij link w kanale #omarchy-help na [Discordzie](https://omarchy.org/discord). W ostateczności `omarchy reinstall` przywraca każdy domyślny pakiet i konfigurację oraz nadpisuje twoje własne zmiany w konfiguracji. Zobacz [przywracanie ustawień domyślnych](44-dotfiles.md#resetting-to-the-defaults).

## Logowanie

### Moje hasło jest odrzucane przy logowaniu lub przy sudo

Prawdopodobnie wpisałeś je źle dziesięć razy i zostałeś zablokowany. Blokada znika sama po dwóch minutach.

Jeśli masz inne konto administratora, naciśnij `Ctrl + Alt + F2`, aby zalogować się na nie w konsoli tekstowej, i uruchom `sudo faillock --reset --user <your-username>`. W przeciwnym razie poczekaj, aż blokada zniknie, zanim spróbujesz ponownie.

### Hasło jest przyjmowane, ale wracam do ekranu logowania

Uszkodzony plik środowiska sesji może uniemożliwić uruchomienie pulpitu, nawet gdy hasło jest poprawne. Warto to sprawdzić szczególnie po edycji `~/.config/uwsm/env.d/`.

Naciśnij `Ctrl + Alt + F2`, zaloguj się swoją zwykłą nazwą użytkownika i hasłem oraz sprawdź dziennik użytkownika z bieżącego uruchomienia:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Poszukaj błędu wskazującego jeden z twoich plików środowiska i przenieś ten plik poza `env.d`, zanim spróbujesz zalogować się ponownie. Na przykład, jeśli błąd wskazuje `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Poważny błąd podczas działania nadpisania może uniemożliwić uruchomienie pulpitu. Przywrócenie migawki systemu pozostawia te pliki w `/home` bez zmian.

Gdy już będziesz mógł się zalogować, napraw zapisaną kopię, zanim przeniesiesz ją z powrotem. `bash -n` wyłapuje błędy składni bez uruchamiania pliku. Podczas testowania zmian trzymaj otwarty działający terminal.

### Pulpit się nie uruchamia albo komputer ma za mało pamięci

Tiny to Omarchy pozbawione wszystkiego poza menedżerem okien. Dostajesz Hyprland ze swoimi skrótami klawiszowymi i prawdziwymi oknami, mały pasek stanu z obszarami roboczymi, zegarem i baterią oraz mały launcher pod `Super + Space`, który otwiera aplikacje i restartuje lub wyłącza komputer. Górny pasek, panele, powiadomienia i animacje pozostają wyłączone.

Przyda ci się w dwóch przypadkach: jako droga powrotu, gdy pełny pulpit nie chce wstać, albo do pracy na komputerze z bardzo małą ilością pamięci (laptop z 2 GB, Raspberry Pi) lub takim, który ma oddać całą swoją pamięć jednemu zadaniu, np. lokalnemu modelowi.

Aby wejść na jedno uruchomienie, gdy pulpit jest zepsuty:

1. Wywołaj menu rozruchu podczas uruchamiania komputera. Przy systemd-boot przytrzymaj `Space`. Przy Limine naciśnij dowolny klawisz, gdy tylko się pojawi. (`omarchy boot backend` powiedziało ci, który masz, jeszcze gdy wszystko działało; jeśli nie wiesz, spróbuj obu.)
2. Przy systemd-boot wybierz _Tiny Omarchy_. Przy Limine naciśnij `e` na wpisie Omarchy i dodaj `omarchy.tiny` na końcu wiersza poleceń kernela.
3. Zaloguj się, otwórz terminal i napraw to, co się zepsuło. Następne uruchomienie znów będzie pełnym pulpitem.

Aby pozostać w Tiny, dopóki nie zdecydujesz inaczej:

1. Otwórz menu System (`Super + Escape`), przytrzymaj `Ctrl`, a _Reboot_ zmieni się w _Reboot into Tiny_. Albo uruchom `omarchy system tiny on`.
2. Aby wrócić, uruchom `omarchy system tiny off`, co zrestartuje komputer do pełnego pulpitu.

`omarchy system tiny status` powie ci, w którym trybie jesteś i który będzie przy następnym uruchomieniu.

Kilka rzeczy działa w Tiny inaczej, ponieważ części, które normalnie je obsługują, nie działają:

- Zablokowanie za pomocą `Super + Ctrl + L`, zamknięcie pokrywy albo uśpienie wylogowuje cię do ekranu logowania. Nic się nie blokuje, gdy komputer stoi bezczynnie, ale na laptopie ekran wyłącza się po dziesięciu minutach bez pisania ani poruszania wskaźnikiem (samo przewijanie, klikanie lub dotykanie się nie liczy), a dowolny klawisz włącza go z powrotem. Filmy i gry utrzymują go włączonym.
- Nie ma powiadomień.
- Wi-Fi i Bluetooth konfiguruje się z terminala: `nmtui` dla Wi-Fi oraz `omarchy bluetooth start`, aby włączyć Bluetooth, zanim użyjesz `omarchy bluetooth`.
- Wszystko, co normalnie wywołałoby monit o hasło, wymaga zamiast tego `sudo` w terminalu.
- Motywy zmienia się za pomocą `omarchy theme set`.

## Klawiatura i ekran

### Wszystkie moje skróty z Super przestały działać

Na niektórych laptopach ASUS ROG i TUF `Fn + Super` to łatwy do przeoczenia akord, który przełącza blokadę klawisza Windows w firmware (przeznaczoną do gier, abyś przypadkiem nie wyszedł z gry). Nic na ekranie nie informuje cię, że to się stało. Gdy blokada jest włączona, Super nie emituje niczego, więc każdy skrót Omarchy używający Super po prostu przestaje działać i wygląda to tak, jakby zepsuł się Hyprland.

Naciśnij `Fn + Super` raz, zanim zaczniesz grzebać w `~/.config/hypr/`, a jeśli to nie przywróci Super, naciśnij go ponownie, aby nie zostawić włączonej blokady. To nie jest Fn-lock, który zmienia tylko działanie rzędu klawiszy F.

### Niektóre aplikacje są za duże lub za małe na moim ekranie

Aplikacje GTK i X11 współdzielą jedną skalę na wszystkich ekranach. Przy podłączonych kilku ekranach aplikacje mogą wyglądać na małe na tym o większej gęstości. Jeśli aplikacje są za duże, sprawdź, czy w `~/.config/hypr/monitors.lua` nie ma nadpisania `GDK_SCALE`. Wybierz skalę dla swojego ekranu w panelu ekranu (`Super + Ctrl + D`) i zrestartuj aplikacje, których to dotyczy. Zobacz [monitory](34-monitors.md#when-some-apps-come-out-oversized).

W Spotify możesz użyć `Ctrl + Minus`, aby zmniejszyć interfejs (oraz `Ctrl + Plus`, aby go powiększyć).

## Sprzęt

### Czy cały mój sprzęt działa?

Uruchom `omarchy rollcall` w terminalu. Sprawdza to rzeczy, których najczęściej brakuje na nowym lub nietypowym sprzęcie, i dla każdej z nich podaje pass, fail lub skip wraz z powodem:

| Kontrola | Zdaje, gdy |
| --- | --- |
| `wifi` | Adapter Wi-Fi ma sterownik, a NetworkManager może go używać |
| `bluetooth` | Kontroler Bluetooth ma sterownik i jest zasilany |
| `audio-output` | Głośniki lub słuchawki docierają do systemu dźwięku |
| `audio-input` | Wbudowany mikrofon też (laptopy) |
| `panel` | Wbudowany ekran jest podłączony (laptopy) |
| `backlight` | Da się ustawić jasność wbudowanego ekranu (laptopy) |
| `touchpad` | Wbudowany touchpad jest wykrywany (laptopy) |
| `graphics` | Pulpit jest rysowany przez GPU, a nie CPU |
| `battery` | Da się odczytać poziom naładowania i kondycję baterii |
| `services` | Żadna usługa systemowa nie zakończyła się niepowodzeniem |

Sprzęt, którego twój komputer nie ma, jest pomijany — tak samo radio, które sam wyłączyłeś. Sprzęt, który jest obecny, ale nie ma działającego sterownika, jest niepowodzeniem.

Wymień kontrole, aby uruchomić tylko niektóre, np. `omarchy rollcall wifi bluetooth`. Niczego to nie zmienia i nie wymaga hasła.

Raport pomija wszystko, co osobiste, np. nazwy sieci, numery seryjne i twoją nazwę użytkownika, więc możesz wkleić go bezpośrednio do [zgłoszenia na GitHubie](https://github.com/omacom/omarchy/issues) albo do kanału #omarchy-help na Discordzie.

### Wi-Fi, Bluetooth, dźwięk albo trackpad nagle przestały działać

Zanim zrestartujesz komputer, spróbuj zrestartować sam sprawiający problem element. _Update > Hardware_ w menu Omarchy (`Super + Space`) zawiera Wi-Fi, Bluetooth, Audio i Trackpad, a ponowne załadowanie jednego z nich rozwiązuje większość sytuacji typu „działało pięć minut temu”: zestaw słuchawkowy Bluetooth, który nie chce się ponownie połączyć, trackpad, który przestał działać po uśpieniu, dźwięk, który zniknął po odłączeniu monitora.

### Moje głośniki zewnętrzne nie grają

Prawdopodobnie dlatego, że nie są ustawione jako główne wyjście. Kliknij ikonę głośnika po prawej stronie górnego paska, a otworzy się panel głośności, w którym możesz wybrać urządzenie wyjściowe (i miksować też głośność poszczególnych aplikacji).

### Głośniki mojego laptopa brzmią dziwnie

Na niektórych laptopach Omarchy automatycznie stosuje strojenie głośników, które koryguje charakterystykę częstotliwościową wbudowanych głośników. `omarchy audio tuning status` powie ci, czy jakieś strojenie jest aktywne na twoim komputerze, a `omarchy audio tuning off` wyłączy je, jeśli wolisz słyszeć głośniki bez korekty.

### Uśpienie lub hibernacja nie działa niezawodnie

Nie każdy sprzęt dobrze śpi. Możesz ukryć uśpienie za pomocą `omarchy toggle suspend` i usunąć hibernację za pomocą `omarchy hibernation remove`. Zobacz [zasilanie, uśpienie i hibernacja](37-system-sleep.md).

### Kamera w moim Macu z procesorem Intel się nie pojawia

Jej firmware jest pobierany, gdy tylko Mac będzie online. Zobacz [kamera FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Aplikacje

### Monity autoryzacji 1Password dla agenta SSH lub CLI się nie pojawiają

Są dwie możliwe przyczyny:

1. Akceleracja sprzętowa jest wyłączona. Aby pojawiał się rozbudowany monit o zatwierdzenie, w 1Password musi być włączone _Settings > Advanced > Use Hardware Acceleration_. Aby zaczęło to działać, potrzebny jest restart.
2. Nie uruchomiłeś 1Password od czasu uruchomienia komputera. Uruchom go, a monity się pojawią.

![Ustawienia zaawansowane 1Password z zaznaczoną opcją Use Hardware Acceleration](images/troubleshooting-1password.webp)
