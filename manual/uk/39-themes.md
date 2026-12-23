# Теми

Тема одним махом задає кольори й фон усієї системи. Omarchy містить двадцять три красиві теми. Вибрати одну з них можна через _Appearance > Theme_ у меню Omarchy (`Super + Space`) або перейти просто до вибору теми за допомогою `Super + Ctrl + T`.

Кожна тема оформлює робочий стіл, термінал, Neovim, Activity Monitor (btop), ваш браузер (Chrome, Chromium, Edge або Brave) і всю оболонку Omarchy: верхню панель, меню, сповіщення, спливні вікна гучності та яскравості й екран блокування. Для Obsidian тему Omarchy потрібно вибрати вручну через _Appearance > Themes_ усередині застосунку.

Теми мають набір фонових зображень, між якими можна вибирати за допомогою `Super + Ctrl + W`. Див. [фони](40-backgrounds.md), щоб додати власні.

Ще більше тем можна знайти на [сторінці додаткових тем](https://omarchy.org/themes/) або навіть [створити власну тему](43-making-your-own-theme.md).

### Значки застосунків

Значки в засобі запуску застосунків і в доку намальовані в кольорах вашої теми, тож змінюються разом із нею. Вони походять із набору значків, який ви вибираєте окремо від теми в розділі _Appearance > Icons_, за попереднім переглядом кожного набору, так само, як вибираєте тему:

- _Papercraft_ — стандартний варіант: усе, що встановлено, намальоване в одному стилі. Застосунки, відомі за своїм логотипом, як-от Chrome, HEY або YouTube, зберігають його форму й набувають кольорів теми.
- _Arcade_ малює ті самі застосунки як 8-бітний піксель-арт, як це зробила б стара ігрова консоль.
- _Original_ показує кожен застосунок зі значком, який дав йому його творець.

#### Встановлення та створення наборів значків

Ви можете встановити набір значків, створений кимось іншим, через _Install > Style > Icons_ (або `omarchy icons install <git url>`), а видалити його знову в розділі _Remove > Icons_. _Update > Extra Icons_ завантажує найновішу версію встановлених вами наборів.

Щоб створити власний набір, покладіть свої значки до `~/.config/omarchy/icons/<name>/`, по одному файлу на застосунок, названому відповідно до рядка `Icon=` у файлі `.desktop` цього застосунку (його записі засобу запуску):

- Файл, що закінчується на `.svg`, показується як є.
- Файл, що закінчується на `.svg.tpl`, малюється в кольорах теми: пишіть `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` або `{{ icon_orange }}` там, де має бути колір.
- Додайте `preview.png`, щоб показати свій набір у засобі вибору. Без нього Omarchy намалює попередній перегляд із ваших значків.

Стандартний набір у `/usr/share/omarchy/icons/papercraft/` — хороше місце, з якого можна почати. Щоб змінити один значок стандартного набору, покладіть свою версію до `~/.config/omarchy/icons/papercraft/`.

### Завантаження та вхід

Екран, який запитує пароль до вашого диска під час запуску комп’ютера, та екран входу також слідують за темою. Щоразу, коли ви перемикаєте теми, вони переймають її фон, текст, акцентний і червоний кольори, тож окремого оформлення розблокування вибирати не потрібно. На комп’ютерах Mac з Apple Silicon екран пароля до диска зберігає стандартний вигляд Omarchy незалежно від теми.

![Екран пароля до диска у трьох темах, у кожній логотип Omarchy та поле пароля в кольорах цієї теми](images/themes-login.webp)

### Теми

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
