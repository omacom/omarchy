# FAQ

Krótkie odpowiedzi na pytania, które ludzie zadają w pierwszych tygodniach, z linkiem do rozdziału, w którym znajdziesz całą historię. Jeśli coś jest zepsute, a nie tylko nieznane, zobacz [Rozwiązywanie problemów](50-troubleshooting.md).

## Pierwszy dzień

### Jak otworzyć menu lub uruchomić aplikację?

Naciśnij `Super + Space`. To otwiera menu Omarchy, które jest też launcherem aplikacji: zacznij wpisywać nazwę aplikacji i naciśnij `Enter`. `Super + Alt + Space` pokazuje wszystkie aplikacje w formie siatki. Zobacz [okna i przestrzenie robocze](08-navigation.md).

### Jak zamknąć okno?

`Super + W`. Zobacz [okna i przestrzenie robocze](08-navigation.md), aby dowiedzieć się o przenoszeniu, zmianie rozmiaru i reszcie.

### Jak zobaczyć wszystkie skróty klawiszowe?

`Super + K` pokazuje wszystkie najważniejsze na ekranie. Zobacz [skróty klawiszowe](10-hotkeys.md), aby znaleźć pełne zestawienie.

### Jak zainstalować aplikację?

Wybierz _Install > Package_ w menu Omarchy i wpisz jej nazwę. Jeśli jej tam nie ma, spróbuj _Install > AUR_. Zobacz [instalowanie i usuwanie oprogramowania](17-other-packages.md).

### Jak pozbyć się całego dodatkowego oprogramowania?

Jeśli nie chcesz programów takich jak Obsidian czy LibreOffice ani żadnych innych preinstalowanych rzeczy, możesz je bardzo łatwo usunąć:

- **Jeden pakiet na raz:** uruchom _Remove > Package_, aby zobaczyć każdy zainstalowany pakiet. Zaznacz każdy, który chcesz usunąć, klawiszem `Tab`, a następnie usuń wszystko, co zaznaczyłeś, klawiszem `Return`.
- **Aplikacje webowe:** użyj _Remove > Web App_, aby usunąć dowolne preinstalowane aplikacje webowe, których nie chcesz.
- **Wszystko naraz:** uruchom _Remove > Preinstalls_, aby za jednym zamachem wymieść wszystkie preinstalowane dodatki (aplikacje webowe, TUI i opcjonalne aplikacje). Skróty klawiszowe, które je uruchamiały, znikną razem z nimi, więc zostaniesz z czystą kartą powiązań do wypełnienia własnymi w _Setup > Keyboard > Keybindings_.

### Jak cofnąć aktualizację, która poszła źle?

Uruchom ponownie system z migawki, którą Omarchy wykonało przed aktualizacją. Zobacz [migawki systemu](48-system-snapshots.md).

### Jak zmienić hasło?

