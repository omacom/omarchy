# Темы

Тема задаёт цвета и фон всей системы сразу. В Omarchy есть тридцать красивых тем. Выбирать между ними можно через _Appearance > Theme > Choose_ в меню Omarchy (`Super + Space`) или сразу открыть выбор темы с помощью `Super + Ctrl + T`.

Каждая тема оформляет рабочий стол, терминал, Neovim, Activity Monitor (btop), ваш браузер (Chrome, Chromium, Edge или Brave) и всю оболочку Omarchy: верхнюю панель, меню, уведомления, всплывающие окна громкости и яркости и экран блокировки. Для Obsidian тему Omarchy нужно вручную выбрать через _Appearance > Themes_ внутри приложения.

У тем есть набор фоновых изображений, между которыми можно переключаться с помощью `Super + Ctrl + W`. Как добавить свои, см. в разделе [фоновые изображения](40-backgrounds.md).

_Vintage Machines_ — отдельная карточка ближе к концу. Нажмите `Enter`, чтобы открыть её, и выберите из _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ и _Omac OS X_, которые превращают весь рабочий стол в другой компьютер, со своими значками, указателями, заголовками окон, панелью, заставкой и экраном блокировки. `Escape` возвращает назад.

Последняя карточка, _More themes_, открывает темы, созданные сообществом, на [themes.omarchy.org](https://themes.omarchy.org). Введите текст для поиска и нажмите `Enter`, чтобы установить выбранную тему и переключиться на неё. _Appearance > Theme > Update_ получает их новейшие версии. Вы также можете [создать собственную тему](43-making-your-own-theme.md).

### Курсоры мыши

Откройте _Appearance > Cursors > Choose_, чтобы посмотреть наборы в ваших текущих цветах. **Kite**, вариант по умолчанию, имеет сложенный указатель и вращающееся кольцо. **Arcade** сочетает ступенчатые края и пиксельные песочные часы со значками Arcade. **Monolith** — сдержанный вариант: клин без хвоста, прямые края и жёсткие углы повсюду, а для ожидания — кольцо из блоков. Все три следуют вашим цветам при смене тем. Выберите **Adwaita**, чтобы вернуться к стандартному курсору.

Темы курсоров, которые вы устанавливаете сами, из пакета или в `~/.local/share/icons`, появляются в том же окне выбора со своим предварительным просмотром. Они сохраняют свои собственные цвета.

Вы также можете выполнить `omarchy cursors list`, `omarchy cursors current` и `omarchy cursors set Kite`. Установите набор из репозитория Git через _Appearance > Cursors > Install_ или с помощью `omarchy cursors install <git-url>`. Чтобы удалить набор, используйте _Appearance > Cursors > Remove_ или `omarchy cursors remove <name>`. Удаление активного набора возвращает Kite.

Указатель на рабочем столе меняется сразу. Если в окне всё ещё отображается предыдущий указатель, закройте приложение и снова откройте его из окна запуска приложений. Приложения Qt, Electron, XWayland и Flatpak могут сохранять курсор, загруженный при запуске. Терминал, который у вас уже был открыт, может передать предыдущий выбор своим дочерним процессам.

### Значки приложений

Значки в окне запуска приложений и в доке нарисованы в цветах вашей темы, поэтому они меняются вместе с ней. Они берутся из набора значков, который вы выбираете отдельно от темы через _Appearance > Icons > Choose_, из предварительных просмотров каждого набора, так же, как выбираете тему:

- _Papercraft_ — вариант по умолчанию: всё, что установлено, нарисовано в одном стиле. Приложения, узнаваемые по своему логотипу, как Chrome, HEY или YouTube, сохраняют свою форму и принимают цвета темы.
- _Arcade_ рисует те же приложения в виде 8-битной пиксельной графики, как это сделала бы старая игровая консоль.
- _Cutout_ рисует их в виде смелых отпечатков, вырезанных вручную, с бумажным краем. Это набор, с которым поставляется _Bound_.
- _Original_ показывает каждое приложение со значком, который дал ему его создатель.

#### Установка и создание наборов значков

Вы можете установить набор значков, созданный кем-то другим, через _Appearance > Icons > Install_ (или `omarchy icons install <git url>`), и снова удалить его через _Appearance > Icons > Remove_. _Appearance > Icons > Update_ получает последнюю версию установленных у вас наборов.

Чтобы создать собственный набор, поместите свои значки в `~/.config/omarchy/icons/<name>/`, по одному файлу на приложение, названному по строке `Icon=` из файла `.desktop` приложения (его записи в окне запуска приложений):

- Файл с окончанием `.svg` показывается как есть.
- Файл с окончанием `.svg.tpl` рисуется в цветах темы: напишите `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` или `{{ icon_orange }}` там, где должен быть цвет.
- Добавьте `preview.png`, чтобы показать ваш набор в окне выбора. Без него Omarchy нарисует предварительный просмотр из ваших значков.

Набор по умолчанию в `/usr/share/omarchy/icons/papercraft/` — хорошее место, с которого можно начать. Чтобы изменить один значок из набора по умолчанию, поместите свою версию в `~/.config/omarchy/icons/papercraft/`.

### Загрузка и вход

Экран, который запрашивает пароль от диска при запуске компьютера, и экран входа также следуют теме. Каждый раз, когда вы переключаете темы, они принимают её фон, текст, акцентный и красный цвета, а также её собственное изображение вместо логотипа Omarchy, если оно у неё есть, поэтому отдельного оформления разблокировки выбирать не нужно. У темы также может быть изображение для экрана выключения. На компьютерах Mac с Apple Silicon экран пароля от диска сохраняет внешний вид Omarchy по умолчанию, какая бы тема ни была выбрана.

![Экран пароля от диска в трёх темах, в каждой логотип Omarchy и поле пароля выполнены в цветах этой темы](images/themes-login.webp)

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

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
