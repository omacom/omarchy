# ערכות נושא

ערכת נושא קובעת את הצבעים והרקע של המערכת כולה בבת אחת. Omarchy מגיעה עם עשרים ושלוש ערכות נושא יפות. אפשר לבחור ביניהן דרך _מראה > ערכת נושא_ בתפריט של Omarchy (`Super + Space`) או לקפוץ ישירות לבורר ערכות הנושא באמצעות `Super + Ctrl + T`.

כל ערכת נושא מעצבת את שולחן העבודה, הטרמינל, Neovim, Activity Monitor (btop), הדפדפן שלך (Chrome,‏ Chromium,‏ Edge או Brave), ואת כל מעטפת Omarchy: שורת המצב העליונה, התפריט, ההתראות, החלוניות הקופצות של עוצמת הקול והבהירות, ומסך הנעילה. עבור Obsidian, יש לבחור ידנית את ערכת הנושא של Omarchy דרך _מראה > ערכות נושא_ בתוך האפליקציה.

לערכות נושא יש קבוצה של תמונות רקע שאפשר לבחור ביניהן באמצעות `Super + Ctrl + W`. ראה [רקעים](40-backgrounds.md) כדי להוסיף רקעים משלך.

אפשר למצוא עוד ערכות נושא ב[דף ערכות הנושא הנוספות](https://omarchy.org/themes/) או אפילו [ליצור ערכת נושא משלך](43-making-your-own-theme.md).

### סמני עכבר

פתח את _מראה > סמנים_ כדי לראות תצוגה מקדימה של הקבוצות בצבעים הנוכחיים שלך. ל-**Kite** יש מצביע מקופל וטבעת מסתובבת. **Arcade** משלב קצוות מדורגים ושעון חול מפוקסל עם אייקוני Arcade. שניהם עוקבים אחר הצבעים שלך כשמחליפים ערכות נושא. בחר **Adwaita** כדי לחזור לסמן הרגיל.

ערכות סמנים שמתקינים לבד, מחבילה או לתוך `~/.local/share/icons`, מופיעות באותו בורר עם תצוגה מקדימה משלהן. הן שומרות על הצבעים שלהן.

אפשר גם להריץ `omarchy cursors list`, `omarchy cursors current` ו-`omarchy cursors set Kite`. התקן קבוצה ממאגר Git תחת _התקנה > סגנון > סמנים_ או עם `omarchy cursors install <git-url>`. כדי להסיר אחת, השתמש ב_הסרה > סמנים_ או ב-`omarchy cursors remove <name>`. הסרת הקבוצה הפעילה מחזירה את Adwaita.

מצביע שולחן העבודה משתנה מיד. אם חלון עדיין מציג את המצביע הקודם, סגור ופתח מחדש את האפליקציה מהמשגר. אפליקציות Qt,‏ Electron,‏ XWayland ו-Flatpak יכולות לשמור את הסמן שהן טענו בעת ההפעלה. טרמינל שכבר היה פתוח יכול להעביר את הבחירה הקודמת לתהליכי הבת שלו.

### אייקוני אפליקציות

האייקונים במשגר האפליקציות ובעגינה מצוירים בצבעי ערכת הנושא שלך, כך שהם משתנים יחד איתה. הם מגיעים מקבוצת אייקונים, שבוחרים בנפרד מערכת הנושא תחת _מראה > אייקונים_, מתצוגות מקדימות של כל קבוצה, באותו אופן שבו בוחרים ערכת נושא:

- _Papercraft_ הוא ברירת המחדל: כל מה שמותקן, מצויר בסגנון אחד. אפליקציות שמזוהות לפי הלוגו שלהן, כמו Chrome,‏ HEY או YouTube, שומרות על הצורה שלו ומקבלות את צבעי ערכת הנושא.
- _Arcade_ מצייר את אותן אפליקציות כאמנות פיקסלים ב-8 סיביות, כפי שקונסולת משחקים ישנה הייתה עושה.
- _Original_ מציג כל אפליקציה עם האייקון שהיוצר שלה נתן לה.

#### התקנה ויצירה של קבוצות אייקונים

אפשר להתקין קבוצת אייקונים שמישהו אחר יצר עם _התקנה > סגנון > אייקונים_ (או `omarchy icons install <git url>`), ולהסיר אותה שוב תחת _הסרה > אייקונים_. _עדכון > אייקונים נוספים_ מביא את הגרסה העדכנית ביותר של הקבוצות שהתקנת.

כדי ליצור קבוצה משלך, שים את האייקונים שלך ב-`~/.config/omarchy/icons/<name>/`, קובץ אחד לכל אפליקציה, על שם שורת ה-`Icon=` של קובץ ה-`.desktop` של האפליקציה (ערך המשגר שלה):

- קובץ שמסתיים ב-`.svg` מוצג כפי שהוא.
- קובץ שמסתיים ב-`.svg.tpl` מצויר בצבעי ערכת הנושא: כתוב `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` או `{{ icon_orange }}` במקום שבו צריך צבע.
- הוסף `preview.png` כדי להציג את הקבוצה שלך בבורר. בלעדיו, Omarchy מצייר תצוגה מקדימה מהאייקונים שלך.

הקבוצה של ברירת המחדל ב-`/usr/share/omarchy/icons/papercraft/` היא מקום טוב להתחיל ממנו. כדי לשנות אייקון יחיד של קבוצת ברירת המחדל, שים את הגרסה שלך ב-`~/.config/omarchy/icons/papercraft/`.

### אתחול והתחברות

המסך שמבקש את סיסמת הכונן שלך כאשר המחשב מופעל, ומסך ההתחברות, עוקבים גם הם אחר ערכת הנושא. בכל פעם שמחליפים ערכות נושא, הם מקבלים את הרקע, הטקסט, צבע ההדגשה והצבעים האדומים שלה, כך שאין עיצוב נעילה נפרד לבחור. במחשבי Mac עם Apple Silicon, מסך סיסמת הכונן שומר על המראה של ברירת המחדל של Omarchy לא משנה מהי ערכת הנושא.

![מסך סיסמת הכונן בשלוש ערכות נושא, בכל אחת לוגו Omarchy ושדה סיסמה בצבעי אותה ערכת נושא](images/themes-login.webp)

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
