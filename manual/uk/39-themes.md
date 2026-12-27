# Теми

Тема задає кольори та фон усієї системи одразу. Omarchy постачається з двадцятьма трьома прекрасними темами. Вибирати між ними можна через _Вигляд > Тема > Вибрати_ в меню Omarchy (`Super + Space`) або перейти просто до вибору теми за допомогою `Super + Ctrl + T`.

Кожна тема оформлює робочий стіл, термінал, Neovim, Activity Monitor (btop), ваш браузер (Chrome, Chromium, Edge або Brave) і всю оболонку Omarchy: верхню панель, меню, сповіщення, спливні вікна гучності та яскравості й екран блокування. Для Obsidian тему Omarchy треба вибрати вручну через _Вигляд > Теми_ всередині застосунку.

Теми мають набір фонових зображень, між якими можна перемикатися за допомогою `Super + Ctrl + W`. Як додати власні, див. у розділі [фони](40-backgrounds.md).

Ще більше тем можна знайти на [сторінці додаткових тем](https://omarchy.org/themes/) або навіть [створити власну тему](43-making-your-own-theme.md).

### Курсори миші

Відкрийте _Вигляд > Курсори > Вибрати_, щоб переглянути набори у ваших поточних кольорах. **Kite**, типовий набір, має складений вказівник і кільце, що обертається. **Arcade** поєднує ступінчасті краї та піксельний пісочний годинник з іконками Arcade. **Monolith** — стриманий варіант: клин без хвоста, прямі краї та жорсткі кути по всьому набору, а для очікування — кільце з блоків. Усі три наслідують ваші кольори, коли ви змінюєте теми. Виберіть **Adwaita**, щоб повернутися до стандартного курсора.

Теми курсорів, які ви встановлюєте самостійно, з пакета або в `~/.local/share/icons`, з’являються в тому самому засобі вибору з власним попереднім переглядом. Вони зберігають власні кольори.

Можна також виконати `omarchy cursors list`, `omarchy cursors current` і `omarchy cursors set Kite`. Встановіть набір із Git-репозиторію через _Вигляд > Курсори > Встановити_ або за допомогою `omarchy cursors install <git-url>`. Щоб видалити набір, скористайтеся _Вигляд > Курсори > Видалити_ або `omarchy cursors remove <name>`. Видалення активного набору повертає Kite.

Вказівник на робочому столі змінюється одразу. Якщо вікно й досі показує попередній вказівник, закрийте застосунок і знову відкрийте його із засобу запуску. Застосунки Qt, Electron, XWayland і Flatpak можуть зберігати курсор, який вони завантажили під час запуску. Термінал, який у вас уже був відкритий, може передати попередній вибір своїм дочірнім процесам.

### Іконки застосунків

Іконки в засобі запуску застосунків і в доці малюються в кольорах вашої теми, тож змінюються разом із нею. Вони походять із набору іконок, який ви вибираєте окремо від теми через _Вигляд > Іконки > Вибрати_, за попередніми переглядами кожного набору, так само, як вибираєте тему:

- _Papercraft_ — типовий набір: усе, що встановлено, намальовано в одному стилі. Застосунки, впізнавані за своїм логотипом, як-от Chrome, HEY або YouTube, зберігають його форму й набувають кольорів теми.
- _Arcade_ малює ті самі застосунки як 8-бітний піксель-арт, як це зробила б стара ігрова консоль.
- _Original_ показує кожен застосунок з іконкою, яку йому дав його творець.

#### Встановлення та створення наборів іконок

Набір іконок, створений кимось іншим, можна встановити через _Вигляд > Іконки > Встановити_ (або `omarchy icons install <git url>`), а видалити його знову — через _Вигляд > Іконки > Видалити_. _Вигляд > Іконки > Оновити_ отримує найновішу версію встановлених у вас наборів.

Щоб створити власний набір, покладіть свої іконки в `~/.config/omarchy/icons/<name>/`, по одному файлу на застосунок, названому відповідно до рядка `Icon=` у файлі `.desktop` застосунку (його записі в засобі запуску):

- Файл із закінченням `.svg` показується як є.
- Файл із закінченням `.svg.tpl` малюється в кольорах теми: пишіть `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` або `{{ icon_orange }}` там, де має бути колір.
- Додайте `preview.png`, щоб показати ваш набір у засобі вибору. Без нього Omarchy намалює попередній перегляд із ваших іконок.

Типовий набір у `/usr/share/omarchy/icons/papercraft/` — хороша відправна точка. Щоб змінити одну іконку типового набору, покладіть свою версію в `~/.config/omarchy/icons/papercraft/`.

### Завантаження та вхід

Екран, який запитує пароль вашого диска під час запуску комп’ютера, та екран входу також наслідують тему. Щоразу, коли ви перемикаєте теми, вони переймають її фон, текст, акцентний і червоний кольори, тож окремого оформлення розблокування вибирати не треба. На комп’ютерах Mac з Apple Silicon екран пароля диска зберігає типовий вигляд Omarchy незалежно від теми.

![Екран пароля диска у трьох темах, у кожній — логотип Omarchy та поле пароля в кольорах цієї теми](images/themes-login.webp)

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
