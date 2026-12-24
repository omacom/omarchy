# ערכות נושא

ערכת נושא קובעת את הצבעים ואת הרקע של המערכת כולה בבת אחת. Omarchy מגיע עם עשרים ושלוש ערכות נושא יפהפיות. אפשר לבחור ביניהן דרך _מראה > ערכת נושא_ בתפריט Omarchy (`Super + Space`) או לקפוץ ישירות לבוחר ערכות הנושא באמצעות `Super + Ctrl + T`.

כל ערכה מעצבת את שולחן העבודה, המסוף, Neovim, Activity Monitor (btop), הדפדפן שלכם (Chrome, Chromium, Edge או Brave), ואת כל מעטפת Omarchy: הסרגל העליון, התפריט, ההתראות, החלוניות הקופצות של עוצמת הקול והבהירות, ומסך הנעילה. עבור Obsidian, עליכם לבחור ידנית את ערכת הנושא של Omarchy דרך _מראה > ערכות נושא_ בתוך האפליקציה.

לערכות יש קבוצה של תמונות רקע שאפשר לבחור ביניהן באמצעות `Super + Ctrl + W`. ראו [רקעים](40-backgrounds.md) להוספת תמונות משלכם.

אפשר למצוא עוד ערכות נושא ב[דף ערכות הנושא הנוספות](https://omarchy.org/themes/) או אפילו [ליצור ערכת נושא משלכם](43-making-your-own-theme.md).

### סמני עכבר

פתחו את _מראה > סמנים_ כדי לצפות בתצוגה מקדימה של הקבוצות בצבעים הנוכחיים שלכם. **Kite**, ברירת המחדל, כוללת מצביע מקופל וטבעת מסתובבת. **Arcade** משלבת קצוות מדורגים ושעון חול מפוקסל עם סמלי Arcade. שתיהן עוקבות אחרי הצבעים שלכם כשאתם מחליפים ערכות נושא. בחרו **Adwaita** כדי לחזור לסמן הסטנדרטי.

קבוצות סמנים שאתם מתקינים בעצמכם, מחבילה או לתוך `~/.local/share/icons`, מופיעות באותו בוחר עם התצוגה המקדימה שלהן. הן שומרות על הצבעים שלהן.

אפשר גם להריץ `omarchy cursors list`, `omarchy cursors current` ו-`omarchy cursors set Kite`. התקינו קבוצה ממאגר Git דרך _התקנה > סגנון > סמנים_ או עם `omarchy cursors install <git-url>`. כדי להסיר אחת, השתמשו ב_הסרה > סמנים_ או ב-`omarchy cursors remove <name>`. הסרת הקבוצה הפעילה מחזירה את Kite.

מצביע שולחן העבודה משתנה מיד. אם חלון עדיין מציג את המצביע הקודם, סגרו ופתחו מחדש את האפליקציה מהמפעיל. אפליקציות Qt, Electron, XWayland ו-Flatpak יכולות לשמור את הסמן שטענו בעת ההפעלה. מסוף שכבר היה פתוח אצלכם יכול להעביר את הבחירה הקודמת לצאצאיו.

### סמלי אפליקציות

הסמלים במפעיל האפליקציות ובעגינה מצוירים בצבעי ערכת הנושא שלכם, ולכן הם משתנים יחד איתה. הם מגיעים מקבוצת סמלים, שאותה בוחרים בנפרד מערכת הנושא תחת _מראה > סמלים_, מתוך תצוגות מקדימות של כל קבוצה, באותו אופן שבו בוחרים ערכת נושא:

- _Papercraft_ היא ברירת המחדל: כל מה שמותקן מצויר בסגנון אחד. אפליקציות שמוכרות לפי הלוגו שלהן, כמו Chrome, HEY או YouTube, שומרות על צורתו ומקבלות את צבעי ערכת הנושא.
- _Arcade_ מציירת את אותן האפליקציות כאמנות פיקסלים ב-8 סיביות, כמו שקונסולת משחקים ישנה הייתה מציירת.
- _Original_ מציגה כל אפליקציה עם הסמל שהיוצר שלה נתן לה.

#### התקנה ויצירה של קבוצות סמלים

אפשר להתקין קבוצת סמלים שמישהו אחר יצר באמצעות _התקנה > סגנון > סמלים_ (או `omarchy icons install <git url>`), ולהסיר אותה שוב תחת _הסרה > סמלים_. _עדכון > סמלים נוספים_ מביא את הגרסה העדכנית ביותר של הקבוצות שהתקנתם.

כדי ליצור קבוצה משלכם, שימו את הסמלים שלכם ב-`~/.config/omarchy/icons/<name>/`, קובץ אחד לכל אפליקציה, על שם שורת ה-`Icon=` בקובץ ה-`.desktop` של האפליקציה (ערך המפעיל שלה):

- קובץ שמסתיים ב-`.svg` מוצג כמות שהוא.
- קובץ שמסתיים ב-`.svg.tpl` מצויר בצבעי ערכת הנושא: כתבו `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` או `{{ icon_orange }}` במקום שבו אמור להיות צבע.
- הוסיפו `preview.png` כדי להציג את הקבוצה שלכם בבוחר. בלעדיו, Omarchy מצייר תצוגה מקדימה מהסמלים שלכם.

קבוצת ברירת המחדל ב-`/usr/share/omarchy/icons/papercraft/` היא מקום טוב להתחיל ממנו. כדי לשנות סמל בודד בקבוצת ברירת המחדל, שימו את הגרסה שלכם ב-`~/.config/omarchy/icons/papercraft/`.

### אתחול והתחברות

המסך שמבקש את סיסמת הכונן שלכם כשהמחשב מופעל, ומסך ההתחברות, עוקבים גם הם אחרי ערכת הנושא. בכל פעם שאתם מחליפים ערכות נושא, הם מקבלים את הרקע, הטקסט, צבע ההדגשה והצבעים האדומים שלה, כך שאין עיצוב פתיחה נפרד לבחור. במחשבי Mac עם Apple Silicon, מסך סיסמת הכונן שומר על מראה ברירת המחדל של Omarchy לא משנה מהי ערכת הנושא.

![מסך סיסמת הכונן בשלוש ערכות נושא, בכל אחת הלוגו של Omarchy ושדה הסיסמה בצבעי אותה ערכה](images/themes-login.webp)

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
