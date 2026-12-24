# Теми

Тема одним махом задає кольори та фон усієї системи. Omarchy постачається з двадцятьма трьома чудовими темами. Ви можете вибрати одну з них через _Вигляд > Тема_ в меню Omarchy (`Super + Space`) або одразу перейти до вибору теми за допомогою `Super + Ctrl + T`.

Кожна тема оформлює робочий стіл, термінал, Neovim, Activity Monitor (btop), ваш браузер (Chrome, Chromium, Edge або Brave) і всю оболонку Omarchy: верхню панель, меню, сповіщення, спливні вікна гучності та яскравості й екран блокування. Для Obsidian тему Omarchy потрібно вибрати вручну через _Вигляд > Теми_ всередині програми.

Теми мають набір фонових зображень, між якими можна перемикатися за допомогою `Super + Ctrl + W`. Див. [фони](40-backgrounds.md), щоб додати власні.

Ще більше тем можна знайти на [сторінці додаткових тем](https://omarchy.org/themes/) або навіть [створити власну тему](43-making-your-own-theme.md).

### Курсори миші

Відкрийте _Вигляд > Курсори_, щоб переглянути набори у ваших поточних кольорах. **Kite**, типовий набір, має складений вказівник і кільце, що обертається. **Arcade** поєднує ступінчасті краї та піксельний пісочний годинник із піктограмами Arcade. Обидва набори підлаштовуються під ваші кольори, коли ви змінюєте теми. Виберіть **Adwaita**, щоб повернутися до стандартного курсора.

Теми курсорів, які ви встановлюєте самостійно, з пакета або в `~/.local/share/icons`, з’являються в тому самому засобі вибору з власним попереднім переглядом. Вони зберігають свої власні кольори.

Ви також можете виконати `omarchy cursors list`, `omarchy cursors current` і `omarchy cursors set Kite`. Встановити набір зі сховища Git можна через _Встановити > Стиль > Курсори_ або за допомогою `omarchy cursors install <git-url>`. Щоб видалити набір, скористайтеся _Видалити > Курсори_ або `omarchy cursors remove <name>`. Видалення активного набору повертає Kite.

Вказівник на робочому столі змінюється негайно. Якщо вікно все ще показує попередній вказівник, закрийте та знову відкрийте програму із засобу запуску. Програми Qt, Electron, XWayland і Flatpak можуть зберігати курсор, завантажений під час запуску. Термінал, який у вас уже був відкритий, може передати попередній вибір своїм дочірнім процесам.

### Піктограми програм

Піктограми в засобі запуску програм і на панелі Dock намальовані в кольорах вашої теми, тож змінюються разом із нею. Вони походять із набору піктограм, який ви вибираєте окремо від теми через _Вигляд > Піктограми_, з попередніх переглядів кожного набору, у той самий спосіб, що й тему:

- _Papercraft_ — типовий набір: усе встановлене, намальоване в одному стилі. Програми, відомі за своїм логотипом, як-от Chrome, HEY або YouTube, зберігають його форму й набувають кольорів теми.
- _Arcade_ малює ті самі програми як 8-бітне піксельне мистецтво, як це зробила б стара ігрова консоль.
- _Original_ показує кожну програму з піктограмою, яку їй дав її творець.

#### Встановлення та створення наборів піктограм

Ви можете встановити набір піктограм, створений кимось іншим, через _Встановити > Стиль > Піктограми_ (або `omarchy icons install <git url>`), і знову видалити його через _Видалити > Піктограми_. _Оновити > Додаткові піктограми_ завантажує найновішу версію встановлених у вас наборів.

Щоб створити власний набір, покладіть свої піктограми в `~/.config/omarchy/icons/<name>/`, по одному файлу на програму, названому відповідно до рядка `Icon=` у файлі `.desktop` програми (її записі в засобі запуску):

- Файл із закінченням `.svg` показується як є.
- Файл із закінченням `.svg.tpl` малюється в кольорах теми: пишіть `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` або `{{ icon_orange }}` там, де має бути колір.
- Додайте `preview.png`, щоб показати свій набір у засобі вибору. Без нього Omarchy намалює попередній перегляд із ваших піктограм.

Типовий набір у `/usr/share/omarchy/icons/papercraft/` — гарне місце, з якого варто почати. Щоб змінити одну піктограму типового набору, покладіть свою версію в `~/.config/omarchy/icons/papercraft/`.

### Завантаження та вхід

Екран, який запитує пароль до вашого диска під час запуску комп’ютера, та екран входу також дотримуються теми. Щоразу, коли ви перемикаєте теми, вони отримують її фон, текст, акцентний і червоний кольори, тож окремого оформлення розблокування вибирати не потрібно. На комп’ютерах Mac з Apple Silicon екран пароля до диска зберігає типовий вигляд Omarchy незалежно від теми.

![Екран пароля до диска у трьох темах, у кожній логотип Omarchy і поле пароля в кольорах цієї теми](images/themes-login.webp)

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
