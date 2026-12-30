# ערכות נושא

ערכת נושא קובעת את הצבעים ואת הרקע של המערכת כולה בבת אחת. Omarchy מגיעה עם עשרים ושמונה ערכות נושא יפות. אפשר לבחור ביניהן דרך _מראה > ערכת נושא > בחירה_ בתפריט של Omarchy (`Super + Space`) או לקפוץ ישירות לבוחר ערכות הנושא באמצעות `Super + Ctrl + T`.

כל ערכת נושא מעצבת את שולחן העבודה, את המסוף, את Neovim, את Activity Monitor (btop), את הדפדפן שלכם (Chrome,‏ Chromium,‏ Edge או Brave), ואת כל המעטפת של Omarchy: הסרגל העליון, התפריט, ההתראות, החלוניות הקופצות של עוצמת הקול והבהירות, ומסך הנעילה. ב-Obsidian, עליכם לבחור ידנית את ערכת הנושא של Omarchy דרך _מראה > ערכות נושא_ בתוך היישום.

לערכות הנושא יש אוסף תמונות רקע שאפשר לבחור מתוכו באמצעות `Super + Ctrl + W`. ראו [רקעים](40-backgrounds.md) כדי להוסיף רקעים משלכם.

_Vintage Machines_ הוא כרטיס בפני עצמו לקראת הסוף. לחצו על `Enter` כדי לפתוח אותו ובחרו מתוך _Omarchy 95_,‏ _Omadore 64_,‏ _Omiga Workbench_,‏ _Omac OS 9_ ו-_Omac OS X_, שהופכות את שולחן העבודה כולו למחשב אחר, עם הסמלים, המצביעים, שורות הכותרת, הסרגל, שומר המסך ומסך הנעילה שלהן. `Escape` חוזר אחורה.

