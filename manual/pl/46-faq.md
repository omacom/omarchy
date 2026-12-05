# FAQ

### Jak przełączać się między układami klawiatury?

Wybierz układy, których chcesz używać, w _Ustawienia > Klawiatura > Układy klawiatury_ w menu Omarchy, a następnie naciskaj `Super + I`, aby przechodzić między nimi, oraz `Super + Shift + I`, aby iść wstecz. Gdy masz więcej niż jeden układ, pasek pokazuje bieżący układ, a przełączyć możesz też, klikając go. Więcej znajdziesz w [Klawiatura, mysz, trackpad](34-keyboard-mouse-trackpad.md).

### Jak zmienić format zegara na 12-godzinny?

Kliknij zegar na pasku prawym przyciskiem myszy, aby przechodzić między typowymi formatami, w tym 12-godzinnymi. Format możesz też ustawić bezpośrednio:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Wyświetli się wtedy niedziela 10:55 AM.

### Jak zmienić strefę czasową?

Uruchom _Ustawienia > Region > Strefa czasowa_ w menu Omarchy i wybierz z listy. Jeśli strefa czasowa jest właściwa, ale sam zegar się rozjechał, _Aktualizacja > Czas_ ponownie uruchomi za Ciebie synchronizację czasu.

### Jak zmienić DNS, udostępnić Wi-Fi albo sprawdzić prędkość połączenia?

Wszystko to znajduje się w [sieci](35-networking.md).

### Jak sprawdzić, jak szybki jest mój dysk?

_Uruchom > Test prędkości > Test prędkości dysku_ mierzy na żywo prędkość odczytu i zapisu na Twoim dysku, albo `omarchy disk speedtest` z terminala.

### Jak dodać drukarkę?

Drukowanie jest skonfigurowane i działa od razu po instalacji, a każdą drukarkę dodajesz samodzielnie z _Ustawienia drukowania_ w programie do uruchamiania aplikacji (`Super + Alt + Space`).

Wybierz _Dodaj_ i daj mu chwilę na wyszukanie: drukarka podłączona przez USB oraz większość drukarek sieciowych zostaną znalezione za Ciebie. Jeśli Twojej nie ma na liście, wybierz _Drukarka sieciowa > Internet Printing Protocol (ipp)_ i wpisz jej adres — własny ekran drukarki lub jej strona internetowa powiedzą Ci, jaki to adres, zwykle coś w rodzaju `192.168.1.50` z kolejką `ipp/print`. _Dalej_ zaproponuje następnie sterownik: nowoczesna drukarka najlepiej działa na bezsterownikowym profilu _IPP Everywhere_, a starsza potrzebuje sterownika własnego dla danego modelu.

Kliknij drukarkę prawym przyciskiem myszy i wybierz _Ustaw jako domyślną_, aby określić, po którą Twoje aplikacje mają sięgać w pierwszej kolejności, oraz _Właściwości_, aby ustawić rozmiar papieru, druk dwustronny i jakość.

Automatyczne wykrywanie, w którym drukarki w sieci pojawiają się bez dodawania, jest tymczasowo wyłączone, dopóki nie zostanie przebudowane, dlatego ten pierwszy krok powyżej należy do Ciebie, a nie dzieje się automatycznie. Drukowanie do pliku PDF działa w ogóle bez żadnej drukarki.

### Jak zmienić miejsce zapisywania zrzutów ekranu lub nagrań ekranu?

Zapisane zrzuty ekranu trafiają domyślnie do `~/Pictures/Screenshots`. Aby użyć innego katalogu, dodaj to do pliku w `~/.config/uwsm/env.d/` (na przykład `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

To samo możesz zrobić dla nagrań ekranu, używając `OMARCHY_SCREENRECORD_DIR`.

Omasnap tworzy swój katalog zrzutów ekranu automatycznie. Katalog nagrań ekranu utwórz samodzielnie, a następnie uruchom ponownie Omarchy, aby którakolwiek zmiana środowiska weszła w życie.

### Jak sprawić, by głośniki + kamera internetowa działały na moim Apple Studio Display?

Można by pomyśleć, że wszystko powinno działać po prostu po podłączeniu USB C, ale niestety tak nie jest. Rozwiązaniem, które znalazłem i które sprawia, że działa to niezawodnie, jest użycie [kabla WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Wtedy głośniki i kamera internetowa działają jak marzenie.

Pamiętaj, że w Omarchy masz wbudowaną regulację jasności dla wyświetlaczy Apple (zarówno Studio, jak i XDR) za pomocą zwykłych klawiszy jasności na klawiaturze.

### Jak pozbyć się całego dodatkowego oprogramowania?

Jeśli nie chcesz programów takich jak Obsidian czy LibreOffice ani żadnej innej preinstalowanej rzeczy, możesz je bardzo łatwo usunąć.

Uruchom _Usuń > Pakiet_, aby zobaczyć każdy zainstalowany pakiet. Następnie możesz zaznaczyć dowolny pakiet, który chcesz usunąć, klawiszem tab, a usuwanie wszystkiego, co wybrałeś, rozpocząć klawiszem return.

A z menu Omarchy możesz użyć _Usuń > Aplikacja webowa_, aby usunąć dowolne preinstalowane aplikacje webowe, których nie chcesz.

Albo uruchom _Usuń > Preinstalowane dodatki_, aby za jednym razem wymieść wszystkie preinstalowane dodatki — aplikacje webowe, TUIs i opcjonalne aplikacje. Skróty klawiszowe, które je uruchamiały, znikają wraz z nimi, więc zostaje Ci czysta karta powiązań klawiszy do wypełnienia własnymi w `~/.config/hypr/bindings.lua`.

---

W przypadku błędów i zepsutych rzeczy zobacz [sekcję Rozwiązywanie problemów](45-troubleshooting.md).
