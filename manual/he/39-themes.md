# ערכות נושא

ערכת נושא קובעת את הצבעים ואת הרקע של המערכת כולה בבת אחת. Omarchy מגיעה עם שלושים ערכות נושא יפהפיות. אפשר לבחור ביניהן דרך _מראה > ערכת נושא > בחירה_ בתפריט של Omarchy (`Super + Space`) או לקפוץ ישירות לבורר ערכות הנושא באמצעות `Super + Ctrl + T`.

כל ערכת נושא מעצבת את שולחן העבודה, הטרמינל, Neovim, Activity Monitor (btop), הדפדפן שלכם (Chrome, Chromium, Edge או Brave), ואת כל מעטפת Omarchy: הפס העליון, התפריט, ההתראות, החלוניות הקופצות של עוצמת הקול והבהירות, ומסך הנעילה. עבור Obsidian, עליכם לבחור ידנית את ערכת הנושא של Omarchy דרך _מראה > ערכות נושא_ בתוך האפליקציה.

לערכות נושא יש קבוצה של תמונות רקע שאפשר לבחור ביניהן באמצעות `Super + Ctrl + W`. ראו [רקעים](40-backgrounds.md) כדי להוסיף רקעים משלכם.

_Vintage Machines_ הוא כרטיס בפני עצמו לקראת הסוף. לחצו על `Enter` כדי לפתוח אותו ובחרו מבין _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_, _Omac OS X_ ו-_Omarchy XP_, שהופכות את כל שולחן העבודה למחשב אחר, עם הסמלים, המצביעים, שורות הכותרת, הפס, שומר המסך ומסך הנעילה שלהן. `Escape` חוזר אחורה.

הכרטיס האחרון, _More themes_, פותח את ערכות הנושא שיצרה הקהילה ב-[themes.omarchy.org](https://themes.omarchy.org). הקלידו כדי לחפש, ולחצו על `Enter` כדי להתקין את זו שבחרתם ולעבור אליה. _מראה > ערכת נושא > עדכון_ מקבל את הגרסאות החדשות ביותר שלהן. אפשר גם [ליצור ערכת נושא משלכם](43-making-your-own-theme.md).

### סמני עכבר

פתחו את _מראה > סמנים > בחירה_ כדי לראות תצוגה מקדימה של הערכות בצבעים הנוכחיים שלכם. **Kite**, ברירת המחדל, כוללת מצביע מקופל וטבעת מסתובבת. **Arcade** משלבת קצוות מדורגים ושעון חול מפוקסל עם סמלי Arcade. **Monolith** היא הבחירה המאופקת: טריז ללא זנב, קצוות ישרים ופינות חדות לכל אורכה, וטבעת של בלוקים להמתנה. שלושתן עוקבות אחר הצבעים שלכם כשמחליפים ערכות נושא. בחרו ב-**Adwaita** כדי לחזור לסמן הרגיל.

ערכות סמנים שאתם מתקינים בעצמכם, מחבילה או לתוך `~/.local/share/icons`, מופיעות באותו בורר עם תצוגה מקדימה משלהן. הן שומרות על הצבעים שלהן.

אפשר גם להריץ את `omarchy cursors list`, את `omarchy cursors current` ואת `omarchy cursors set Kite`. התקינו ערכה ממאגר Git דרך _מראה > סמנים > התקנה_ או באמצעות `omarchy cursors install <git-url>`. כדי להסיר אחת, השתמשו ב-_מראה > סמנים > הסרה_ או ב-`omarchy cursors remove <name>`. הסרת הערכה הפעילה מחזירה את Kite.

מצביע שולחן העבודה משתנה מיד. אם חלון עדיין מציג את המצביע הקודם, סגרו ופתחו מחדש את האפליקציה מהמפעיל. אפליקציות Qt, Electron, XWayland ו-Flatpak יכולות לשמור את הסמן שטענו בעת ההפעלה. טרמינל שכבר היה פתוח אצלכם יכול להעביר את הבחירה הקודמת לצאצאיו.

### סמלי אפליקציות

הסמלים במפעיל האפליקציות וב-Dock מצוירים בצבעים של ערכת הנושא שלכם, ולכן הם משתנים יחד איתה. הם מגיעים מערכת סמלים, שאותה בוחרים בנפרד מערכת הנושא דרך _מראה > סמלים > בחירה_, מתוך תצוגות מקדימות של כל ערכה, באותו אופן שבו בוחרים ערכת נושא:

- _Papercraft_ היא ברירת המחדל: כל מה שמגיע מותקן, מצויר בסגנון אחד. אפליקציות המוכרות לפי הלוגו שלהן, כמו Chrome, HEY או YouTube, שומרות על צורתו ומקבלות את צבעי ערכת הנושא.
- _Arcade_ מציירת את אותן אפליקציות כאמנות פיקסלים של 8-bit, כמו שקונסולת משחקים ישנה הייתה עושה.
- _Cutout_ מציירת אותן כהדפסים נועזים גזורים ביד עם שולי נייר. זו הערכה ש-_Bound_ מגיעה איתה.
- _Original_ מציגה כל אפליקציה עם הסמל שיוצרה נתן לה.

#### התקנה ויצירה של ערכות סמלים

אפשר להתקין ערכת סמלים שמישהו אחר יצר באמצעות _מראה > סמלים > התקנה_ (או `omarchy icons install <git url>`), ולהסיר אותה שוב דרך _מראה > סמלים > הסרה_. _מראה > סמלים > עדכון_ מביא את הגרסה העדכנית ביותר של הערכות שהתקנתם.

כדי ליצור ערכה משלכם, שימו את הסמלים שלכם ב-`~/.config/omarchy/icons/<name>/`, קובץ אחד לכל אפליקציה, על שם שורת ה-`Icon=` של קובץ ה-`.desktop` של האפליקציה (ערך המפעיל שלה):

- קובץ המסתיים ב-`.svg` מוצג כמות שהוא.
- קובץ המסתיים ב-`.svg.tpl` מצויר בצבעי ערכת הנושא: כתבו `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` או `{{ icon_orange }}` במקום שבו צריך להיות צבע.
- הוסיפו `preview.png` כדי להציג את הערכה שלכם בבורר. בלעדיו, Omarchy מציירת תצוגה מקדימה מהסמלים שלכם.

ערכת ברירת המחדל ב-`/usr/share/omarchy/icons/papercraft/` היא מקום טוב להתחיל ממנו. כדי לשנות סמל יחיד של ערכת ברירת המחדל, שימו את הגרסה שלכם ב-`~/.config/omarchy/icons/papercraft/`.

### אתחול והתחברות

המסך שמבקש את סיסמת הכונן שלכם כשהמחשב מופעל, ומסך ההתחברות, עוקבים גם הם אחר ערכת הנושא. בכל פעם שמחליפים ערכות נושא, הם מקבלים את צבעי הרקע, הטקסט, ההדגשה והאדום שלה, ואת התמונה שלה במקום הלוגו של Omarchy אם יש לה אחת, כך שאין עיצוב נפרד לביטול נעילה שצריך לבחור. לערכת נושא יכולה להיות גם תמונה למסך הכיבוי. במחשבי Mac עם Apple Silicon, מסך סיסמת הכונן שומר על המראה המוגדר כברירת מחדל של Omarchy, תהיה ערכת הנושא אשר תהיה.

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
