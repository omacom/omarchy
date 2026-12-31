# FAQ

Krótkie odpowiedzi na pytania, które ludzie zadają w pierwszych tygodniach, wraz z linkiem do rozdziału, w którym znajdziesz całą historię. Jeśli coś jest zepsute, a nie tylko nieznane, zobacz [Rozwiązywanie problemów](50-troubleshooting.md).

## Pierwszy dzień

### Jak otworzyć menu lub uruchomić aplikację?

Naciśnij `Super + Space`. Otworzy to menu Omarchy, które jest też programem uruchamiającym aplikacje: zacznij wpisywać nazwę aplikacji i naciśnij `Enter`. `Super + Alt + Space` pokazuje wszystkie aplikacje jako siatkę. Zobacz [okna i przestrzenie robocze](08-navigation.md).

### Jak zamknąć okno?

`Super + W`. Zobacz [okna i przestrzenie robocze](08-navigation.md), aby dowiedzieć się o przenoszeniu, zmianie rozmiaru i całej reszcie.

### Jak zobaczyć wszystkie skróty klawiszowe?

`Super + K` pokazuje wszystkie główne skróty na ekranie. Zobacz [skróty klawiszowe](10-hotkeys.md), aby znaleźć pełne zestawienie.

### Jak zainstalować aplikację?

Wybierz _Install > Package_ w menu Omarchy i wpisz jej nazwę. Jeśli jej tam nie ma, spróbuj _Install > AUR_. Zobacz [instalowanie i usuwanie oprogramowania](17-other-packages.md).

### Jak pozbyć się całego dodatkowego oprogramowania?

Jeśli nie chcesz programów takich jak Obsidian czy LibreOffice ani żadnego innego preinstalowanego badziewia, możesz je bardzo łatwo usunąć:

- **Jeden pakiet naraz:** uruchom _Remove > Package_, aby zobaczyć każdy zainstalowany pakiet. Wybierz te, które chcesz usunąć, za pomocą `Tab`, a następnie usuń wszystkie wybrane za pomocą `Return`.
- **Aplikacje internetowe:** użyj _Remove > Web App_, aby usunąć dowolne preinstalowane aplikacje internetowe, których nie chcesz.
- **Wszystko naraz:** uruchom _Remove > Preinstalls_, aby za jednym razem wymieść wszystkie preinstalowane dodatki (aplikacje internetowe, TUI i opcjonalne aplikacje). Skróty klawiszowe, które je uruchamiały, znikną wraz z nimi, więc zostanie Ci czysta karta powiązań, którą możesz wypełnić własnymi w _Setup > Keyboard > Keybindings_.

### Jak cofnąć aktualizację, która poszła nie tak?

Uruchom ponownie system z migawki, którą Omarchy wykonało przed aktualizacją. Zobacz [migawki systemu](48-system-snapshots.md).

### Jak zmienić hasło?

