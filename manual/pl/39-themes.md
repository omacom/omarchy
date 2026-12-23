# Motywy

Motyw ustawia kolory i tło całego systemu naraz. Omarchy zawiera dwadzieścia trzy piękne motywy. Możesz wybierać między nimi przez _Wygląd > Motyw_ w menu Omarchy (`Super + Space`) albo przejść bezpośrednio do selektora motywów za pomocą `Super + Ctrl + T`.

Każdy motyw stylizuje pulpit, terminal, Neovim, Monitor aktywności (btop), Twoją przeglądarkę (Chrome, Chromium, Edge lub Brave) oraz całą powłokę Omarchy: górny pasek, menu, powiadomienia, wyskakujące okienka głośności i jasności oraz ekran blokady. W przypadku Obsidian musisz ręcznie wybrać motyw Omarchy przez _Wygląd > Motywy_ wewnątrz aplikacji.

Motywy mają zestaw obrazów tła, spośród których możesz wybierać za pomocą `Super + Ctrl + W`. Zobacz [tła](40-backgrounds.md), aby dowiedzieć się, jak dodać własne.

Jeszcze więcej motywów znajdziesz na [stronie z dodatkowymi motywami](https://omarchy.org/themes/), a nawet możesz [stworzyć własny motyw](43-making-your-own-theme.md).

### Ikony aplikacji

Ikony w programie uruchamiającym aplikacje i w docku są rysowane w kolorach Twojego motywu, więc zmieniają się wraz z nim. Pochodzą one z zestawu ikon, który wybierasz osobno od motywu w _Wygląd > Ikony_, spośród podglądów każdego zestawu, w ten sam sposób, w jaki wybierasz motyw:

- _Papercraft_ jest domyślny: wszystko, co jest zainstalowane, narysowane w jednym stylu. Aplikacje znane ze swojego logo, jak Chrome, HEY czy YouTube, zachowują jego kształt i przyjmują kolory motywu.
- _Arcade_ rysuje te same aplikacje jako 8-bitową grafikę pikselową, tak jak zrobiłaby to stara konsola do gier.
- _Original_ pokazuje każdą aplikację z ikoną, jaką nadał jej jej twórca.

#### Instalowanie i tworzenie zestawów ikon

Możesz zainstalować zestaw ikon stworzony przez kogoś innego za pomocą _Zainstaluj > Styl > Ikony_ (lub `omarchy icons install <git url>`), a usunąć go ponownie w _Usuń > Ikony_. _Aktualizacja > Dodatkowe ikony_ pobiera najnowszą wersję zestawów, które masz zainstalowane.

Aby stworzyć własny zestaw, umieść swoje ikony w `~/.config/omarchy/icons/<name>/`, po jednym pliku na aplikację, nazwanym zgodnie z linią `Icon=` pliku `.desktop` danej aplikacji (jej wpisem uruchamiającym):

- Plik kończący się na `.svg` jest pokazywany tak, jak jest.
- Plik kończący się na `.svg.tpl` jest rysowany w kolorach motywu: wpisz `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` lub `{{ icon_orange }}` tam, gdzie ma się znaleźć kolor.
- Dodaj `preview.png`, aby pokazać swój zestaw w selektorze. Bez niego Omarchy narysuje podgląd na podstawie Twoich ikon.

Domyślny zestaw w `/usr/share/omarchy/icons/papercraft/` to dobre miejsce, od którego warto zacząć. Aby zmienić pojedynczą ikonę domyślnego zestawu, umieść swoją wersję w `~/.config/omarchy/icons/papercraft/`.

### Uruchamianie i logowanie

Ekran, który pyta o hasło dysku podczas uruchamiania komputera, oraz ekran logowania również podążają za motywem. Za każdym razem, gdy zmieniasz motyw, przejmują one jego tło, kolory tekstu, akcentu i czerwieni, więc nie ma osobnego wyglądu ekranu odblokowywania do wyboru. Na Macach z Apple Silicon ekran hasła dysku zachowuje domyślny wygląd Omarchy niezależnie od motywu.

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
