# כלי פיתוח

Omarchy נוצרה לתכנות. פרק זה עוסק בעורכים, בסביבות השפה, ב-Docker ובכלי Git שכבר מותקנים או נמצאים במרחק בחירה אחת בתפריט של Omarchy.

## עורכים חלופיים

Omarchy מגיעה עם [Plain](20-guis.md#plain) כעורך ברירת המחדל בהתקנות חדשות ועם [Neovim](30-neovim.md) מותקן מראש, אבל אם תרצו משהו קצת יותר מיינסטרימי ומוכר, פתחו את התפריט של Omarchy (`Super + Space`) ועיינו באפשרויות תחת _Install > Editor_: VSCode, Grok Build (לשעבר Cursor), Zed, Sublime Text, Helix, Vim ו-Emacs.

אם לא תמצאו את מה שאתם מחפשים, בדקו ב-_Install > Package_ אם קיימת חבילת Arch עבורו, ואם לא, נסו את _Install > AUR_ כדי לבדוק ב-AUR, מאגר החבילות של קהילת המשתמשים של Arch. ראו [חבילות אחרות](17-other-packages.md).

גם העורך המקורי `vi` זמין ישר מהקופסה. הריצו `vi filename` כדי לערוך קובץ במסוף.

התאמת ערכת נושא מוצעת עבור `VSCode`, `Grok Build`, `VSCodium` ו-`Helix`.

תוכלו לקבוע את עורך ברירת המחדל לכל המערכת תחת _Setup > Defaults > Editor_.

## סביבה

Omarchy תומכת בהתקנת מגוון שלם של סביבות פיתוח דרך חלק ה-_Install > Development_ בתפריט של Omarchy (`Super + Space`). תמצאו שם כמובן את _Ruby on Rails_, אבל גם את שלוש סביבות הריצה העיקריות עבור JavaScript (Node.js, Bun, Deno), וגם מסגרות PHP פופולריות כמו Laravel ו-Symfony. אה, ויש גם Go, Rust, Python, Java, Elixir (עם Phoenix), .NET, OCaml, Zig, Clojure ו-Scala. זו בחירה רחבה מאוד!

רוב הסביבות האלה מנוהלות על ידי [Mise](https://mise.jdx.dev/). זה כלי שמאפשר לכם להתקין ולהריץ גרסאות מרובות של שפת תכנות באותו מחשב. הוא כמו rbenv או rvm עבור Ruby או virtualenv עבור Python, אבל הוא עובד עבור שלל סביבות שונות.

כדי להתקין בעצמכם, נאמר, את Ruby, תריצו `mise use -g ruby`, מה שגם יתקין את Ruby וגם יקבע אותה כברירת המחדל הגלובלית. או, אם לפרויקט שלכם יש קובץ `.ruby-version`, תוכלו פשוט להריץ `mise i` בשורש הפרויקט הזה.

Mise מנהלת רק את סביבות הריצה שהתקנתם מתוך _Install > Development_ או באמצעות `mise use` בעצמכם; Omarchy לא מתקינה דרכה שום דבר מעצמה. `omarchy update` מעדכן אותן יחד עם שאר Omarchy, והכינוי `mup` מעדכן רק כלים המנוהלים על ידי Mise.

## כלי CLI מותקנים מראש

`uv`, Node.js ו-`playwright-cli` (שנועד לאפשר לסוכנים להפעיל דפדפן, באמצעות Chrome המותקן) מגיעים מותקנים כחבילות, ו-`omarchy update` שומר עליהם מעודכנים יחד עם שאר המערכת. [Hunk](https://github.com/modem-dev/hunk) וכלי ה-CLI של GitHub, Basecamp, Cloudflare ו-HEY נמצאים במרחק בחירה אחת תחת _Install > CLI_, ו[סוכני קידוד](32-ai.md) תחת _Install > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) כמעט שלא צריך שום הצגה. הוא מאפשר לכם להריץ מכולות מבודדות, ו-Omarchy מתקינה כל מה שצריך כדי להריץ אותו היטב, כולל Docker עצמו ו-[Docker Compose](https://docs.docker.com/compose/).

בשורת הפקודה תריצו את Docker עם `sudo`: `sudo docker ps`, `sudo docker compose up`. הכלים הגרפיים שמשוחחים עם Docker, כמו [Windows VM](24-windows-vm.md), יבקשו הרשאה כשיזדקקו לה.

הסיבה לכך היא שבברירת המחדל המשתמש שלכם *אינו* נמצא בקבוצת `docker`. הקבוצה הזו היא למעשה root ללא סיסמה: כל מי שנמצא בה יכול להריץ `docker run -v /:/host` ולהשתלט על המחשב, כך שסקריפט סורר אחד או תלות אחת שרצים כמשתמש שלכם היו במרחק פקודה אחת בלבד מ-root בדרך אחרת.

אם תרצו את הנוחות של הרצת Docker ללא `sudo` ואתם מבינים את החילוף, הפעילו זאת מתוך _Setup > Security > Sudoless Docker_ (או הריצו `omarchy setup security sudoless docker`), מה שיוסיף אתכם לקבוצת `docker` לאחר אזהרה. אז `docker` רגיל והכינוי `d` יעבדו ללא `sudo`.

תוכלו להקים את מסדי הנתונים הנפוצים לפיתוח מקומי ב-Docker באמצעות _Install > Development > Docker DB_ בתפריט של Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) הוא `gh`, לעבודה עם מאגרים, בעיות ובקשות משיכה מהמסוף. _Setup > Git_ מתקין אותו כשאתם בוחרים להתחבר שם ל-GitHub: הוא פותח את דף הטוקן החדש של GitHub עם שם המחשב שלכם וההרשאות המתאימות כבר ממולאים, כך שעליכם רק ליצור את הטוקן ולהדביק אותו בחזרה. או התקינו אותו בנפרד מתוך _Install > CLI > GitHub_. אז `gh repo clone org/repo` ישכפל מאגר; הריצו `gh --help` כדי לחקור את הפקודות שלו.

[Lazygit](29-tuis.md#lazygit) מותקן מראש לעבודה עם Git עצמו.
