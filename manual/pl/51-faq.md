# FAQ

Krótkie odpowiedzi na pytania zadawane w pierwszych tygodniach, z linkiem do rozdziału, w którym znajdziesz pełny opis. Jeśli coś jest zepsute, a nie po prostu nie wiesz, jak to działa, zobacz [Rozwiązywanie problemów](50-troubleshooting.md).

## Pierwszy dzień

### Jak otworzyć menu lub uruchomić aplikację?

Naciśnij `Super + Space`. Otworzy to menu Omarchy, które pełni też funkcję programu uruchamiającego aplikacje: zacznij wpisywać nazwę aplikacji i naciśnij `Enter`. `Super + Alt + Space` pokazuje wszystkie aplikacje w formie siatki. Zobacz [okna i przestrzenie robocze](08-navigation.md).

### Jak zamknąć okno?

`Super + W`. Zobacz [okna i przestrzenie robocze](08-navigation.md), aby dowiedzieć się więcej o przenoszeniu, zmianie rozmiaru i reszcie.

### Jak zobaczyć wszystkie skróty klawiszowe?

`Super + K` pokazuje wszystkie najważniejsze bezpośrednio na ekranie. Pełny wykaz znajdziesz w rozdziale [skróty klawiszowe](10-hotkeys.md).

### Jak zainstalować aplikację?

Wybierz _Install > Package_ w menu Omarchy i wpisz jej nazwę. Jeśli jej tam nie ma, spróbuj _Install > AUR_. Zobacz [instalowanie i usuwanie oprogramowania](17-other-packages.md).

### Jak pozbyć się całego dodatkowego oprogramowania?

Jeśli nie chcesz programów takich jak Obsidian czy LibreOffice ani żadnych innych preinstalowanych rzeczy, możesz się ich bardzo łatwo pozbyć:

- **Jeden pakiet naraz:** uruchom _Remove > Package_, aby zobaczyć każdy zainstalowany pakiet. Wybierz te, które chcesz usunąć, za pomocą `Tab`, a następnie usuń wszystkie wybrane za pomocą `Return`.
- **Aplikacje webowe:** użyj _Remove > Web App_, aby usunąć dowolne preinstalowane aplikacje webowe, których nie chcesz.
- **Wszystko naraz:** uruchom _Remove > Preinstalls_, aby za jednym zamachem wymieść wszystkie preinstalowane dodatki (aplikacje webowe, TUI i opcjonalne aplikacje). Skróty klawiszowe, które je uruchamiały, znikną razem z nimi, więc zostanie Ci czysta karta powiązań klawiszy, którą możesz wypełnić własnymi w _Setup > Keyboard > Keybindings_.

### Jak cofnąć aktualizację, która poszła nie tak?

Uruchom system z powrotem z migawki, którą Omarchy wykonało przed aktualizacją. Zobacz [migawki systemu](48-system-snapshots.md).

### Jak zmienić hasło?

