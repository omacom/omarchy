# Теми

Темата задава наведнъж цветовете и фона на цялата система. Omarchy идва с двайсет и три красиви теми. Можете да избирате между тях чрез _Външен вид > Тема_ в менюто на Omarchy (`Super + Space`) или да преминете директно към избора на тема с `Super + Ctrl + T`.

Всяка тема оформя работния плот, терминала, Neovim, Activity Monitor (btop), браузъра ви (Chrome, Chromium, Edge или Brave) и цялата обвивка на Omarchy: горната лента, менюто, известията, изскачащите прозорци за сила на звука и яркост и заключения екран. За Obsidian трябва ръчно да изберете темата на Omarchy чрез _Външен вид > Теми_ вътре в приложението.

Темите имат набор от фонови изображения, между които можете да избирате с `Super + Ctrl + W`. Вижте [фонове](40-backgrounds.md), за да добавите свои собствени.

Още повече теми можете да намерите на [страницата с допълнителни теми](https://omarchy.org/themes/) или дори да [направите своя собствена тема](43-making-your-own-theme.md).

### Курсори на мишката

Отворете _Външен вид > Курсори_, за да прегледате комплектите в текущите ви цветове. **Kite**, този по подразбиране, има сгънат показалец и въртящ се пръстен. **Arcade** съчетава стъпаловидни ръбове и пикселен пясъчен часовник с иконите Arcade. И двата следват цветовете ви, когато сменяте темите. Изберете **Adwaita**, за да се върнете към стандартния курсор.

Темите за курсори, които инсталирате сами, от пакет или в `~/.local/share/icons`, се показват в същия инструмент за избор със собствен предварителен преглед. Те запазват собствените си цветове.

Можете също да изпълните `omarchy cursors list`, `omarchy cursors current` и `omarchy cursors set Kite`. Инсталирайте комплект от Git хранилище под _Инсталиране > Стил > Курсори_ или с `omarchy cursors install <git-url>`. За да премахнете един, използвайте _Премахване > Курсори_ или `omarchy cursors remove <name>`. Премахването на активния комплект връща Kite.

Показалецът на работния плот се променя веднага. Ако даден прозорец все още показва предишния показалец, затворете приложението и го отворете отново от стартовия панел. Приложенията Qt, Electron, XWayland и Flatpak могат да запазят курсора, който са заредили при стартиране. Терминал, който вече сте отворили, може да предаде предишния избор на дъщерните си процеси.

### Икони на приложения

Иконите в стартовия панел за приложения и в дока са нарисувани в цветовете на темата ви, така че се променят заедно с нея. Те идват от комплект икони, който избирате отделно от темата под _Външен вид > Икони_, от предварителните прегледи на всеки комплект, по същия начин, по който избирате тема:

- _Papercraft_ е този по подразбиране: всичко, което идва инсталирано, нарисувано в един стил. Приложенията, познати по логото си, като Chrome, HEY или YouTube, запазват формата му и приемат цветовете на темата.
- _Arcade_ рисува същите приложения като 8-битово пикселно изкуство, както би направила стара игрова конзола.
- _Original_ показва всяко приложение с иконата, която му е дал създателят му.

#### Инсталиране и създаване на комплекти икони

Можете да инсталирате комплект икони, създаден от някой друг, с _Инсталиране > Стил > Икони_ (или `omarchy icons install <git url>`) и да го премахнете отново под _Премахване > Икони_. _Актуализация > Допълнителни икони_ изтегля най-новата версия на комплектите, които сте инсталирали.

За да създадете свой собствен, поставете иконите си в `~/.config/omarchy/icons/<name>/`, по един файл за приложение, кръстен на реда `Icon=` от `.desktop` файла на приложението (неговия запис в стартовия панел):

- Файл, завършващ на `.svg`, се показва такъв, какъвто е.
- Файл, завършващ на `.svg.tpl`, се рисува в цветовете на темата: напишете `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` или `{{ icon_orange }}` там, където отива цвят.
- Добавете `preview.png`, за да покажете комплекта си в инструмента за избор. Без такъв Omarchy рисува предварителен преглед от иконите ви.

Комплектът по подразбиране в `/usr/share/omarchy/icons/papercraft/` е добро място, откъдето да започнете. За да промените една икона от комплекта по подразбиране, поставете вашата версия в `~/.config/omarchy/icons/papercraft/`.

### Стартиране и влизане

Екранът, който иска паролата за диска ви, когато компютърът се стартира, и екранът за влизане също следват темата. Всеки път, когато сменяте темите, те приемат нейните цветове за фон, текст, акцент и червено, така че няма отделен дизайн за отключване, който да избирате. На Mac компютри с Apple Silicon екранът за парола за диска запазва външния вид по подразбиране на Omarchy, каквато и да е темата.

![Екранът за парола за диска в три теми, всяка с логото на Omarchy и поле за парола в цветовете на тази тема](images/themes-login.webp)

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
