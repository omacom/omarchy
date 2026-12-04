# Narzędzia powłoki

Oprócz standardowych narzędzi Linuksa Omarchy zawiera także zestaw ulepszonych narzędzi powłoki. Oto najważniejsze z nich.

## fzf

[fzf](https://junegunn.github.io/fzf/) daje ci wyszukiwanie rozmyte plików za pomocą aliasu `ff`. Przejdź do dowolnego katalogu, wpisz `ff`, a będziesz mógł dotrzeć wyszukiwaniem rozmytym do dowolnego pliku w tym drzewie, widząc jednocześnie po prawej stronie podgląd plików, do których zawężasz wybór.

Możesz użyć `Ctrl + R`, aby za pomocą fzf przeszukiwać wyszukiwaniem rozmytym historię swoich poleceń.

Neovim ma ten sam rodzaj rozmytego wyszukiwania plików wbudowany pod `Space Space`.

Pełny podręcznik znajdziesz za pomocą `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) to zamiennik cd. Pamięta katalogi, w których byłeś, dzięki czemu następnym razem łatwiej do nich wrócisz. Załóżmy, że raz wykonasz `cd ~/.config/omarchy`. Następnym razem możesz po prostu wykonać `cd omarchy` (albo nawet tylko `cd oma`), a Zoxide zabierze cię bezpośrednio tam.

Pełny podręcznik znajdziesz za pomocą `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) przeszukuje zawartość plików za pomocą `rg <pattern> <path>`, na przykład `rg Controller app/`, aby znaleźć wszystkie wzmianki o `Controller` w katalogu app.

Tego narzędzia używa także Neovim, gdy wpiszesz `Space S G`.

Pełny podręcznik znajdziesz za pomocą `man rg`.

## eza

[eza](https://eza.rocks/) to zamiennik ls. Daje ci listy katalogów z większą ilością informacji, kolorami i ikonami. Domyślnie eza ma alias ls. Możesz także użyć `lt`, aby uzyskać listę o dwóch poziomach zagnieżdżenia. `lsa` daje ci listę uwzględniającą pliki ukryte. A `lta` zagnieżdżoną listę z plikami ukrytymi.

Pełny podręcznik znajdziesz za pomocą `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) to łatwiejszy w użyciu zamiennik `find`. Użyj `fd person.rb`, aby znaleźć plik o nazwie `person.rb` w bieżącym drzewie. `fd person.rb /` przeszuka cały system plików. `fd person.rb / -H` przeszukuje cały system plików, w tym katalogi ukryte.

Pełny podręcznik znajdziesz za pomocą `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) to `cat` z podświetlaniem składni, numerami wierszy i stronicowaniem. Uruchom `bat somefile.rb`, a zobaczysz, dlaczego trudno jest wrócić do poprzedniego rozwiązania. Po cichu pracuje też dla ciebie gdzie indziej: to on koloruje twoje strony man i renderuje podglądy w `ff`.

Pełny podręcznik znajdziesz za pomocą `man bat`.

## tldr

[tldr](https://tldr.sh/) to antidotum na strony man, które otwierają się trzema ekranami historii, zanim pokażą choć jeden przykład. `tldr tar` daje ci te kilka wywołań, których naprawdę chciałeś.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) pobiera wideo z YouTube i setek innych witryn. `yt-dlp <url>` pobiera najlepszą dostępną jakość do bieżącego katalogu.

Pełny podręcznik znajdziesz za pomocą `man yt-dlp`.

## try

[try](https://github.com/tobi/try) ułatwia zarządzanie eksperymentami programistycznymi w katalogach oznaczonych datą. Wszystkie eksperymenty znajdują się w `~/Work/tries` i masz do nich dostęp za pomocą `try`.

Omarchy nie dodaje katalogu `bin/` projektu do `PATH` automatycznie. Uruchamiaj zaufane narzędzia lokalne dla projektu z jawną ścieżką względną, taką jak `bin/rails` lub `./bin/dev`.
