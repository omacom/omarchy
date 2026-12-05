# תמיכה ב-Mac

## Omarchy עבור Apple Silicon

Omarchy עבור Apple Silicon הוא פתרון רשמי של Omacom, שיצא לראשונה עם Omarchy 4.5. הוא מותקן לצד macOS, ואתם בוחרים בין השניים כשה-Mac שלכם מופעל.

קיבלתם הודעה על Omarchy Mac? עברו אל [מגיעים מ-Omarchy Mac](#coming-from-omarchy-mac).

הוא רץ על מחשבי ה-Mac האלה:

| Mac | שבבים |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

מחשבי Mac עם M4 וחדשים יותר עדיין לא נתמכים. התמיכה ב-M4 נמצאת בבדיקות בערוץ ה-edge ותגיע בהמשך. המתקין בודק את ה-Mac שלכם לפני שהוא משנה משהו.

בכל Mac עם Apple Silicon, כולל M4 וחדשים יותר, תוכלו להריץ את Omarchy במכונה וירטואלית עם [Try Omarchy](https://github.com/omacom/try-omarchy).

### מה צריך

- macOS 15 Sequoia או גרסה חדשה יותר, וחשבון מנהל מערכת
- שטח דיסק פנוי עבור Omarchy. המתקין מציע גודל ומאפשר לכם לשנות אותו.
- גיבוי של ה-Mac שלכם, חיבור לחשמל וחיבור לאינטרנט. ההתקנה מורידה כמה ג'יגה-בייטים.

### התקנה

מתקינים מתוך macOS. התקינו את Omarchy Installer עם [Homebrew](https://brew.sh):

```sh
brew install omacom/mac/omarchy
```

או הורידו את Omarchy Installer מ-[omarchy.org](https://omarchy.org/#install) ופתחו אותו.

המתקין בודק את ה-Mac שלכם, מציג לכם את התוכנית ומפנה מקום ל-Omarchy על ידי כיווץ מחיצת ה-macOS. macOS נשאר על הדיסק ולא צריך כונן USB. כשהשלב הראשון מסתיים, הוא מדריך אתכם לסיים את ההגדרה ב-macOS Recovery: כבו, החזיקו את לחצן ההפעלה עד שיופיע "Loading startup options", בחרו ב-Omarchy ועקבו אחר השלבים.

בהפעלה הראשונה, Omarchy מבקש סיסמה שמצפינה את הדיסק שלו. אין מפתח שחזור: אם תשכחו את הסיסמה, לא ניתן יהיה לשחזר את קבצי ה-Omarchy שלכם.

כדי לעבור בין Omarchy ל-macOS מאוחר יותר, כבו, ואז החזיקו את לחצן ההפעלה עד שיופיעו אפשרויות ההפעלה ובחרו באחת מהן.

### מגיעים מ-Omarchy Mac

Omarchy Mac הוא עכשיו חלק מ-Omarchy עבור Apple Silicon, וכל Mac שהריץ אותו נתמך. ההתקנה הנוכחית שלכם ממשיכה לרוץ, וחבילות המערכת שלה עדיין מתעדכנות, אבל היא לא תקבל עוד עדכוני Omarchy. אין מועד אחרון ואין שדרוג במקום: אתם מגבים, מסירים את ההתקנה הישנה, מתקינים מחדש ומשחזרים. שלבים 2 עד 5 מתרחשים ב-macOS, אז פתחו את הדף הזה בטלפון שלכם לפני שתפעילו מחדש.

1. **גבו מתוך Omarchy, מחוץ ל-Mac.** הסרת ההתקנה הישנה מוחקת אותה, ו-macOS לא יכול לקרוא את דיסק ה-Omarchy. העתיקו את תיקיית הבית שלכם לכונן חיצוני או למחשב אחר, כולל מפתחות SSH ו-GPG, פרופילי דפדפן ועבודה שלא נדחפה. שמרו את רשימת החבילות שלכם עם `pacman -Qqe > ~/packages.txt`. גבו גם את macOS, כי גם ההסרה וגם ההתקנה משנות את גודל הדיסק שלו.
2. **הפעילו את ה-Mac שלכם ב-macOS.** כבו, החזיקו את לחצן ההפעלה עד שיופיעו אפשרויות ההפעלה ובחרו ב-macOS.
3. **התקינו את Omarchy Installer** כפי שמוצג ב-[התקנה](#installing).
4. **הסירו את ההתקנה הישנה.** פתחו את Omarchy Installer ובחרו Installation > Remove Omarchy. הוא מציג מה הוא ימחק ומחזיר את השטח ל-macOS. אם הוא לא מזהה את ההתקנה שלכם, הוא עוצר בלי לשנות את הדיסק. בקשו עזרה ב-[Discord](https://discord.gg/tXFUdasqhY) במקום למחוק מחיצות ידנית, מה שעלול למחוק את macOS.
5. **התקינו את Omarchy עבור Apple Silicon** עם המתקין.
6. **שחזרו את הקבצים שלכם.** החזירו את ההגדרות שלכם חלק אחר חלק במקום להעתיק את כל `~/.config` מעל ברירות המחדל החדשות, כי הגדרות ישנות עלולות לדרוס אותן.

### כדאי לדעת

- במחשבי MacBook עם M1 ו-M2, התעוררו ממצב שינה על ידי פתיחת המכסה או לחיצה על לחצן ההפעלה.
- ל-Omarchy עבור Apple Silicon יש ערוץ יציב כמו לכל מכונת Omarchy אחרת. עברו תחת _Update > Channel_ בתפריט Omarchy.
- שאלות או בעיות: שאלו ב-[Discord](https://discord.gg/tXFUdasqhY) שלנו.

ה-[README של המתקין](https://github.com/omacom/omarchy-mac-installer#readme) מכסה ערוצי הפצה, עדכון המתקין והסרת Omarchy.

## מחשבי Mac עם Intel

בבדיקה פשוטה, הצלחנו להשיג שיפור ביצועים של 36% ב-MacBook Pro משנת 2019 רק על ידי התקנת Omarchy.

 ![macbook-omarchy](images/macbook-omarchy.webp)

### התקנת Omarchy על Mac

Omarchy תומך כרגע רק בלהיות מערכת ההפעלה **היחידה** המותקנת. במהלך ההתקנה, הכונן יימחק ו-MacOS לא יהיה ניתן עוד לאתחול.

עדיין תוכלו לשחזר אותו מאוחר יותר דרך Internet Recovery אם תרצו.

לצורך חלק זה, נניח שכבר קראתם את [תחילת העבודה](02-getting-started.md) וכונן ה-USB שלכם מוכן. אם לא, לכו לעשות זאת עכשיו.

#### השבתת Secure Boot

יש צורך להשבית את Secure Boot של Apple כדי לאתחל את כונן ה-USB הניתן לאתחול, וגם את מערכת ההפעלה. כדי להשבית אותו, בצעו את הפעולות הבאות:

1. כבו את ה-Mac שלכם
2. הפעילו אותו ו_מיד_ לחצו והחזיקו את Command-R עד שתראו את מסך הטעינה מופיע
3. בחרו את המשתמש שלכם והזינו את הסיסמה שלכם אם תתבקשו
4. ברגע שתהיו במסך השחזור, בחרו **Utilities > Startup Security Utility** משורת התפריטים
5. הזינו את הסיסמה שלכם כשתתבקשו לאמת
6. בחרו "No Security" מתוך אפשרויות Secure Boot
7. בחרו "Allow booting from external or removable media" מתוך אפשרויות External Boot

#### התחלת ההתקנה

1. הכניסו את כונן ה-USB
2. הפעילו מחדש את ה-Mac שלכם ו_מיד_ לחצו והחזיקו את Option עד שתראו מסך של התקני אתחול
3. בחרו בהתקן EFI Boot הכתום
4. המשיכו עם ה[התקנה כרגיל](02-getting-started.md)

המתקין מזהה חומרת Mac ומחיל את התיקונים הדרושים אוטומטית: דרייברים וקושחה ל-Wi-Fi של Broadcom, דרייבר מצלמת FaceTime HD במכונות עם Broadcom 1570 (הקושחה שלו מורדת מ-Apple ברגע שה-Mac מחובר לאינטרנט, כי המתקין עובד במצב לא מקוון), דרייבר מקלדת SPI בדגמי MacBook שצריכים אותו, ותיקון להשעיית NVMe לאותם דגמים.

### מגבלות ידועות

חברי הקהילה עובדים כל הזמן על פתרונות לאתגרים האלה, אז אם אלה בעייתיים עבורכם, הצטרפו ל-#omarchy-on-other ב-[Discord](https://discord.gg/tXFUdasqhY) שלנו ובדקו אם יש שיטות עדכניות לפתרון שלהם.

#### מצלמת FaceTime HD

דרייבר המצלמה תוקע את המכונה אם הוא נטען כשה-Mac נכנס למצב תרדמת, אז הוא נפרק קודם. לא ניתן לפרוק אותו בזמן שאפליקציה מחזיקה את המצלמה פתוחה, אז התרדמת מבוטלת עם התראה שמציינת את שם האפליקציה: סגרו אותה והיכנסו שוב לתרדמת. זה כולל כניסה אוטומטית לתרדמת בסוללה קריטית, ו-suspend-then-hibernate, שמסורב לפני שהוא משעה. השעיה רגילה מסורבת על ידי הדרייבר עצמו בזמן שהמצלמה פתוחה, בלי התראה.

הקושחה של המצלמה מורדת מ-Apple, אז המצלמה עובדת רק ברגע שה-Mac היה מחובר לאינטרנט. ההורדה מתחילה באתחול ומנוסה שוב כל 15 דקות בזמן שהרשת היא הבעיה; אם הקובץ של Apple השתנה, היא עוצרת ומחכה לעדכון Omarchy. אם המצלמה לא מופיעה, `journalctl -u facetimehd-firmware-fetcher` אומר למה, `sudo systemctl restart facetimehd-firmware-fetcher` מנסה שוב, ואתחול מחדש טוען את הדרייבר אם ההורדה הסתיימה אבל המצלמה עדיין לא שם.

#### מכשירים עם שבב T1

שבב Apple T1 הוצג בסוף 2016 ושימש באופן בלעדי בדגמי MacBook Pro מהדור הראשון עם Touch Bar.
- MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) – Model: A1706
- MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) – Model: A1708
- MacBook Pro 15-inch (2016) – Model: A1707

#### בעיות ידועות

- Touch Bar לא עובד
- השמע לא עובד

#### מכשירים עם שבב T2

שבב האבטחה Apple T2 הוצג ב-2017. שבב ה-T2 הופסק עם המעבר ל-Apple silicon (שבבי סדרת M) החל מ-2020.

- iMac Pro (2017) – Model: A1862
- MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) – Model: A1989
- MacBook Pro 15-inch (2018) – Model: A1990
- MacBook Air (Retina, 13-inch, 2018) – Model: A1932
- Mac mini (2018) – Model: A1998
- MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) – Model: A2159
- MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) – Model: A2178
- MacBook Pro 15-inch (2019) – Model: A1990
- iMac (Retina 5K, 27-inch, 2020) – Model: A2115 (iMac20,1 and iMac20,2)
- MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) – Model: A2265
- MacBook Pro 15-inch (2020) – Model: A1990

בדגמים האלה, המתקין מגדיר אוטומטית את ליבת `linux-t2` המתוקנת, את תצורת השמע של T2, את קושחת Wi-Fi/Bluetooth של Broadcom של Apple, ובקרת מאווררים דרך `t2fanrd`. ה-Touch Bar רץ על התמיכה המובנית בסגנון Boot Camp של הליבה.

#### iMac Retina 5K (2017)

ל-iMac בגודל 27 אינץ' משנת 2017 אין שבב T2, אז המתקין מגדיר אותו כמו שאר מחשבי ה-Mac עם Intel.

- iMac (Retina 5K, 27-inch, 2017) – Model: A1419

#### בעיות ידועות

- התצוגה לא רצה ברזולוציה המקורית שלה 5120×2880: הפאנל הוא שני אריחים, והדרייבר הסטנדרטי מדליק רק אחד מהם
- השמע לא עובד
- לבקרת הבהירות אין השפעה
- מצב שינה תוקע את המכונה; רק מחזור כיבוי והדלקה מחזיר אותה לפעולה

כלי תיקון קהילתי לדגם הזה מתקן את התצוגה, השמע והבהירות: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).
