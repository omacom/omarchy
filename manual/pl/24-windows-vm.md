# Windows VM

Gdy jest program dla Windows, który absolutnie musisz mieć, jak Microsoft Office, możesz uruchomić Windows 11 w maszynie wirtualnej (VM) bezpośrednio na swoim pulpicie Omarchy. Jest przeznaczona do zwykłych aplikacji: nie ma GPU passthrough, więc nie nadaje się do gier ani do montażu wideo. Jest dostępna tylko na maszynach x86_64.

## Instalowanie

Zanim zaczniesz, sprawdź dwie rzeczy:

- **Wirtualizacja.** Twoja maszyna potrzebuje KVM, wirtualizacji wbudowanej w Linux, którą obsługuje większość maszyn. Czasem jest wyłączona w BIOS, a instalator poinformuje cię, jeśli tak jest w twoim przypadku.
- **Miejsce na dysku.** Potrzebujesz tyle, ile dasz Windows, plus około 10GB na sam obraz.

Następnie:

1. Wybierz _Install > Windows_ z menu Omarchy (`Super + Space`).
2. Odpowiedz, ile RAM, ile rdzeni CPU i ile miejsca na dysku chcesz przekazać (64GB lub więcej to rozsądne minimum).
3. Wybierz nazwę użytkownika i hasło dla Windows. Zostaw je puste, a otrzymasz `docker` / `admin`.
4. Poczekaj na pobranie. 10-15 minut to norma, a postęp możesz śledzić w przeglądarce pod adresem `http://127.0.0.1:8006`. Przeglądarka poprosi o tę samą nazwę użytkownika i hasło przed otwarciem konsoli.

![Pulpit Windows z otwartym programem Outlook, działający w oknie w Omarchy](images/windows-vm.webp)

## Używanie

Po zainstalowaniu uruchom _Windows_ z menu Omarchy (`Super + Space`). To uruchamia VM, jeśli jeszcze nie działa, i łączy cię z nią na pełnym ekranie przez RDP, własny protokół zdalnego pulpitu Windows. Daj jej 15-30 sekund przy zimnym starcie.

Sesja przenosi dźwięk, twój mikrofon i współdzielony schowek, więc kopiowanie tekstu między Linux a Windows po prostu działa. Rozdzielczość podąża za twoim oknem, a Omarchy przekazuje skalowanie ekranu, więc na ekranie HiDPI nie ma rozmytego bałaganu.

Gdy zamkniesz okno, VM wyłącza się automatycznie. Jeśli wolisz zostawić ją działającą, powiedzmy, że coś tam w środku pracuje, uruchom ją zamiast tego poleceniem `omarchy windows vm launch --keep-alive`.

Pozostałe operacje są dostępne w tym samym poleceniu:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Udostępnianie plików

Katalog `~/Windows` w twoim katalogu domowym jest automatycznie udostępniany VM. Umieszczaj tam pliki, jeśli chcesz, aby były dostępne dla Windows. Własny dysk wirtualny VM znajduje się w `~/.windows`.

Windows nie może sięgnąć po nic innego w twoim systemie plików, więc jesteś bezpieczny przed wszystkim paskudnym po stronie Windows. Nic w twojej sieci też nie może sięgnąć do Windows: jego porty odpowiadają tylko na localhost, a konsola internetowa na porcie 8006 prosi o nazwę użytkownika i hasło Windows, więc inne konto lokalne nie może sterować VM.

Oba foldery mogą być dowiązaniami symbolicznymi do katalogów, których jesteś właścicielem, co jest przydatne, gdy chcesz mieć dysk wirtualny na większym dysku. Instalator mierzy wolne miejsce w systemie plików, który faktycznie przechowuje `~/.windows`. Trzymaj te dwa jako osobne katalogi i nie umieszczaj jednego wewnątrz drugiego: usuwanie opróżnia katalog dysku i zachowuje ten współdzielony, a Omarchy odmawia usunięcia czegokolwiek, jeśli nie potrafi ich rozróżnić.

## Licencjonowanie

Zainstalowana wersja to Windows 11 Pro, nieaktywowana. Będziesz potrzebować własnego klucza licencyjnego, aby używać funkcji objętych ograniczeniami.

Jeśli ten komputer był dostarczony z Windows, klucz OEM nadal jest w firmware nawet po zainstalowaniu Omarchy. Wyświetl go poleceniem `omarchy windows key`. Ten klucz jest powiązany z tą maszyną. Aktywuje Windows ponownie zainstalowanego na tym sprzęcie, ale zwykle nie aktywuje VM.

## Zmiana lub usuwanie

Aby później zmienić przydział zasobów, uruchom `omarchy windows vm install` w terminalu, co przepisuje konfigurację VM na podstawie twoich odpowiedzi.

Plik Docker Compose VM znajduje się w `/var/lib/omarchy/windows/docker-compose.yml` i jest własnością root, więc proces działający jako ty nie może go przepisać. Jeśli musisz edytować go ręcznie (na przykład aby zamontować urządzenie USB), edytuj go przy użyciu `sudo` i zobacz wszystkie opcje w [projekcie Dockur Windows](https://github.com/dockur/windows).

Aby pozbyć się całości, użyj _Remove > Windows_ z menu Omarchy. To usuwa dysk VM w `~/.windows` i wszystko zainstalowane wewnątrz Windows, więc najpierw skopiuj z VM wszystko, czego potrzebujesz. Twój współdzielony folder `~/Windows` pozostaje nietknięty.