_Update > Password_ w menu Omarchy zmienia razem Twoje hasło logowania i hasło dysku. Zobacz [bezpieczeństwo](49-security.md#changing-your-passwords).

### Jak uruchomić Omarchy obok Windows?

Zobacz [podwójny rozruch z Windows](04-dual-boot-install.md). Aby zamiast tego uruchomić Windows wewnątrz Omarchy, zobacz [Windows VM](24-windows-vm.md).

## Klawiatura, zegar i region

### Jak przełączać się między układami klawiatury?

Wybierz układy, których chcesz używać, w _Setup > Keyboard > Layouts_ w menu Omarchy, a następnie naciskaj `Super + I`, aby przechodzić przez nie po kolei, oraz `Super + Shift + I`, aby wracać. Górny pasek pokazuje Twój bieżący układ, gdy masz więcej niż jeden, i możesz też kliknąć go, aby się przełączyć. Zobacz [Klawiatura, mysz, gładzik](35-keyboard-mouse-trackpad.md).

### Jak zmienić format zegara na 12-godzinny?

Kliknij zegar na górnym pasku prawym przyciskiem myszy, aby przechodzić przez popularne formaty, w tym 12-godzinne. Możesz też ustawić format bezpośrednio:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Wyświetli się niedziela 10:55 AM.

### Jak zmienić strefę czasową?

Uruchom _Setup > Region > Timezone_ w menu Omarchy i wybierz z listy. Jeśli strefa czasowa jest właściwa, ale sam zegar się rozjechał, _Update > Time_ zrestartuje za Ciebie synchronizację czasu.

## Sieć i dyski

### Jak zmienić DNS, udostępnić Wi-Fi lub sprawdzić prędkość połączenia?

DNS znajduje się w _Setup > Network > DNS_, _Setup > Network > QR Code_ pokazuje kod, który telefon może zeskanować, aby dołączyć do Twojej sieci Wi-Fi, a _Trigger > Speed Test > Network_ mierzy Twoje połączenie. Zobacz [sieć](36-networking.md).

### Jak sprawdzić, jak szybki jest mój dysk?

_Trigger > Speed Test > Disk_ mierzy na żywo prędkość odczytu i zapisu na Twoim dysku albo `omarchy disk speedtest` z terminala.

## Drukarki i wyświetlacze

### Jak dodać drukarkę?

Drukowanie jest skonfigurowane i działa od razu po instalacji, ale drukarki w sieci nie pojawiają się same, więc każdą dodajesz samodzielnie:

1. Otwórz _Print Settings_ z siatki aplikacji (`Super + Alt + Space`).
2. Wybierz _Add_ i daj mu chwilę na wyszukanie. Drukarka podłączona przez USB i większość drukarek sieciowych zostaną znalezione za Ciebie.
3. Jeśli Twojej nie ma na liście, wybierz _Network Printer > Internet Printing Protocol (ipp)_ i wpisz jej adres. Własny wyświetlacz drukarki lub jej strona internetowa powiedzą Ci, jaki on jest, zwykle coś w rodzaju `192.168.1.50` z kolejką `ipp/print`.
4. Wybierz _Forward_ i wybierz sterownik. Nowoczesna drukarka działa najlepiej na bezsterownikowym profilu _IPP Everywhere_, a starsza potrzebuje własnego sterownika danego modelu.

Kliknij drukarkę prawym przyciskiem myszy i wybierz _Set as Default_, aby określić, po którą Twoje aplikacje sięgają w pierwszej kolejności, oraz _Properties_, aby ustawić rozmiar papieru, druk dwustronny i jakość.

Drukowanie do pliku PDF działa bez żadnej drukarki.

### Jak sprawić, by głośniki i kamera internetowa działały na moim Apple Studio Display?

Można by pomyśleć, że wszystko powinno działać po prostu po podłączeniu przez USB-C, ale niestety tak nie jest. Rozwiązaniem, które znalazłem i dzięki któremu działa to niezawodnie, jest użycie [kabla WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Wtedy głośniki i kamera internetowa działają bez zarzutu.

Sterowanie jasnością wyświetlaczy Apple (zarówno Studio, jak i XDR) jest wbudowane i działa na zwykłych klawiszach jasności klawiatury. Zobacz [monitory](34-monitors.md#apple-displays).

## Pliki

### Jak zmienić miejsce zapisywania zrzutów ekranu lub nagrań ekranu?

Zapisane zrzuty ekranu trafiają domyślnie do `~/Pictures/Screenshots`. Aby użyć innego katalogu, dodaj to do pliku w `~/.config/uwsm/env.d/` (na przykład `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

To samo możesz zrobić dla nagrań ekranu, używając `OMARCHY_SCREENRECORD_DIR`.

Omasnap, narzędzie do zrzutów ekranu, tworzy swój katalog zrzutów ekranu automatycznie. Katalog nagrań ekranu utwórz samodzielnie, a następnie zrestartuj Omarchy, aby którakolwiek ze zmian zaczęła obowiązywać.
