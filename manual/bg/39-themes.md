# Теми

Една тема задава цветовете и фона на цялата система наведнъж. Omarchy се предлага с тридесет красиви теми. Можете да избирате между тях през _Appearance > Theme > Choose_ в менюто на Omarchy (`Super + Space`) или да прескочите директно към селектора на теми с `Super + Ctrl + T`.

Всяка тема оформя работния плот, терминала, Neovim, Activity Monitor (btop), браузъра ви (Chrome, Chromium, Edge или Brave) и цялата обвивка на Omarchy: горната лента, менюто, известията, изскачащите прозорци за силата на звука и яркостта и заключения екран. За Obsidian трябва ръчно да изберете темата на Omarchy през _Appearance > Themes_ вътре в приложението.

Темите имат набор от фонови изображения, между които можете да избирате с `Super + Ctrl + W`. Вижте [фонове](40-backgrounds.md), за да добавите свои собствени.

_Vintage Machines_ е отделна карта близо до края. Натиснете `Enter`, за да я отворите и да изберете от _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_, _Omac OS X_ и _Omarchy XP_, които превръщат целия работен плот в друг компютър, със собствени икони, показалци, заглавни ленти, лента, скрийнсейвър и заключен екран. `Escape` ви връща назад.

Последната карта, _More themes_, отваря темите, създадени от общността, на [themes.omarchy.org](https://themes.omarchy.org). Въвеждайте текст, за да търсите, и натиснете `Enter`, за да инсталирате избраната от вас тема и да преминете към нея. _Appearance > Theme > Update_ изтегля най-новите им версии. Можете също да [създадете своя собствена тема](43-making-your-own-theme.md).

### Курсори на мишката

Отворете _Appearance > Cursors > Choose_, за да прегледате наборите в текущите ви цветове. **Kite**, наборът по подразбиране, има сгънат показалец и въртящ се пръстен. **Arcade** съчетава стъпаловидни ръбове и пикселен пясъчен часовник с иконите Arcade. **Monolith** е трезвият вариант: клин без опашка, прави ръбове и твърди ъгли навсякъде и пръстен от блокчета за изчакване. И трите следват цветовете ви, когато сменяте темите. Изберете **Adwaita**, за да се върнете към стандартния курсор.

Темите за курсори, които инсталирате сами, от пакет или в `~/.local/share/icons`, се появяват в същия инструмент за избор със собствен преглед. Те запазват собствените си цветове.

Можете също да изпълните `omarchy cursors list`, `omarchy cursors current` и `omarchy cursors set Kite`. Инсталирайте набор от Git хранилище през _Appearance > Cursors > Install_ или с `omarchy cursors install <git-url>`. За да премахнете такъв, използвайте _Appearance > Cursors > Remove_ или `omarchy cursors remove <name>`. Премахването на активния набор връща Kite.

Показалецът на работния плот се променя веднага. Ако даден прозорец все още показва предишния показалец, затворете и отворете отново приложението от стартовия панел. Приложенията за Qt, Electron, XWayland и Flatpak могат да запазят курсора, който са заредили при стартиране. Терминал, който вече сте имали отворен, може да предаде предишния избор на дъщерните си процеси.

### Икони на приложения

Иконите в стартовия панел за приложения и в дока са нарисувани в цветовете на вашата тема, така че се променят заедно с нея. Те идват от набор от икони, който избирате отделно от темата през _Appearance > Icons > Choose_, от прегледи на всеки набор, по същия начин, по който избирате тема:

- _Papercraft_ е наборът по подразбиране: всичко, което е инсталирано, нарисувано в един стил. Приложенията, познати по логото си, като Chrome, HEY или YouTube, запазват формата си и приемат цветовете на темата.
- _Arcade_ рисува същите приложения като 8-битово пикселно изкуство, както би направила стара игрова конзола.
- _Cutout_ ги рисува като смели ръчно изрязани отпечатъци с хартиен ръб. Това е наборът, с който се предлага _Bound_.
- _Original_ показва всяко приложение с иконата, която му е дал неговият създател.

#### Инсталиране и създаване на набори от икони

Можете да инсталирате набор от икони, създаден от някой друг, с _Appearance > Icons > Install_ (или `omarchy icons install <git url>`) и да го премахнете отново през _Appearance > Icons > Remove_. _Appearance > Icons > Update_ изтегля най-новата версия на наборите, които сте инсталирали.

За да създадете свой собствен набор, поставете иконите си в `~/.config/omarchy/icons/<name>/`, по един файл за всяко приложение, кръстен на реда `Icon=` от `.desktop` файла на приложението (неговия запис в стартовия панел):

- Файл, завършващ на `.svg`, се показва такъв, какъвто е.
- Файл, завършващ на `.svg.tpl`, се рисува в цветовете на темата: напишете `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` или `{{ icon_orange }}` там, където трябва да има цвят.
- Добавете `preview.png`, за да покажете набора си в инструмента за избор. Без такъв файл Omarchy рисува преглед от вашите икони.

Наборът по подразбиране в `/usr/share/omarchy/icons/papercraft/` е добро място, от което да започнете. За да промените една икона от набора по подразбиране, поставете вашата версия в `~/.config/omarchy/icons/papercraft/`.

### Стартиране и влизане

Екранът, който иска паролата за диска ви, когато компютърът се стартира, и екранът за влизане също следват темата. Всеки път, когато сменяте темите, те приемат нейните цветове за фон, текст, акцент и червено и собствената ѝ картина на мястото на логото на Omarchy, ако има такава, така че няма отделен дизайн за отключване, който да избирате. Една тема може да има картина и за екрана при изключване. На компютри Mac с Apple Silicon екранът за парола за диска запазва външния вид по подразбиране на Omarchy, независимо от темата.

![Екранът за парола за диска в три теми, всяка с логото на Omarchy и полето за парола в цветовете на съответната тема](images/themes-login.webp)

### Темите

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