_Update > Password_ w menu Omarchy zmienia razem Twoje hasło logowania i hasło dysku. Zobacz [bezpieczeństwo](49-security.md#changing-your-passwords).

### Jak uruchomić Omarchy obok Windows?

Zobacz [dual boot z Windows](04-dual-boot-install.md). Aby zamiast tego uruchomić Windows wewnątrz Omarchy, zobacz [Windows VM](24-windows-vm.md).

## Klawiatura, zegar i region

### Jak przełączać się między układami klawiatury?

Wybierz układy, których chcesz używać, w _Setup > Keyboard > Layouts_ w menu Omarchy, a następnie naciskaj `Super + I`, aby przechodzić między nimi, oraz `Super + Shift + I`, aby wracać. Górny pasek pokazuje Twój bieżący układ, gdy masz więcej niż jeden, i możesz też kliknąć go, aby się przełączyć. Zobacz [Klawiatura, mysz, trackpad](35-keyboard-mouse-trackpad.md).

### Jak zmienić format zegara na 12-godzinny?

Kliknij zegar na górnym pasku prawym przyciskiem myszy, aby przechodzić między popularnymi formatami, w tym 12-godzinnymi. Możesz też ustawić format bezpośrednio:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

To wyświetli Niedziela 10:55 AM.

### Jak zmienić strefę czasową?

Uruchom _Setup > Region > Timezone_ w menu Omarchy i wybierz z listy. Gdy podróżujesz, Omarchy zauważa, że lokalny czas jest inny, i proponuje przełączenie. Jeśli strefa czasowa jest prawidłowa, ale sam zegar się rozjechał, _Update > Time_ zrestartuje za Ciebie synchronizację czasu.

## Sieć i dyski

### Jak zmienić DNS, udostępnić Wi-Fi lub sprawdzić prędkość połączenia?

DNS znajdziesz w _Setup > Network > DNS_, _Setup > Network > QR Code_ pokazuje kod, który telefon może zeskanować, aby dołączyć do Twojego Wi-Fi, a _Trigger > Speed Test > Network_ mierzy Twoje połączenie. Zobacz [sieć](36-networking.md).

### Jak sprawdzić, jak szybki jest mój dysk?

_Trigger > Speed Test > Disk_ mierzy bieżącą prędkość odczytu i zapisu na Twoim dysku, albo `omarchy disk speedtest` z terminala.

## Drukarki i ekrany

### Jak dodać drukarkę?

Drukowanie jest skonfigurowane i działa od razu po instalacji, ale drukarki w sieci nie pojawiają się same, więc każdą dodajesz samodzielnie:

1. Otwórz _Print Settings_ z siatki aplikacji (`Super + Alt + Space`).
2. Wybierz _Add_ i daj mu chwilę na wyszukiwanie. Drukarka podłączona przez USB i większość drukarek sieciowych zostaną znalezione za Ciebie.
3. Jeśli Twojej nie ma na liście, wybierz _Network Printer > Internet Printing Protocol (ipp)_ i wpisz jej adres. Własny ekran drukarki lub jej strona internetowa powiedzą Ci, jaki to adres, zwykle coś w stylu `192.168.1.50` z kolejką `ipp/print`.
4. Wybierz _Forward_ i wybierz sterownik. Nowoczesna drukarka najlepiej działa na bezsterownikowym profilu _IPP Everywhere_, a starsza potrzebuje własnego sterownika modelu.

Kliknij drukarkę prawym przyciskiem myszy i wybierz _Set as Default_, aby określić, po którą Twoje aplikacje sięgają najpierw, oraz _Properties_, aby ustawić rozmiar papieru, druk dwustronny i jakość.

Drukowanie do pliku PDF działa bez żadnej drukarki.

### Jak sprawić, by głośniki + kamera internetowa działały na moim Apple Studio Display?

Można by pomyśleć, że wszystko powinno działać po prostu po podłączeniu przez USB-C, ale niestety tak nie jest. Rozwiązanie, które znalazłem i które sprawia, że działa to niezawodnie, to użycie [kabla WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Wtedy głośniki i kamera internetowa działają jak marzenie.

Kontrola jasności dla ekranów Apple (zarówno Studio, jak i XDR) jest wbudowana i działa na zwykłych klawiszach jasności klawiatury. Zobacz [monitory](34-monitors.md#apple-displays).

## Pliki

### Jak zmienić miejsce zapisywania zrzutów ekranu lub nagrań ekranu?

Zapisane zrzuty ekranu domyślnie trafiają do `~/Pictures/Screenshots`. Aby użyć innego katalogu, dodaj to do pliku w `~/.config/uwsm/env.d/` (na przykład `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Możesz zrobić to samo dla nagrań ekranu, używając `OMARCHY_SCREENRECORD_DIR`.

Omasnap, narzędzie do zrzutów ekranu, tworzy swój katalog zrzutów ekranu automatycznie. Katalog nagrań ekranu utwórz samodzielnie, a następnie zrestartuj Omarchy, aby każda ze zmian zaczęła obowiązywać.
