# Темы

Тема задаёт цвета и фон всей системы сразу. Omarchy поставляется с двадцатью тремя красивыми темами. Выбрать между ними можно через _Appearance > Theme_ в меню Omarchy (`Super + Space`) или перейти напрямую к выбору темы с помощью `Super + Ctrl + T`.

Каждая тема оформляет рабочий стол, терминал, Neovim, Activity Monitor (btop), ваш браузер (Chrome, Chromium, Edge или Brave) и всю оболочку Omarchy: верхнюю панель, меню, уведомления, всплывающие окна громкости и яркости и экран блокировки. Для Obsidian тему Omarchy нужно вручную выбрать через _Appearance > Themes_ внутри приложения.

У тем есть набор фоновых изображений, между которыми можно выбирать с помощью `Super + Ctrl + W`. См. [фоновые изображения](40-backgrounds.md) о том, как добавить свои.

Ещё больше тем можно найти на [странице дополнительных тем](https://omarchy.org/themes/) или даже [создать свою тему](43-making-your-own-theme.md).

### Значки приложений

Значки в панели запуска приложений и в доке нарисованы в цветах вашей темы, поэтому они меняются вместе с ней. Они берутся из набора значков, который вы выбираете отдельно от темы в разделе _Appearance > Icons_ по предпросмотрам каждого набора, точно так же, как выбираете тему:

- _Papercraft_ — вариант по умолчанию: всё, что установлено, нарисовано в одном стиле. Приложения, известные по своему логотипу, такие как Chrome, HEY или YouTube, сохраняют свою форму и принимают цвета темы.
- _Arcade_ рисует те же приложения как 8-битный пиксель-арт, как это сделала бы старая игровая консоль.
- _Original_ показывает каждое приложение со значком, который ему дал его создатель.

#### Установка и создание наборов значков

Установить набор значков, созданный кем-то другим, можно с помощью _Install > Style > Icons_ (или `omarchy icons install <git url>`), а снова удалить его — в разделе _Remove > Icons_. _Update > Extra Icons_ загружает последнюю версию установленных у вас наборов.

Чтобы создать свой набор, поместите свои значки в `~/.config/omarchy/icons/<name>/`, по одному файлу на приложение, с именем по строке `Icon=` из `.desktop`-файла приложения (его записи в панели запуска):

- Файл с расширением `.svg` показывается как есть.
- Файл с расширением `.svg.tpl` рисуется в цветах темы: напишите `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` или `{{ icon_orange }}` там, где должен быть цвет.
- Добавьте `preview.png`, чтобы показать свой набор в окне выбора. Без него Omarchy нарисует предпросмотр из ваших значков.

Набор по умолчанию в `/usr/share/omarchy/icons/papercraft/` — хорошее место, с которого можно начать. Чтобы изменить один значок из набора по умолчанию, поместите свою версию в `~/.config/omarchy/icons/papercraft/`.

### Загрузка и вход

Экран, который запрашивает пароль от диска при запуске компьютера, и экран входа тоже следуют теме. Каждый раз при переключении тем они перенимают её фон, текст, акцентный и красный цвета, поэтому отдельного оформления для разблокировки выбирать не нужно. На Mac с Apple Silicon экран пароля от диска сохраняет внешний вид Omarchy по умолчанию, какой бы ни была тема.

![Экран пароля от диска в трёх темах, на каждой логотип Omarchy и поле пароля в цветах этой темы](images/themes-login.webp)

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
