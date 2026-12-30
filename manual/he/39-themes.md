# ערכות נושא

ערכת נושא קובעת בבת אחת את הצבעים ואת הרקע של המערכת כולה. Omarchy מגיעה עם שלושים ערכות נושא יפות. אפשר לבחור ביניהן דרך _מראה > ערכת נושא > בחירה_ בתפריט של Omarchy (`Super + Space`), או לקפוץ ישירות לבורר ערכות הנושא באמצעות `Super + Ctrl + T`.

כל ערכת נושא מעצבת את שולחן העבודה, את המסוף, את Neovim, את Activity Monitor (btop), את הדפדפן שלך (Chrome, Chromium, Edge או Brave), ואת כל מעטפת Omarchy: הסרגל העליון, התפריט, ההתראות, החלוניות הקופצות של עוצמת הקול והבהירות, ומסך הנעילה. ב-Obsidian, צריך לבחור ידנית את ערכת הנושא של Omarchy דרך _מראה > ערכות נושא_ בתוך האפליקציה.

לערכות נושא יש קבוצת תמונות רקע שאפשר לבחור ביניהן באמצעות `Super + Ctrl + W`. ראו [רקעים](40-backgrounds.md) כדי להוסיף רקעים משלכם.

_Vintage Machines_ הוא כרטיס בפני עצמו לקראת הסוף. לחצו `Enter` כדי לפתוח אותו ובחרו מבין _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ ו-_Omac OS X_, שהופכות את כל שולחן העבודה למחשב אחר, עם הסמלים, המצביעים, שורות הכותרת, הסרגל, שומר המסך ומסך הנעילה שלהן. `Escape` חוזר אחורה.

הכרטיס האחרון, _ערכות נושא נוספות_, פותח את ערכות הנושא שיצרה הקהילה ב-[themes.omarchy.org](https://themes.omarchy.org). הקלידו כדי לחפש, ולחצו `Enter` כדי להתקין את זו שבחרתם ולעבור אליה. _מראה > ערכת נושא > עדכון_ מביא את הגרסאות החדשות ביותר שלהן. אפשר גם [ליצור ערכת נושא משלכם](43-making-your-own-theme.md).

### סמני עכבר

פתחו _מראה > סמנים > בחירה_ כדי לראות תצוגה מקדימה של הקבוצות בצבעים הנוכחיים שלכם. **Kite**, ברירת המחדל, כוללת מצביע מקופל וטבעת מסתובבת. **Arcade** משלבת קצוות מדורגים ושעון חול מפוקסל עם סמלי Arcade. **Monolith** היא המפוכחת מביניהן: טריז בלי זנב, קצוות ישרים ופינות חדות לאורך כולה, וטבעת של גושים להמתנה. כל השלוש עוקבות אחרי הצבעים שלכם כשאתם מחליפים ערכות נושא. בחרו **Adwaita** כדי לחזור לסמן הסטנדרטי.

ערכות סמנים שאתם מתקינים בעצמכם, מחבילה או לתוך `~/.local/share/icons`, מופיעות באותו בורר עם תצוגה מקדימה משלהן. הן שומרות על הצבעים שלהן.

אפשר גם להריץ `omarchy cursors list`, `omarchy cursors current` ו-`omarchy cursors set Kite`. התקינו קבוצה ממאגר Git תחת _מראה > סמנים > התקנה_ או באמצעות `omarchy cursors install <git-url>`. כדי להסיר אחת, השתמשו ב-_מראה > סמנים > הסרה_ או ב-`omarchy cursors remove <name>`. הסרת הקבוצה הפעילה מחזירה את Kite.

מצביע שולחן העבודה משתנה מיד. אם חלון עדיין מציג את המצביע הקודם, סגרו את האפליקציה ופתחו אותה שוב מהמשגר. אפליקציות Qt, Electron, XWayland ו-Flatpak יכולות לשמור את הסמן שטענו בעת ההפעלה. מסוף שהיה פתוח כבר יכול להעביר את הבחירה הקודמת לצאצאים שלו.

### סמלי אפליקציות

הסמלים במשגר האפליקציות ובעגינה מצוירים בצבעי ערכת הנושא שלכם, ולכן משתנים יחד איתה. הם באים מקבוצת סמלים, שאותה בוחרים בנפרד מערכת הנושא תחת _מראה > סמלים > בחירה_, מתוך תצוגות מקדימות של כל קבוצה, באותו אופן שבו בוחרים ערכת נושא:

- _Papercraft_ היא ברירת המחדל: כל מה שמותקן מצויר בסגנון אחד. אפליקציות שמוכרות לפי הלוגו שלהן, כמו Chrome, HEY או YouTube, שומרות על הצורה שלו ומקבלות את צבעי ערכת הנושא.
- _Arcade_ מציירת את אותן אפליקציות כאמנות פיקסלים ב-8 סיביות, כפי שקונסולת משחקים ישנה הייתה עושה.
- _Original_ מציגה כל אפליקציה עם הסמל שנתן לה היוצר שלה.

#### התקנה ויצירה של קבוצות סמלים

אפשר להתקין קבוצת סמלים שמישהו אחר יצר באמצעות _מראה > סמלים > התקנה_ (או `omarchy icons install <git url>`), ולהסיר אותה שוב תחת _מראה > סמלים > הסרה_. _מראה > סמלים > עדכון_ מביא את הגרסה האחרונה של הקבוצות שהתקנתם.

כדי ליצור קבוצה משלכם, שימו את הסמלים שלכם ב-`~/.config/omarchy/icons/<name>/`, קובץ אחד לכל אפליקציה, בשם שלפי שורת `Icon=` בקובץ `.desktop` של האפליקציה (ערך המשגר שלה):

- קובץ שמסתיים ב-`.svg` מוצג כפי שהוא.
- קובץ שמסתיים ב-`.svg.tpl` מצויר בצבעי ערכת הנושא: כתבו `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` או `{{ icon_orange }}` במקום שבו צריך להיות צבע.
- הוסיפו `preview.png` כדי להציג את הקבוצה שלכם בבורר. בלעדיו, Omarchy מציירת תצוגה מקדימה מהסמלים שלכם.

קבוצת ברירת המחדל ב-`/usr/share/omarchy/icons/papercraft/` היא מקום טוב להתחיל ממנו. כדי לשנות סמל יחיד של קבוצת ברירת המחדל, שימו את הגרסה שלכם ב-`~/.config/omarchy/icons/papercraft/`.

### אתחול והתחברות

גם המסך שמבקש את סיסמת הכונן כשהמחשב מופעל, ומסך ההתחברות, עוקבים אחרי ערכת הנושא. בכל פעם שאתם מחליפים ערכות נושא, הם מקבלים את הרקע, הטקסט, צבע ההדגשה והצבעים האדומים שלה, ואת התמונה שלה במקום הלוגו של Omarchy אם יש לה אחת, כך שאין עיצוב פתיחה נפרד לבחור. לערכת נושא יכולה להיות גם תמונה למסך הכיבוי. במחשבי Mac עם Apple Silicon, מסך סיסמת הכונן שומר על המראה המוגדר כברירת מחדל של Omarchy, תהיה ערכת הנושא אשר תהיה.

![מסך סיסמת הכונן בשלוש ערכות נושא, בכל אחת הלוגו של Omarchy ושדה הסיסמה בצבעי אותה ערכת נושא](images/themes-login.webp)

### ערכות הנושא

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
