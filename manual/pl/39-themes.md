# Motywy

Motyw ustawia naraz kolory i tło całego systemu. Omarchy zawiera trzydzieści pięknych motywów. Możesz wybierać spośród nich przez _Wygląd > Motyw > Wybierz_ w menu Omarchy (`Super + Space`) albo przejść od razu do selektora motywów za pomocą `Super + Ctrl + T`.

Każdy motyw nadaje styl pulpitowi, terminalowi, Neovim, Monitorowi aktywności (btop), Twojej przeglądarce (Chrome, Chromium, Edge lub Brave) oraz całej powłoce Omarchy: górnemu paskowi, menu, powiadomieniom, wyskakującym oknom głośności i jasności oraz ekranowi blokady. W przypadku Obsidian musisz ręcznie wybrać motyw Omarchy przez _Wygląd > Motywy_ wewnątrz aplikacji.

Motywy mają zestaw obrazów tła, spośród których możesz wybierać za pomocą `Super + Ctrl + W`. Zobacz [tła](40-backgrounds.md), aby dodać własne.

_Vintage Machines_ to osobna karta pod koniec. Naciśnij `Enter`, aby ją otworzyć, i wybierz spośród _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ i _Omac OS X_, które zamieniają cały pulpit w inny komputer, z własnymi ikonami, wskaźnikami, paskami tytułu, paskiem, wygaszaczem ekranu i ekranem blokady. `Escape` wraca wstecz.

