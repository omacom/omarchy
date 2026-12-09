# Schowek

Omarchy daje Ci jeden zestaw skrótów klawiszowych schowka, które działają (prawie) wszędzie, łącznie z terminalem, a do tego historię schowka przechowującą zarówno tekst, jak i obrazy.

| Hotkey | Function |
| ------- | ----------- |
| `Super + A` | Zaznacz wszystko |
| `Super + C` | Kopiuj |
| `Super + X` | Wytnij |
| `Super + V` | Wklej |
| `Super + Ctrl + V` | Historia schowka |

Zwykle w Linuksie musisz używać `Ctrl + Shift + C/V` do kopiowania i wklejania w terminalu oraz `Ctrl + C/V`, żeby robić to wszędzie indziej. Ciężko się do tego przyzwyczaić każdemu, kto nie urodził się i nie wychował na Linuksie! Podobnie jest z przejściem z Super na Ctrl, jeśli przechodzisz z Maka. Ujednolicone skróty rozwiązują oba te problemy.

Użyj `Super + A`, a następnie `Super + C`, żeby skopiować wszystko w zaznaczonym polu tekstowym lub innej aplikacji obsługującej `Ctrl + A`. W terminalu `Ctrl + A` przenosi na początek wiersza poleceń, zamiast zaznaczać jego tekst.

_Pamiętaj, że większość [agentów kodujących](32-ai.md) będzie używać `Ctrl + V` do wklejania obrazów, a `Super + V` do wklejania tekstu._

### Historia schowka

`Super + Ctrl + V` otwiera historię schowka, którą zapewnia powłoka Omarchy i która działa zarówno dla tekstu, jak i obrazów.

| Key | Function |
| --- | --- |
| `Return` | Wklej wpis bezpośrednio do aplikacji, w której byłeś |
| `Shift + Return` | Jedynie skopiuj go do schowka |
| `Alt + Return` | Otwórz go |
| `Delete` | Usuń go z historii |
| `Shift + Delete` | Wyczyść całą historię |

![Historia schowka z listą ostatnich kopii i podglądem wybranej pozycji](images/clipboard-history.webp)

Możesz też przeszukiwać historię, po prostu zaczynając pisać:

![Historia schowka zawężona do jednego wpisu po wpisaniu "reminder"](images/clipboard-history-search.webp)
