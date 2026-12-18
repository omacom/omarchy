# Windows VM

Kiedy jest program dla Windows, który koniecznie musisz mieć, jak Microsoft Office, możesz uruchomić Windows 11 w maszynie wirtualnej (VM) bezpośrednio na pulpicie Omarchy. Jest przeznaczona do zwykłych aplikacji: nie ma przekazywania GPU, więc nie nadaje się do grania ani edycji wideo. Jest dostępna na maszynach x86_64 i aarch64 (instalowanie Windows 11 on Arm na aarch64, w tym na Macach z Apple Silicon z uruchomionym Omarchy).

## Instalowanie

Przed rozpoczęciem sprawdź dwie rzeczy:

- **Wirtualizacja.** Twoja maszyna potrzebuje KVM, wirtualizacji wbudowanej w Linux, którą obsługuje większość maszyn. Na x86_64 bywa czasem wyłączona w BIOS; na aarch64 Linux musi uruchamiać się z dostępem do trybu hypervisora (EL2). Instalator poinformuje cię, jeśli KVM nie jest dostępne.
- **Miejsce na dysku.** Potrzebujesz tyle, ile przydzielisz Windows, plus około 10GB na sam obraz.

Następnie:

1. Wybierz _Install > Windows_ z menu Omarchy (`Super + Space`).
2. Odpowiedz, ile RAM, ile rdzeni CPU i ile miejsca na dysku chcesz przekazać (64GB lub więcej to rozsądne minimum).
3. Wybierz nazwę użytkownika i hasło dla Windows. Zostaw je puste, a otrzymasz `docker` / `admin`.
4. Poczekaj na pobranie. 10-15 minut to norma, a postęp możesz śledzić w przeglądarce pod adresem `http://127.0.0.1:8006`. Przed otwarciem konsoli przeglądarka poprosi o tę samą nazwę użytkownika i hasło.

![Pulpit Windows z otwartym programem Outlook, uruchomiony w oknie na Omarchy](images/windows-vm.webp)

## Używanie

Po zainstalowaniu uruchom _Windows_ z menu Omarchy (`Super + Space`). To uruchamia VM, jeśli jeszcze nie działa, i łączy cię z nią na pełnym ekranie przez RDP, własny protokół zdalnego pulpitu Windows. Daj jej 15-30 sekund przy zimnym starcie.

Sesja obsługuje dźwięk, twój mikrofon i wspólny schowek, więc kopiowanie tekstu między Linux a Windows po prostu działa. Rozdzielczość dopasowuje się do twojego okna, a Omarchy przekazuje skalowanie twojego ekranu, więc na ekranie HiDPI nie jest to rozmyty bałagan.

Kiedy zamkniesz okno, VM wyłącza się automatycznie. Jeśli wolisz zostawić ją działającą, powiedzmy, że coś tam sobie w niej pracuje, uruchom ją zamiast tego poleceniem `omarchy windows vm launch --keep-alive`.

Pozostałe opcje sterowania znajdziesz pod tym samym poleceniem:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Udostępnianie plików

Katalog `~/Windows` w twoim katalogu domowym jest automatycznie udostępniany VM. Umieszczaj tam pliki, jeśli chcesz, aby były dostępne dla Windows. Własny dysk wirtualny VM znajduje się w `~/.windows`.

Windows nie może sięgnąć do niczego innego w twoim systemie plików, więc jesteś bezpieczny przed wszelkimi paskudztwami po stronie Windows. Nic w twojej sieci również nie może sięgnąć do Windows: jej porty odpowiadają tylko na localhost, a konsola internetowa na porcie 8006 prosi o nazwę użytkownika i hasło Windows, więc inne konto lokalne nie może sterować VM.

Oba katalogi mogą być dowiązaniami symbolicznymi do katalogów należących do ciebie, co jest przydatne, gdy chcesz trzymać dysk wirtualny na większym napędzie. Instalator mierzy wolne miejsce w systemie plików, który faktycznie zawiera `~/.windows`. Trzymaj oba jako oddzielne katalogi i nie umieszczaj jednego wewnątrz drugiego: usuwanie opróżnia katalog dysku i zachowuje ten udostępniony, a Omarchy odmawia usunięcia czegokolwiek, jeśli nie potrafi odróżnić tych dwóch.

## Licencjonowanie

Zainstalowana wersja to Windows 11 Pro, nieaktywowana. Będziesz potrzebować własnego klucza licencyjnego, aby korzystać z funkcji objętych ograniczeniami.

Jeśli ten komputer był dostarczony z Windows, klucz OEM nadal znajduje się w oprogramowaniu układowym, nawet po zainstalowaniu Omarchy. Wypisz go poleceniem `omarchy windows key`. Ten klucz jest powiązany z tą maszyną. Aktywuje Windows ponownie zainstalowany na tym sprzęcie, ale zwykle nie aktywuje VM.

## Zmiana lub usuwanie

Aby później zmienić przydział zasobów, uruchom `omarchy windows vm install` w terminalu, co przepisuje konfigurację VM na podstawie twoich odpowiedzi.

Plik Docker Compose VM znajduje się w `/var/lib/omarchy/windows/docker-compose.yml` i należy do użytkownika root, więc proces działający jako ty nie może go przepisać. Jeśli musisz edytować go ręcznie (na przykład aby zamontować urządzenie USB), edytuj go przy użyciu `sudo` i zobacz wszystkie opcje w [projekcie Dockur Windows](https://github.com/dockur/windows).

Aby pozbyć się tego wszystkiego, użyj _Remove > Windows_ z menu Omarchy. Spowoduje to usunięcie dysku VM w `~/.windows` oraz wszystkiego, co zainstalowano wewnątrz Windows, więc najpierw skopiuj z VM wszystko, czego potrzebujesz. Twój udostępniony katalog `~/Windows` pozostanie nietknięty.
