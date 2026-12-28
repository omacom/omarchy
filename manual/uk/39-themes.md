# Теми

Тема задає кольори та фон усієї системи одночасно. Omarchy постачається з двадцятьма трьома красивими темами. Ви можете вибирати між ними через _Appearance > Theme > Choose_ в меню Omarchy (`Super + Space`) або перейти безпосередньо до вибору теми за допомогою `Super + Ctrl + T`.

Кожна тема оформлює робочий стіл, термінал, Neovim, Activity Monitor (btop), ваш браузер (Chrome, Chromium, Edge або Brave) і всю оболонку Omarchy: верхню панель, меню, сповіщення, спливні вікна гучності та яскравості й екран блокування. Для Obsidian ви маєте вручну вибрати тему Omarchy через _Appearance > Themes_ усередині застосунку.

Теми мають набір фонових зображень, між якими ви можете вибирати за допомогою `Super + Ctrl + W`. Див. [фони](40-backgrounds.md), щоб додати власні.

Ви можете знайти ще більше тем на [сторінці додаткових тем](https://omarchy.org/themes/) або навіть [створити власну тему](43-making-your-own-theme.md).

### Курсори миші

Відкрийте _Appearance > Cursors > Choose_, щоб переглянути набори у ваших поточних кольорах. **Kite**, стандартний, має складений вказівник і кільце, що обертається. **Arcade** поєднує ступінчасті краї та піксельний пісочний годинник з іконками Arcade. **Monolith** — стриманий варіант: клин без хвоста, прямі краї та гострі кути всюди, а для очікування — кільце з блоків. Усі три наслідують ваші кольори, коли ви змінюєте теми. Виберіть **Adwaita**, щоб повернутися до стандартного курсора.

Теми курсорів, які ви встановлюєте самостійно, з пакета або в `~/.local/share/icons`, з'являються в тому самому засобі вибору з власним попереднім переглядом. Вони зберігають свої кольори.

Ви також можете виконати `omarchy cursors list`, `omarchy cursors current` і `omarchy cursors set Kite`. Встановіть набір із Git-репозиторію через _Appearance > Cursors > Install_ або за допомогою `omarchy cursors install <git-url>`. Щоб видалити один, скористайтеся _Appearance > Cursors > Remove_ або `omarchy cursors remove <name>`. Видалення активного набору повертає Kite.

Вказівник на робочому столі змінюється негайно. Якщо вікно досі показує попередній вказівник, закрийте та знову відкрийте застосунок із засобу запуску. Застосунки Qt, Electron, XWayland і Flatpak можуть зберігати курсор, який вони завантажили під час запуску. Термінал, який у вас уже було відкрито, може передати попередній вибір своїм дочірнім процесам.

### Іконки застосунків

Іконки в засобі запуску застосунків і в доці намальовані в кольорах вашої теми, тож вони змінюються разом із нею. Вони походять із набору іконок, який ви вибираєте окремо від теми через _Appearance > Icons > Choose_, з попередніх переглядів кожного набору, так само, як ви вибираєте тему:

- _Papercraft_ — стандартний: усе, що встановлено, намальовано в одному стилі. Застосунки, відомі за своїм логотипом, як-от Chrome, HEY або YouTube, зберігають його форму й набувають кольорів теми.
- _Arcade_ малює ті самі застосунки як 8-бітне піксельне мистецтво, як це зробила б стара ігрова консоль.
- _Original_ показує кожен застосунок з іконкою, яку йому дав його творець.

#### Встановлення та створення наборів іконок

Ви можете встановити набір іконок, створений кимось іншим, через _Appearance > Icons > Install_ (або `omarchy icons install <git url>`), і знову видалити його через _Appearance > Icons > Remove_. _Appearance > Icons > Update_ завантажує найновішу версію встановлених вами наборів.

Щоб створити власний, покладіть свої іконки в `~/.config/omarchy/icons/<name>/`, по одному файлу на застосунок, названому відповідно до рядка `Icon=` у файлі `.desktop` застосунку (його запис у засобі запуску):

- Файл із закінченням `.svg` показується як є.
- Файл із закінченням `.svg.tpl` малюється в кольорах теми: напишіть `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` або `{{ icon_orange }}` там, де має бути колір.
- Додайте `preview.png`, щоб показати ваш набір у засобі вибору. Без нього Omarchy намалює попередній перегляд із ваших іконок.

Стандартний набір у `/usr/share/omarchy/icons/papercraft/` — гарне місце, з якого можна почати. Щоб змінити одну іконку стандартного набору, покладіть вашу версію в `~/.config/omarchy/icons/papercraft/`.

### Завантаження та вхід

Екран, який запитує пароль вашого диска під час запуску комп'ютера, та екран входу також наслідують тему. Щоразу, коли ви перемикаєте теми, вони отримують її фон, текст, акцентний і червоний кольори, а також її власну картинку замість логотипа Omarchy, якщо вона її має, тож немає окремого дизайну розблокування, який треба вибирати. Тема також може мати картинку для екрана вимкнення. На комп'ютерах Apple Silicon Mac екран пароля диска зберігає стандартний вигляд Omarchy незалежно від теми.

![Екран пароля диска у трьох темах, у кожній логотип Omarchy і поле пароля в кольорах цієї теми](images/themes-login.webp)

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
