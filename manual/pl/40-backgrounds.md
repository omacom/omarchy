# Tła

Każdy motyw jest dostarczany z własnym zestawem teł. Naciśnij `Super + Ctrl + W`, aby wybrać jedno z teł dla bieżącego motywu. Motyw bez własnych teł otrzymuje jedno narysowane na podstawie jego kolorów: logo Omarchy w kolorze akcentu motywu na jego kolorze tła.

## Dodawanie własnych

Dodatkowe tła są przechowywane osobno dla każdego motywu, więc dodane przez ciebie tło pojawia się tylko przy motywie, do którego je dodałeś. Aby dodać tło:

1. Przejdź do _Install > Style > Background_ w menu Omarchy (`Super + Space`). Spowoduje to otwarcie folderu, w którym przechowywane są tła dla bieżącego motywu.
2. Naciśnij `Super + Shift + F`, aby uruchomić kolejny menedżer plików, znajdź swoje tło i skopiuj je tam.
3. Naciśnij `Super + Ctrl + W`, a pojawi się ono wśród dostępnych opcji.

Dodanie własnego tła do motywu, który nie miał żadnego, zastępuje narysowane tło z logo.

Ogromną kolekcję świetnych, starannie dobranych teł znajdziesz w [dharmx/walls](https://github.com/dharmx/walls).

## Tła wideo

Tła mogą być również filmami, nie tylko obrazami statycznymi. Umieść plik `mp4`, `m4v`, `mov`, `webm`, `mkv` lub `avi` w tym samym folderze, a pojawi się on obok obrazów.

Filmy są odtwarzane przez silnik tapet OWE. Dekoduje on film raz dla wszystkich monitorów, odtwarza jego dźwięk przez domyślne wyjście audio i zatrzymuje odtwarzanie za każdym razem, gdy nic nie może go zobaczyć. Tapeta wideo nadal zużywa znacznie więcej energii niż tapeta statyczna.

Ekran blokady pokazuje nieruchomą klatkę tła wideo, tak samo jak pokazuje nieruchomą klatkę animowanego pliku GIF.

## Wprowadzenia i zapętlenia

Motyw może dodać do statycznego tła dwa rodzaje towarzyszącego mu filmu. Żaden z nich nie pojawia się w selektorze teł.

| | Wprowadzenie | Zapętlenie |
| --- | --- | --- |
| Czym jest | Krótki film, który odtwarza się raz, a potem wraca do obrazu statycznego | Wyciszona wersja tego samego obrazu, która nieustannie się porusza, pokazywana w miejscu obrazu statycznego |
| Plik dla `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Kiedy się odtwarza | Przy uruchomieniu, przy przełączaniu na motyw z wybranym tym tłem oraz przy wyborze tego tła. Nie przy odświeżaniu motywu. | Cały czas, po wprowadzeniu, jeśli takie istnieje. Na baterii zamiast niego pokazuje się obraz statyczny, a zapętlenie wraca, gdy tylko podłączysz zasilanie. |

Wybranie opcji _Appearance > Animations Off_ wyłącza zarówno wprowadzenia, jak i zapętlenia, a Omarchy robi to domyślnie w maszynie wirtualnej. Aby wyłączyć tylko wprowadzenia, uruchom `omarchy theme bg intro toggle`.