_Update > Password_ w menu Omarchy zmienia jednocześnie Twoje hasło logowania i hasło dysku. Zobacz [bezpieczeństwo](49-security.md#changing-your-passwords).

### Jak uruchomić Omarchy obok Windows?

Zobacz [dual boot z Windows](04-dual-boot-install.md). Aby zamiast tego uruchomić Windows wewnątrz Omarchy, zobacz [Windows VM](24-windows-vm.md).

## Klawiatura, zegar i region

### Jak przełączać się między układami klawiatury?

Wybierz układy, których chcesz używać, w _Setup > Keyboard > Keyboard Inputs_ w menu Omarchy, a następnie naciskaj `Super + I`, aby przechodzić między nimi, oraz `Super + Shift + I`, aby wracać. Górny pasek pokazuje Twój obecny układ, gdy masz ich więcej niż jeden, a możesz też kliknąć go, aby się przełączyć. Zobacz [Klawiatura, mysz, gładzik](35-keyboard-mouse-trackpad.md).

### Jak zmienić format zegara na 12-godzinny?

Kliknij prawym przyciskiem myszy zegar na górnym pasku, aby przechodzić między popularnymi formatami, w tym 12-godzinnymi. Możesz też ustawić format bezpośrednio:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Spowoduje to wyświetlenie niedziela 10:55 AM.

### Jak zmienić strefę czasową?

Uruchom _Setup > Region > Timezone_ w menu Omarchy i wybierz z listy. Jeśli strefa czasowa jest prawidłowa, ale sam zegar się rozsynchronizował, _Update > Time_ ponownie uruchomi dla Ciebie synchronizację czasu.

## Sieć i dyski

### Jak zmienić DNS, udostępnić Wi-Fi lub sprawdzić prędkość połączenia?

DNS znajdziesz w _Setup > Network > DNS_, _Setup > Network > QR Code_ pokazuje kod, który telefon może zeskanować, aby dołączyć do Twojej sieci Wi-Fi, a _Trigger > Speed Test > Network Speed Test_ mierzy Twoje połączenie. Zobacz [sieć](36-networking.md).

### Jak sprawdzić, jak szybki jest mój dysk?

_Trigger > Speed Test > Disk Speed Test_ mierzy na żywo prędkość odczytu i zapisu na Twoim dysku albo użyj `omarchy disk speedtest` w terminalu.

## Drukarki i wyświetlacze

### Jak dodać drukarkę?

Drukowanie jest skonfigurowane i działa od razu po instalacji, ale drukarki w sieci nie pojawiają się same, więc każdą dodajesz samodzielnie:

1. Otwórz _Print Settings_ z siatki aplikacji (`Super + Alt + Space`).
2. Wybierz _Add_ i poczekaj chwilę, aż wyszuka urządzenia. Drukarka podłączona przez USB oraz większość drukarek sieciowych zostaną znalezione za Ciebie.
3. Jeśli Twojej nie ma na liście, wybierz _Network Printer > Internet Printing Protocol (ipp)_ i wprowadź jej adres. Własny wyświetlacz drukarki lub jej strona internetowa powiedzą Ci, jaki on jest, zwykle coś w rodzaju `192.168.1.50` z kolejką `ipp/print`.
4. Wybierz _Forward_ i wybierz sterownik. Nowoczesna drukarka najlepiej działa na bezsterownikowym profilu _IPP Everywhere_, a starsza potrzebuje własnego sterownika danego modelu.

Kliknij drukarkę prawym przyciskiem myszy i wybierz _Set as Default_, aby określić, po którą Twoje aplikacje sięgną jako pierwszą, oraz _Properties_, aby ustawić rozmiar papieru, druk dwustronny i jakość.

Drukowanie do pliku PDF działa bez żadnej drukarki.

### Jak sprawić, aby głośniki i kamera internetowa działały na moim Apple Studio Display?

Można by pomyśleć, że wszystko powinno działać po prostu po podłączeniu przez USB-C, ale niestety tak nie jest. Rozwiązaniem, które znalazłem i które działa niezawodnie, jest użycie [kabla WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Wtedy głośniki i kamera internetowa działają jak marzenie.

Sterowanie jasnością wyświetlaczy Apple (zarówno Studio, jak i XDR) jest wbudowane i działa na zwykłych klawiszach jasności klawiatury. Zobacz [monitory](34-monitors.md#apple-displays).

## Pliki

### Jak zmienić miejsce zapisywania zrzutów ekranu lub nagrań ekranu?

Zapisane zrzuty ekranu trafiają domyślnie do `~/Pictures/Screenshots`. Aby użyć innego katalogu, dodaj to do pliku w `~/.config/uwsm/env.d/` (na przykład `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Możesz zrobić to samo dla nagrań ekranu, używając `OMARCHY_SCREENRECORD_DIR`.

Omasnap, narzędzie do zrzutów ekranu, tworzy swój katalog na zrzuty ekranu automatycznie. Katalog na nagrania ekranu utwórz samodzielnie, a następnie ponownie uruchom Omarchy, aby którakolwiek ze zmian zaczęła obowiązywać.