הכרטיס האחרון, _More themes_, פותח את ערכות הנושא שיצרה הקהילה ב-[themes.omarchy.org](https://themes.omarchy.org). הקלידו כדי לחפש, ולחצו על `Enter` כדי להתקין את ערכת הנושא שבחרתם ולעבור אליה. _מראה > ערכת נושא > עדכון_ מביא את הגרסאות החדשות ביותר שלהן. אפשר גם [ליצור ערכת נושא משלכם](43-making-your-own-theme.md).

### סמני עכבר

פתחו את _מראה > סמנים > בחירה_ כדי לראות תצוגה מקדימה של הערכות בצבעים הנוכחיים שלכם. ל-**Kite**, ברירת המחדל, יש מצביע מקופל וטבעת מסתובבת. **Arcade** משלבת קצוות מדורגים ושעון חול מפוקסל עם סמלי Arcade. **Monolith** היא המאופקת שבהן: טריז ללא זנב, קצוות ישרים ופינות חדות לכל אורכה, וטבעת של לבנים להמתנה. שלושתן עוקבות אחר הצבעים שלכם כשאתם מחליפים ערכות נושא. בחרו ב-**Adwaita** כדי לחזור לסמן הרגיל.

ערכות סמנים שאתם מתקינים בעצמכם, מחבילה או לתוך `~/.local/share/icons`, מופיעות באותו בוחר עם תצוגה מקדימה משלהן. הן שומרות על הצבעים שלהן.

אפשר גם להריץ את `omarchy cursors list`, את `omarchy cursors current` ואת `omarchy cursors set Kite`. התקינו ערכה ממאגר Git תחת _מראה > סמנים > התקנה_ או באמצעות `omarchy cursors install <git-url>`. כדי להסיר אחת, השתמשו ב-_מראה > סמנים > הסרה_ או ב-`omarchy cursors remove <name>`. הסרת הערכה הפעילה מחזירה את Kite.

מצביע שולחן העבודה משתנה מיד. אם חלון עדיין מציג את המצביע הקודם, סגרו ופתחו מחדש את היישום מהמפעיל. יישומי Qt,‏ Electron,‏ XWayland ו-Flatpak יכולים לשמור את הסמן שטענו בעת ההפעלה. מסוף שכבר היה פתוח יכול להעביר את הבחירה הקודמת הלאה לתהליכי הבן שלו.

### סמלי יישומים

הסמלים במפעיל היישומים ובעגינה מצוירים בצבעי ערכת הנושא שלכם, כך שהם משתנים יחד איתה. הם מגיעים מערכת סמלים, שאותה בוחרים בנפרד מערכת הנושא תחת _מראה > סמלים > בחירה_, מתוך תצוגות מקדימות של כל ערכה, באותו אופן שבו בוחרים ערכת נושא:

- _Papercraft_ היא ברירת המחדל: כל מה שמותקן מצויר בסגנון אחד. יישומים המוכרים לפי הסמליל שלהם, כמו Chrome,‏ HEY או YouTube, שומרים על צורתו ומקבלים את צבעי ערכת הנושא.
- _Arcade_ מציירת את אותם יישומים כאמנות פיקסלים ב-8 סיביות, כמו שקונסולת משחקים ישנה הייתה מציירת.
- _Original_ מציגה כל יישום עם הסמל שיוצרו נתן לו.

#### התקנה ויצירה של ערכות סמלים

אפשר להתקין ערכת סמלים שמישהו אחר יצר באמצעות _מראה > סמלים > התקנה_ (או `omarchy icons install <git url>`), ולהסיר אותה שוב תחת _מראה > סמלים > הסרה_. _מראה > סמלים > עדכון_ מביא את הגרסה העדכנית ביותר של הערכות שהתקנתם.

כדי ליצור ערכה משלכם, שימו את הסמלים שלכם ב-`~/.config/omarchy/icons/<name>/`, קובץ אחד לכל יישום, על שם שורת ה-`Icon=` בקובץ ה-`.desktop` של היישום (ערך המפעיל שלו):

- קובץ המסתיים ב-`.svg` מוצג כמות שהוא.
- קובץ המסתיים ב-`.svg.tpl` מצויר בצבעי ערכת הנושא: כתבו `{{ icon_main }}`,‏ `{{ icon_mark }}`,‏ `{{ icon_paper }}`,‏ `{{ icon_body }}`,‏ `{{ icon_edge }}`,‏ `{{ icon_ink }}`,‏ `{{ icon_shadow }}`,‏ `{{ icon_red }}` או `{{ icon_orange }}` במקום שבו צריך להיות צבע.
- הוסיפו `preview.png` כדי להציג את הערכה שלכם בבוחר. בלעדיו, Omarchy מציירת תצוגה מקדימה מהסמלים שלכם.

ערכת ברירת המחדל ב-`/usr/share/omarchy/icons/papercraft/` היא מקום טוב להתחיל ממנו. כדי לשנות סמל יחיד של ערכת ברירת המחדל, שימו את הגרסה שלכם ב-`~/.config/omarchy/icons/papercraft/`.

### אתחול והתחברות

המסך שמבקש את סיסמת הכונן שלכם כאשר המחשב מופעל, ומסך ההתחברות, עוקבים גם הם אחר ערכת הנושא. בכל פעם שאתם מחליפים ערכות נושא, הם מקבלים את הרקע, הטקסט, צבע ההדגשה והצבעים האדומים שלה, ואת התמונה שלה במקום הסמליל של Omarchy אם יש לה כזו, כך שאין עיצוב נפרד לפתיחת הנעילה שצריך לבחור. לערכת נושא יכולה להיות גם תמונה למסך הכיבוי. במחשבי Mac עם Apple Silicon, מסך סיסמת הכונן שומר על המראה המוגדר כברירת מחדל של Omarchy בכל ערכת נושא שהיא.

![מסך סיסמת הכונן בשלוש ערכות נושא, בכל אחת מהן הסמליל של Omarchy ושדה הסיסמה בצבעי אותה ערכה](images/themes-login.webp)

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
