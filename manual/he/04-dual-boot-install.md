# אתחול כפול עם Windows

אפשר להתקין את Omarchy לצד Windows (או מערכת הפעלה אחרת) על אותו כונן, ולבחור ביניהן כשהמחשב מופעל. Omarchy צריכה רק שטח לא מוקצה, שאותו יוצרים על ידי כיווץ Windows. הצד של Omarchy מוצפן בדיוק כמו בהתקנה על כונן מלא, עם LUKS, הצפנת הדיסק הסטנדרטית של Linux.

כל העניין הוא ארבעה צעדים:

1. כבו את [BitLocker](#bitlocker) ב-Windows, אם הוא מופעל.
2. [פנו מקום](#making-space-on-windows) על ידי כיווץ מחיצת Windows.
3. [התקינו את Omarchy](#installing-omarchy) בשטח הפנוי.
4. [בחרו את מערכת ההפעלה](#choosing-your-os-at-boot) בעת האתחול.

גבו כל דבר שאינכם יכולים להרשות לעצמכם לאבד לפני שאתם מתחילים. שינוי גודל של מחיצות הוא דבר שגרתי, אבל זה עדיין ניתוח בכונן שלכם.

## BitLocker

BitLocker הוא הצפנת הדיסק של Windows, והמתקין של Omarchy עוצר אם הדיסק עדיין משתמש בו. אז כבו אותו קודם:

1. ב-Windows, כבו את BitLocker עבור כל כונן בדיסק הזה ב**לוח הבקרה > BitLocker Drive Encryption**, או כבו את **הגדרות > פרטיות ואבטחה > הצפנת מכשיר**.
2. חכו עד שהוא יסיים לפענח לפני שאתם מכווצים את אמצעי האחסון.

השעיית BitLocker לא מספיקה כאן. (השעיה היא מה שעושים לפני [הגדרת Secure Boot](49-security.md#windows-and-bitlocker), וזו משימה אחרת.)

![הגדרות Windows עם הצפנת מכשיר כבויה](images/dual-boot-7.webp)

## פינוי מקום ב-Windows

1. הקלידו `disk management` בתפריט התחל ובחרו באפשרות **Create and format hard disk partitions**.

![חיפוש "disk management" בתפריט ההתחל של Windows](images/dual-boot-1.webp)

2. לחצו לחיצה ימנית על מחיצת Windows ובחרו **Shrink Volume**.

![לחיצה ימנית על מחיצת C: בניהול דיסקים ובחירה ב-Shrink Volume](images/dual-boot-2.webp)

3. הזינו את הכמות שברצונכם לכווץ בה את אמצעי האחסון. זה יהיה הגודל של התקנת Omarchy העתידית שלכם, כולל מחיצת האתחול שלה.

![תיבת הדו-שיח Shrink עם 51200 MB שהוזנו ככמות לכיווץ](images/dual-boot-3.webp)

כשתסיימו, אתם אמורים לראות משהו כזה, שבו מקטע ה-50GB הוא המקום שבו Omarchy תותקן בדוגמה הזו.

![ניהול דיסקים מציג 50 GB של שטח לא מוקצה אחרי מחיצת C:](images/dual-boot-4.webp)

## התקנת Omarchy

אתחלו מדיסק ה-USB של Omarchy ועברו במתקין כפי שמתואר ב[התקנת Omarchy](02-getting-started.md). ההבדל היחיד מגיע אחרי שאתם בוחרים את הדיסק שלכם: ניתנת לכם האפשרות **Free space install**. בחרו בה כדי למנוע מהמתקין למחוק את כל הדיסק.

![המתקין עם "Free space install (alongside existing data)" נבחר](images/dual-boot-5.webp)

ודאו שהכול נראה טוב וחכו שההתקנה תסתיים כרגיל.

![המתקין מבקש לאשר את התקנת Omarchy ב-50 GB של שטח פנוי](images/dual-boot-6.webp)

## בחירת מערכת ההפעלה בעת האתחול

איך בוחרים בין Omarchy ל-Windows תלוי ב-bootloader שלכם, התוכנית הקטנה שמפעילה את מערכת ההפעלה. הריצו `omarchy boot backend` כדי לראות איזה מהם יש לכם:

| מה הוא מדפיס | איך מגיעים ל-Windows |
| --- | --- |
| `systemd-boot` | Windows מופיעה בתפריט האתחול מעצמה. אם התפריט לא מופיע, החזיקו את `Space` בזמן שהמחשב מופעל. אם Windows לא רשומה, בחרו במקום זאת ב-Windows Boot Manager מתפריט האתחול של המחשב עצמו. |
| `limine` | הריצו `limine-scan` כדי להוסיף את Windows לתפריט. לחצו על כל מקש ברגע ש-Limine מתחיל כדי לפתוח את התפריט. |

## הפעלת BitLocker מחדש

אם תפעילו את BitLocker מחדש מאוחר יותר, הפעילו את Windows מתפריט האתחול של המחשב עצמו ולא מהתפריט של Omarchy. כשהיא מופעלת מהתפריט של Omarchy, Windows מבקשת את מפתח השחזור של BitLocker שלה.

ואם תגדירו Secure Boot לאחר מכן, [השעו את BitLocker](49-security.md#windows-and-bitlocker) לפני שאתם עושים זאת.

## התקנה מחדש של Windows

אם המחשב הזה הגיע עם Windows, מפתח המוצר שלו מאוחסן בקושחה. הריצו `omarchy windows key` כדי להדפיס אותו, כך שתוכלו להפעיל את Windows שוב אם אי פעם תתקינו אותה מחדש במכונה הזו.
