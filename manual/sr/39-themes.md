# Теме

Тема поставља боје и позадину целог система одједном. Omarchy долази са двадесет три прелепе теме. Можете да бирате између њих преко _Изглед > Тема_ у Omarchy менију (`Super + Space`) или да директно скочите на бирач тема помоћу `Super + Ctrl + T`.

Свака тема стилизује радну површину, терминал, Neovim, Activity Monitor (btop), ваш прегледач (Chrome, Chromium, Edge или Brave) и целу Omarchy љуску: горњу траку, мени, обавештења, искачуће прозоре за јачину звука и осветљеност и екран за закључавање. За Obsidian морате ручно да изаберете Omarchy тему преко _Изглед > Теме_ унутар апликације.

Теме имају скуп слика позадине између којих можете да бирате помоћу `Super + Ctrl + W`. Погледајте [позадине](40-backgrounds.md) да бисте додали своје.

Још више тема можете да пронађете на [страници са додатним темама](https://omarchy.org/themes/) или чак да [направите сопствену тему](43-making-your-own-theme.md).

### Курзори миша

Отворите _Изглед > Курзори_ да бисте прегледали скупове у вашим тренутним бојама. **Kite**, подразумевани, има савијени показивач и прстен који се окреће. **Arcade** упарује степенасте ивице и пикселни пешчани сат са Arcade иконама. Оба прате ваше боје када мењате теме. Изаберите **Adwaita** да бисте се вратили на стандардни курзор.

Теме курзора које сами инсталирате, из пакета или у `~/.local/share/icons`, појављују се у истом бирачу са сопственим прегледом. Задржавају сопствене боје.

Можете да покренете и `omarchy cursors list`, `omarchy cursors current` и `omarchy cursors set Kite`. Инсталирајте скуп из Git репозиторијума под _Инсталирај > Стил > Курзори_ или помоћу `omarchy cursors install <git-url>`. Да бисте уклонили један, користите _Уклони > Курзори_ или `omarchy cursors remove <name>`. Уклањање активног скупа враћа Kite.

Показивач на радној површини се мења одмах. Ако прозор и даље приказује претходни показивач, затворите апликацију и поново је отворите из покретача. Qt, Electron, XWayland и Flatpak апликације могу да задрже курзор који су учитале при покретању. Терминал који сте већ имали отворен може да пренесе претходни избор на своје подређене процесе.

### Иконе апликација

Иконе у покретачу апликација и доку нацртане су у бојама ваше теме, па се мењају заједно са њом. Долазе из скупа икона, који бирате одвојено од теме под _Изглед > Иконе_, из прегледа сваког скупа, на исти начин на који бирате тему:

- _Papercraft_ је подразумевани: све што долази инсталирано, нацртано у једном стилу. Апликације познате по свом логоу, као што су Chrome, HEY или YouTube, задржавају његов облик и преузимају боје теме.
- _Arcade_ црта исте апликације као 8-битну пиксел уметност, као што би то радила стара играћа конзола.
- _Original_ приказује сваку апликацију са иконом коју јој је дао њен творац.

#### Инсталирање и прављење скупова икона

Можете да инсталирате скуп икона који је неко други направио помоћу _Инсталирај > Стил > Иконе_ (или `omarchy icons install <git url>`), и да га поново уклоните под _Уклони > Иконе_. _Ажурирај > Додатне иконе_ преузима најновију верзију скупова које сте инсталирали.

Да бисте направили сопствени, ставите своје иконе у `~/.config/omarchy/icons/<name>/`, по једну датотеку по апликацији, названу према линији `Icon=` у `.desktop` датотеци апликације (њеном уносу у покретачу):

- Датотека која се завршава на `.svg` приказује се таква каква јесте.
- Датотека која се завршава на `.svg.tpl` црта се у бојама теме: напишите `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` или `{{ icon_orange }}` тамо где иде боја.
- Додајте `preview.png` да бисте приказали свој скуп у бирачу. Без њега, Omarchy црта преглед из ваших икона.

Подразумевани скуп у `/usr/share/omarchy/icons/papercraft/` добро је место за почетак. Да бисте променили једну икону подразумеваног скупа, ставите своју верзију у `~/.config/omarchy/icons/papercraft/`.

### Покретање и пријава

Екран који тражи лозинку вашег диска када се рачунар покреће, као и екран за пријаву, такође прате тему. Сваки пут када промените тему, они преузимају њену позадину, текст, акцентну и црвену боју, па не постоји посебан дизајн откључавања који треба бирати. На Apple Silicon Mac рачунарима, екран за лозинку диска задржава подразумевани Omarchy изглед без обзира на тему.

![Екран за лозинку диска у три теме, сваки са Omarchy логоом и пољем за лозинку у бојама те теме](images/themes-login.webp)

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
