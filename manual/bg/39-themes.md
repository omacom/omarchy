# Теми

Темата задава цветовете и фона на цялата система наведнъж. Omarchy предлага двадесет и три красиви теми. Можете да избирате между тях от _Външен вид > Тема_ в менюто на Omarchy (`Super + Space`) или да преминете директно към избора на тема със `Super + Ctrl + T`.

Всяка тема оформя работния плот, терминала, Neovim, Activity Monitor (btop), браузъра ви (Chrome, Chromium, Edge или Brave) и цялата обвивка на Omarchy: горната лента, менюто, известията, изскачащите прозорци за силата на звука и яркостта и заключения екран. За Obsidian трябва ръчно да изберете темата на Omarchy от _Външен вид > Теми_ в самото приложение.

Темите имат набор от фонови изображения, между които можете да избирате със `Super + Ctrl + W`. Вижте [фонове](40-backgrounds.md), за да добавите свои собствени.

Още теми можете да намерите на [страницата с допълнителни теми](https://omarchy.org/themes/) или дори да [създадете своя собствена тема](43-making-your-own-theme.md).

### Курзори на мишката

Отворете _Външен вид > Курзори_, за да прегледате наборите в текущите си цветове. **Kite** има сгънат показалец и въртящ се пръстен. **Arcade** съчетава стъпаловидни ръбове и пикселизиран пясъчен часовник с иконите Arcade. И двата следват цветовете ви, когато сменяте темите. Изберете **Adwaita**, за да се върнете към стандартния курсор.

Темите за курсор, които инсталирате сами, от пакет или в `~/.local/share/icons`, се показват в същия избор със собствен преглед. Те запазват собствените си цветове.

Можете също да изпълните `omarchy cursors list`, `omarchy cursors current` и `omarchy cursors set Kite`. Инсталирайте набор от Git хранилище от _Инсталиране > Стил > Курзори_ или с `omarchy cursors install <git-url>`. За да премахнете един, използвайте _Премахване > Курзори_ или `omarchy cursors remove <name>`. Премахването на активния набор връща Adwaita.

Показалецът на работния плот се променя веднага. Ако прозорец все още показва предишния показалец, затворете приложението и го отворете отново от стартовия панел. Приложенията Qt, Electron, XWayland и Flatpak могат да запазят курсора, който са заредили при стартиране. Терминал, който вече сте имали отворен, може да предаде предишния избор на дъщерните си процеси.

### Икони на приложенията

Иконите в стартовия панел за приложения и в dock се рисуват в цветовете на вашата тема, така че се променят заедно с нея. Те идват от набор от икони, който избирате отделно от темата от _Външен вид > Икони_, от прегледи на всеки набор, по същия начин, по който избирате тема:

- _Papercraft_ е наборът по подразбиране: всичко, което е инсталирано, нарисувано в един стил. Приложенията, познати по логото си, като Chrome, HEY или YouTube, запазват формата си и приемат цветовете на темата.
- _Arcade_ рисува същите приложения като 8-битова пикселна графика, както би направила стара игрова конзола.
- _Original_ показва всяко приложение с иконата, която производителят му е дал.

#### Инсталиране и създаване на набори от икони

Можете да инсталирате набор от икони, създаден от някой друг, от _Инсталиране > Стил > Икони_ (или `omarchy icons install <git url>`) и да го премахнете отново от _Премахване > Икони_. _Актуализиране > Допълнителни икони_ изтегля най-новата версия на наборите, които сте инсталирали.

За да създадете свой собствен, поставете иконите си в `~/.config/omarchy/icons/<name>/`, по един файл за приложение, наречен според реда `Icon=` във файла `.desktop` на приложението (неговия запис в стартовия панел):

- Файл, завършващ на `.svg`, се показва такъв, какъвто е.
- Файл, завършващ на `.svg.tpl`, се рисува в цветовете на темата: напишете `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` или `{{ icon_orange }}` там, където трябва да има цвят.
- Добавете `preview.png`, за да покажете набора си в избора. Без такъв Omarchy рисува преглед от вашите икони.

Наборът по подразбиране в `/usr/share/omarchy/icons/papercraft/` е добро място, от което да започнете. За да промените една икона от набора по подразбиране, поставете вашата версия в `~/.config/omarchy/icons/papercraft/`.

### Стартиране и влизане

Екранът, който иска паролата за диска ви, когато компютърът стартира, и екранът за влизане също следват темата. Всеки път, когато сменяте темите, те приемат нейния фон, текст, акцент и червени цветове, така че няма отделен дизайн за отключване, който да избирате. На Apple Silicon Macs екранът за парола за диска запазва вида по подразбиране на Omarchy, каквато и да е темата.

![Екранът за парола за диска в три теми, всяка с логото на Omarchy и полето за парола в цветовете на тази тема](images/themes-login.webp)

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
