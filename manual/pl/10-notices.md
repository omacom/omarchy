# Powiadomienia

Powiadomienia lądują w prawym górnym rogu aktywnego ekranu. Za pomocą powiadomień skrótów klawiszowych możesz też szybko sprawdzić datę i godzinę, stan baterii oraz bieżącą pogodę.

## Powiadomienia

Powiadomienia z tej samej aplikacji lub witryny układają się w stos, więc gadatliwy kanał Slack nie zepchnie z ekranu informacji o niepowodzeniu kompilacji. Najedź na stos, aby go rozłożyć; nic nowego nie wślizgnie się pod kursor, kiedy czytasz. Kliknij kartę, aby przejść do miejsca, z którego pochodzi, kliknij prawym przyciskiem, kliknij środkowym przyciskiem lub naciśnij ✕, aby ją odrzucić.

Karty oferują to, co zawierają: _Kopiuj kod_ dla kodów weryfikacyjnych (przechowywanych poza [historią schowka](08-unified-clipboard-history.md) i czyszczonych po minucie) oraz wszelkie przyciski dostarczone przez aplikację. Linki w tekście powiadomienia otwierają się po kliknięciu.

`Super + ,` odrzuca najnowsze powiadomienie lub otwiera to, na co wskazuje, kiedy oferuje taką możliwość, `Super + Alt + ,` odrzuca tylko ostatnie, `Super + Shift + ,` odrzuca wszystkie, a `Super + Shift + Alt + ,` otwiera historię. Aby korzystać z nich bez myszy, naciśnij `Super + Ctrl + ,`. Najnowsze powiadomienie zostaje wybrane, a jego przyciski ponumerowane: naciśnij cyfrę, aby użyć jednego z nich, `Enter`, aby kliknąć powiadomienie, `↑` i `↓`, aby przechodzić między powiadomieniami, `Delete`, aby odrzucić jedno, oraz `Esc`, aby oddać klawiaturę. Po kilku sekundach bezczynności zwalnia ją również samo.

Wyciszenie powiadomień je wstrzymuje, z wyjątkiem własnych potwierdzeń Omarchy, alertów alarmowych i kodów weryfikacyjnych, o które prosiłeś przed chwilą. Powiadomienia są wstrzymywane w ten sam sposób, gdy na danym ekranie okno jest w trybie pełnoekranowym, dzięki czemu gra ani film nie zostaną przerwane. Przywróć kilka ostatnich na ekran, wstrzymane lub nie, za pomocą `Super + Shift + Alt + ,`. Historia jest przechowywana przez jeden dzień.

## Powiadomienia skrótów klawiszowych

### Data i godzina

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Pogoda

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Lokalizacja jest wykrywana na podstawie Twojego adresu IP, co zwykle jest wystarczająco dokładne, ale nie zawsze. Możesz ją przypiąć poleceniem `omarchy weather location --set Malibu` lub określić dokładnie, dodając współrzędne: `omarchy weather location --set Malibu 34.0259,-118.7798`. Uruchom samo `omarchy weather location`, aby zobaczyć, gdzie według systemu się znajdujesz, oraz `--clear`, aby wrócić do wykrywania automatycznego.

Jednostki są zgodne z krajem przypiętego miejsca, gdy taki został zapisany, a wybranie sugestii wyszukiwania zapisuje jej kraj za Ciebie. Z CLI podaj kod dwuliterowy: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` utrzymuje Melbourne w °C w sesji `en_US`, nawet gdy wttr.in jest niedostępny. Bez zapisanego kraju jednostki są zgodne z krajem zgłaszanym przez wttr.in, a następnie z ustawieniami regionalnymi sesji.

### Bateria

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
