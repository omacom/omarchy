# Wsparcie dla Maców

Omarchy działa na obu rodzajach Maców, ale obie instalacje mają ze sobą niewiele wspólnego:

- **[Maki z Apple Silicon](#omarchy-for-apple-silicon)** (M1, M2, M3 i MacBook Neo) instaluje się z macOS, a Omarchy działa obok macOS.
- **[Maki z Intelem](#intel-macs)** instaluje się z pendrive'a USB jak na PC, a Omarchy zastępuje macOS.

Dostałeś powiadomienie o Omarchy Mac? Przejdź do [Przejście z Omarchy Mac](#coming-from-omarchy-mac).

## Omarchy dla Apple Silicon

Omarchy dla Apple Silicon to oficjalne rozwiązanie Omacom. Instaluje się obok macOS, a przy uruchomieniu Maca wybierasz między nimi.

Działa na tych Macach:

| Mac | Chipy |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

Maki z M4 i nowsze nie są jeszcze obsługiwane. Obsługa M4 jest testowana na kanale edge i pojawi się jako następna. Instalator sprawdza Maca, zanim cokolwiek zmieni.

Na dowolnym Maku z Apple Silicon, w tym z M4 i nowszym, możesz uruchomić Omarchy w maszynie wirtualnej za pomocą [Try Omarchy](https://github.com/omacom/try-omarchy).

### Czego potrzebujesz

- macOS 15 Sequoia lub nowszego oraz konta administratora
- Wolnego miejsca na dysku dla Omarchy. Instalator proponuje rozmiar i pozwala go zmienić.
- Kopii zapasowej Maca, zasilania i połączenia z internetem. Instalacja pobiera kilka gigabajtów.

### Instalacja

Instalujesz z macOS. macOS zostaje na dysku i nie jest potrzebny żaden dysk USB.

1. Pobierz Omarchy Installer. Zainstaluj go za pomocą [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   Albo pobierz go z [omarchy.org](https://omarchy.org/#install) i otwórz.

2. Uruchom instalator. Sprawdzi Maca, pokaże plan i zrobi miejsce dla Omarchy, zmniejszając partycję macOS.
3. Gdy pierwszy etap się zakończy, dokończ konfigurację w macOS Recovery, zgodnie z instrukcjami instalatora: wyłącz komputer, przytrzymaj przycisk zasilania, aż pojawi się „Loading startup options”, wybierz Omarchy i wykonaj kolejne kroki.
4. Przy pierwszym uruchomieniu wybierz hasło, które szyfruje dysk Omarchy. Nie ma klucza odzyskiwania: jeśli zapomnisz hasła, plików Omarchy nie da się odzyskać.

### Przełączanie się między Omarchy a macOS

Wyłącz komputer, a potem przytrzymaj przycisk zasilania, aż pojawią się opcje uruchamiania, i wybierz jeden z systemów.

### Warto wiedzieć

- Na MacBookach z M1 i M2 wybudzisz komputer ze snu, otwierając pokrywę lub naciskając przycisk zasilania.
- Nowe instalacje zaczynają na [kanale](47-updates.md#four-channels) edge. Istnieje kanał stable, tak jak na każdej innej maszynie z Omarchy: przełączysz go w menu Omarchy w _Update > Channel_.
- Hibernacja i Secure Boot nie są dostępne na Macach z Apple Silicon.
- Pytania lub problemy: pytaj na [Discordzie](https://discord.gg/tXFUdasqhY).

[README instalatora](https://github.com/omacom/omarchy-mac-installer#readme) opisuje kanały wydań, aktualizowanie instalatora i usuwanie Omarchy.

## Maki z Intelem

W prostym teście MacBook Pro z 2019 roku zyskał 36% wydajności tylko dzięki zainstalowaniu Omarchy.

![Ten sam zestaw testów kończy się w 396 sekund na macOS i 253 sekundy na Omarchy](images/macbook-omarchy.webp)

Na Maku z Intelem Omarchy musi być **jedynym** zainstalowanym systemem operacyjnym. Podczas instalacji dysk jest czyszczony, a macOS nie będzie już się uruchamiał. Jeśli chcesz, nadal możesz później przywrócić macOS przez Internet Recovery.

### Instalacja na Maku z Intelem

Najpierw przeczytaj [Instalacja Omarchy](02-getting-started.md) i przygotuj pendrive'a USB z obrazem ISO x86. Potem są dwie części specyficzne dla Maców: pozwolenie Makowi na uruchomienie z USB i uruchomienie z pendrive'a.

#### 1. Wyłącz Secure Boot

Secure Boot Apple musi być wyłączone, aby uruchomić zarówno pendrive'a USB, jak i samo Omarchy:

1. Wyłącz Maca.
2. Włącz go i _natychmiast_ naciśnij i przytrzymaj `Cmd + R`, aż zobaczysz ekran ładowania.
3. Wybierz użytkownika i wprowadź hasło, jeśli pojawi się taki monit.
4. Gdy znajdziesz się na ekranie odzyskiwania, wybierz z paska menu _Utilities > Startup Security Utility_.
5. Wprowadź hasło, gdy pojawi się monit o uwierzytelnienie.
6. Wybierz **No Security** spośród opcji Secure Boot.
7. Wybierz **Allow booting from external or removable media** spośród opcji External Boot.

#### 2. Rozpocznij instalację

1. Włóż pendrive'a USB.
2. Uruchom ponownie Maca i _natychmiast_ naciśnij i przytrzymaj `Option`, aż zobaczysz ekran urządzeń rozruchowych.
3. Wybierz pomarańczowe urządzenie EFI Boot.
4. Kontynuuj [instalację jak zwykle](02-getting-started.md).

Instalator wykrywa sprzęt Maca i automatycznie stosuje potrzebne poprawki:

- Sterowniki i firmware Broadcom Wi-Fi.
- Sterownik kamery FaceTime HD na maszynach z Broadcom 1570. Jej firmware jest pobierane od Apple, gdy Mac jest online, ponieważ instalator działa offline.
- Sterownik klawiatury SPI na modelach MacBooków, które go potrzebują, oraz poprawkę usypiania NVMe dla tych samych modeli.

### Które Maki z Intelem działają i jak dobrze

To, co działa, zależy głównie od tego, jaki chip zabezpieczający Apple ma Mac.

| Mac | Model | Chip | Czego się spodziewać |
| --- | --- | --- | --- |
| MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) | A1706 | T1 | Touch Bar i dźwięk nie działają |
| MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) | A1708 | T1 | Touch Bar i dźwięk nie działają |
| MacBook Pro 15-inch (2016) | A1707 | T1 | Touch Bar i dźwięk nie działają |
| iMac (Retina 5K, 27-inch, 2017) | A1419 | Brak | Zobacz [poniżej](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Konfiguruje się automatycznie |
| MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) | A1989 | T2 | Konfiguruje się automatycznie |
| MacBook Pro 15-inch (2018) | A1990 | T2 | Konfiguruje się automatycznie |
| MacBook Air (Retina, 13-inch, 2018) | A1932 | T2 | Konfiguruje się automatycznie |
| Mac mini (2018) | A1998 | T2 | Konfiguruje się automatycznie |
| MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) | A2159 | T2 | Konfiguruje się automatycznie |
| MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) | A2178 | T2 | Konfiguruje się automatycznie |
| MacBook Pro 15-inch (2019) | A1990 | T2 | Konfiguruje się automatycznie |
| iMac (Retina 5K, 27-inch, 2020) | A2115 (iMac20,1 and iMac20,2) | T2 | Konfiguruje się automatycznie |
| MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) | A2265 | T2 | Konfiguruje się automatycznie |
| MacBook Pro 15-inch (2020) | A1990 | T2 | Konfiguruje się automatycznie |

Chip T1 był używany tylko w modelach MacBook Pro pierwszej generacji z Touch Bar, z końca 2016 roku. Chip T2 pojawił się w 2017 roku i przetrwał aż do przejścia na Apple Silicon w 2020 roku.

Na modelach z T2 instalator automatycznie konfiguruje poprawione jądro `linux-t2`, konfigurację dźwięku T2, firmware Broadcom Wi-Fi/Bluetooth od Apple oraz sterowanie wentylatorami przez `t2fanrd`. Touch Bar działa na wbudowanej w jądro obsłudze w stylu Boot Camp.

Społeczność stale pracuje nad pozostałymi brakami, więc jeśli któryś z nich jest dla Ciebie problemem, dołącz do #omarchy-on-other na [Discordzie](https://discord.gg/tXFUdasqhY) i sprawdź, czy istnieje aktualna poprawka.

#### iMac Retina 5K (2017)

27-calowy iMac z 2017 roku nie ma chipa T2, więc instalator konfiguruje go jak inne Maki z Intelem. Ma te znane problemy:

- Wyświetlacz nie działa w natywnej rozdzielczości 5120×2880: panel składa się z dwóch płytek, a standardowy sterownik podświetla tylko jedną.
- Dźwięk nie działa.
- Sterowanie jasnością nie ma żadnego efektu.
- Sen zawiesza maszynę i tylko cykl zasilania ją przywraca.

Patcher społeczności dla tego modelu naprawia wyświetlacz, dźwięk i jasność: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### Kamera FaceTime HD

Oto dwie rzeczy, które warto wiedzieć o wbudowanej kamerze na Macach z Intelem:

**Działa dopiero, gdy Mac był online.** Firmware kamery jest pobierane od Apple. Pobieranie zaczyna się przy uruchomieniu i jest ponawiane co 15 minut, dopóki problemem jest sieć; jeśli plik Apple się zmienił, pobieranie się zatrzymuje i czeka na aktualizację Omarchy. Jeśli kamera się nie pojawia:

| Command | What it does |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Mówi, dlaczego pobieranie się nie powiodło |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Ponownie próbuje pobrać |

Jeśli pobieranie się zakończyło, ale kamery nadal nie ma, uruchom ponownie komputer, aby załadować sterownik.

**Zamykaj aplikacje kamery, zanim zahibernujesz.** Sterownik kamery zawiesza maszynę, jeśli jest załadowany, gdy Mac hibernuje, więc Omarchy najpierw go rozładowuje, a nie da się go rozładować, gdy aplikacja ma otwartą kamerę. W takim przypadku hibernacja jest anulowana powiadomieniem wskazującym aplikację: zamknij ją i zahibernuj ponownie. Dotyczy to też automatycznej hibernacji przy krytycznym poziomie baterii oraz suspend-then-hibernate, które jest odrzucane, zanim komputer się uśpi. Zwykłe usypianie jest odrzucane przez sam sterownik, gdy kamera jest otwarta, bez powiadomienia.

## Przejście z Omarchy Mac

Omarchy Mac, wcześniejsze Omarchy dla Maców z Apple Silicon, jest teraz częścią Omarchy dla Apple Silicon, a każdy Mac, na którym działało, jest obsługiwany. Twoja obecna instalacja nadal działa, a jej pakiety systemowe nadal się aktualizują, ale nie otrzymuje już aktualizacji Omarchy.

Nie ma terminu ani aktualizacji w miejscu: robisz kopię zapasową, usuwasz starą instalację, instalujesz na świeżo i przywracasz. Kroki od 2 do 5 dzieją się w macOS, więc otwórz tę stronę na telefonie, zanim uruchomisz ponownie komputer.

1. **Zrób kopię zapasową z Omarchy, poza Makiem.** Usunięcie starej instalacji ją wymazuje, a macOS nie odczyta dysku Omarchy. Skopiuj folder domowy na dysk zewnętrzny lub inny komputer, w tym klucze SSH i GPG, profile przeglądarek i niewypchniętą pracę. Zapisz listę pakietów za pomocą `pacman -Qqe > ~/packages.txt`. Zrób też kopię zapasową macOS, ponieważ zarówno usuwanie, jak i instalowanie zmieniają rozmiar jego dysku.
2. **Uruchom Maca w macOS.** Wyłącz go, przytrzymaj przycisk zasilania, aż pojawią się opcje uruchamiania, i wybierz macOS.
3. **Zainstaluj Omarchy Installer** tak, jak pokazano w [Instalacja](#installing).
4. **Usuń starą instalację.** Otwórz Omarchy Installer i wybierz _Installation > Remove Omarchy_. Pokaże, co usunie, i zwróci miejsce do macOS. Jeśli nie rozpozna Twojej instalacji, zatrzyma się bez zmieniania dysku. Poproś o pomoc na [Discordzie](https://discord.gg/tXFUdasqhY), zamiast usuwać partycje ręcznie, co może wymazać macOS.
5. **Zainstaluj Omarchy dla Apple Silicon** za pomocą instalatora.
6. **Przywróć pliki.** Przywracaj ustawienia po kawałku, zamiast kopiować całe `~/.config` na nowe wartości domyślne, ponieważ stare ustawienia mogą je nadpisać.
