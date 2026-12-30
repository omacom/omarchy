# Теми

Тема задає кольори та фон усієї системи одночасно. Omarchy постачається з тридцятьма красивими темами. Вибирати між ними можна через _Appearance > Theme > Choose_ у меню Omarchy (`Super + Space`) або перейти безпосередньо до вибору тем за допомогою `Super + Ctrl + T`.

Кожна тема оформлює робочий стіл, термінал, Neovim, Activity Monitor (btop), ваш браузер (Chrome, Chromium, Edge або Brave) і всю оболонку Omarchy: верхню панель, меню, сповіщення, спливні вікна гучності та яскравості й екран блокування. Для Obsidian тему Omarchy потрібно вибрати вручну через _Appearance > Themes_ усередині застосунку.

Теми мають набір фонових зображень, між якими можна перемикатися за допомогою `Super + Ctrl + W`. Див. [фони](40-backgrounds.md), щоб додати власні.

_Vintage Machines_ — це окрема картка ближче до кінця. Натисніть `Enter`, щоб відкрити її та вибрати з _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ і _Omac OS X_, які перетворюють увесь робочий стіл на інший комп’ютер, із власними значками, вказівниками, рядками заголовків, панеллю, заставкою та екраном блокування. `Escape` повертає назад.

Остання картка, _More themes_, відкриває теми, створені спільнотою, на [themes.omarchy.org](https://themes.omarchy.org). Введіть текст для пошуку та натисніть `Enter`, щоб установити вибрану тему й перейти на неї. _Appearance > Theme > Update_ отримує їхні найновіші версії. Ви також можете [створити власну тему](43-making-your-own-theme.md).

### Вказівники миші

Відкрийте _Appearance > Cursors > Choose_, щоб переглянути набори у ваших поточних кольорах. **Kite**, стандартний, має складений вказівник і кільце, що обертається. **Arcade** поєднує ступінчасті краї та піксельний пісочний годинник зі значками Arcade. **Monolith** — стриманий варіант: клин без хвоста, прямі краї та гострі кути всюди, а для очікування — кільце з блоків. Усі три наслідують ваші кольори, коли ви змінюєте теми. Виберіть **Adwaita**, щоб повернутися до стандартного курсора.

Теми курсорів, які ви встановлюєте самостійно, із пакета або в `~/.local/share/icons`, з’являються в тому самому засобі вибору з власним попереднім переглядом. Вони зберігають свої кольори.

Ви також можете виконати `omarchy cursors list`, `omarchy cursors current` і `omarchy cursors set Kite`. Установіть набір із Git-репозиторію через _Appearance > Cursors > Install_ або за допомогою `omarchy cursors install <git-url>`. Щоб видалити набір, скористайтеся _Appearance > Cursors > Remove_ або `omarchy cursors remove <name>`. Видалення активного набору повертає Kite.

Вказівник робочого столу змінюється одразу. Якщо вікно й далі показує попередній вказівник, закрийте та знову відкрийте застосунок із засобу запуску. Застосунки Qt, Electron, XWayland і Flatpak можуть зберігати курсор, завантажений під час запуску. Термінал, який ви вже відкрили, може передати попередній вибір своїм дочірнім процесам.

### Значки застосунків

Значки в засобі запуску застосунків і в док-станції намальовані в кольорах вашої теми, тож вони змінюються разом із нею. Вони походять із набору значків, який ви вибираєте окремо від теми через _Appearance > Icons > Choose_, із попередніх переглядів кожного набору, так само, як вибираєте тему:

- _Papercraft_ — стандартний: усе, що встановлено, намальовано в одному стилі. Застосунки, відомі за своїм логотипом, як-от Chrome, HEY або YouTube, зберігають свою форму й набувають кольорів теми.
- _Arcade_ малює ті самі застосунки як 8-бітне піксельне мистецтво, як зробила б стара ігрова консоль.
- _Original_ показує кожен застосунок зі значком, який йому дав його автор.

#### Установлення та створення наборів значків

Ви можете встановити набір значків, створений кимось іншим, через _Appearance > Icons > Install_ (або `omarchy icons install <git url>`), і знову видалити його через _Appearance > Icons > Remove_. _Appearance > Icons > Update_ отримує найновішу версію встановлених вами наборів.

Щоб створити власний, помістіть свої значки в `~/.config/omarchy/icons/<name>/`, по одному файлу на застосунок, названому відповідно до рядка `Icon=` у файлі `.desktop` застосунку (його записі в засобі запуску):

- Файл із закінченням `.svg` показується як є.
- Файл із закінченням `.svg.tpl` малюється в кольорах теми: напишіть `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` або `{{ icon_orange }}` там, де має бути колір.
- Додайте `preview.png`, щоб показати свій набір у засобі вибору. Без нього Omarchy малює попередній перегляд із ваших значків.

Стандартний набір у `/usr/share/omarchy/icons/papercraft/` — хороше місце, з якого можна почати. Щоб змінити один значок стандартного набору, помістіть свою версію в `~/.config/omarchy/icons/papercraft/`.

### Завантаження та вхід

Екран, який запитує пароль до диска під час запуску комп’ютера, та екран входу також наслідують тему. Щоразу, коли ви перемикаєте теми, вони отримують її фон, текст, акцентний і червоний кольори, а також її власне зображення замість логотипа Omarchy, якщо вона його має, тож немає окремого дизайну розблокування, який треба вибирати. Тема також може мати зображення для екрана вимкнення. На комп’ютерах Apple Silicon Mac екран пароля до диска зберігає стандартний вигляд Omarchy незалежно від теми.

![Екран пароля до диска у трьох темах, у кожній логотип Omarchy і поле для пароля в кольорах цієї теми](images/themes-login.webp)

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

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
