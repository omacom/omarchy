# ערכות נושא

ערכת נושא קובעת את הצבעים והרקע של המערכת כולה בבת אחת. Omarchy מגיעה עם עשרים ושלוש ערכות נושא יפהפיות. אפשר לבחור ביניהן דרך _מראה > ערכת נושא > בחירה_ בתפריט של Omarchy (`Super + Space`) או לקפוץ ישירות לבוחר ערכות הנושא באמצעות `Super + Ctrl + T`.

כל ערכת נושא מעצבת את שולחן העבודה, המסוף, Neovim, Activity Monitor (btop), הדפדפן שלכם (Chrome, Chromium, Edge או Brave), ואת כל מעטפת Omarchy: הסרגל העליון, התפריט, ההתראות, חלוניות הקופצות של עוצמת הקול והבהירות, ומסך הנעילה. ב-Obsidian, צריך לבחור ידנית את ערכת הנושא של Omarchy דרך _מראה > ערכות נושא_ בתוך האפליקציה.

לערכות הנושא יש קבוצה של תמונות רקע שאפשר לבחור ביניהן באמצעות `Super + Ctrl + W`. ראו [רקעים](40-backgrounds.md) כדי להוסיף רקעים משלכם.

אפשר למצוא עוד ערכות נושא ב[דף ערכות הנושא הנוספות](https://omarchy.org/themes/) או אפילו [ליצור ערכת נושא משלכם](43-making-your-own-theme.md).

### סמני עכבר

פתחו את _מראה > סמנים > בחירה_ כדי לראות תצוגה מקדימה של הקבוצות בצבעים הנוכחיים שלכם. **Kite**, ברירת המחדל, כוללת מצביע מקופל וטבעת מסתובבת. **Arcade** משלבת קצוות מדורגים ושעון חול מפוקסל עם סמלי Arcade. **Monolith** היא המאופקת: טריז בלי זנב, קצוות ישרים ופינות חדות לכל through, וטבעת של לבנים להמתנה. שלושתן עוקבות אחרי הצבעים שלכם כשמחליפים ערכות נושא. בחרו **Adwaita** כדי לחזור לסמן הרגיל.

ערכות סמנים שאתם מתקינים בעצמכם, מחבילה או לתוך `~/.local/share/icons`, מופיעות באותו בוחר עם תצוגה מקדימה משלהן. הן שומרות על הצבעים שלהן.

אפשר גם להריץ `omarchy cursors list`, `omarchy cursors current` ו-`omarchy cursors set Kite`. התקינו קבוצה ממאגר Git תחת _מראה > סמנים > התקנה_ או עם `omarchy cursors install <git-url>`. כדי להסיר אחת, השתמשו ב_מראה > סמנים > הסרה_ או ב-`omarchy cursors remove <name>`. הסרת הקבוצה הפעילה מחזירה את Kite.

מצביע שולחן העבודה משתנה מיד. אם חלון עדיין מציג את המצביע הקודם, צאו מהאפליקציה ופתחו אותה מחדש מהמפעיל. אפליקציות Qt, Electron, XWayland ו-Flatpak עלולות לשמור את הסמן שטענו בעת ההפעלה. מסוף שכבר היה פתוח עלול להעביר את הבחירה הקודמת לתהליכי הצאצא שלו.

### סמלי אפליקציות

הסמלים במפעיל האפליקציות וב-dock מצוירים בצבעי ערכת הנושא שלכם, כך שהם משתנים יחד איתה. הם מגיעים מערכת סמלים, שבוחרים בנפרד מערכת הנושא תחת _מראה > סמלים > בחירה_, מתוך תצוגות מקדימות של כל קבוצה, באותו אופן שבו בוחרים ערכת נושא:

- _Papercraft_ היא ברירת המחדל: כל מה שמגיע מותקן, מצויר בסגנון אחד. אפליקציות שידועות בזכות הלוגו שלהן, כמו Chrome, HEY או YouTube, שומרות על הצורה שלהן ומקבלות את צבעי ערכת הנושא.
- _Arcade_ מציירת את אותן אפליקציות כאמנות פיקסלים ב-8-bit, כמו שקונסולת משחקים ישנה הייתה עושה.
- _Original_ מציגה כל אפליקציה עם הסמל שנתן לה היוצר שלה.

#### התקנה ויצירה של ערכות סמלים

אפשר להתקין ערכת סמלים שמישהו אחר יצר עם _מראה > סמלים > התקנה_ (או `omarchy icons install <git url>`), ולהסיר אותה שוב תחת _מראה > סמלים > הסרה_. _מראה > סמלים > עדכון_ מביא את הגרסה העדכנית ביותר של הקבוצות שהתקנתם.

כדי ליצור משלכם, שימו את הסמלים שלכם ב-`~/.config/omarchy/icons/<name>/`, קובץ אחד לכל אפליקציה, על שם שורת ה-`Icon=` של קובץ ה-`.desktop` של האפליקציה (רשומת המפעיל שלה):

- קובץ שמסתיים ב-`.svg` מוצג כמות שהוא.
- קובץ שמסתיים ב-`.svg.tpl` מצויר בצבעי ערכת הנושא: כתבו `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` או `{{ icon_orange }}` במקום שבו צריך להיות צבע.
- הוסיפו `preview.png` כדי להציג את הקבוצה שלכם בבוחר. בלעדיו, Omarchy מציירת תצוגה מקדימה מהסמלים שלכם.

ערכת ברירת המחדל ב-`/usr/share/omarchy/icons/papercraft/` היא מקום טוב להתחיל ממנו. כדי לשנות סמל בודד של ערכת ברירת המחדל, שימו את הגרסה שלכם ב-`~/.config/omarchy/icons/papercraft/`.

### אתחול והתחברות

המסך שמבקש את סיסמת הכונן שלכם כשהמחשב נדלק, ומסך ההתחברות, עוקבים גם הם אחרי ערכת הנושא. בכל פעם שמחליפים ערכות נושא, הם מקבלים את הרקע, הטקסט, צבעי ההדגשה והאדום שלה, ואת התמונה שלה במקום הלוגו של Omarchy אם יש לה אחת, כך שאין עיצוב פתיחה נפרד לבחור. ערכת נושא יכולה לכלול גם תמונה למסך הכיבוי. במחשבי Apple Silicon Macs, מסך סיסמת הכונן שומר על המראה כברירת המחדל של Omarchy בכל ערכת נושא.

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
