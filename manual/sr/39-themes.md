# Теме

Тема одједном поставља боје и позадину целог система. Omarchy долази са двадесет три прелепе теме. Можете да бирате између њих преко _Appearance > Theme_ у Omarchy менију (`Super + Space`) или да директно одете на избор теме помоћу `Super + Ctrl + T`.

Свака тема стилизује радну површину, терминал, Neovim, Activity Monitor (btop), ваш прегледач (Chrome, Chromium, Edge или Brave) и целу Omarchy љуску: горњу траку, мени, обавештења, искачуће прозоре за јачину звука и осветљеност и закључани екран. За Obsidian морате ручно да изаберете Omarchy тему преко _Appearance > Themes_ унутар апликације.

Теме имају скуп слика позадине између којих можете да бирате помоћу `Super + Ctrl + W`. Погледајте [позадине](40-backgrounds.md) за додавање сопствених.

Још тема можете пронаћи на [страници са додатним темама](https://omarchy.org/themes/) или чак [направите сопствену тему](43-making-your-own-theme.md).

### Курсори миша

Отворите _Appearance > Cursors_ да бисте прегледали скупове у вашим тренутним бојама. **Kite** има преклопљени показивач и прстен који се окреће. **Arcade** упарује степенасте ивице и пешчани сат од пиксела са Arcade иконама. Оба прате ваше боје када мењате теме. Изаберите **Adwaita** да бисте се вратили на стандардни курсор.

Теме курсора које сами инсталирате, из пакета или у `~/.local/share/icons`, појављују се у истом избору са сопственим прегледом. Задржавају сопствене боје.

Можете такође да покренете `omarchy cursors list`, `omarchy cursors current` и `omarchy cursors set Kite`. Инсталирајте скуп из Git спремишта под _Install > Style > Cursors_ или помоћу `omarchy cursors install <git-url>`. Да бисте уклонили један, користите _Remove > Cursors_ или `omarchy cursors remove <name>`. Уклањање активног скупа враћа Adwaita.

Показивач на радној површини се одмах мења. Ако прозор и даље приказује претходни показивач, затворите апликацију и поново је отворите из покретача. Qt, Electron, XWayland и Flatpak апликације могу да задрже курсор који су учитале при покретању. Терминал који сте већ имали отворен може претходни избор да пренесе на своје подређене процесе.

### Иконе апликација

Иконе у покретачу апликација и на доку нацртане су у бојама ваше теме, па се мењају заједно са њом. Оне потичу из скупа икона, који бирате одвојено од теме под _Appearance > Icons_, из прегледа сваког скупа, на исти начин на који бирате тему:

- _Papercraft_ је подразумевани: све што долази инсталирано, нацртано у једном стилу. Апликације познате по свом логотипу, као што су Chrome, HEY или YouTube, задржавају његов облик и преузимају боје теме.
- _Arcade_ црта исте апликације као 8-битну пиксел уметност, као што би то урадила стара играчка конзола.
- _Original_ приказује сваку апликацију са иконом коју јој је дао њен аутор.

#### Инсталирање и прављење скупова икона

Можете да инсталирате скуп икона који је неко други направио помоћу _Install > Style > Icons_ (или `omarchy icons install <git url>`) и да га поново уклоните под _Remove > Icons_. _Update > Extra Icons_ преузима најновију верзију скупова које сте инсталирали.

Да бисте направили сопствени, ставите своје иконе у `~/.config/omarchy/icons/<name>/`, по једну датотеку по апликацији, названу према линији `Icon=` у `.desktop` датотеци апликације (њеном уносу у покретачу):

- Датотека која се завршава на `.svg` приказује се онаква каква јесте.
- Датотека која се завршава на `.svg.tpl` црта се у бојама теме: напишите `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` или `{{ icon_orange }}` где иде боја.
- Додајте `preview.png` да бисте приказали свој скуп у избору. Без њега, Omarchy црта преглед из ваших икона.

Подразумевани скуп у `/usr/share/omarchy/icons/papercraft/` добро је место за почетак. Да бисте променили једну икону подразумеваног скупа, ставите своју верзију у `~/.config/omarchy/icons/papercraft/`.

### Покретање и пријава

Екран који тражи лозинку вашег диска када се рачунар покрене и екран за пријаву такође прате тему. Сваки пут када промените теме, они преузимају њену позадину, текст, акцентну и црвену боју, па не постоји посебан дизајн за откључавање који треба бирати. На Apple Silicon Mac рачунарима екран за лозинку диска задржава подразумевани изглед система Omarchy без обзира на тему.

![Екран за лозинку диска у три теме, сваки са Omarchy логотипом и пољем за лозинку у бојама те теме](images/themes-login.webp)

### Теме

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
