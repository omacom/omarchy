# Темы

Тема задаёт цвета и фон всей системы сразу. В Omarchy двадцать три красивые темы. Выбрать между ними можно через _Внешний вид > Тема > Выбрать_ в меню Omarchy (`Super + Space`) или перейти напрямую к выбору темы с помощью `Super + Ctrl + T`.

Каждая тема оформляет рабочий стол, терминал, Neovim, Activity Monitor (btop), ваш браузер (Chrome, Chromium, Edge или Brave) и всю оболочку Omarchy: верхнюю панель, меню, уведомления, всплывающие окна громкости и яркости и экран блокировки. Для Obsidian тему Omarchy нужно вручную выбрать через _Внешний вид > Темы_ внутри приложения.

У тем есть набор фоновых изображений, между которыми можно выбирать с помощью `Super + Ctrl + W`. О том, как добавить свои, см. [фоновые изображения](40-backgrounds.md).

Ещё больше тем можно найти на [странице дополнительных тем](https://omarchy.org/themes/) или даже [создать свою собственную тему](43-making-your-own-theme.md).

### Курсоры мыши

Откройте _Внешний вид > Курсоры > Выбрать_, чтобы предварительно просмотреть наборы в ваших текущих цветах. **Kite**, по умолчанию, имеет сложенный указатель и вращающееся кольцо. **Arcade** сочетает ступенчатые края и пиксельные песочные часы с иконками Arcade. **Monolith** — сдержанный вариант: клин без хвоста, прямые края и жёсткие углы повсюду, а для ожидания — кольцо из блоков. Все три следуют вашим цветам при смене тем. Выберите **Adwaita**, чтобы вернуться к стандартному курсору.

Темы курсоров, которые вы устанавливаете сами, из пакета или в `~/.local/share/icons`, появляются в том же окне выбора с собственным предварительным просмотром. Они сохраняют свои собственные цвета.

Вы также можете запустить `omarchy cursors list`, `omarchy cursors current` и `omarchy cursors set Kite`. Установите набор из репозитория Git через _Внешний вид > Курсоры > Установить_ или с помощью `omarchy cursors install <git-url>`. Чтобы удалить набор, используйте _Внешний вид > Курсоры > Удалить_ или `omarchy cursors remove <name>`. Удаление активного набора возвращает Kite.

Указатель на рабочем столе меняется немедленно. Если в окне всё ещё отображается предыдущий указатель, закройте приложение и снова откройте его из лаунчера. Приложения Qt, Electron, XWayland и Flatpak могут сохранять курсор, который они загрузили при запуске. Терминал, который у вас уже был открыт, может передать предыдущий выбор своим дочерним процессам.

### Иконки приложений

Иконки в лаунчере приложений и доке нарисованы в цветах вашей темы, поэтому они меняются вместе с ней. Они берутся из набора иконок, который вы выбираете отдельно от темы через _Внешний вид > Иконки > Выбрать_, по предварительным просмотрам каждого набора, так же, как вы выбираете тему:

- _Papercraft_ — по умолчанию: всё, что установлено, нарисовано в одном стиле. Приложения, известные по своему логотипу, такие как Chrome, HEY или YouTube, сохраняют его форму и приобретают цвета темы.
- _Arcade_ рисует те же приложения в виде 8-битной пиксельной графики, как это сделала бы старая игровая консоль.
- _Original_ показывает каждое приложение с иконкой, которую ему дал его создатель.

#### Установка и создание наборов иконок

Вы можете установить набор иконок, созданный кем-то другим, через _Внешний вид > Иконки > Установить_ (или `omarchy icons install <git url>`) и снова удалить его через _Внешний вид > Иконки > Удалить_. _Внешний вид > Иконки > Обновить_ загружает последнюю версию установленных у вас наборов.

Чтобы создать свой собственный, поместите свои иконки в `~/.config/omarchy/icons/<name>/`, по одному файлу на приложение, названному по строке `Icon=` файла `.desktop` приложения (его записи лаунчера):

- Файл, оканчивающийся на `.svg`, отображается как есть.
- Файл, оканчивающийся на `.svg.tpl`, рисуется в цветах темы: напишите `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` или `{{ icon_orange }}` там, где должен стоять цвет.
- Добавьте `preview.png`, чтобы показать ваш набор в окне выбора. Без него Omarchy нарисует предварительный просмотр из ваших иконок.

Набор по умолчанию в `/usr/share/omarchy/icons/papercraft/` — хорошее место, с которого можно начать. Чтобы изменить одну иконку набора по умолчанию, поместите вашу версию в `~/.config/omarchy/icons/papercraft/`.

### Загрузка и вход

Экран, который запрашивает пароль вашего диска при запуске компьютера, и экран входа также следуют теме. Каждый раз, когда вы меняете темы, они перенимают её фон и цвета текста, акцента и красного, поэтому отдельного оформления разблокировки выбирать не нужно. На компьютерах Mac с Apple Silicon экран пароля диска сохраняет внешний вид Omarchy по умолчанию, какой бы ни была тема.

![Экран пароля диска в трёх темах, в каждой логотип Omarchy и поле пароля в цветах этой темы](images/themes-login.webp)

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
