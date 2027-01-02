# Tła

Każdy motyw jest dostarczany z własnym zestawem teł. Naciśnij `Super + Ctrl + W`, aby wybrać jedno z teł dla bieżącego motywu. Motyw, który nie ma własnych teł, otrzymuje tło wygenerowane na podstawie jego kolorów: logo Omarchy w kolorze akcentującym motywu na jego kolorze tła.

## Dodawanie własnych teł

Dodatkowe tła są przechowywane osobno dla każdego motywu, więc tło, które dodasz, pojawi się tylko przy motywie, do którego je dodałeś. Aby dodać tło:

1. Przejdź do _Wygląd > Tło > Zainstaluj_ w menu Omarchy (`Super + Space`). Spowoduje to otwarcie folderu, w którym przechowywane są tła dla bieżącego motywu.
2. Naciśnij `Super + Shift + F`, aby uruchomić kolejny menedżer plików, znajdź swoje tło i skopiuj je tam.
3. Naciśnij `Super + Ctrl + W`, a pojawi się ono wśród opcji do wyboru.

Dodanie własnego tła do motywu, który nie miał żadnego, zastępuje narysowane tło z logo.

Ogromną kolekcję świetnych, starannie wyselekcjonowanych teł znajdziesz w [dharmx/walls](https://github.com/dharmx/walls).

## Tła wideo

Tła mogą być również filmami, a nie tylko statycznymi obrazami. Umieść plik `mp4`, `m4v`, `mov`, `webm`, `mkv` lub `avi` w tym samym folderze, a pojawi się on obok obrazów.

Filmy są odtwarzane przez silnik tapet OWE. Dekoduje on film raz dla wszystkich monitorów, odtwarza jego dźwięk przez domyślne wyjście audio i zatrzymuje odtwarzanie, gdy nic nie może go zobaczyć. Tapeta wideo nadal zużywa znacznie więcej energii niż statyczna.

Ekran blokady pokazuje nieruchomą klatkę tła wideo, w ten sam sposób, w jaki pokazuje nieruchomą klatkę animowanego pliku GIF.

## Intra i pętle

Motyw może dodać do statycznego tła dwa rodzaje towarzyszących mu filmów. Żaden z nich nie pojawia się w selektorze teł.

| | Intro | Pętla |
| --- | --- | --- |
| Co to jest | Krótki film, który odtwarza się raz, a następnie wraca do statycznego obrazu | Spokojna wersja tego samego obrazu, która nieustannie się porusza i jest wyświetlana w miejscu statycznego obrazu |
| Plik dla `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Kiedy jest odtwarzane | Podczas uruchamiania, przy przełączaniu na motyw z wybranym tym tłem oraz przy wyborze tego tła. Nie przy odświeżaniu motywu. | Przez cały czas, po intrze, jeśli takowe istnieje. Przy zasilaniu z baterii zamiast tego wyświetlany jest statyczny obraz, a pętla wraca po podłączeniu zasilania. |

Wybranie opcji _Wygląd > Wyłącz animacje_ wyłącza zarówno intra, jak i pętle, a Omarchy robi to domyślnie w maszynie wirtualnej. Aby wyłączyć tylko intra, uruchom `omarchy theme bg intro toggle`.