Ostatnia karta, _More themes_, otwiera motywy stworzone przez społeczność na [themes.omarchy.org](https://themes.omarchy.org). Wpisz tekst, aby wyszukać, i naciśnij `Enter`, aby zainstalować wybrany motyw i przełączyć się na niego. _Wygląd > Motyw > Aktualizuj_ pobiera ich najnowsze wersje. Możesz też [stworzyć własny motyw](43-making-your-own-theme.md).

### Kursory myszy

Otwórz _Wygląd > Kursory > Wybierz_, aby podejrzeć zestawy w bieżących kolorach. **Kite**, domyślny, ma złożony wskaźnik i wirujący pierścień. **Arcade** łączy schodkowe krawędzie i pikselową klepsydrę z ikonami Arcade. **Monolith** jest tym stonowanym: klin bez ogona, proste krawędzie i wszędzie ostre rogi oraz pierścień z klocków na czas oczekiwania. Wszystkie trzy podążają za Twoimi kolorami, gdy zmieniasz motywy. Wybierz **Adwaita**, aby wrócić do standardowego kursora.

Motywy kursorów, które zainstalujesz samodzielnie, z pakietu lub do `~/.local/share/icons`, pojawiają się w tym samym selektorze z własnym podglądem. Zachowują własne kolory.

Możesz też uruchomić `omarchy cursors list`, `omarchy cursors current` i `omarchy cursors set Kite`. Zainstaluj zestaw z repozytorium Git w _Wygląd > Kursory > Zainstaluj_ albo za pomocą `omarchy cursors install <git-url>`. Aby usunąć zestaw, użyj _Wygląd > Kursory > Usuń_ albo `omarchy cursors remove <name>`. Usunięcie aktywnego zestawu przywraca Kite.

Wskaźnik na pulpicie zmienia się od razu. Jeśli okno nadal pokazuje poprzedni wskaźnik, zamknij aplikację i otwórz ją ponownie z launchera. Aplikacje Qt, Electron, XWayland i Flatpak mogą zachować kursor wczytany przy starcie. Terminal, który był już otwarty, może przekazać poprzedni wybór swoim procesom potomnym.

### Ikony aplikacji

Ikony w launcherze aplikacji i w docku są rysowane w kolorach Twojego motywu, więc zmieniają się razem z nim. Pochodzą z zestawu ikon, który wybierasz osobno od motywu w _Wygląd > Ikony > Wybierz_, z podglądów każdego zestawu, w ten sam sposób, w jaki wybierasz motyw:

- _Papercraft_ to domyślny: wszystko, co jest zainstalowane, narysowane w jednym stylu. Aplikacje znane z logo, jak Chrome, HEY czy YouTube, zachowują jego kształt i przyjmują kolory motywu.
- _Arcade_ rysuje te same aplikacje jako 8-bitową grafikę pikselową, jak na starej konsoli do gier.
- _Cutout_ rysuje je jako wyraziste, ręcznie wycinane nadruki z papierową krawędzią. To zestaw, z którym dostarczany jest _Bound_.
- _Original_ pokazuje każdą aplikację z ikoną, którą nadał jej twórca.

#### Instalowanie i tworzenie zestawów ikon

Możesz zainstalować zestaw ikon stworzony przez kogoś innego za pomocą _Wygląd > Ikony > Zainstaluj_ (albo `omarchy icons install <git url>`) i usunąć go ponownie w _Wygląd > Ikony > Usuń_. _Wygląd > Ikony > Aktualizuj_ pobiera najnowszą wersję zestawów, które masz zainstalowane.

Aby stworzyć własny, umieść ikony w `~/.config/omarchy/icons/<name>/`, po jednym pliku na aplikację, nazwanym zgodnie z wierszem `Icon=` w pliku `.desktop` aplikacji (jej wpisie launchera):

- Plik kończący się na `.svg` jest pokazywany taki, jaki jest.
- Plik kończący się na `.svg.tpl` jest rysowany w kolorach motywu: wpisz `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` lub `{{ icon_orange }}` tam, gdzie ma być kolor.
- Dodaj `preview.png`, aby pokazać zestaw w selektorze. Bez niego Omarchy rysuje podgląd z Twoich ikon.

Domyślny zestaw w `/usr/share/omarchy/icons/papercraft/` to dobre miejsce na start. Aby zmienić pojedynczą ikonę domyślnego zestawu, umieść swoją wersję w `~/.config/omarchy/icons/papercraft/`.

### Rozruch i logowanie

Ekran, który prosi o hasło dysku przy starcie komputera, oraz ekran logowania również podążają za motywem. Za każdym razem, gdy zmieniasz motyw, przejmują jego tło, kolory tekstu, akcentu i czerwieni oraz jego własny obrazek w miejsce logo Omarchy, jeśli taki ma, więc nie ma osobnego wyglądu odblokowywania do wyboru. Motyw może też mieć obrazek na ekran wyłączenia. Na Macach z Apple Silicon ekran hasła dysku zachowuje domyślny wygląd Omarchy niezależnie od motywu.

![Ekran hasła dysku w trzech motywach, każdy z logo Omarchy i polem hasła w kolorach danego motywu](images/themes-login.webp)

### Motywy

 ![tokyo-night](../themes/tokyo-night/preview.png)
_Tokyo Night_

 ![catppuccin](../themes/catppuccin/preview.png)
_Catppuccin_

 ![lumon](../themes/lumon/preview.png)
_Lumon_

 ![ethereal](../themes/ethereal/preview.png)
_Ethereal_

 ![everforest](../themes/everforest/preview.png)
_Everforest_

 ![gruvbox](../themes/gruvbox/preview.png)
_Gruvbox_

 ![miasma](../themes/miasma/preview.png)
_Miasma_

 ![hackerman](../themes/hackerman/preview.png)
_Hackerman_

 ![jade-horse](../themes/jade-horse/preview.png)
_Jade Horse_

 ![kanagawa](../themes/kanagawa/preview.png)
_Kanagawa_

 ![nord](../themes/nord/preview.png)
_Nord_

 ![matte-black](../themes/matte-black/preview.png)
_Matte Black_

 ![vantablack](../themes/vantablack/preview.png)
_Vantablack_

 ![ristretto](../themes/ristretto/preview.png)
_Ristretto_

 ![afterglow](../themes/afterglow/preview.png)
_Afterglow_

 ![flexoki-light](../themes/flexoki-light/preview.png)
_Flexoki Light_

 ![rose-pine](../themes/rose-pine/preview.png)
_Rose Pine_

 ![catppuccin-latte](../themes/catppuccin-latte/preview.png)
_Catppuccin Latte_

 ![white](../themes/white/preview.png)
_White_

 ![last-horizon](../themes/last-horizon/preview.png)
_Last Horizon_

 ![lupine](../themes/lupine/preview.png)
_Lupine_

 ![solitude](../themes/solitude/preview.png)
_Solitude_

 ![starship](../themes/starship/preview.png)
_Starship_

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
