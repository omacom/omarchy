# Теме

Тема одједном поставља боје и позадину целог система. Omarchy долази са двадесет три прелепе теме. Можете да бирате између њих преко _Изглед > Тема_ у Omarchy менију (`Super + Space`) или да пређете директно на бирач тема помоћу `Super + Ctrl + T`.

Свака тема стилизује радну површину, терминал, Neovim, Activity Monitor (btop), ваш прегледач (Chrome, Chromium, Edge или Brave) и целу Omarchy љуску: горњу траку, мени, обавештења, искачуће прозоре за јачину звука и осветљеност и закључани екран. За Obsidian, морате ручно да изаберете Omarchy тему преко _Изглед > Теме_ унутар апликације.

Теме имају скуп позадинских слика између којих можете да бирате помоћу `Super + Ctrl + W`. Погледајте [позадине](40-backgrounds.md) за додавање сопствених.

Још више тема можете пронаћи на [страници са додатним темама](https://omarchy.org/themes/) или чак [направити сопствену тему](43-making-your-own-theme.md).

### Иконе апликација

Иконе у покретачу апликација и на доку нацртане су у бојама ваше теме, па се мењају заједно са њом. Оне потичу из скупа икона, који бирате одвојено од теме под _Изглед > Иконе_, из прегледа сваког скупа, на исти начин на који бирате тему:

- _Papercraft_ је подразумевани: све што долази инсталирано, нацртано у једном стилу. Апликације познате по свом логотипу, као што су Chrome, HEY или YouTube, задржавају свој облик и преузимају боје теме.
- _Arcade_ црта исте апликације као пикселску графику од 8 бита, као што би то радила стара играчка конзола.
- _Original_ приказује сваку апликацију са иконом коју јој је дао њен творац.

#### Инсталирање и прављење скупова икона

Скуп икона који је направио неко други можете да инсталирате помоћу _Инсталирање > Стил > Иконе_ (или `omarchy icons install <git url>`), а да га поново уклоните под _Уклањање > Иконе_. _Ажурирање > Додатне иконе_ преузима најновију верзију скупова које сте инсталирали.

Да бисте направили сопствени, ставите своје иконе у `~/.config/omarchy/icons/<name>/`, по једну датотеку за сваку апликацију, именовану према линији `Icon=` из `.desktop` датотеке те апликације (њеног уноса у покретачу):

- Датотека која се завршава на `.svg` приказује се онаква каква јесте.
- Датотека која се завршава на `.svg.tpl` црта се у бојама теме: напишите `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` или `{{ icon_orange }}` тамо где иде боја.
- Додајте `preview.png` да бисте свој скуп приказали у бирачу. Без тога, Omarchy црта преглед на основу ваших икона.

Подразумевани скуп у `/usr/share/omarchy/icons/papercraft/` добро је место за почетак. Да бисте променили једну икону подразумеваног скупа, ставите своју верзију у `~/.config/omarchy/icons/papercraft/`.

### Покретање и пријављивање

Екран који тражи лозинку вашег диска када се рачунар покрене и екран за пријављивање такође прате тему. Сваки пут када промените тему, они преузимају њену позадину, текст, акцентну и црвену боју, тако да не постоји посебан дизајн за откључавање који треба бирати. На рачунарима Apple Silicon Mac, екран за лозинку диска задржава подразумевани изглед система Omarchy без обзира на тему.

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
