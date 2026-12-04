# כלי פיתוח

## עורכים חלופיים

Omarchy מגיעה עם Plain כעורך ברירת המחדל בהתקנות חדשות ועם [Neovim](https://neovim.io/) מותקן מראש, אבל אם תרצו משהו קצת יותר מיינסטרימי ומוכר, תוכלו להפעיל את Omarchy Menu (`Super + Space`) ולראות את האפשרויות תחת _Install > Editor_. יש לנו שם את VSCode, Grok Build (לשעבר Cursor), Zed, Sublime Text, Helix, Vim ו-Emacs. אם לא מצאתם את מה שחיפשתם, בדקו את _Install > Package_, וראו אם זה לא נמצא בחבילת Arch (ואם לא, נסו את _Install > AUR_ כדי לבדוק ב-AUR).

העורך המקורי `vi` זמין גם הוא ישר מהקופסה. הריצו `vi filename` כדי לערוך קובץ בטרמינל.

התאמת ערכת נושא מוצעת עבור `VSCode`, `Grok Build`, `VSCodium` ו-`Helix`.

תוכלו להגדיר את עורך ברירת המחדל לכל המערכת תחת `Setup > Defaults > Editor`.

## סביבה

Omarchy תומכת בהקמה של שלל סביבות פיתוח דרך הסעיף _Install > Development_ ב-Omarchy Menu (`Super + Space`). תמצאו שם כמובן את _Ruby on Rails_, אבל גם את כל שלוש סביבות הריצה העיקריות ל-JavaScript (Node.js, Bun, Deno), וכן פריימוורקים פופולריים ל-PHP כמו Laravel ו-Symfony. אה, ויש גם Go, Rust, Python, Java, Elixir (עם Phoenix), .NET, OCaml, Zig, Clojure ו-Scala. זה מבחר רחב מאוד!

רוב הסביבות האלה מנוהלות על ידי [Mise](https://mise.jdx.dev/). זה כלי שמאפשר לכם להתקין ולהריץ כמה גרסאות של שפת תכנות על אותה מכונה. זה כמו rbenv או rvm ל-Ruby או virtualenv ל-Python, אבל הוא עובד עבור הרבה סביבות שונות.

כדי להתקין, נניח, את Ruby, תריצו `mise use -g ruby`, מה שגם יתקין את Ruby וגם יגדיר אותו כברירת המחדל הגלובלית. או, אם לפרויקט שלכם יש קובץ .ruby-version, תוכלו פשוט להריץ `mise i` בשורש של אותו פרויקט.

## כלי CLI מותקנים מראש

`uv`, Node.js ו-`playwright-cli` (כדי שסוכנים יוכלו להפעיל דפדפן, באמצעות Chrome המותקן) מגיעים מותקנים כחבילות, ו-`omarchy update` שומר אותם מעודכנים עם שאר המערכת. [Hunk](https://github.com/modem-dev/hunk) וממשקי ה-CLI של GitHub, Basecamp, Cloudflare ו-HEY נמצאים במרחק בחירה אחת תחת _Install > CLI_, ו-[סוכני קידוד](17-ai.md) תחת _Install > AI > CLI_.

mise מנהל רק את סביבות הריצה שאתם מגדירים מתוך _Install > Development_; Omarchy לא מתקין דרכו שום דבר מעצמו. הריצו `omarchy update` כדי לעדכן אותם עם שאר Omarchy; האליאס `mup` מעדכן רק כלים המנוהלים על ידי mise. כדי להוסיף כלי נוסף לתצורה שלכם, השתמשו ב-`mise use -g <tool>`.

## Docker

[Docker](https://www.docker.com/) כמעט שלא צריך שום הקדמה. הוא מאפשר לכם להריץ קונטיינרים מבודדים, ו-Omarchy מתקין את כל מה שצריך כדי להריץ אותו היטב, כולל Docker עצמו ו-[Docker Compose](https://docs.docker.com/compose/).

כברירת מחדל המשתמש שלכם *לא* נמצא בקבוצת `docker`. הקבוצה הזו היא למעשה root ללא סיסמה — כל מה שבתוכה יכול להריץ `docker run -v /:/host` ולהשתלט על המכונה — כך שסקריפט סורר יחיד או תלות יחידה שרצים כמשתמש שלכם היו אחרת במרחק פקודה אחת מ-root. לכן בשורת הפקודה אתם מריצים את Docker עם `sudo` (`sudo docker ps`, `sudo docker compose up`), והכלים הגרפיים שמדברים עם ה-daemon — ה-Windows VM — מבקשים הרשאה כשהם צריכים אותה. אם אתם רוצים בחזרה את הנוחות של עבודה ללא הקבוצה ומבינים את הפשרה, הפעילו זאת מתוך **Setup > Security > Sudoless Docker** (או הריצו `omarchy-setup-security-sudoless-docker`), מה שמוסיף אתכם לקבוצת `docker` אחרי אזהרה; אז `docker` רגיל והאליאס `d` יעבדו שוב ללא `sudo`.

תוכלו להגדיר את מסדי הנתונים הנפוצים לפיתוח מקומי ב-Docker באמצעות _Install > Development > Docker DB_ בתפריט Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) הוא `gh`, לעבודה עם מאגרים, issues ו-pull requests מהטרמינל. _Setup > Git_ מתקין אותו כשאתם בוחרים להתחבר שם ל-GitHub: הוא פותח את דף הטוקן החדש של GitHub כששם המחשב שלכם וההרשאות הנכונות כבר ממולאים, כך שכל שעליכם לעשות הוא ליצור את הטוקן ולהדביק אותו בחזרה. או התקינו אותו בנפרד מתוך _Install > CLI > GitHub_. אז `gh repo clone org/repo` משכפל מאגר; הריצו `gh --help` כדי לחקור את הפקודות שלו.

[Lazygit](https://github.com/jesseduffield/lazygit) מותקן מראש לעבודה עם Git עצמו.
