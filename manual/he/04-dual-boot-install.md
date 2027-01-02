# אתחול כפול עם Windows

אפשר להתקין את Omarchy לצד Windows (או מערכת הפעלה אחרת) על אותו כונן, ולבחור ביניהן כשהמחשב נדלק. Omarchy צריכה רק מקום לא מוקצה, שאותו יוצרים על ידי כיווץ Windows. הצד של Omarchy מוצפן בדיוק כמו בהתקנה על כונן מלא, עם LUKS, הצפנת הדיסק הסטנדרטית של Linux.

כל העסק הוא ארבעה צעדים:

1. כבו את [BitLocker](#bitlocker) ב-Windows, אם היא מופעלת.
2. [פנו מקום](#making-space-on-windows) על ידי כיווץ מחיצת Windows.
3. [התקינו את Omarchy](#installing-omarchy) במקום הפנוי.
4. [בחרו את מערכת ההפעלה שלכם](#choosing-your-os-at-boot) באתחול.

גבו כל דבר שאתם לא יכולים להרשות לעצמכם לאבד לפני שמתחילים. שינוי גודל של מחיצות הוא דבר שגרתי, אבל זה עדיין ניתוח לכונן שלכם.

## BitLocker

BitLocker היא הצפנת הדיסק של Windows, ומתקין Omarchy עוצר אם הדיסק עדיין משתמש בה. אז כבו אותה קודם:

1. ב-Windows, כבו את BitLocker לכל כונן בדיסק הזה ב-**Control Panel > BitLocker Drive Encryption**, או כבו את **Settings > Privacy & security > Device encryption**.
2. חכו עד שהפענוח יסתיים לפני שאתם מכווצים את הכרך.

השעיית BitLocker לא מספיקה כאן. (השעיה היא מה שעושים לפני [הגדרת Secure Boot](49-security.md#windows-and-bitlocker), שהיא עבודה אחרת.)

![הגדרות Windows עם הצפנת מכשיר כבויה](images/dual-boot-7.webp)

## פינוי מקום ב-Windows

1. הקלידו `disk management` בתפריט התחל ובחרו באפשרות של **Create and format hard disk partitions**.

   ![חיפוש "disk management" בתפריט התחל של Windows](images/dual-boot-1.webp)

2. לחצו לחיצה ימנית על מחיצת Windows ובחרו **Shrink Volume**.

   ![לחיצה ימנית על מחיצת C: בניהול דיסקים ובחירה ב-Shrink Volume](images/dual-boot-2.webp)

3. הזינו את הכמות שברצונכם לכווץ בה את הכרך. זה יהיה הגודל של התקנת Omarchy העתידית שלכם, כולל מחיצת האתחול שלה.

   ![דו-שיח הכיווץ עם 51200 MB שהוזנו ככמות לכיווץ](images/dual-boot-3.webp)

כשתסיימו, אתם אמורים לראות משהו כזה, שבו המקטע של 50GB הוא המקום שבו Omarchy תותקן בדוגמה הזו.

![ניהול דיסקים מציג 50 GB של מקום לא מוקצה אחרי מחיצת C:](images/dual-boot-4.webp)

## התקנת Omarchy

אתחלו מדיסקון ה-USB של Omarchy ועברו את ההתקנה כמו ב[התקנת Omarchy](02-getting-started.md). ההבדל היחיד מגיע אחרי שבוחרים את הדיסק: ניתנת לכם האפשרות **Free space install**. בחרו בה כדי למנוע מהמתקין למחוק את כל הדיסק.

![המתקין כש"Free space install (alongside existing data)" נבחר](images/dual-boot-5.webp)

ודאו שהכול נראה טוב וחכו שההתקנה תסתיים כרגיל.

![המתקין מבקש לאשר התקנת Omarchy ב-50 GB של מקום פנוי](images/dual-boot-6.webp)

## בחירת מערכת ההפעלה שלכם באתחול

האופן שבו בוחרים בין Omarchy ל-Windows תלוי ב-bootloader שלכם, התוכנה הקטנה שמתחילה את מערכת ההפעלה. הריצו `omarchy boot backend` כדי לראות איזה יש לכם:

| מה שמופיע | איך להגיע ל-Windows |
| --- | --- |
| `systemd-boot` | Windows מופיעה בתפריט האתחול מעצמה. אם התפריט לא מופיע, החזיקו את `Space` בזמן שהמחשב נדלק. אם Windows לא מופיעה ברשימה, בחרו במקום זאת ב-Windows Boot Manager מתפריט האתחול של המחשב עצמו. |
| `limine` | הריצו `limine-scan` כדי להוסיף את Windows לתפריט. לחצו על מקש כלשהו ברגע ש-Limine מתחיל כדי לפתוח את התפריט. |

## הפעלת BitLocker מחדש

אם תפעילו את BitLocker מחדש מאוחר יותר, התחילו את Windows מתפריט האתחול של המחשב עצמו ולא מזה של Omarchy. כשמתחילים אותה מהתפריט של Omarchy, Windows מבקשת את מפתח השחזור של BitLocker שלה.

ואם תגדירו Secure Boot אחר כך, [השעו את BitLocker](49-security.md#windows-and-bitlocker) לפני שאתם עושים זאת.

## התקנה מחדש של Windows

אם המחשב הזה הגיע עם Windows, מפתח המוצר שלו שמור בקושחה. הריצו `omarchy windows key` כדי להדפיס אותו, כדי שתוכלו להפעיל שוב את Windows אם אי פעם תתקינו אותה מחדש על המכונה הזו.
