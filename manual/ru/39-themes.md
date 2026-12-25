# Темы

Тема одним махом задаёт цвета и фон всей системы. В Omarchy двадцать три красивые темы. Выбрать одну из них можно через _Оформление > Тема > Выбрать_ в меню Omarchy (`Super + Space`) или сразу перейти к выбору темы с помощью `Super + Ctrl + T`.

Каждая тема оформляет рабочий стол, терминал, Neovim, Activity Monitor (btop), ваш браузер (Chrome, Chromium, Edge или Brave) и всю оболочку Omarchy: верхнюю панель, меню, уведомления, всплывающие окна громкости и яркости и экран блокировки. Для Obsidian тему Omarchy нужно вручную выбрать через _Оформление > Темы_ внутри приложения.

У тем есть набор фоновых изображений, между которыми можно переключаться с помощью `Super + Ctrl + W`. О том, как добавить свои, см. в разделе [фоновые изображения](40-backgrounds.md).

Ещё больше тем можно найти на [странице дополнительных тем](https://omarchy.org/themes/) или даже [создать свою собственную тему](43-making-your-own-theme.md).

### Курсоры мыши

Откройте _Оформление > Курсоры > Выбрать_, чтобы предварительно посмотреть наборы в ваших текущих цветах. **Kite**, набор по умолчанию, имеет сложенный указатель и вращающееся кольцо. **Arcade** сочетает ступенчатые края и пиксельные песочные часы со значками Arcade. Оба набора следуют за вашими цветами при смене тем. Выберите **Adwaita**, чтобы вернуться к стандартному курсору.

Темы курсоров, которые вы устанавливаете сами, из пакета или в `~/.local/share/icons`, появляются в том же средстве выбора с собственным предварительным просмотром. Они сохраняют свои собственные цвета.

Также можно выполнить `omarchy cursors list`, `omarchy cursors current` и `omarchy cursors set Kite`. Установить набор из Git-репозитория можно через _Оформление > Курсоры > Установить_ или с помощью `omarchy cursors install <git-url>`. Чтобы удалить набор, используйте _Оформление > Курсоры > Удалить_ или `omarchy cursors remove <name>`. Удаление активного набора возвращает Kite.

Указатель на рабочем столе меняется сразу. Если в окне по-прежнему отображается предыдущий указатель, закройте приложение и снова откройте его из средства запуска. Приложения Qt, Electron, XWayland и Flatpak могут сохранять курсор, который они загрузили при запуске. Уже открытый терминал может передать предыдущий выбор своим дочерним процессам.

### Значки приложений

Значки в средстве запуска приложений и в доке нарисованы в цветах вашей темы, поэтому они меняются вместе с ней. Они берутся из набора значков, который вы выбираете отдельно от темы через _Оформление > Значки > Выбрать_, по предварительному просмотру каждого набора, так же, как вы выбираете тему:

- _Papercraft_ — набор по умолчанию: всё, что установлено, нарисовано в одном стиле. Приложения, узнаваемые по своему логотипу, такие как Chrome, HEY или YouTube, сохраняют его форму и принимают цвета темы.
- _Arcade_ рисует те же приложения в виде 8-битного пиксельного рисунка, как это сделала бы старая игровая консоль.
- _Original_ показывает каждое приложение со значком, который дал ему его создатель.

#### Установка и создание наборов значков

Вы можете установить набор значков, созданный кем-то другим, через _Оформление > Значки > Установить_ (или `omarchy icons install <git url>`) и снова удалить его через _Оформление > Значки > Удалить_. _Оформление > Значки > Обновить_ загружает последнюю версию установленных у вас наборов.

Чтобы создать свой собственный набор, поместите значки в `~/.config/omarchy/icons/<name>/`, по одному файлу на приложение, названному по строке `Icon=` в файле `.desktop` приложения (его записи в средстве запуска):

- Файл, оканчивающийся на `.svg`, показывается как есть.
- Файл, оканчивающийся на `.svg.tpl`, рисуется в цветах темы: напишите `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` или `{{ icon_orange }}` там, где должен быть цвет.
- Добавьте `preview.png`, чтобы показать ваш набор в средстве выбора. Без него Omarchy составит предварительный просмотр из ваших значков.

Набор по умолчанию в `/usr/share/omarchy/icons/papercraft/` — хорошая отправная точка. Чтобы изменить один значок набора по умолчанию, поместите свою версию в `~/.config/omarchy/icons/papercraft/`.

### Загрузка и вход в систему

Экран, который запрашивает пароль вашего диска при запуске компьютера, и экран входа в систему тоже следуют за темой. При каждой смене темы они перенимают её фон, цвета текста, акцентный и красный цвета, поэтому отдельный дизайн разблокировки выбирать не нужно. На компьютерах Mac с Apple Silicon экран ввода пароля диска сохраняет стандартный внешний вид Omarchy независимо от темы.

![Экран ввода пароля диска в трёх темах, в каждой логотип Omarchy и поле для пароля выполнены в цветах этой темы](images/themes-login.webp)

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
