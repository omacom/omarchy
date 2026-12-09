# Narzędzia powłoki

Poza standardowymi narzędziami Linuksa Omarchy dostarcza też garść ulepszonych narzędzi dla powłoki, wiersza poleceń, w którym wpisujesz polecenia w terminalu. Oto te najważniejsze.

| Tool | What it does |
| --- | --- |
| `ff` (fzf) | Rozmyte wyszukiwanie plików |
| `cd` (Zoxide) | Przeskakiwanie do katalogów, w których już byłeś |
| `rg` (ripgrep) | Przeszukiwanie zawartości plików |
| `ls` (eza) | Wyświetlanie zawartości katalogów |
| `fd` | Znajdowanie plików po nazwie |
| `bat` | Wyświetlanie pliku z podświetlaniem składni |
| `tldr` | Krótkie przykłady dla dowolnego polecenia |
| `yt-dlp` | Pobieranie wideo |
| `try` | Porządkowanie eksperymentów programistycznych |

## fzf

[fzf](https://junegunn.github.io/fzf/) zapewnia rozmyte wyszukiwanie plików za pomocą aliasu `ff`. Przejdź do dowolnego katalogu, wpisz `ff`, a będziesz mógł rozmytym wyszukiwaniem dotrzeć do dowolnego pliku w tym drzewie, widząc po prawej stronie podgląd plików, do których zawężasz wyniki.

Możesz użyć `Ctrl + R`, aby za pomocą fzf rozmytym wyszukiwaniem przeszukiwać historię poleceń.

Neovim ma ten sam rodzaj rozmytego wyszukiwania plików wbudowany pod `Space Space`.

Pełny podręcznik znajdziesz za pomocą `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) to zamiennik cd. Zapamiętuje katalogi, w których już byłeś, dzięki czemu następnym razem łatwiej do nich przeskoczysz. Załóżmy, że raz wykonasz `cd ~/.config/omarchy`. Następnym razem wystarczy `cd omarchy` (albo nawet samo `cd oma`), a Zoxide zabierze cię prosto tam.

Pełny podręcznik znajdziesz za pomocą `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) przeszukuje zawartość plików za pomocą `rg <pattern> <path>`, na przykład `rg Controller app/` znajduje wszystkie wystąpienia `Controller` w katalogu app.

Z tego narzędzia korzysta też Neovim, gdy wpiszesz `Space S G`.

Pełny podręcznik znajdziesz za pomocą `man rg`.

## eza

[eza](https://eza.rocks/) to zamiennik ls. Daje ci listy katalogów z większą ilością informacji, kolorami i ikonami. Domyślnie eza zostało ustawione jako alias ls. Możesz też użyć `lt`, aby uzyskać listę obejmującą dwa poziomy zagnieżdżenia. `lsa` daje ci listę łącznie z plikami ukrytymi. A `lta` zagnieżdżoną listę z plikami ukrytymi.

Pełny podręcznik znajdziesz za pomocą `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) to łatwiejszy w użyciu zamiennik `find`. Użyj `fd person.rb`, aby znaleźć plik o nazwie `person.rb` w bieżącym drzewie. `fd person.rb /` przeszuka cały system plików. `fd person.rb / -H` przeszukuje cały system plików, łącznie z ukrytymi katalogami.

Pełny podręcznik znajdziesz za pomocą `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) to `cat` z podświetlaniem składni, numerami wierszy i stronicowaniem. Uruchom `bat somefile.rb`, a zobaczysz, dlaczego trudno jest potem wrócić. Po cichu wykonuje też za ciebie pracę gdzie indziej: to właśnie ono koloruje twoje strony man (podręczniki, które otwierasz za pomocą `man`) i renderuje podglądy w `ff`.

Pełny podręcznik znajdziesz za pomocą `man bat`.

## tldr

[tldr](https://tldr.sh/) to antidotum na strony man, które otwierają się trzema ekranami historii, zanim pokażą ci choć jeden przykład. `tldr tar` daje ci tę garść wywołań, których naprawdę chciałeś.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) pobiera wideo z YouTube i setek innych stron. `yt-dlp <url>` pobiera najlepszą dostępną jakość do bieżącego katalogu.

Pełny podręcznik znajdziesz za pomocą `man yt-dlp`.

## try

[try](https://github.com/tobi/try) ułatwia zarządzanie eksperymentami programistycznymi w katalogach ze znacznikiem daty. Wszystkie eksperymenty znajdują się w `~/Work/tries` i masz do nich dostęp za pomocą `try`.

## Katalogi bin projektów

Omarchy nie dodaje automatycznie katalogu `bin/` projektu do `PATH`. Zaufane narzędzia lokalne dla projektu uruchamiaj za pomocą jawnej ścieżki względnej, na przykład `bin/rails` lub `./bin/dev`.
