# Теми

Тема задає кольори та фон усієї системи одночасно. Omarchy постачається з двадцятьма трьома прекрасними темами. Ви можете вибрати між ними через _Оформлення > Тема_ в меню Omarchy (`Super + Space`) або перейти безпосередньо до вибору теми за допомогою `Super + Ctrl + T`.

Кожна тема оформлює робочий стіл, термінал, Neovim, Activity Monitor (btop), ваш браузер (Chrome, Chromium, Edge або Brave) і всю оболонку Omarchy: верхню панель, меню, сповіщення, спливні вікна гучності та яскравості й екран блокування. Для Obsidian тему Omarchy потрібно вибрати вручну через _Оформлення > Теми_ всередині застосунку.

Теми мають набір фонових зображень, між якими можна вибирати за допомогою `Super + Ctrl + W`. Див. [фони](40-backgrounds.md), щоб додати власні.

Ви можете знайти ще більше тем на [сторінці додаткових тем](https://omarchy.org/themes/) або навіть [створити власну тему](43-making-your-own-theme.md).

### Курсори миші

Відкрийте _Оформлення > Курсори_, щоб переглянути набори у ваших поточних кольорах. **Kite** має складений вказівник і кільце, що обертається. **Arcade** поєднує ступінчасті краї та піксельний пісочний годинник з іконками Arcade. Обидва наслідують ваші кольори, коли ви змінюєте теми. Виберіть **Adwaita**, щоб повернутися до стандартного курсора.

Теми курсорів, які ви встановлюєте самостійно, з пакета або в `~/.local/share/icons`, з’являються в тому самому засобі вибору з власним попереднім переглядом. Вони зберігають власні кольори.

Ви також можете виконати `omarchy cursors list`, `omarchy cursors current` і `omarchy cursors set Kite`. Встановіть набір із Git-репозиторію через _Встановлення > Стиль > Курсори_ або за допомогою `omarchy cursors install <git-url>`. Щоб видалити набір, скористайтеся _Видалення > Курсори_ або `omarchy cursors remove <name>`. Видалення активного набору повертає Adwaita.

Вказівник на робочому столі змінюється негайно. Якщо вікно й далі показує попередній вказівник, закрийте застосунок і знову відкрийте його із засобу запуску. Застосунки Qt, Electron, XWayland і Flatpak можуть зберігати курсор, який вони завантажили під час запуску. Термінал, який ви вже відкрили, може передати попередній вибір своїм дочірнім процесам.

### Іконки застосунків

Іконки в засобі запуску застосунків і в доці намальовано в кольорах вашої теми, тож вони змінюються разом із нею. Вони походять із набору іконок, який ви вибираєте окремо від теми через _Оформлення > Іконки_, з попередніх переглядів кожного набору, так само, як вибираєте тему:

- _Papercraft_ — стандартний набір: усе, що встановлено, намальовано в одному стилі. Застосунки, відомі за своїм логотипом, як-от Chrome, HEY або YouTube, зберігають його форму й набувають кольорів теми.
- _Arcade_ малює ті самі застосунки як 8-бітне піксельне мистецтво, як це зробила б стара ігрова консоль.
- _Original_ показує кожен застосунок з іконкою, яку йому дав його автор.

#### Встановлення та створення наборів іконок

Ви можете встановити набір іконок, створений кимось іншим, через _Встановлення > Стиль > Іконки_ (або `omarchy icons install <git url>`), і знову видалити його через _Видалення > Іконки_. _Оновлення > Додаткові іконки_ завантажує найновішу версію встановлених вами наборів.

Щоб створити власний набір, розмістіть свої іконки в `~/.config/omarchy/icons/<name>/`, по одному файлу на застосунок, названому відповідно до рядка `Icon=` у файлі `.desktop` застосунку (його записі в засобі запуску):

- Файл із закінченням `.svg` показується як є.
- Файл із закінченням `.svg.tpl` малюється в кольорах теми: пишіть `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` або `{{ icon_orange }}` там, де має бути колір.
- Додайте `preview.png`, щоб показати свій набір у засобі вибору. Без нього Omarchy малює попередній перегляд із ваших іконок.

Стандартний набір у `/usr/share/omarchy/icons/papercraft/` — хороше місце, з якого можна почати. Щоб змінити одну іконку стандартного набору, розмістіть свою версію в `~/.config/omarchy/icons/papercraft/`.

### Завантаження та вхід

Екран, який запитує пароль вашого диска під час запуску комп’ютера, та екран входу також наслідують тему. Щоразу, коли ви перемикаєте теми, вони набувають її фону, кольорів тексту, акценту та червоного кольору, тож окремого оформлення розблокування вибирати не потрібно. На комп’ютерах Mac з Apple Silicon екран введення пароля диска зберігає стандартний вигляд Omarchy незалежно від теми.

![Екран введення пароля диска у трьох темах, у кожній логотип Omarchy та поле пароля в кольорах цієї теми](images/themes-login.webp)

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
