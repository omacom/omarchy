# Powiadomienia i komunikaty

Powiadomienia z aplikacji i z samego Omarchy trafiają w prawy górny róg aktywnego ekranu, chyba że Twój motyw umieszcza je gdzie indziej. Komunikaty to powiadomienia, o które prosisz skrótem klawiszowym: data i godzina, stan baterii oraz bieżąca pogoda.

## Powiadomienia

Powiadomienia z tej samej aplikacji lub witryny układają się w stos, więc gadatliwy kanał Slack nie zepchnie z ekranu informacji o niepowodzeniu kompilacji. Najedź na stos, żeby go rozłożyć; nic nowego nie wślizgnie się pod wskaźnik, gdy czytasz. Kliknij kartę, żeby przejść tam, skąd pochodzi. Kliknij prawym przyciskiem myszy, środkowym przyciskiem myszy lub naciśnij ✕, żeby ją odrzucić.

Karty oferują to, co niosą: _Copy code_ dla kodów weryfikacyjnych (trzymanych poza [historią schowka](11-unified-clipboard-history.md) i czyszczonych po minucie) oraz wszelkie przyciski udostępniane przez aplikację. Linki w tekście powiadomienia otwierają się po kliknięciu.

### Skróty klawiszowe powiadomień

| Skrót klawiszowy | Funkcja |
| --- | --- |
| `Super + ,` | Odrzuć najnowsze powiadomienie lub otwórz to, na co wskazuje, gdy oferuje taką możliwość |
| `Super + Alt + ,` | Odrzuć tylko ostatnie |
| `Super + Shift + ,` | Odrzuć wszystkie |
| `Super + Shift + Alt + ,` | Otwórz historię |
| `Super + Ctrl + ,` | Steruj powiadomieniami za pomocą klawiatury |
| `Super + Ctrl + Alt + ,` | Wycisz powiadomienia lub przestań je wyciszać |

`Super + Ctrl + ,` pozwala korzystać z powiadomień bez myszy. Najnowsze powiadomienie jest zaznaczone, a jego przyciski są ponumerowane: naciśnij liczbę, żeby użyć jednego z nich, `Return`, żeby kliknąć powiadomienie, `↑` i `↓`, żeby przechodzić między powiadomieniami, `Delete`, żeby odrzucić jedno, oraz `Esc`, żeby oddać klawiaturę. Zwalnia też samo po kilku sekundach bezczynności.

### Wyciszanie powiadomień

`Super + Ctrl + Alt + ,` wycisza powiadomienia (tryb nie przeszkadzać). Gdy jest włączone, nic nie wyskakuje, a przekreślony wskaźnik dzwonka siedzi na górnym pasku, żeby przypominać, dlaczego na pulpicie zrobiło się tak cicho. Jest to też w menu Omarchy w _Trigger > Toggle_, razem z innymi [przełącznikami](16-toggles-idle-screensaver.md).

Trzy rodzaje wiadomości nadal się przedostają: własne potwierdzenia Omarchy dotyczące tego, co właśnie zrobiłeś („Theme changed”, „Screenshot saved”), krytyczne alerty wysłane z wiersza poleceń oraz kody weryfikacyjne. Aplikacje do czatu, które oznaczają wszystko jako krytyczne, żeby wymusić sobie drogę przed Twoje oczy, się nie kwalifikują.

Powiadomienia są wstrzymywane w ten sam sposób, gdy na danym ekranie okno jest w trybie pełnoekranowym, więc gra ani wideo nie zostaną przerwane.

Nic jednak nie ginie. Wyświetl kilka ostatnich z powrotem na ekranie, wstrzymanych lub nie, za pomocą `Super + Shift + Alt + ,`. Historia jest przechowywana przez jeden dzień.

## Komunikaty na skrót klawiszowy

### Data i godzina

`Super + Ctrl + Alt + T`

![Komunikat pokazujący dzień, czas, datę i numer tygodnia](images/notice-datetime.webp)

### Pogoda

`Super + Ctrl + Alt + W`

![Komunikat pogodowy z bieżącą temperaturą, wiatrem, wilgotnością i prognozą na trzy dni](images/notice-weather.webp)

Lokalizacja jest wykrywana na podstawie Twojego adresu IP, co zwykle jest wystarczająco dokładne, ale nie zawsze. Możesz ją doprecyzować za pomocą `omarchy weather location --set Malibu` albo określić ją dokładnie, dodając współrzędne: `omarchy weather location --set Malibu 34.0259,-118.7798`. Uruchom samo `omarchy weather location`, żeby zobaczyć, gdzie według niego jesteś, oraz `--clear`, żeby wrócić do automatycznego wykrywania.

Jednostki (°C lub °F) podążają za krajem przypiętego miejsca, gdy takie jest zapisane, a wybranie sugestii wyszukiwania zapisuje dla Ciebie jej kraj. Z terminala podaj dwuliterowy kod kraju: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` utrzymuje Melbourne w °C, nawet gdy językiem Twojego systemu jest amerykański angielski. Bez zapisanego kraju jednostki podążają za krajem zgłaszanym przez usługę pogodową, a następnie za językiem i formatami Twojego systemu.

### Bateria

`Super + Ctrl + Alt + B`

![Komunikat pokazujący procent naładowania baterii, czas do pełnego naładowania i pobór mocy](images/notice-battery.webp)
