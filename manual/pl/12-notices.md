# Powiadomienia i notki

Powiadomienia z aplikacji i z samego Omarchy lądują w prawym górnym rogu aktywnego ekranu. Notki to powiadomienia, o które prosisz skrótem klawiszowym: data i godzina, stan baterii oraz bieżąca pogoda.

## Powiadomienia

Powiadomienia z tej samej aplikacji lub witryny układają się w talię, więc gadatliwy kanał Slack nie zepchnie z ekranu informacji o nieudanej kompilacji. Najedź na talię, aby ją rozwinąć; gdy czytasz, nic nowego nie wślizgnie się pod Twój wskaźnik. Kliknij kartę, aby przejść tam, skąd pochodzi. Kliknij prawym przyciskiem, środkowym przyciskiem lub naciśnij ✕, aby ją odrzucić.

Karty oferują to, co ze sobą niosą: _Copy code_ dla kodów weryfikacyjnych (przechowywanych poza [historią schowka](11-unified-clipboard-history.md) i czyszczonych po minucie) oraz wszelkie przyciski zapewniane przez aplikację. Linki w tekście powiadomienia otwierają się po kliknięciu.

### Skróty klawiszowe powiadomień

| Skrót klawiszowy | Funkcja |
| --- | --- |
| `Super + ,` | Odrzuć najnowsze powiadomienie lub otwórz to, na co wskazuje, gdy oferuje taką możliwość |
| `Super + Alt + ,` | Odrzuć tylko ostatnie |
| `Super + Shift + ,` | Odrzuć wszystkie |
| `Super + Shift + Alt + ,` | Otwórz historię |
| `Super + Ctrl + ,` | Steruj powiadomieniami za pomocą klawiatury |
| `Super + Ctrl + Alt + ,` | Wycisz powiadomienia lub przestań je wyciszać |

`Super + Ctrl + ,` pozwala korzystać z powiadomień bez myszy. Najnowsze powiadomienie jest zaznaczone, a jego przyciski ponumerowane: naciśnij liczbę, aby użyć jednego z nich, `Return`, aby kliknąć powiadomienie, `↑` i `↓`, aby przechodzić między powiadomieniami, `Delete`, aby odrzucić jedno, a `Esc`, aby oddać klawiaturę. Po kilku sekundach bezczynności zwalnia się też samo.

### Wyciszanie powiadomień

`Super + Ctrl + Alt + ,` wycisza powiadomienia (tryb nie przeszkadzać). Gdy jest włączone, nic nie wyskakuje, a wskaźnik przekreślonego dzwonka siedzi na górnym pasku, aby przypominać, dlaczego pulpit ucichł. Znajduje się też pod _Trigger > Toggle_ w menu Omarchy, wraz z innymi [przełącznikami](16-toggles-idle-screensaver.md).

Trzy rodzaje wiadomości nadal się przedostają: własne potwierdzenia Omarchy dotyczące tego, co właśnie zrobiłeś ("Theme changed", "Screenshot saved"), krytyczne alerty wysłane z wiersza poleceń oraz kody weryfikacyjne. Aplikacje czatowe, które oznaczają wszystko jako krytyczne, aby siłą wedrzeć się przed Twoje oczy, nie kwalifikują się.

Powiadomienia są wstrzymywane w ten sam sposób, gdy okno na danym ekranie jest w trybie pełnoekranowym, więc gra ani wideo nie zostają przerwane.

Nic jednak nie ginie. Przywróć kilka ostatnich na ekran, wstrzymanych lub nie, za pomocą `Super + Shift + Alt + ,`. Historia jest przechowywana przez jeden dzień.

## Notki na skrót klawiszowy

### Data i godzina

`Super + Ctrl + Alt + T`

![Notka pokazująca dzień, godzinę, datę i numer tygodnia](images/notice-datetime.webp)

### Pogoda

`Super + Ctrl + Alt + W`

![Notka pogodowa z bieżącą temperaturą, wiatrem, wilgotnością i trzydniową prognozą](images/notice-weather.webp)

Lokalizacja jest wykrywana na podstawie Twojego adresu IP, co zwykle jest wystarczająco dokładne, ale nie zawsze. Możesz ją doprecyzować za pomocą `omarchy weather location --set Malibu` albo określić dokładnie, dodając współrzędne: `omarchy weather location --set Malibu 34.0259,-118.7798`. Uruchom samo `omarchy weather location`, aby zobaczyć, gdzie według niego jesteś, oraz `--clear`, aby wrócić do automatycznego wykrywania.

Jednostki (°C lub °F) podążają za krajem przypiętego miejsca, gdy jest ono zapisane, a wybranie sugestii wyszukiwania zapisuje dla Ciebie jej kraj. Z terminala przekaż dwuliterowy kod kraju: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` utrzymuje Melbourne w °C, nawet gdy językiem Twojego systemu jest amerykański angielski. Bez zapisanego kraju jednostki podążają za krajem zgłaszanym przez serwis pogodowy, a następnie za językiem i formatami Twojego systemu.

### Bateria

`Super + Ctrl + Alt + B`

![Notka pokazująca procent baterii, czas do pełnego naładowania i pobór mocy](images/notice-battery.webp)
