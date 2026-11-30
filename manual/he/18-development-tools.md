# כלי פיתוח

## עורכים חלופיים

Omarchy מגיעה עם Plain כעורך ברירת המחדל בהתקנות חדשות ועם [Neovim](https://neovim.io/) מותקן מראש, אבל אם תרצו משהו קצת יותר מיינסטרימי ומוכר, תוכלו להפעיל את Omarchy Menu (`Super + Space`) ולראות את האפשרויות תחת _Install > Editor_. יש לנו שם את VSCode, Cursor, Zed, Sublime Text, Helix, Vim ו-Emacs. אם לא מצאתם את מה שחיפשתם, בדקו את _Install > Package_, וראו אם הוא לא נמצא בחבילת Arch (ואם לא, נסו את _Install > AUR_ כדי לבדוק ב-AUR).

גם עורך ה-`vi` המקורי זמין מהקופסה. הריצו `vi filename` כדי לערוך קובץ בטרמינל.

התאמת ערכות נושא מוצעת עבור `VSCode`, `Cursor`, `VSCodium` ו-`Helix`.

תוכלו להגדיר את עורך ברירת המחדל בכל המערכת תחת `Setup > Defaults > Editor`.

## סביבה

Omarchy תומכת בהקמת מגוון שלם של סביבות פיתוח דרך הסעיף _Install > Development_ ב-Omarchy Menu (`Super + Space`). כמובן שתמצאו שם את _Ruby on Rails_, אבל גם את שלוש סביבות הריצה העיקריות ל-JavaScript (Node.js, Bun, Deno), וגם פריימוורקים פופולריים של PHP כמו Laravel ו-Symfony. אה, ויש גם Go, Rust, Python, Java, Elixir (עם Phoenix), .NET, OCaml, Zig, Clojure ו-Scala. זו בחירה רחבה מאוד!

רוב הסביבות האלה מנוהלות על ידי [Mise](https://mise.jdx.dev/). זה כלי שמאפשר לכם להתקין ולהריץ כמה גרסאות של שפת תכנות על אותה מכונה. זה כמו rbenv או rvm ל-Ruby או virtualenv ל-Python, אבל הוא עובד עבור שלל סביבות שונות.

כדי להתקין, נניח, את Ruby, תריצו `mise use -g ruby`, מה שגם יתקין את Ruby וגם יגדיר אותה כברירת המחדל הגלובלית. או, אם בפרויקט שלכם יש קובץ .ruby-version, תוכלו פשוט להריץ `mise i` בשורש הפרויקט.

## כלי CLI מותקנים מראש

`uv`, Node.js ו-`playwright-cli` (כדי שסוכנים יוכלו להפעיל דפדפן, באמצעות Chrome המותקן) מגיעים מותקנים כחבילות, ו-`omarchy update` שומר עליהם מעודכנים יחד עם שאר המערכת. [Hunk](https://github.com/modem-dev/hunk) וכלי ה-CLI של GitHub, Basecamp, Cloudflare ו-HEY זמינים במרחק בחירה אחת תחת _Install > CLI_, ו[סוכני קידוד](17-ai.md) תחת _Install > AI > CLI_.

mise מנהלת רק את סביבות הריצה שהגדרתם מ-_Install > Development_; Omarchy לא מתקינה דרכה שום דבר מעצמה. הריצו `omarchy update` כדי לעדכן אותן יחד עם שאר Omarchy; הכינוי `mup` מעדכן רק כלים המנוהלים על ידי mise. כדי להוסיף כלי נוסף לתצורה שלכם, השתמשו ב-`mise use -g <tool>`.

## Docker

[Docker](https://www.docker.com/) כמעט לא צריך היכרות. הוא מאפשר לכם להריץ קונטיינרים מבודדים, ו-Omarchy מתקינה כל מה שצריך כדי להריץ אותו היטב, כולל Docker עצמו ו-[Docker Compose](https://docs.docker.com/compose/).

כברירת מחדל המשתמש שלכם *אינו* בקבוצת `docker`. הקבוצה הזו היא למעשה root ללא סיסמה — כל מה שבתוכה יכול להריץ `docker run -v /:/host` ולהשתלט על המכונה — כך שסקריפט זדוני אחד או תלות אחת שירוצו כמשתמש שלכם יהיו אחרת במרחק פקודה אחת מ-root. לכן בשורת הפקודה תריצו את Docker עם `sudo` (`sudo docker ps`, `sudo docker compose up`), והכלים הגרפיים שמדברים עם ה-daemon — ה-Windows VM — יבקשו הרשאה כשיזדקקו לה. אם תרצו בחזרה את הנוחות של הגדרה ללא קבוצה ואתם מבינים את הפשרה, הפעילו אותה מ-**Setup > Security > Sudoless Docker** (או הריצו `omarchy-setup-security-sudoless-docker`), מה שמוסיף אתכם לקבוצת `docker` אחרי אזהרה; אז `docker` רגיל והכינוי `d` יעבדו שוב בלי `sudo`.

תוכלו להגדיר את מסדי הנתונים הנפוצים לפיתוח מקומי ב-Docker באמצעות _Install > Development > Docker DB_ בתפריט Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) הוא `gh`, לעבודה עם מאגרים, issues ו-pull requests מהטרמינל. _Setup > Git_ מתקין אותו כשאתם בוחרים להתחבר שם ל-GitHub: הוא פותח את דף הטוקן החדש של GitHub כששם המחשב שלכם וההרשאות הנכונות כבר מולאו, כך שעליכם רק ליצור את הטוקן ולהדביק אותו בחזרה. או התקינו אותו בנפרד מ-_Install > CLI > GitHub_. אז `gh repo clone org/repo` משכפל מאגר; הריצו `gh --help` כדי לחקור את הפקודות שלו.

[Lazygit](https://github.com/jesseduffield/lazygit) מותקן מראש לעבודה עם Git עצמו.
