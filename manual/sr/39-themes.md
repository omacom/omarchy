# Теме

Тема одједном поставља боје и позадину целог система. Omarchy долази са тридесет прелепих тема. Можете да бирате између њих преко _Изглед > Тема > Изабери_ у Omarchy менију (`Super + Space`) или да директно скочите до избора теме помоћу `Super + Ctrl + T`.

Свака тема стилизује радну површину, терминал, Neovim, Activity Monitor (btop), ваш прегледач (Chrome, Chromium, Edge или Brave) и целу Omarchy шкољку: горњу траку, мени, обавештења, искачуће прозоре за јачину звука и осветљеност и екран за закључавање. За Obsidian морате ручно да изаберете Omarchy тему преко _Изглед > Теме_ унутар апликације.

Теме имају скуп позадинских слика између којих можете да бирате помоћу `Super + Ctrl + W`. Погледајте [позадине](40-backgrounds.md) за додавање сопствених.

_Vintage Machines_ је засебна картица при крају. Притисните `Enter` да је отворите и изаберете између _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ и _Omac OS X_, које целу радну површину претварају у други рачунар, са сопственим иконама, показивачима, насловним тракама, траком, чуваром екрана и екраном за закључавање. `Escape` враћа назад.

Последња картица, _More themes_, отвара теме које је направила заједница на [themes.omarchy.org](https://themes.omarchy.org). Куцајте да претражите и притисните `Enter` да инсталирате ону коју сте изабрали и пређете на њу. _Изглед > Тема > Ажурирај_ добија њихове најновије верзије. Можете и да [направите сопствену тему](43-making-your-own-theme.md).

### Курзори миша

Отворите _Изглед > Курзори > Изабери_ да прегледате скупове у вашим тренутним бојама. **Kite**, подразумевани, има пресавијени показивач и прстен који се окреће. **Arcade** упарује степенасте ивице и пешчани сат од пиксела са Arcade иконама. **Monolith** је онај трезвени: клин без репа, равне ивице и оштри углови свуда, и прстен од блокова за чекање. Сва три прате ваше боје када мењате теме. Изаберите **Adwaita** да се вратите на стандардни курзор.

Теме курзора које сами инсталирате, из пакета или у `~/.local/share/icons`, појављују се у истом изборнику са сопственим прегледом. Задржавају сопствене боје.

Можете да покренете и `omarchy cursors list`, `omarchy cursors current` и `omarchy cursors set Kite`. Инсталирајте скуп из Git репозиторијума под _Изглед > Курзори > Инсталирај_ или помоћу `omarchy cursors install <git-url>`. Да уклоните један, користите _Изглед > Курзори > Уклони_ или `omarchy cursors remove <name>`. Уклањање активног скупа враћа Kite.

Показивач на радној површини се одмах мења. Ако прозор и даље приказује претходни показивач, затворите и поново отворите апликацију из покретача. Qt, Electron, XWayland и Flatpak апликације могу да задрже курзор који су учитале при покретању. Терминал који сте већ имали отворен може претходни избор да пренесе својим подпроцесима.

### Иконе апликација

Иконе у покретачу апликација и на доку цртају се у бојама ваше теме, па се мењају заједно са њом. Потичу из скупа икона, који бирате одвојено од теме под _Изглед > Иконе > Изабери_, из прегледа сваког скупа, на исти начин на који бирате тему:

- _Papercraft_ је подразумевани: све што долази инсталирано, нацртано у једном стилу. Апликације познате по свом логотипу, као што су Chrome, HEY или YouTube, задржавају свој облик и преузимају боје теме.
- _Arcade_ црта исте апликације као 8-битну пиксел уметност, као што би то радила стара играћа конзола.
- _Cutout_ их црта као упадљиве ручно исечене отиске са ивицом од папира. То је скуп са којим _Bound_ долази.
- _Original_ приказује сваку апликацију са иконом коју јој је дао њен аутор.

#### Инсталирање и прављење скупова икона

Можете да инсталирате скуп икона који је неко други направио помоћу _Изглед > Иконе > Инсталирај_ (или `omarchy icons install <git url>`), и да га поново уклоните под _Изглед > Иконе > Уклони_. _Изглед > Иконе > Ажурирај_ преузима најновију верзију скупова које сте инсталирали.

Да направите сопствени, ставите своје иконе у `~/.config/omarchy/icons/<name>/`, по једну датотеку по апликацији, названу према линији `Icon=` у `.desktop` датотеци апликације (њеном уносу у покретачу):

- Датотека која се завршава на `.svg` приказује се каква јесте.
- Датотека која се завршава на `.svg.tpl` црта се у бојама теме: напишите `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` или `{{ icon_orange }}` где иде боја.
- Додајте `preview.png` да прикажете свој скуп у изборнику. Без њега, Omarchy црта преглед из ваших икона.

Подразумевани скуп у `/usr/share/omarchy/icons/papercraft/` је добро место одакле можете да почнете. Да промените једну икону подразумеваног скупа, ставите своју верзију у `~/.config/omarchy/icons/papercraft/`.

### Покретање и пријављивање

Екран који тражи лозинку за ваш диск када се рачунар покреће, као и екран за пријављивање, такође прате тему. Сваки пут када промените тему, они преузимају њену позадину, текст, акцентну и црвену боју, и њену сопствену слику уместо Omarchy логотипа ако је има, па не постоји посебан дизајн за откључавање који треба бирати. Тема може да има и слику за екран за гашење. На Apple Silicon Mac рачунарима екран за лозинку диска задржава подразумевани изглед Omarchy-ја, каква год тема била.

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

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
