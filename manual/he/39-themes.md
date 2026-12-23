# ערכות נושא

ערכת נושא קובעת את הצבעים ואת הרקע של המערכת כולה בבת אחת. Omarchy מגיעה עם עשרים ושלוש ערכות נושא יפות. אפשר לבחור ביניהן דרך _מראה > ערכת נושא_ בתפריט של Omarchy (`Super + Space`) או לקפוץ ישירות לבורר ערכות הנושא בעזרת `Super + Ctrl + T`.

כל ערכת נושא מעצבת את שולחן העבודה, הטרמינל, Neovim, ה-Activity Monitor (btop), הדפדפן שלך (Chrome, Chromium, Edge או Brave), ואת כל מעטפת Omarchy: השורה העליונה, התפריט, ההתראות, החלוניות הקופצות של עוצמת הקול והבהירות, ומסך הנעילה. עבור Obsidian, עליך לבחור ידנית את ערכת הנושא של Omarchy דרך _מראה > ערכות נושא_ בתוך האפליקציה.

לערכות נושא יש סט של תמונות רקע שאפשר לבחור ביניהן בעזרת `Super + Ctrl + W`. ראו [רקעים](40-backgrounds.md) כדי להוסיף רקעים משלכם.

אפשר למצוא עוד ערכות נושא ב[דף ערכות הנושא הנוספות](https://omarchy.org/themes/) או אפילו [ליצור ערכת נושא משלכם](43-making-your-own-theme.md).

### אייקוני אפליקציות

האייקונים במפעיל האפליקציות וב-Dock מצוירים בצבעי ערכת הנושא שלך, כך שהם משתנים יחד איתה. הם מגיעים מסט אייקונים, שאותו בוחרים בנפרד מערכת הנושא תחת _מראה > אייקונים_, מתוך תצוגות מקדימות של כל סט, באותו אופן שבו בוחרים ערכת נושא:

- _Papercraft_ היא ברירת המחדל: כל מה שמגיע מותקן, מצויר בסגנון אחד. אפליקציות המוכרות לפי הלוגו שלהן, כמו Chrome, HEY או YouTube, שומרות על הצורה שלהן ומקבלות את צבעי ערכת הנושא.
- _Arcade_ מציירת את אותן אפליקציות כפיקסל ארט של 8 ביט, כפי שקונסולת משחקים ישנה הייתה עושה.
- _Original_ מציגה כל אפליקציה עם האייקון שיוצרה נתן לה.

#### התקנה ויצירה של סטים של אייקונים

אפשר להתקין סט אייקונים שמישהו אחר יצר באמצעות _התקנה > סגנון > אייקונים_ (או `omarchy icons install <git url>`), ולהסיר אותו שוב תחת _הסרה > אייקונים_. _עדכון > אייקונים נוספים_ מביא את הגרסה העדכנית ביותר של הסטים שהתקנת.

כדי ליצור סט משלך, שים את האייקונים שלך ב-`~/.config/omarchy/icons/<name>/`, קובץ אחד לכל אפליקציה, על שם שורת ה-`Icon=` של קובץ ה-`.desktop` של האפליקציה (ערך מפעיל האפליקציות שלה):

- קובץ המסתיים ב-`.svg` מוצג כפי שהוא.
- קובץ המסתיים ב-`.svg.tpl` מצויר בצבעי ערכת הנושא: כתוב `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` או `{{ icon_orange }}` במקום שבו אמור להיות צבע.
- הוסף `preview.png` כדי להציג את הסט שלך בבורר. בלי אחד כזה, Omarchy מציירת תצוגה מקדימה מהאייקונים שלך.

סט ברירת המחדל ב-`/usr/share/omarchy/icons/papercraft/` הוא מקום טוב להתחיל ממנו. כדי לשנות אייקון יחיד של סט ברירת המחדל, שים את הגרסה שלך ב-`~/.config/omarchy/icons/papercraft/`.

### אתחול והתחברות

המסך שמבקש את סיסמת הכונן שלך כשהמחשב מתחיל, ומסך ההתחברות, מתאימים גם הם לערכת הנושא. בכל פעם שמחליפים ערכת נושא, הם מקבלים את הרקע, הטקסט, צבע ההדגשה והצבעים האדומים שלה, כך שאין עיצוב נפרד לביטול הנעילה שצריך לבחור. במחשבי Apple Silicon Mac, מסך סיסמת הכונן שומר על המראה המוגדר כברירת מחדל של Omarchy, תהיה ערכת הנושא אשר תהיה.

![מסך סיסמת הכונן בשלוש ערכות נושא, כל אחת עם הלוגו של Omarchy ושדה הסיסמה בצבעי אותה ערכת נושא](images/themes-login.webp)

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
