# Motywy

Motyw ustawia kolory i tło całego systemu za jednym razem. Omarchy zawiera dwadzieścia trzy piękne motywy. Możesz wybierać spośród nich przez _Wygląd > Motyw > Wybierz_ w menu Omarchy (`Super + Space`) lub przejść bezpośrednio do selektora motywów za pomocą `Super + Ctrl + T`.

Każdy motyw stylizuje pulpit, terminal, Neovim, Activity Monitor (btop), twoją przeglądarkę (Chrome, Chromium, Edge lub Brave) oraz całą powłokę Omarchy: górny pasek, menu, powiadomienia, wyskakujące okienka głośności i jasności oraz ekran blokady. W przypadku Obsidian musisz ręcznie wybrać motyw Omarchy przez _Wygląd > Motywy_ wewnątrz aplikacji.

Motywy mają zestaw obrazów tła, spośród których możesz wybierać za pomocą `Super + Ctrl + W`. Zobacz [tła](40-backgrounds.md), aby dodać własne.

Jeszcze więcej motywów znajdziesz na [stronie z dodatkowymi motywami](https://omarchy.org/themes/), a nawet możesz [stworzyć własny motyw](43-making-your-own-theme.md).

### Kursory myszy

Otwórz _Wygląd > Kursory > Wybierz_, aby zobaczyć podgląd zestawów w bieżących kolorach. **Kite**, domyślny, ma złożony wskaźnik i wirujący pierścień. **Arcade** łączy schodkowe krawędzie i pikselową klepsydrę z ikonami Arcade. Oba podążają za twoimi kolorami, gdy zmieniasz motywy. Wybierz **Adwaita**, aby wrócić do standardowego kursora.

Motywy kursorów, które instalujesz samodzielnie, z pakietu lub w `~/.local/share/icons`, pojawiają się w tym samym selektorze z własnym podglądem. Zachowują własne kolory.

Możesz też uruchomić `omarchy cursors list`, `omarchy cursors current` i `omarchy cursors set Kite`. Zainstaluj zestaw z repozytorium Git w _Wygląd > Kursory > Zainstaluj_ lub za pomocą `omarchy cursors install <git-url>`. Aby usunąć zestaw, użyj _Wygląd > Kursory > Usuń_ lub `omarchy cursors remove <name>`. Usunięcie aktywnego zestawu przywraca Kite.

Wskaźnik na pulpicie zmienia się natychmiast. Jeśli okno nadal pokazuje poprzedni wskaźnik, zamknij aplikację i otwórz ją ponownie z launchera. Aplikacje Qt, Electron, XWayland i Flatpak mogą zachować kursor, który wczytały przy uruchomieniu. Terminal, który był już otwarty, może przekazać poprzedni wybór swoim procesom potomnym.

### Ikony aplikacji

Ikony w launcherze aplikacji i w doku są rysowane w kolorach twojego motywu, więc zmieniają się wraz z nim. Pochodzą z zestawu ikon, który wybierasz niezależnie od motywu w _Wygląd > Ikony > Wybierz_, na podstawie podglądów każdego zestawu, w ten sam sposób, w jaki wybierasz motyw:

- _Papercraft_ to domyślny: wszystko, co jest zainstalowane, narysowane w jednym stylu. Aplikacje znane ze swojego logo, takie jak Chrome, HEY czy YouTube, zachowują jego kształt i przyjmują kolory motywu.
- _Arcade_ rysuje te same aplikacje jako 8-bitową grafikę pikselową, tak jak zrobiłaby to stara konsola do gier.
- _Original_ pokazuje każdą aplikację z ikoną, którą nadał jej twórca.

#### Instalowanie i tworzenie zestawów ikon

Możesz zainstalować zestaw ikon stworzony przez kogoś innego za pomocą _Wygląd > Ikony > Zainstaluj_ (lub `omarchy icons install <git url>`) i usunąć go ponownie w _Wygląd > Ikony > Usuń_. _Wygląd > Ikony > Aktualizuj_ pobiera najnowszą wersję zainstalowanych przez ciebie zestawów.

Aby stworzyć własny, umieść swoje ikony w `~/.config/omarchy/icons/<name>/`, jeden plik na aplikację, nazwany zgodnie z linią `Icon=` w pliku `.desktop` aplikacji (jej wpisie w launcherze):

- Plik zakończony na `.svg` jest pokazywany taki, jaki jest.
- Plik zakończony na `.svg.tpl` jest rysowany w kolorach motywu: wpisz `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` lub `{{ icon_orange }}` tam, gdzie ma się znaleźć kolor.
- Dodaj `preview.png`, aby pokazać swój zestaw w selektorze. Bez niego Omarchy rysuje podgląd na podstawie twoich ikon.

Domyślny zestaw w `/usr/share/omarchy/icons/papercraft/` to dobre miejsce, od którego warto zacząć. Aby zmienić pojedynczą ikonę domyślnego zestawu, umieść swoją wersję w `~/.config/omarchy/icons/papercraft/`.

### Uruchamianie i logowanie

Ekran, który prosi o hasło do dysku podczas uruchamiania komputera, oraz ekran logowania również podążają za motywem. Za każdym razem, gdy zmieniasz motyw, przejmują jego tło, kolory tekstu, akcentu i czerwieni, więc nie ma osobnego wyglądu odblokowywania do wyboru. Na Macach z Apple Silicon ekran hasła do dysku zachowuje domyślny wygląd Omarchy niezależnie od motywu.

![Ekran hasła do dysku w trzech motywach, każdy z logo Omarchy i polem hasła w kolorach danego motywu](images/themes-login.webp)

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
