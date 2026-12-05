# התקנה באתחול כפול

אפשר להתקין את Omarchy על מחיצה אחת לצד Windows או התקנות אחרות.

שיטת התקנה זו עדיין מצפינה את המחיצה עם LUKS, כך שבפועל היא לא שונה מהתקנה על כונן מלא ופשוט דורשת שיהיה שטח פנוי זמין על הדיסק.

## פינוי מקום ב-Windows

כדי להתקין לצד Windows, הקלידו `disk management` בתפריט ההתחלה ובחרו באפשרות **Create and format hard disk partitions**.

 ![dual-boot-1](images/dual-boot-1.webp)

אם Windows משתמש ב-BitLocker, [כבו אותו](#bitlocker) תחילה. לאחר מכן לחצו לחיצה ימנית על המחיצה ובחרו **Shrink Volume**.

![dual-boot-2](images/dual-boot-2.webp)

 הזינו את הכמות שברצונכם לכווץ בה את אמצעי האחסון. שימו לב שזה יהיה הגודל של התקנת Omarchy העתידית שלכם, כולל מחיצת האתחול.

 ![dual-boot-3](images/dual-boot-3.webp)

כשתסיימו, אתם אמורים לראות משהו כזה, שבו החלק של 50GB הוא המקום שבו נתקין את Omarchy בדוגמה זו.

 ![dual-boot-4](images/dual-boot-4.webp)

## התקנת Omarchy

תהליך ההתקנה של Omarchy זהה למעשה לתהליך הרגיל. לאחר שתבחרו את הדיסק שלכם, תינתן לכם האפשרות **Free space install**. בחרו באפשרות זו כדי למנוע מחיקה של הדיסק המלא.

 ![dual-boot-5](images/dual-boot-5.webp)

ודאו שהכול נראה תקין והמתינו לסיום ההתקנה כרגיל.
 ![dual-boot-6](images/dual-boot-6.webp)

## בחירת מערכת ההפעלה שלכם בעת האתחול

הריצו את `omarchy-boot-backend` כדי לראות איזה תפריט אתחול יש לכם:

- **`systemd-boot`:** Windows מופיע בתפריט מעצמו. אם התפריט לא מופיע, החזיקו את `Space` לחוץ בזמן שהמחשב מתחיל. אם Windows לא מופיע ברשימה, בחרו במקום זאת את Windows Boot Manager מתפריט האתחול של המחשב עצמו.
- **`limine`:** הריצו את `limine-scan` כדי להוסיף את Windows לתפריט. לחצו על מקש כלשהו ברגע ש-Limine מתחיל כדי לפתוח את התפריט.

## BitLocker

תוכנית ההתקנה עוצרת אם הדיסק עדיין משתמש ב-BitLocker. ב-Windows, כבו את BitLocker עבור כל כונן בדיסק זה ב-**Control Panel > BitLocker Drive Encryption**, או כבו את **Settings > Privacy & security > Device encryption**. המתינו עד שפענוח ההצפנה יסתיים לפני שאתם מכווצים את אמצעי האחסון. השהיית BitLocker לא מספיקה.

 ![dual-boot-7](images/dual-boot-7.webp)

אם תפעילו את BitLocker מחדש מאוחר יותר, הפעילו את Windows מתפריט האתחול של המחשב עצמו ולא מזה של Omarchy. כשהוא מופעל מהתפריט של Omarchy, Windows מבקש את מפתח השחזור של BitLocker שלו. וגם [השהו את BitLocker](48-security.md#windows-and-bitlocker) לפני הגדרת Secure Boot.

## התקנה מחדש של Windows

אם מחשב זה הגיע עם Windows, מפתח המוצר שלו מאוחסן בקושחה. הריצו את `omarchy windows key` כדי להדפיס אותו, כך שתוכלו להפעיל את Windows מחדש אם אי פעם תתקינו אותו מחדש במחשב זה.
