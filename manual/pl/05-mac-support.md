# Wsparcie dla komputerów Mac

Omarchy działa na obu rodzajach Maców, ale obie instalacje mają ze sobą niewiele wspólnego:

- **[Komputery Mac z Apple Silicon](#omarchy-for-apple-silicon)** (M1, M2, M3 i MacBook Neo) instalujesz z macOS, a Omarchy mieszka obok macOS.
- **[Komputery Mac z procesorem Intel](#intel-macs)** instalujesz z pendrive'a USB jak na PC, a Omarchy zastępuje macOS.

Dostałeś powiadomienie o Omarchy Mac? Przejdź do [Przejście z Omarchy Mac](#coming-from-omarchy-mac).

## Omarchy dla Apple Silicon

Omarchy dla Apple Silicon to oficjalne rozwiązanie Omacom. Instaluje się obok macOS, a przy starcie Maca wybierasz między tymi dwoma systemami.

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

Maców z M4 i nowszych jeszcze nie obsługujemy. Obsługa M4 jest testowana na kanale edge i pojawi się jako następna. Instalator sprawdzi Twojego Maca, zanim cokolwiek zmieni.

Na każdym Macu z Apple Silicon, w tym z M4 i nowszych, możesz uruchomić Omarchy w maszynie wirtualnej za pomocą [Try Omarchy](https://github.com/omacom/try-omarchy).

### Czego potrzebujesz

- macOS 15 Sequoia lub nowszy oraz konto administratora
- Wolne miejsce na dysku dla Omarchy. Instalator sugeruje rozmiar i pozwala go zmienić.
- Kopia zapasowa Maca, zasilanie i połączenie z internetem. Instalacja pobiera kilka gigabajtów.

### Instalacja

Instalujesz z macOS. macOS zostaje na dysku i żaden dysk USB nie jest potrzebny.

1. Pobierz Omarchy Installer. Albo zainstaluj go za pomocą [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   Albo pobierz go z [omarchy.org](https://omarchy.org/#install) i otwórz.

2. Uruchom instalator. Sprawdzi on Twojego Maca, pokaże Ci plan i zrobi miejsce dla Omarchy, zmniejszając partycję macOS.
3. Gdy pierwszy etap się zakończy, dokończ konfigurację w macOS Recovery, tak jak poprowadzi Cię instalator: wyłącz komputer, przytrzymaj przycisk zasilania, aż pojawi się "Loading startup options", wybierz Omarchy i wykonaj kolejne kroki.
4. Przy pierwszym uruchomieniu wybierz hasło, które szyfruje dysk Omarchy. Nie ma klucza odzyskiwania: jeśli zapomnisz hasła, plików Omarchy nie da się odzyskać.

### Przełączanie się między Omarchy a macOS

Wyłącz komputer, a potem przytrzymaj przycisk zasilania, aż pojawią się opcje uruchamiania, i wybierz jeden z systemów.

### Warto wiedzieć

- Na MacBookach z M1 i M2 wybudzisz komputer ze snu, otwierając pokrywę lub naciskając przycisk zasilania.
- Nowe instalacje zaczynają na [kanale](47-updates.md#four-channels) edge. Jest kanał stable, tak jak na każdej innej maszynie z Omarchy: przełączysz go w _Update > Channel_ w menu Omarchy.
- Hibernacja i Secure Boot nie są dostępne na Macach z Apple Silicon.
- Pytania lub problemy: pytaj na [Discord](https://discord.gg/tXFUdasqhY).

[README instalatora](https://github.com/omacom/omarchy-mac-installer#readme) opisuje kanały wydań, aktualizowanie instalatora i usuwanie Omarchy.

## Komputery Mac z procesorem Intel

W prostym teście MacBook Pro z 2019 roku zyskał 36% wydajności tylko dzięki zainstalowaniu Omarchy.

![Ten sam zestaw testów kończy się w 396 sekund na macOS i 253 sekundy na Omarchy](images/macbook-omarchy.webp)

Na Macu z procesorem Intel Omarchy musi być **jedynym** zainstalowanym systemem operacyjnym. Podczas instalacji dysk zostanie wymazany, a macOS nie będzie się już uruchamiał. Jeśli zechcesz, nadal będziesz mógł później przywrócić macOS przez Internet Recovery.

### Instalacja na Macu z procesorem Intel

Najpierw przeczytaj [Instalowanie Omarchy](02-getting-started.md) i przygotuj pendrive USB z obrazem ISO x86. Potem zostają dwie części specyficzne dla Maca: pozwolenie Macowi na start z USB oraz uruchomienie z pendrive'a.

#### 1. Wyłącz Secure Boot

Secure Boot od Apple musi być wyłączone, żeby uruchomić zarówno pendrive USB, jak i samo Omarchy:

1. Wyłącz Maca.
2. Włącz go i _natychmiast_ naciśnij i przytrzymaj `Cmd + R`, aż zobaczysz ekran ładowania.
3. Wybierz swojego użytkownika i wpisz hasło, jeśli pojawi się prośba.
4. Gdy znajdziesz się na ekranie odzyskiwania, wybierz z paska menu _Utilities > Startup Security Utility_.
5. Wpisz hasło, gdy pojawi się prośba o uwierzytelnienie.
6. Wybierz **No Security** spośród opcji Secure Boot.
7. Wybierz **Allow booting from external or removable media** spośród opcji External Boot.

#### 2. Rozpocznij instalację

1. Włóż pendrive USB.
2. Uruchom Maca ponownie i _natychmiast_ naciśnij i przytrzymaj `Option`, aż zobaczysz ekran z urządzeniami startowymi.
3. Wybierz pomarańczowe urządzenie EFI Boot.
4. Kontynuuj [instalację jak zwykle](02-getting-started.md).

Instalator wykrywa sprzęt Maca i automatycznie stosuje potrzebne poprawki:

- Sterowniki i firmware Broadcom Wi-Fi.
- Sterownik kamery FaceTime HD na maszynach z Broadcom 1570. Jej firmware jest pobierane od Apple, gdy tylko Mac znajdzie się online, ponieważ instalator działa offline.
- Sterownik klawiatury SPI na modelach MacBooka, które go potrzebują, oraz poprawka usypiania NVMe dla tych samych modeli.

### Które Maki z procesorem Intel działają i jak dobrze

To, co działa, zależy głównie od tego, jaki układ zabezpieczający Apple ma dany Mac.

| Mac | Model | Chip | Czego się spodziewać |
| --- | --- | --- | --- |
| MacBook Pro 13-calowy (2011) | A1278 (MacBookPro8,1) | Brak | Konfiguruje się automatycznie |
| MacBook Pro 13-calowy (2016, dwa porty Thunderbolt 3) | A1706 | T1 | Touch Bar i dźwięk nie działają |
| MacBook Pro 13-calowy (2016, cztery porty Thunderbolt 3) | A1708 | T1 | Touch Bar i dźwięk nie działają |
| MacBook Pro 15-calowy (2016) | A1707 | T1 | Touch Bar i dźwięk nie działają |
| iMac (Retina 5K, 27-calowy, 2017) | A1419 | Brak | Zobacz [poniżej](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Konfiguruje się automatycznie |
| MacBook Pro 13-calowy (2018, cztery porty Thunderbolt 3) | A1989 | T2 | Konfiguruje się automatycznie |
| MacBook Pro 15-calowy (2018) | A1990 | T2 | Konfiguruje się automatycznie |
| MacBook Air (Retina, 13-calowy, 2018) | A1932 | T2 | Konfiguruje się automatycznie |
| Mac mini (2018) | A1998 | T2 | Konfiguruje się automatycznie |
| MacBook Pro 13-calowy (2019, dwa porty Thunderbolt 3) | A2159 | T2 | Konfiguruje się automatycznie |
| MacBook Pro 13-calowy (2019, cztery porty Thunderbolt 3) | A2178 | T2 | Konfiguruje się automatycznie |
| MacBook Pro 15-calowy (2019) | A1990 | T2 | Konfiguruje się automatycznie |
| iMac (Retina 5K, 27-calowy, 2020) | A2115 (iMac20,1 oraz iMac20,2) | T2 | Konfiguruje się automatycznie |
| MacBook Pro 13-calowy (2020, dwa porty Thunderbolt 3) | A2265 | T2 | Konfiguruje się automatycznie |
| MacBook Pro 15-calowy (2020) | A1990 | T2 | Konfiguruje się automatycznie |

Układ T1 był używany tylko w modelach MacBooka Pro z Touch Bar pierwszej generacji, z końca 2016 roku. Układ T2 pojawił się w 2017 roku i przetrwał aż do przejścia na Apple Silicon w 2020 roku.

Na modelach z T2 instalator automatycznie konfiguruje załatane jądro `linux-t2`, konfigurację dźwięku T2, firmware Broadcom Wi-Fi/Bluetooth od Apple oraz sterowanie wentylatorami przez `t2fanrd`. Touch Bar działa na wbudowanej w jądro obsłudze w stylu Boot Camp.

Społeczność stale pracuje nad pozostałymi brakami, więc jeśli któryś z nich jest dla Ciebie problemem, dołącz do #omarchy-on-other na [Discord](https://discord.gg/tXFUdasqhY) i zobacz, czy istnieje aktualna poprawka.

#### iMac Retina 5K (2017)

27-calowy iMac z 2017 roku nie ma układu T2, więc instalator konfiguruje go jak inne Maki z procesorem Intel. Ma następujące znane problemy:

- Wyświetlacz nie działa w natywnej rozdzielczości 5120×2880: panel składa się z dwóch części, a standardowy sterownik uruchamia tylko jedną z nich.
- Dźwięk nie działa.
- Regulacja jasności nie ma żadnego efektu.
- Uśpienie zawiesza komputer, a odzyskać go można tylko przez wyłączenie i ponowne włączenie zasilania.

Społecznościowy patcher dla tego modelu naprawia wyświetlacz, dźwięk i jasność: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### Kamera FaceTime HD

Dwie rzeczy, które warto wiedzieć o wbudowanej kamerze na Makach z procesorem Intel:

**Działa dopiero po tym, jak Mac był online.** Firmware kamery jest pobierane od Apple. Pobieranie zaczyna się przy uruchomieniu i jest ponawiane co 15 minut, dopóki problemem jest sieć; jeśli plik od Apple się zmienił, pobieranie się zatrzymuje i czeka na aktualizację Omarchy. Jeśli kamera się nie pojawia:

| Polecenie | Co robi |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Informuje, dlaczego pobieranie się nie powiodło |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Ponownie próbuje pobrać |

Jeśli pobieranie się zakończyło, a kamery nadal nie ma, uruchom komputer ponownie, żeby załadować sterownik.

**Zamknij aplikacje korzystające z kamery, zanim zahibernujesz komputer.** Sterownik kamery zawiesza komputer, jeśli jest załadowany w momencie hibernacji Maca, więc Omarchy najpierw go rozładowuje, a nie da się go rozładować, gdy jakaś aplikacja ma otwartą kamerę. W takim przypadku hibernacja jest anulowana powiadomieniem wskazującym tę aplikację: zamknij ją i zahibernuj ponownie. Dotyczy to także automatycznej hibernacji przy krytycznym poziomie baterii oraz suspend-then-hibernate, które jest odrzucane, zanim komputer się uśpi. Zwykłe uśpienie jest odrzucane przez sam sterownik, gdy kamera jest otwarta, bez powiadomienia.

## Przejście z Omarchy Mac

Omarchy Mac, wcześniejsze Omarchy dla Maców z Apple Silicon, jest teraz częścią Omarchy dla Apple Silicon, a każdy Mac, który je uruchamiał, jest obsługiwany. Twoja obecna instalacja nadal działa, a jej pakiety systemowe nadal się aktualizują, ale nie otrzymuje już aktualizacji Omarchy.

Nie ma żadnego terminu ani aktualizacji w miejscu: robisz kopię zapasową, usuwasz starą instalację, instalujesz na świeżo i przywracasz dane. Kroki od 2 do 5 odbywają się w macOS, więc otwórz tę stronę na telefonie, zanim uruchomisz komputer ponownie.

1. **Zrób kopię zapasową z Omarchy, poza Makiem.** Usunięcie starej instalacji ją wymaże, a macOS nie potrafi odczytać dysku Omarchy. Skopiuj swój folder domowy na dysk zewnętrzny lub inny komputer, wraz z kluczami SSH i GPG, profilami przeglądarki i niewypchniętą pracą. Zapisz listę pakietów poleceniem `pacman -Qqe > ~/packages.txt`. Zrób też kopię zapasową macOS, ponieważ zarówno usuwanie, jak i instalacja zmieniają rozmiar jego dysku.
2. **Uruchom Maca w macOS.** Wyłącz komputer, przytrzymaj przycisk zasilania, aż pojawią się opcje uruchamiania, i wybierz macOS.
3. **Zainstaluj Omarchy Installer** tak, jak pokazano w sekcji [Instalacja](#installing).
4. **Usuń starą instalację.** Otwórz Omarchy Installer i wybierz _Installation > Remove Omarchy_. Pokaże Ci, co usunie, i zwróci miejsce do macOS. Jeśli nie rozpozna Twojej instalacji, zatrzyma się bez zmieniania dysku. Poproś o pomoc na [Discord](https://discord.gg/tXFUdasqhY), zamiast usuwać partycje ręcznie, bo to może wymazać macOS.
5. **Zainstaluj Omarchy dla Apple Silicon** za pomocą instalatora.
6. **Przywróć swoje pliki.** Przywracaj ustawienia po kawałku, zamiast kopiować całe `~/.config` na nowe wartości domyślne, ponieważ stare ustawienia mogą je nadpisać.
