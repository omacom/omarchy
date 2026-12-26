# Теми

Тема задає кольори та тло всієї системи одразу. Omarchy постачається з двадцятьма трьома прекрасними темами. Ви можете обирати між ними через _Оформлення > Тема > Обрати_ в меню Omarchy (`Super + Space`) або перейти безпосередньо до вибору теми за допомогою `Super + Ctrl + T`.

Кожна тема оформлює робочий стіл, термінал, Neovim, Activity Monitor (btop), ваш браузер (Chrome, Chromium, Edge або Brave) і всю оболонку Omarchy: верхню панель, меню, сповіщення, спливні вікна гучності та яскравості й екран блокування. Для Obsidian тему Omarchy потрібно вибрати вручну через _Оформлення > Теми_ всередині застосунку.

Теми мають набір фонових зображень, між якими можна перемикатися за допомогою `Super + Ctrl + W`. Див. [фони](40-backgrounds.md), щоб додати власні.

Ви можете знайти ще більше тем на [сторінці додаткових тем](https://omarchy.org/themes/) або навіть [створити власну тему](43-making-your-own-theme.md).

### Курсори миші

Відкрийте _Оформлення > Курсори > Обрати_, щоб переглянути набори у ваших поточних кольорах. **Kite**, стандартний набір, має складений вказівник і кільце, що обертається. **Arcade** поєднує ступінчасті краї та піксельний пісочний годинник із піктограмами Arcade. Обидва наслідують ваші кольори, коли ви змінюєте теми. Оберіть **Adwaita**, щоб повернутися до стандартного курсора.

Теми курсорів, які ви встановлюєте самостійно, з пакета або в `~/.local/share/icons`, з’являються в тому самому засобі вибору з власним попереднім переглядом. Вони зберігають власні кольори.

Ви також можете виконати `omarchy cursors list`, `omarchy cursors current` і `omarchy cursors set Kite`. Встановіть набір із Git-репозиторію через _Оформлення > Курсори > Встановити_ або за допомогою `omarchy cursors install <git-url>`. Щоб видалити набір, скористайтеся _Оформлення > Курсори > Видалити_ або `omarchy cursors remove <name>`. Видалення активного набору повертає Kite.

Вказівник робочого столу змінюється негайно. Якщо вікно все ще показує попередній вказівник, закрийте та знову відкрийте застосунок із засобу запуску. Застосунки Qt, Electron, XWayland і Flatpak можуть зберігати курсор, який вони завантажили під час запуску. Термінал, який у вас уже був відкритий, може передати попередній вибір своїм дочірнім процесам.

### Піктограми застосунків

Піктограми в засобі запуску застосунків і панелі швидкого запуску намальовано в кольорах вашої теми, тож вони змінюються разом із нею. Вони походять із набору піктограм, який ви обираєте окремо від теми через _Оформлення > Піктограми > Обрати_, з попередніх переглядів кожного набору, так само, як обираєте тему:

- _Papercraft_ — стандартний: усе, що встановлено, намальовано в одному стилі. Застосунки, відомі за своїм логотипом, як-от Chrome, HEY або YouTube, зберігають свою форму й набувають кольорів теми.
- _Arcade_ малює ті самі застосунки як 8-бітне піксельне мистецтво, як це зробила б стара ігрова консоль.
- _Original_ показує кожен застосунок із піктограмою, яку йому дав його творець.

#### Встановлення та створення наборів піктограм

Ви можете встановити набір піктограм, створений кимось іншим, через _Оформлення > Піктограми > Встановити_ (або `omarchy icons install <git url>`), і знову видалити його через _Оформлення > Піктограми > Видалити_. _Оформлення > Піктограми > Оновити_ отримує найновішу версію встановлених у вас наборів.

Щоб створити власний набір, покладіть свої піктограми в `~/.config/omarchy/icons/<name>/`, по одному файлу на застосунок, названому за рядком `Icon=` у файлі `.desktop` застосунку (його записі в засобі запуску):

- Файл із закінченням `.svg` показується як є.
- Файл із закінченням `.svg.tpl` малюється в кольорах теми: напишіть `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` або `{{ icon_orange }}` там, де має бути колір.
- Додайте `preview.png`, щоб показати ваш набір у засобі вибору. Без нього Omarchy малює попередній перегляд із ваших піктограм.

Стандартний набір у `/usr/share/omarchy/icons/papercraft/` — гарне місце, з якого можна почати. Щоб змінити одну піктограму стандартного набору, покладіть свою версію в `~/.config/omarchy/icons/papercraft/`.

### Завантаження та вхід

Екран, який запитує пароль вашого диска під час запуску комп’ютера, та екран входу також наслідують тему. Щоразу, коли ви перемикаєте теми, вони отримують її тло, текст, акцентний і червоний кольори, тож немає окремого оформлення розблокування, яке треба обирати. На Mac з Apple Silicon екран пароля диска зберігає стандартний вигляд Omarchy незалежно від теми.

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
