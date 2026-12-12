# Neovim

[Neovim](https://neovim.io/) to edytor tekstu obsługiwany z klawiatury, który działa w terminalu. Nie jest domyślnym edytorem w nowych instalacjach (tym jest [Plain](20-guis.md#plain)), ale jest zainstalowany z kompletną konfiguracją, pakietem `omarchy-nvim`, który został z pieczołowitością dopracowany, żeby pokazać to, co najlepsze, od razu po instalacji. Bez konieczności pisania przez ciebie choćby jednej linijki konfiguracji! Jest oparty na [LazyVim](https://www.lazyvim.org/), dystrybucji wtyczek i konfiguracji do Neovim. Jest świetny.

Neovim to nowoczesna implementacja [edytora vi](<https://en.wikipedia.org/wiki/Vi_(text_editor)>) stworzonego przez Billa Joya jeszcze w 1976 roku. To edytor modalny, w którym tryb wstawiania i tryb poleceń są oddzielone, i to jest trochę supermoc, gdy nauczysz się choćby części niezwykle bogatego zestawu poleceń klawiszowych. Ale krzywa uczenia się też jest spora!

## Uruchamianie Neovim

Zazwyczaj najłatwiej obsługiwać Neovim z terminala, przechodząc do katalogu, w którym chcesz pracować, i wpisując `n`. `n` to alias dla `nvim`, który domyślnie otworzy bieżący katalog. Pojedynczy plik możesz otworzyć poleceniem `n myfile.txt`.

`Super + Shift + N` uruchamia twój domyślny edytor, którym w nowych instalacjach jest Plain. Wybierz Neovim w _Setup > Defaults > Editor_, żeby zamiast niego uruchamiał się Neovim.

## Nauka vima

Jeśli jesteś zupełnie nowy w edycji w stylu vima, polecam sprawdzić [serię ThePrimeagen's Vim As Your Editor](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R) na YouTube. To nauczy cię podstaw. Pamiętaj tylko, że w przeciwieństwie do bardziej znanych, popularnych edytorów, dojście do podstawowej biegłości w vimie zajmie ci więcej czasu. Ale gdy już to osiągniesz, zysk też jest większy.

Jeśli chcesz przyswoić podstawowy język vima, pisałem o [trzyczęściowej składni](https://world.hey.com/dhh/wonderful-vi-a1d034d3) i o tym, jak wykonywać te efektowne kombinacje ruchów!

Neovim jest w zasadzie nieskończenie konfigurowalny. Jeśli naprawdę chcesz zaszaleć, możesz stworzyć własną konfigurację Neovim od zera. Jest świetny kurs od [Typecraft o konfigurowaniu Neovim od zera](https://www.youtube.com/watch?v=zHTeCSVAFNY). A [ThePrimeagen też ma taki kurs](https://www.youtube.com/watch?v=w7i4amO_zaE).

## Podstawy LazyVim

Nie zamierzam uczyć cię vima w tym krótkim wprowadzeniu, ale mogę pokazać ci kilka podstaw LazyVim i to, jak się w nim poruszać.

Po pierwsze, Neovim ma koncepcję klawisza leader. To w zasadzie brama do wszystkich poleceń. LazyVim ustawił go na `Space`. Więc po prostu naciśnij go, poczekaj sekundę, a zobaczysz mnóstwo opcji wyjaśnionych bezpośrednio na ekranie.

Oto kilka podstawowych poleceń, których używam cały czas:

- `Space Space` - Wyszukiwanie rozmyte dowolnego pliku w bieżącym katalogu.
- `Space S G` - Przeszukiwanie wszystkich plików za pomocą grep z podglądem.
- `Space E` - Włączanie/wyłączanie drzewa plików.
- `Ctrl + W W` - Przeskakiwanie z drzewa plików do edytora i z powrotem.
- `Shift + H` - Przechodzenie w lewo między otwartymi kartami (vim nazywa je buforami).
- `Shift + L` - Przechodzenie w prawo między otwartymi kartami.
- `Space B D` - Zamknięcie karty.
- `Space B O` - Zamknięcie wszystkich pozostałych kart poza bieżącą.
- `Space G G` - Uruchomienie LazyGit w pływającym panelu z bieżącego katalogu.
- `Space U W` - Przełączanie miękkiego zawijania wierszy.

Gdy jesteś w drzewie plików (`Space E`, żeby je pokazać, `Ctrl + W W`, żeby tam przeskoczyć), możesz dodać nowy plik za pomocą `a` lub nowy katalog za pomocą `A`. Naciśnij `?`, będąc w drzewie, żeby zobaczyć wszystkie polecenia.

Wszystkie możliwe polecenia możesz zobaczyć na [stronie LazyVim Keymaps](https://www.lazyvim.org/keymaps), a te powyżej znajdują się też w zestawieniu [skrótów klawiszowych](10-hotkeys.md#neovim-w-lazyvim).

## Używanie Neovim do edycji z sudo

Jeśli musisz edytować pliki, które możesz zmieniać tylko jako administrator (root), uruchom `sudoedit /etc/sudoers.d/00-sudo-only-file`. Otworzy to twój domyślny edytor, więc ustaw Neovim w _Setup > Defaults > Editor_, jeśli chcesz mieć go tam ze wszystkimi swoimi wtyczkami.
