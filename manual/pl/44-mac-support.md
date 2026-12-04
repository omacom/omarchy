# Wsparcie dla komputerów Mac

## Omarchy dla Apple Silicon

Omarchy dla Apple Silicon to oficjalne rozwiązanie Omacom, wydane po raz pierwszy wraz z Omarchy 4.5. Instaluje się obok macOS, a przy uruchamianiu Maca wybierasz jeden z tych dwóch systemów.

Dostałeś powiadomienie o Omarchy Mac? Przejdź do [Przejście z Omarchy Mac](#coming-from-omarchy-mac).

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

Maki z M4 i nowsze nie są jeszcze obsługiwane. Obsługa M4 jest testowana w kanale edge i pojawi się jako następna. Instalator sprawdzi Twojego Maca, zanim cokolwiek zmieni.

Na każdym Macu z Apple Silicon, w tym z M4 i nowszym, możesz uruchomić Omarchy w maszynie wirtualnej za pomocą [Try Omarchy](https://github.com/omacom/try-omarchy).

### Czego potrzebujesz

- macOS 15 Sequoia lub nowszego oraz konta administratora
- Wolnego miejsca na dysku dla Omarchy. Instalator proponuje rozmiar i pozwala go zmienić.
- Kopii zapasowej Maca, zasilania i połączenia z internetem. Instalacja pobiera kilka gigabajtów.

### Instalowanie

Instalujesz z poziomu macOS. Zainstaluj Omarchy Installer za pomocą [Homebrew](https://brew.sh):

```sh
brew install omacom/mac/omarchy
```

Albo pobierz Omarchy Installer z [omarchy.org](https://omarchy.org/#install) i otwórz go.

Instalator sprawdzi Twojego Maca, pokaże Ci plan i zrobi miejsce dla Omarchy, zmniejszając partycję macOS. macOS zostaje na dysku i nie jest potrzebny żaden dysk USB. Po zakończeniu pierwszego etapu przeprowadzi Cię przez dokończenie konfiguracji w macOS Recovery: wyłącz komputer, przytrzymaj przycisk zasilania, aż pojawi się "Loading startup options", wybierz Omarchy i postępuj zgodnie z instrukcjami.

Przy pierwszym uruchomieniu Omarchy poprosi o hasło, które szyfruje jego dysk. Nie ma klucza odzyskiwania: jeśli zapomnisz hasła, Twoich plików Omarchy nie da się odzyskać.

Aby później przełączać się między Omarchy a macOS, wyłącz komputer, a następnie przytrzymaj przycisk zasilania, aż pojawią się opcje uruchamiania, i wybierz jeden z systemów.

### Przejście z Omarchy Mac

Omarchy Mac jest teraz częścią Omarchy dla Apple Silicon, a każdy Mac, na którym działało, jest obsługiwany. Twoja obecna instalacja nadal działa, a jej pakiety systemowe nadal się aktualizują, ale nie będzie już otrzymywać aktualizacji Omarchy. Nie ma terminu ani aktualizacji w miejscu: robisz kopię zapasową, usuwasz starą instalację, instalujesz od nowa i przywracasz dane. Kroki od 2 do 5 odbywają się w macOS, więc otwórz tę stronę na telefonie, zanim uruchomisz komputer ponownie.

1. **Wykonaj kopię zapasową z Omarchy, poza Makiem.** Usunięcie starej instalacji ją wymaże, a macOS nie potrafi odczytać dysku Omarchy. Skopiuj swój katalog domowy na dysk zewnętrzny lub inny komputer, w tym klucze SSH i GPG, profile przeglądarki oraz niewypchniętą pracę. Zapisz listę pakietów za pomocą `pacman -Qqe > ~/packages.txt`. Wykonaj też kopię zapasową macOS, ponieważ zarówno usuwanie, jak i instalowanie zmieniają rozmiar jego dysku.
2. **Uruchom Maca w macOS.** Wyłącz komputer, przytrzymaj przycisk zasilania, aż pojawią się opcje uruchamiania, i wybierz macOS.
3. **Zainstaluj Omarchy Installer** tak, jak pokazano w sekcji [Instalowanie](#installing).
4. **Usuń starą instalację.** Otwórz Omarchy Installer i wybierz Installation > Remove Omarchy. Pokaże, co usunie, i zwróci miejsce do macOS. Jeśli nie rozpozna Twojej instalacji, zatrzyma się bez zmieniania dysku. Poproś o pomoc na [Discord](https://discord.gg/tXFUdasqhY), zamiast ręcznie usuwać partycje, co może wymazać macOS.
5. **Zainstaluj Omarchy dla Apple Silicon** za pomocą instalatora.
6. **Przywróć swoje pliki.** Przywracaj ustawienia po kawałku, zamiast kopiować całe `~/.config` na nowe ustawienia domyślne, ponieważ stare ustawienia mogą je nadpisać.

### Warto wiedzieć

- Na MacBookach z M1 i M2 wybudzaj ze snu, otwierając pokrywę lub naciskając przycisk zasilania.
- Pytania lub problemy: pytaj na naszym [Discord](https://discord.gg/tXFUdasqhY).

[README instalatora](https://github.com/omacom/omarchy-mac-installer#readme) opisuje kanały wydań, aktualizowanie instalatora i usuwanie Omarchy.

## Maki z procesorami Intel

W prostym teście udało nam się uzyskać 36% wzrost wydajności na MacBooku Pro z 2019 roku już samą instalacją Omarchy.

 ![macbook-omarchy](images/macbook-omarchy.webp)

### Instalowanie Omarchy na Macu

Omarchy obsługuje na razie wyłącznie bycie **jedynym** zainstalowanym systemem operacyjnym. Podczas instalacji dysk zostanie wymazany, a MacOS nie będzie już możliwy do uruchomienia.

Nadal możesz go później przywrócić za pomocą Internet Recovery, jeśli będziesz chcieć.

Na potrzeby tej części przyjmiemy, że zapoznałeś się już z sekcją [Pierwsze kroki](02-getting-started.md) i masz gotowy dysk USB. Jeśli nie, zrób to teraz.

#### Wyłącz Secure Boot

Aby uruchomić rozruchowy dysk USB, a także system operacyjny, konieczne jest wyłączenie Secure Boot firmy Apple. Aby to zrobić, wykonaj następujące czynności:

1. Wyłącz Maca
2. Włącz go i _natychmiast_ naciśnij i przytrzymaj Command-R, aż zobaczysz pojawiający się ekran ładowania
3. Wybierz swojego użytkownika i wprowadź hasło, jeśli zostaniesz o to poproszony
4. Gdy znajdziesz się na ekranie odzyskiwania, wybierz z paska menu **Utilities > Startup Security Utility**
5. Wprowadź hasło, gdy zostaniesz poproszony o uwierzytelnienie
6. Wybierz "No Security" spośród opcji Secure Boot
7. Wybierz "Allow booting from external or removable media" spośród opcji External Boot

#### Rozpocznij instalację

1. Włóż dysk USB
2. Uruchom Maca ponownie i _natychmiast_ naciśnij i przytrzymaj Option, aż zobaczysz ekran urządzeń rozruchowych
3. Wybierz pomarańczowe urządzenie EFI Boot
4. Kontynuuj [instalację jak zwykle](02-getting-started.md)

Instalator wykrywa sprzęt Maca i automatycznie stosuje potrzebne poprawki: sterowniki i firmware Wi-Fi Broadcom, sterownik kamery FaceTime HD na maszynach z Broadcom 1570 (jego firmware jest pobierane od Apple, gdy Mac jest online, ponieważ instalator działa offline), sterownik klawiatury SPI na modelach MacBooków, które go potrzebują, oraz poprawkę dotyczącą wstrzymywania NVMe dla tych samych modeli.

### Znane ograniczenia

Członkowie społeczności nieustannie pracują nad rozwiązaniami tych wyzwań, więc jeśli są one dla Ciebie problematyczne, dołącz do kanału #omarchy-on-other na naszym [Discord](https://discord.gg/tXFUdasqhY) i sprawdź, czy są jakieś aktualne sposoby ich rozwiązania.

#### Kamera FaceTime HD

Sterownik kamery zawiesza maszynę, jeśli jest załadowany, gdy Mac przechodzi w hibernację, więc jest wcześniej rozładowywany. Nie można go rozładować, gdy aplikacja ma otwartą kamerę, więc hibernacja jest anulowana powiadomieniem wskazującym aplikację z nazwy: zamknij ją i ponów hibernację. Dotyczy to też automatycznej hibernacji przy krytycznym poziomie baterii oraz suspend-then-hibernate, które jest odrzucane, zanim nastąpi wstrzymanie. Zwykłe wstrzymanie jest odrzucane przez sam sterownik, gdy kamera jest otwarta, bez powiadomienia.

Firmware kamery jest pobierane od Apple, więc kamera działa dopiero, gdy Mac był online. Pobieranie zaczyna się przy uruchomieniu i jest ponawiane co 15 minut, dopóki problemem jest sieć; jeśli plik Apple się zmienił, zatrzymuje się i czeka na aktualizację Omarchy. Jeśli kamera się nie pojawia, `journalctl -u facetimehd-firmware-fetcher` mówi dlaczego, `sudo systemctl restart facetimehd-firmware-fetcher` próbuje ponownie, a ponowne uruchomienie ładuje sterownik, jeśli pobieranie się zakończyło, a kamery nadal nie ma.

#### Urządzenia z chipem T1

Chip Apple T1 został wprowadzony pod koniec 2016 roku i był używany wyłącznie w modelach MacBook Pro pierwszej generacji z Touch Bar.
- MacBook Pro 13-calowy (2016, dwa porty Thunderbolt 3) – Model: A1706
- MacBook Pro 13-calowy (2016, cztery porty Thunderbolt 3) – Model: A1708
- MacBook Pro 15-calowy (2016) – Model: A1707

#### Znane problemy

- Touch Bar nie działa
- Dźwięk nie działa

#### Urządzenia z chipem T2

Chip zabezpieczający Apple T2 został wprowadzony w 2017 roku. Chip T2 został wycofany wraz z przejściem na Apple silicon (chipy z serii M), które rozpoczęło się w 2020 roku.

- iMac Pro (2017) – Model: A1862
- MacBook Pro 13-calowy (2018, cztery porty Thunderbolt 3) – Model: A1989
- MacBook Pro 15-calowy (2018) – Model: A1990
- MacBook Air (Retina, 13-calowy, 2018) – Model: A1932
- Mac mini (2018) – Model: A1998
- MacBook Pro 13-calowy (2019, dwa porty Thunderbolt 3) – Model: A2159
- MacBook Pro 13-calowy (2019, cztery porty Thunderbolt 3) – Model: A2178
- MacBook Pro 15-calowy (2019) – Model: A1990
- iMac (Retina 5K, 27-calowy, 2020) – Model: A2115 (iMac20,1 i iMac20,2)
- MacBook Pro 13-calowy (2020, dwa porty Thunderbolt 3) – Model: A2265
- MacBook Pro 15-calowy (2020) – Model: A1990

Na tych modelach instalator automatycznie konfiguruje poprawione jądro `linux-t2`, konfigurację dźwięku T2, firmware Wi-Fi/Bluetooth Broadcom firmy Apple oraz sterowanie wentylatorem za pomocą `t2fanrd`. Touch Bar działa na wbudowanej w jądro obsłudze w stylu Boot Camp.

#### iMac Retina 5K (2017)

 iMac 27-calowy z 2017 roku nie ma chipa T2, więc instalator konfiguruje go tak jak pozostałe Maki z procesorami Intel.

- iMac (Retina 5K, 27-calowy, 2017) – Model: A1419

#### Znane problemy

- Ekran nie działa w natywnej rozdzielczości 5120×2880: panel składa się z dwóch kafelków, a standardowy sterownik podświetla tylko jeden
- Dźwięk nie działa
- Regulacja jasności nie ma żadnego efektu
- Sen zawiesza maszynę; odzyskać ją można tylko przez cykl zasilania

Społecznościowy patcher dla tego modelu naprawia ekran, dźwięk i jasność: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).
