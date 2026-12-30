# ערכות נושא

ערכת נושא קובעת את הצבעים ואת הרקע של המערכת כולה בבת אחת. Omarchy מגיעה עם עשרים ותשע ערכות נושא יפהפיות. אפשר לבחור ביניהן דרך _Appearance > Theme > Choose_ בתפריט של Omarchy (`Super + Space`) או לקפוץ ישירות לבורר ערכות הנושא באמצעות `Super + Ctrl + T`.

כל ערכת נושא מעצבת את שולחן העבודה, הטרמינל, Neovim, Activity Monitor (btop), הדפדפן שלכם (Chrome, ‏Chromium, ‏Edge או Brave), ואת כל המעטפת של Omarchy: הסרגל העליון, התפריט, ההתראות, חלוניות הקופצות של עוצמת הקול והבהירות ומסך הנעילה. ב-Obsidian, עליכם לבחור ידנית את ערכת הנושא של Omarchy דרך _Appearance > Themes_ בתוך האפליקציה.

לערכות הנושא יש קבוצה של תמונות רקע שאפשר לבחור ביניהן באמצעות `Super + Ctrl + W`. ראו [רקעים](40-backgrounds.md) כדי להוסיף רקעים משלכם.

_Vintage Machines_ היא כרטיסייה משלה לקראת הסוף. לחצו על `Enter` כדי לפתוח אותה ולבחור מבין _Omarchy 95_, ‏_Omadore 64_, ‏_Omiga Workbench_, ‏_Omac OS 9_ ו-_Omac OS X_, שהופכות את כל שולחן העבודה למחשב אחר, עם הסמלים, המצביעים, שורות הכותרת, הסרגל, שומר המסך ומסך הנעילה שלהן. `Escape` חוזר אחורה.

הכרטיסייה האחרונה, _More themes_, פותחת את ערכות הנושא שיצרה הקהילה ב-[themes.omarchy.org](https://themes.omarchy.org). הקלידו כדי לחפש, ולחצו על `Enter` כדי להתקין את זו שבחרתם ולעבור אליה. _Appearance > Theme > Update_ מביא את הגרסאות החדשות ביותר שלהן. אפשר גם [ליצור ערכת נושא משלכם](43-making-your-own-theme.md).

### סמני עכבר

פתחו את _Appearance > Cursors > Choose_ כדי לראות תצוגה מקדימה של הקבוצות בצבעים הנוכחיים שלכם. **Kite**, ברירת המחדל, כוללת מצביע מקופל וטבעת מסתובבת. **Arcade** משלבת קצוות מדורגים ושעון חול מפוקסל עם סמלי Arcade. **Monolith** היא הסולידית: טריז ללא זנב, קצוות ישרים ופינות חדות לכל אורכה, וטבעת של בלוקים להמתנה. שלושתן עוקבות אחרי הצבעים שלכם כשאתם מחליפים ערכות נושא. בחרו **Adwaita** כדי לחזור לסמן הסטנדרטי.

ערכות סמנים שאתם מתקינים בעצמכם, מחבילה או לתוך `~/.local/share/icons`, מופיעות באותו בורר עם תצוגה מקדימה משלהן. הן שומרות על הצבעים שלהן.

אפשר גם להריץ `omarchy cursors list`, ‏`omarchy cursors current` ו-`omarchy cursors set Kite`. התקינו קבוצה ממאגר Git דרך _Appearance > Cursors > Install_ או עם `omarchy cursors install <git-url>`. כדי להסיר אחת, השתמשו ב-_Appearance > Cursors > Remove_ או ב-`omarchy cursors remove <name>`. הסרת הקבוצה הפעילה מחזירה את Kite.

מצביע שולחן העבודה משתנה מיד. אם חלון עדיין מציג את המצביע הקודם, סגרו את האפליקציה ופתחו אותה שוב מהמשגר. אפליקציות Qt, ‏Electron, ‏XWayland ו-Flatpak יכולות לשמור את הסמן שטענו בעת ההפעלה. טרמינל שכבר היה פתוח אצלכם יכול להעביר את הבחירה הקודמת הלאה לילדיו.

### סמלי אפליקציות

הסמלים במשגר האפליקציות וב-Dock מצוירים בצבעי ערכת הנושא שלכם, כך שהם משתנים יחד איתה. הם מגיעים מערכת סמלים, שאתם בוחרים בנפרד מערכת הנושא דרך _Appearance > Icons > Choose_, מתוך תצוגות מקדימות של כל קבוצה, באותו אופן שבו בוחרים ערכת נושא:

- _Papercraft_ היא ברירת המחדל: כל מה שמגיע מותקן, מצויר בסגנון אחד. אפליקציות שמזוהות לפי הלוגו שלהן, כמו Chrome, ‏HEY או YouTube, שומרות על הצורה שלהן ומקבלות את צבעי ערכת הנושא.
- _Arcade_ מציירת את אותן אפליקציות כאמנות פיקסלים ב-8 סיביות, כפי שקונסולת משחקים ישנה הייתה עושה.
- _Original_ מציגה כל אפליקציה עם הסמל שנתן לה היוצר שלה.

#### התקנה ויצירה של ערכות סמלים

אפשר להתקין ערכת סמלים שמישהו אחר יצר עם _Appearance > Icons > Install_ (או `omarchy icons install <git url>`), ולהסיר אותה שוב דרך _Appearance > Icons > Remove_. _Appearance > Icons > Update_ מביא את הגרסה האחרונה של הקבוצות שהתקנתם.

כדי ליצור קבוצה משלכם, שימו את הסמלים שלכם ב-`~/.config/omarchy/icons/<name>/`, קובץ אחד לכל אפליקציה, בשם לפי שורת ה-`Icon=` של קובץ ה-`.desktop` של האפליקציה (ערך המשגר שלה):

- קובץ שמסתיים ב-`.svg` מוצג כמות שהוא.
- קובץ שמסתיים ב-`.svg.tpl` מצויר בצבעי ערכת הנושא: כתבו `{{ icon_main }}`, ‏`{{ icon_mark }}`, ‏`{{ icon_paper }}`, ‏`{{ icon_body }}`, ‏`{{ icon_edge }}`, ‏`{{ icon_ink }}`, ‏`{{ icon_shadow }}`, ‏`{{ icon_red }}` או `{{ icon_orange }}` במקום שבו צריך להיות צבע.
- הוסיפו `preview.png` כדי להציג את הקבוצה שלכם בבורר. בלעדיו, Omarchy מציירת תצוגה מקדימה מהסמלים שלכם.

הקבוצה שמגיעה כברירת מחדל ב-`/usr/share/omarchy/icons/papercraft/` היא מקום טוב להתחיל ממנו. כדי לשנות סמל בודד של קבוצת ברירת המחדל, שימו את הגרסה שלכם ב-`~/.config/omarchy/icons/papercraft/`.

### אתחול והתחברות

המסך שמבקש את סיסמת הכונן שלכם כשהמחשב מתחיל, ומסך ההתחברות, עוקבים גם הם אחרי ערכת הנושא. בכל פעם שאתם מחליפים ערכות נושא, הם מקבלים את הרקע, הטקסט, צבע ההדגשה והצבעים האדומים שלה, ואת התמונה שלה במקום הלוגו של Omarchy אם יש לה כזו, כך שאין עיצוב פתיחה נפרד שצריך לבחור. ערכת נושא יכולה לכלול גם תמונה למסך הכיבוי. במחשבי Apple Silicon Mac, מסך סיסמת הכונן שומר על המראה כברירת המחדל של Omarchy בכל ערכת נושא.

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
