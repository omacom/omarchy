# Темы

Тема одним разом задаёт цвета и фон всей системы. В Omarchy есть двадцать три красивые темы. Выбрать одну из них можно через _Внешний вид > Тема_ в меню Omarchy (`Super + Space`) или сразу перейти к выбору темы с помощью `Super + Ctrl + T`.

Каждая тема оформляет рабочий стол, терминал, Neovim, монитор активности (btop), ваш браузер (Chrome, Chromium, Edge или Brave) и всю оболочку Omarchy: верхнюю панель, меню, уведомления, всплывающие окна громкости и яркости, а также экран блокировки. Для Obsidian тему Omarchy нужно вручную выбрать через _Внешний вид > Темы_ внутри приложения.

У тем есть набор фоновых изображений, между которыми можно выбирать с помощью `Super + Ctrl + W`. О том, как добавить свои, см. [фоновые изображения](40-backgrounds.md).

Ещё больше тем можно найти на [странице дополнительных тем](https://omarchy.org/themes/) или даже [создать свою тему](43-making-your-own-theme.md).

### Курсоры мыши

Откройте _Внешний вид > Курсоры_, чтобы посмотреть наборы в ваших текущих цветах. У **Kite** складной указатель и вращающееся кольцо. **Arcade** сочетает ступенчатые края и пиксельные песочные часы со значками Arcade. Оба следуют за вашими цветами, когда вы меняете темы. Выберите **Adwaita**, чтобы вернуться к стандартному курсору.

Темы курсоров, которые вы устанавливаете сами, из пакета или в `~/.local/share/icons`, появляются в том же средстве выбора со своим собственным предварительным просмотром. Они сохраняют свои собственные цвета.

Также можно выполнить `omarchy cursors list`, `omarchy cursors current` и `omarchy cursors set Kite`. Установить набор из репозитория Git можно через _Установка > Стиль > Курсоры_ или с помощью `omarchy cursors install <git-url>`. Чтобы удалить набор, используйте _Удаление > Курсоры_ или `omarchy cursors remove <name>`. При удалении активного набора возвращается Adwaita.

Указатель на рабочем столе меняется сразу. Если в окне всё ещё показан предыдущий указатель, закройте и снова откройте приложение из средства запуска. Приложения Qt, Electron, XWayland и Flatpak могут сохранять курсор, который они загрузили при запуске. Терминал, который у вас уже был открыт, может передать предыдущий выбор своим дочерним процессам.

### Значки приложений

Значки в средстве запуска приложений и в доке рисуются в цветах вашей темы, поэтому меняются вместе с ней. Они берутся из набора значков, который вы выбираете отдельно от темы через _Внешний вид > Значки_ по предварительным просмотрам каждого набора, так же как вы выбираете тему:

- _Papercraft_ — вариант по умолчанию: всё установленное нарисовано в одном стиле. Приложения, узнаваемые по своему логотипу, такие как Chrome, HEY или YouTube, сохраняют свою форму и приобретают цвета темы.
- _Arcade_ рисует те же приложения в виде 8-битной пиксельной графики, как это сделала бы старая игровая консоль.
- _Original_ показывает каждое приложение со значком, который ему дал его создатель.

#### Установка и создание наборов значков

Набор значков, который сделал кто-то другой, можно установить через _Установка > Стиль > Значки_ (или `omarchy icons install <git url>`), а снова удалить через _Удаление > Значки_. _Обновление > Дополнительные значки_ получает последнюю версию установленных у вас наборов.

Чтобы создать свой собственный набор, поместите свои значки в `~/.config/omarchy/icons/<name>/`, по одному файлу на приложение, названному в соответствии со строкой `Icon=` из `.desktop`-файла приложения (его записи в средстве запуска):

- Файл, заканчивающийся на `.svg`, показывается как есть.
- Файл, заканчивающийся на `.svg.tpl`, рисуется в цветах темы: пишите `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` или `{{ icon_orange }}` там, где должен быть цвет.
- Добавьте `preview.png`, чтобы показать ваш набор в средстве выбора. Без него Omarchy нарисует предварительный просмотр из ваших значков.

Набор по умолчанию в `/usr/share/omarchy/icons/papercraft/` — хорошее место, с которого можно начать. Чтобы изменить один значок из набора по умолчанию, поместите свою версию в `~/.config/omarchy/icons/papercraft/`.

### Загрузка и вход

Экран, который запрашивает пароль от вашего диска при запуске компьютера, и экран входа тоже следуют за темой. Каждый раз, когда вы переключаете темы, они перенимают её фон, цвета текста, акцентный и красный цвета, поэтому отдельного оформления разблокировки выбирать не нужно. На Mac с Apple Silicon экран пароля диска сохраняет внешний вид Omarchy по умолчанию, какой бы ни была тема.

![Экран пароля диска в трёх темах, в каждой логотип Omarchy и поле пароля выполнены в цветах этой темы](images/themes-login.webp)

### Темы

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
