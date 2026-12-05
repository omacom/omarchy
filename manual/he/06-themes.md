# ערכות נושא

Omarchy מגיעה עם עשרים ושלוש ערכות נושא יפות. תוכלו לבחור ביניהן דרך _מראה > ערכת נושא_ בתפריט Omarchy (`Super + Space`) או לקפוץ ישירות לבורר ערכות הנושא באמצעות `Super + Ctrl + T`.

כל ערכת נושא מעצבת את שולחן העבודה, הטרמינל, neovim, מסך הפעילות (btop), הדפדפן שלכם (Chrome, Chromium, Edge או Brave), ואת כל מעטפת Omarchy: הסרגל העליון, התפריט, ההתראות, ה-OSD ומסך הנעילה. (עבור Obsidian, עליכם לבחור ידנית את ערכת הנושא של Omarchy דרך _מראה > ערכות נושא_ בתוך האפליקציה).

לערכות הנושא יש קבוצה של תמונות רקע שתוכלו לבחור ביניהן באמצעות `Super + Ctrl + W`.

תוכלו למצוא עוד ערכות נושא ב[עמוד ערכות הנושא הנוספות](https://omarchy.org/themes/) או אפילו [ליצור ערכת נושא משלכם](43-making-your-own-theme.md).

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

 ![retro-82](../themes/retro-82/preview.png)
_Retro 82_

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

### אייקוני אפליקציות

האייקונים במפעיל האפליקציות וב-dock מצוירים בצבעי ערכת הנושא שלכם, כך שהם משתנים יחד איתה. הם מגיעים מערכת אייקונים, שאותה אתם בוחרים בנפרד מערכת הנושא תחת _מראה > אייקונים_, מתוך תצוגות מקדימות של כל ערכה, באותו אופן שבו אתם בוחרים ערכת נושא:

- _Papercraft_ היא ברירת המחדל: כל מה שמגיע מותקן, מצויר בסגנון אחד. אפליקציות המוכרות לפי הלוגו שלהן, כמו Chrome, HEY או YouTube, שומרות על צורתו ומקבלות את צבעי ערכת הנושא.
- _Arcade_ מציירת את אותן אפליקציות כפיקסל ארט של 8-bit, כמו שקונסולת משחקים ישנה הייתה עושה.
- _Original_ מציגה כל אפליקציה עם האייקון שיוצרה נתן לה.

תוכלו להתקין ערכת אייקונים שמישהו אחר יצר באמצעות _התקנה > סגנון > אייקונים_ (או `omarchy icons install <git url>`), ולהסיר אותה שוב תחת _הסרה > אייקונים_. _עדכון > אייקונים נוספים_ מביא את הגרסה העדכנית ביותר של הערכות שהתקנתם.

כדי ליצור ערכה משלכם, שימו את האייקונים שלכם ב-`~/.config/omarchy/icons/<name>/`, קובץ אחד לכל אפליקציה, בשם התואם את שורת ה-`Icon=` של קובץ ה-`.desktop` של האפליקציה. קובץ המסתיים ב-`.svg` מוצג כמות שהוא. קובץ המסתיים ב-`.svg.tpl` מצויר בצבעי ערכת הנושא: כתבו `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` או `{{ icon_orange }}` במקום שבו צריך להיות צבע. הערכה המוגדרת כברירת מחדל ב-`/usr/share/omarchy/icons/papercraft/` היא מקום טוב להתחיל ממנו. הוסיפו `preview.png` כדי להציג את הערכה שלכם בבורר; בלעדיו, Omarchy תצייר תצוגה מקדימה מהאייקונים שלכם. כדי לשנות אייקון יחיד של ערכת ברירת המחדל, שימו את הגרסה שלכם ב-`~/.config/omarchy/icons/papercraft/`.

### אתחול והתחברות

המסך שמבקש את סיסמת הכונן שלכם כשהמחשב מופעל, ומסך ההתחברות, פועלים גם הם לפי ערכת הנושא. בכל פעם שאתם מחליפים ערכות נושא, הם מקבלים את הרקע, הטקסט, צבע ההדגשה והצבעים האדומים שלה, כך שאין עיצוב נפרד לפתיחת נעילה שצריך לבחור. במחשבי Mac עם Apple Silicon, מסך סיסמת הכונן שומר על המראה המוגדר כברירת מחדל של Omarchy, תהיה ערכת הנושא אשר תהיה.
