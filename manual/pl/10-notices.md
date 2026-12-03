# Powiadomienia

Powiadomienia lądują w prawym górnym rogu aktywnego ekranu. Za pomocą powiadomień wywoływanych skrótami klawiszowymi możesz też szybko sprawdzić datę i godzinę, stan baterii oraz bieżącą pogodę.

## Powiadomienia

Powiadomienia z tej samej aplikacji lub witryny układają się w talię, więc gadatliwy kanał na Slacku nie zepchnie z ekranu informacji o niepowodzeniu kompilacji. Najedź kursorem na talię, aby ją rozłożyć; nic nowego nie wślizgnie się pod kursor, gdy czytasz. Kliknij kartę, aby przejść do miejsca, z którego pochodzi, kliknij ją prawym lub środkowym przyciskiem myszy albo naciśnij ✕, aby ją odrzucić.

Karty oferują to, co niosą: _Kopiuj kod_ w przypadku kodów weryfikacyjnych (przechowywanych poza [historią schowka](08-unified-clipboard-history.md) i czyszczonych po minucie) oraz wszelkie przyciski dostarczane przez aplikację. Linki w tekście powiadomienia otwierają się po kliknięciu.

`Super + ,` odrzuca najnowsze powiadomienie lub otwiera to, na co wskazuje, gdy oferuje taką możliwość, `Super + Alt + ,` odrzuca tylko ostatnie, `Super + Shift + ,` odrzuca wszystkie, a `Super + Shift + Alt + ,` otwiera historię. Aby używać ich bez myszy, naciśnij `Super + Ctrl + ,`. Najnowsze powiadomienie zostaje wybrane, a jego przyciski ponumerowane: naciśnij liczbę, aby użyć jednego z nich, `Enter`, aby kliknąć powiadomienie, `↑` i `↓`, aby przechodzić między powiadomieniami, `Delete`, aby odrzucić jedno, oraz `Esc`, aby oddać klawiaturę. Samo też puszcza po kilku sekundach bezczynności.

Wyciszenie powiadomień wstrzymuje je, z wyjątkiem własnych potwierdzeń Omarchy, alertów alarmowych oraz kodów weryfikacyjnych, o które przed chwilą prosiłeś. Wyświetl kilka ostatnich z powrotem na ekranie, wstrzymane lub nie, za pomocą `Super + Shift + Alt + ,`. Historia jest przechowywana przez jeden dzień.

## Powiadomienia wywoływane skrótami klawiszowymi

### Data i godzina

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Pogoda

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Lokalizacja jest wykrywana na podstawie Twojego adresu IP, co zwykle jest wystarczająco dokładne, ale nie zawsze. Możesz ją doprecyzować za pomocą `omarchy weather location --set Malibu` lub określić dokładnie, dodając współrzędne: `omarchy weather location --set Malibu 34.0259,-118.7798`. Uruchom samo `omarchy weather location`, aby zobaczyć, gdzie według systemu jesteś, oraz `--clear`, aby wrócić do automatycznego wykrywania.

Jednostki podążają za krajem przypiętego miejsca, gdy taki jest zapisany, a wybranie sugestii wyszukiwania zapisuje jego kraj za Ciebie. Z CLI podaj dwuliterowy kod: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` utrzymuje Melbourne w °C w sesji `en_US`, nawet gdy wttr.in jest niedostępny. Bez zapisanego kraju jednostki podążają za krajem zgłoszonym przez wttr.in, a następnie za ustawieniami regionalnymi sesji.

### Bateria

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
