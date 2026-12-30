# Теме

Тема одједном поставља боје и позадину целог система. Omarchy долази са двадесет осам прелепих тема. Можете да бирате између њих преко _Appearance > Theme > Choose_ у Omarchy менију (`Super + Space`) или да директно скочите до бирача тема помоћу `Super + Ctrl + T`.

Свака тема стилизује радну површину, терминал, Neovim, Activity Monitor (btop), ваш прегледач (Chrome, Chromium, Edge или Brave) и цело Omarchy окружење: горњу траку, мени, обавештења, искачуће прозоре за јачину звука и осветљеност и екран за закључавање. За Obsidian морате ручно да изаберете Omarchy тему преко _Appearance > Themes_ унутар апликације.

Теме имају скуп позадинских слика између којих можете да бирате помоћу `Super + Ctrl + W`. Погледајте [позадине](40-backgrounds.md) за додавање сопствених.

_Vintage Machines_ је засебна картица при самом крају. Притисните `Enter` да је отворите и изаберите _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ и _Omac OS X_, који целу радну површину претварају у други рачунар, са сопственим иконама, показивачима, насловним тракама, траком, чуварем екрана и екраном за закључавање. `Escape` враћа назад.

Последња картица, _More themes_, отвара теме које је направила заједница на [themes.omarchy.org](https://themes.omarchy.org). Куцајте да претражите и притисните `Enter` да инсталирате ону коју сте изабрали и пређете на њу. _Appearance > Theme > Update_ преузима њихове најновије верзије. Можете и да [направите сопствену тему](43-making-your-own-theme.md).

### Показивачи миша

Отворите _Appearance > Cursors > Choose_ да прегледате комплете у вашим тренутним бојама. **Kite**, подразумевани, има пресавијени показивач и прстен који се окреће. **Arcade** упарује степенасте ивице и пешчани сат од пиксела са Arcade иконама. **Monolith** је онај трезвени: клин без репа, равне ивице и оштре углове свуда, и прстен од блокова за чекање. Сва три прате ваше боје када мењате теме. Изаберите **Adwaita** да се вратите на стандардни показивач.

Теме показивача које сами инсталирате, из пакета или у `~/.local/share/icons`, појављују се у истом бирачу са сопственим прегледом. Оне задржавају сопствене боје.

Можете да покренете и `omarchy cursors list`, `omarchy cursors current` и `omarchy cursors set Kite`. Инсталирајте комплет из Git складишта под _Appearance > Cursors > Install_ или помоћу `omarchy cursors install <git-url>`. Да уклоните један, користите _Appearance > Cursors > Remove_ или `omarchy cursors remove <name>`. Уклањање активног комплета враћа Kite.

Показивач на радној површини мења се одмах. Ако прозор и даље приказује претходни показивач, затворите апликацију и поново је отворите из покретача. Qt, Electron, XWayland и Flatpak апликације могу да задрже показивач који су учитале при покретању. Терминал који сте већ имали отворен може претходни избор да пренесе својим подпроцесима.

### Иконе апликација

Иконе у покретачу апликација и на доку цртају се у бојама ваше теме, па се мењају заједно с њом. Долазе из комплета икона, који бирате одвојено од теме под _Appearance > Icons > Choose_, из прегледа сваког комплета, на исти начин на који бирате тему:

- _Papercraft_ је подразумевани: све што долази инсталирано, нацртано у једном стилу. Апликације познате по свом логотипу, као што су Chrome, HEY или YouTube, задржавају његов облик и преузимају боје теме.
- _Arcade_ црта исте апликације као 8-битну пиксел уметност, као што би то радила стара играчка конзола.
- _Original_ приказује сваку апликацију са иконом коју јој је дао њен творац.

#### Инсталирање и прављење комплета икона

Можете да инсталирате комплет икона који је неко други направио помоћу _Appearance > Icons > Install_ (или `omarchy icons install <git url>`), а да га поново уклоните под _Appearance > Icons > Remove_. _Appearance > Icons > Update_ преузима најновију верзију комплета које имате инсталиране.

Да направите сопствени, ставите своје иконе у `~/.config/omarchy/icons/<name>/`, по једну датотеку по апликацији, именовану према линији `Icon=` у `.desktop` датотеци апликације (њеном уносу у покретачу):

- Датотека која се завршава на `.svg` приказује се таква каква јесте.
- Датотека која се завршава на `.svg.tpl` црта се у бојама теме: напишите `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` или `{{ icon_orange }}` где иде боја.
- Додајте `preview.png` да прикажете свој комплет у бирачу. Без њега, Omarchy црта преглед из ваших икона.

Подразумевани комплет у `/usr/share/omarchy/icons/papercraft/` добро је место за почетак. Да промените једну икону подразумеваног комплета, ставите своју верзију у `~/.config/omarchy/icons/papercraft/`.

### Покретање и пријава

Екран који тражи лозинку вашег диска када се рачунар покреће, као и екран за пријаву, такође прате тему. Сваки пут када промените тему, они преузимају њену позадину, боје текста, акцентну и црвену боју, као и њену сопствену слику уместо Omarchy логотипа ако је има, тако да нема засебног дизајна за откључавање који треба бирати. Тема може да има и слику за екран за гашење. На Apple Silicon Mac рачунарима, екран за лозинку диска задржава подразумевани изглед Omarchy-ја каква год да је тема.

![Екран за лозинку диска у три теме, свака са Omarchy логотипом и пољем за лозинку у бојама те теме](images/themes-login.webp)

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
