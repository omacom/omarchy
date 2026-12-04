# Темы

Omarchy поставляется с двадцатью тремя красивыми темами. Выбрать между ними можно через _Внешний вид > Тема_ в меню Omarchy (`Super + Space`) или сразу перейти к выбору темы с помощью `Super + Ctrl + T`.

Каждая тема оформляет рабочий стол, терминал, neovim, экран активности (btop), ваш браузер (Chrome, Chromium, Edge или Brave) и всю оболочку Omarchy: верхнюю панель, меню, уведомления, OSD и экран блокировки. (Для Obsidian тему Omarchy нужно вручную выбрать через _Внешний вид > Темы_ внутри приложения).

У тем есть набор фоновых изображений, между которыми можно выбирать с помощью `Super + Ctrl + W`.

Ещё больше тем можно найти на [странице дополнительных тем](https://omarchy.org/themes/) или даже [создать свою собственную тему](43-making-your-own-theme.md).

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

 ![retro-82](../themes/retro-82/preview.png)
_Retro 82_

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

### Значки приложений

Значки в средстве запуска приложений и в доке рисуются в цветах вашей темы, поэтому меняются вместе с ней. Они берутся из набора значков, который вы выбираете отдельно от темы в разделе _Внешний вид > Значки_ по предпросмотрам каждого набора, так же, как вы выбираете тему:

- _Papercraft_ используется по умолчанию: всё, что установлено, нарисовано в одном стиле. Приложения, узнаваемые по своему логотипу, такие как Chrome, HEY или YouTube, сохраняют его форму и принимают цвета темы.
- _Arcade_ рисует те же приложения в виде 8-битного пиксельного арта, как это сделала бы старая игровая консоль.
- _Original_ показывает каждое приложение со значком, который ему дал его создатель.

Набор значков, созданный кем-то другим, можно установить через _Установка > Стиль > Значки_ (или командой `omarchy icons install <git url>`), а снова удалить его можно в разделе _Удаление > Значки_. _Обновление > Дополнительные значки_ загружает последнюю версию установленных у вас наборов.

Чтобы создать свой собственный набор, поместите значки в `~/.config/omarchy/icons/<name>/`, по одному файлу на приложение, названному по строке `Icon=` из файла `.desktop` этого приложения. Файл, имя которого заканчивается на `.svg`, показывается как есть. Файл, имя которого заканчивается на `.svg.tpl`, рисуется в цветах темы: пишите `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` или `{{ icon_orange }}` там, где должен быть цвет. Набор по умолчанию в `/usr/share/omarchy/icons/papercraft/` — хорошее место, от которого можно оттолкнуться. Добавьте `preview.png`, чтобы показать ваш набор в окне выбора; без него Omarchy нарисует предпросмотр из ваших значков. Чтобы изменить один значок из набора по умолчанию, поместите свою версию в `~/.config/omarchy/icons/papercraft/`.

### Загрузка и вход

Экран, который запрашивает пароль от вашего диска при запуске компьютера, и экран входа тоже следуют теме. Каждый раз, когда вы переключаете темы, они перенимают её фон, цвета текста, акцентный и красный цвета, поэтому отдельного оформления разблокировки выбирать не нужно. На Mac с Apple Silicon экран пароля от диска сохраняет внешний вид Omarchy по умолчанию при любой теме.
