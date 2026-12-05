# אבטחה

Omarchy מתייחסת לאבטחה ברצינות רבה מאוד. זו אמורה להיות מערכת הפעלה שתוכלו להשתמש בה כדי לעשות _עבודה אמיתית_ ב_עולם האמיתי_. שבה אובדן של מחשב נייד לא יכול להוביל למצב חירום אבטחתי. אז הנה מה שאנחנו עושים:

1. *הצפנת דיסק מלאה פועלת תמיד*: זהו הצעד החשוב ביותר לאבטחת ההגנה הפיזית על הנתונים שלכם. אם המחשב שלכם אובד או נגנב, הנתונים מוצפנים במלואם באמצעות LUKS (Linux Unified Key Setup) סטנדרטי.
2. *חומת האש מופעלת כברירת מחדל*: כל התעבורה הנכנסת נחסמת כברירת מחדל, עם כמה חריגים: פורט 53317 עבור [LocalSend](https://localsend.org/); שאילתות DNS ל-resolver של המחשב עצמו בכתובת הגשר של Docker ‏(172.17.0.1), המתקבלות מטווחי הכתובות הפרטיות ש-Docker נותן לקונטיינרים שלו; ו-multicast DNS (פורט 5353), שמאפשר למדפסות ולמכשירים אחרים ברשת שלכם למצוא זה את זה וגם מכריז שם על שם המחשב שלכם. נוסף על אלה, חומת האש שומרת על ההיתרים הסטנדרטיים של UFW ל-ping, לקבלת כתובת מהנתב שלכם (DHCP), ולגילוי UPnP. אפילו ssh כבוי עד שתפעילו אותו דרך _Setup > Security > SSHD_, שמאשר את מפתח ה-SSH שלכם, מכבה כניסות עם סיסמה, ורק אז פותח את פורט 22 (עם הגבלת קצב נגד brute force). אנחנו אפילו מגבילים את הגישה ל-Docker באמצעות ההגדרה [ufw-docker](https://github.com/chaifeng/ufw-docker) כדי למנוע מהקונטיינרים שלכם להיחשף בטעות לעולם.
3. *ל-Arch תמיד יש את העדכונים האחרונים*: Arch, ההפצה הבסיסית שעליה Omarchy בנויה, היא הפצה מתגלגלת. המשמעות היא שכל פגיעות אבטחה שמתגלה ומתוקנת בחבילה כלשהי זמינה במהירות להתקנה באמצעות `omarchy-update`. כך אתם תמיד מריצים את הגרסאות האחרונות והמאובטחות ביותר של הכל.
4. *Omarchy מתחזקת חבילות ומראה משלה*: Omarchy מסתמכת כברירת מחדל רק על חבילות ממאגרי core/extra/multilib של Arch עצמה (של Arch Linux ARM במכונות ARM) וממאגר החבילות שלה, Omarchy Package Repository. אפשר להתקין תוכנה ישירות מ-AUR, אבל ההתקנה הבסיסית לא עושה זאת — רק כמה התקנות אופציונליות, כמו הדפדפנים של צד שלישי, נמשכות מ-AUR.
5. *Cloudflare מגנה עלינו מפני DDoS*: תשתית ההפצה של Omarchy — קובצי ה-ISO, חבילות Omarchy, מראת Arch — מוגנת מאחורי מגן ה-DDoS האדיר של Cloudflare ומתארחת ב-CDN שלהם. זה מספק זמינות מעולה.

## שינוי הסיסמאות שלכם

יש לכם שתי סיסמאות בהתקנה מוצפנת: זו שפותחת את הכונן בעת האתחול, וזו שאיתה אתם נכנסים ומשתמשים ב-`sudo`. ההגדרה קובעת אותן לאותה סיסמה. _Update > Password_ בתפריט Omarchy משנה את שתיהן בבת אחת, כך שהן נשארות זהות: הוא מבקש את סיסמת הכונן הנוכחית, אחר כך את החדשה, משנה את זו של הכונן ואז קובע את סיסמת הכניסה שלכם כך שתתאים. ללא הצפנת כונן הוא משנה רק את סיסמת הכניסה שלכם. אם שינוי הופסק באמצע, הריצו שוב את _Update > Password_: הוא מבקש את הסיסמה שפותחת את הכונן כעת, מסיים את השינוי, וקובע אליה את סיסמת הכניסה שלכם. כדי לשנות את הסיסמה של כונן מוצפן אחר, הריצו `omarchy-drive-password` בטרמינל.

## העברת מכונה שכבר השתמשתם בה הלאה

אם אתם מעבירים את המכונה שלכם למישהו אחר, אתם לא חייבים להתקין אותה מחדש. הריצו את _Remove > Factory Reset_ בתפריט Omarchy, הקלידו `reset` לאישור, הזינו את סיסמת הצפנת הכונן אם תתבקשו, ואתחלו. זה מוחק כל חשבון משתמש וכל מה שב-`/home`, זורק את כל החבילות ושינויי המערכת שביצעתם מאז ההתקנה, ומנקה את זהות המכונה — חיבורי רשת, מפתחות מארח, והכל. מה שעולה בחזרה הוא אשף ההגדרה מהאתחול הראשון, מוכן לבעלים החדש להזין את שמו וסיסמה, שגם פותחת את הכונן אם הוא מוצפן.

זה עובד על ידי שחזור תמונת הבסיס שהמתקין לוקח, כך שזה זמין רק במכונות שהותקנו מקובץ ה-ISO של Omarchy. ובכונן שהותקן ללא הצפנה, כפי שמתקינים ישנים יותר אפשרו, איפוס הוא מחיקה ולא מחיקה מאובטחת, כך שאם הנתונים היו רגישים, בצעו במקום זאת התקנה חדשה. אם הפעלתם Secure Boot, [כבו אותו](#turn-off-secure-boot) לפני האיפוס. מכונה שעברה ל-systemd-boot עבור Secure Boot חוזרת למטען האתחול המקורי שלה, כך שהבעלים הבא שלה מגדיר Secure Boot מההתחלה.

## sudo ללא סיסמה

לפעמים אתם רוצים ש-`sudo` יפסיק לבקש, לרוב כאשר סוכן AI עושה עבורכם עבודת מערכת ממושכת. _Setup > Security > Passwordless Sudo_ שואל לכמה זמן לאפשר גישה: **15 דקות**, **שעה אחת**, **יום אחד**, או **לצמיתות**. סמל אזהרה אדום מופיע לצד מחווני שורת התפריט האחרים כל עוד הגישה פעילה. לחצו עליו או הריצו את הפקודה שוב כדי לכבות את הגישה. אפשר גם להעביר מספר דקות משלכם (מ-1 עד 1440) עם `omarchy-sudo-passwordless 30`, או להשתמש ב-`omarchy-sudo-passwordless permanent`.

גישה מתוזמנת פגה אוטומטית, כולל מיד לאחר חזרה ממצב השהיה שחצה את המועד האחרון. הפעלה מחדש של המחשב מסיימת אותה מוקדם. גישה לצמיתות שורדת אתחולים ונשארת מופעלת עד שתשביתו אותה.

עדכון או הסרה של חבילת ההגדרות של Omarchy מסיימים כל הרשאה זמנית לפני שתמיכת התפוגה שלה משתנה. אם הפקודה מדווחת על שגיאת הרשאה או ניקוי, פתרו אותה לפני שתנסו לאפשר הרשאה אחרת; שגיאה לא אומרת שגישה ללא סיסמה אינה פעילה.

היו מפוכחים לגבי זה: כל עוד זה פועל, כל דבר שרץ כמשתמש שלכם יכול לעשות הכל כ-root בלי שיישאל. זו כל המטרה, וזה גם כל הסיכון.

## כניסה ללא סיסמה

מכונות מסוימות צריכות לעלות כשאין שם איש להקליד את סיסמת הדיסק: מכונה מרוחקת, שרת ביתי, או אחת שמסרתם לסוכן. _Setup > Security > Passwordless Login_ שמה מפתח שפותח את הדיסק בתוך תמונת האתחול, כך שהמכונה עולה היישר לשולחן העבודה שלכם, עבור **האתחול הבא**, **שלושת האתחולים הבאים**, או **תמיד**. גם התעוררות משינה מפסיקה לבקש את הסיסמה שלכם. הריצו זאת שוב כדי לכבות זאת, מה שמסיר את המפתח מהדיסק.

כל עוד זה פועל, ההצפנה כבר לא מגנה על המכונה מפני מישהו שלוקח אותה: המפתח נוסע איתה. הפעילו זאת רק למשך הזמן שאתם צריכים זאת.

## Secure Boot

Secure Boot גורם למחשב שלכם לבדוק שמטען האתחול והליבה חתומים לפני שהוא מפעיל אותם. משחקים מסוימים צריכים זאת, כמו [Fortnite](26-gaming.md#fortnite). זה עובד על רוב מחשבי Intel ו-AMD. זה לא זמין במכונות ARM (מחשבים ניידים RTX Spark, ‏DGX Spark, מחשבים ניידים Snapdragon, ‏Raspberry Pi), מחשבי Mac, ‏Steam Deck, או HP ZBook Ultra G3a 16. ה-ZBook צריך מעקף לשינה שמתנגש עם Secure Boot.

### לפני שאתם מתחילים

- אם אתם משתמשים גם ב-Windows עם BitLocker, [השהו את BitLocker](#windows-and-bitlocker) לפני שתשנו משהו בהגדרות ה-UEFI שלכם.
- הריצו `omarchy update` ואתחלו אם הוא מבקש מכם.
- בהגדרות ה-UEFI שלכם, הפעילו **TPM 2.0** (נקרא לעתים קרובות Intel PTT או AMD fTPM) ו-**IOMMU** (Intel VT-d או AMD-Vi).
- הגדרות ה-UEFI שלכם חייבות לאפשר לכם לנקות את מפתחות Secure Boot. מחשבים ניידים מסוימים, כמו Razer Blades רבים, לא מאפשרים זאת, ולא יכולים עדיין להשתמש ב-Secure Boot.
- הדרך הקלה ביותר היא _Setup > Security > Secure Boot_ בתפריט Omarchy ‏(`Super + Space`), שמובילה אתכם בכל מה שבהמשך ונפתחת מחדש אחרי כל אתחול. אם פריט תפריט זה לא נמצא שם, Secure Boot לא זמין בהתקנה זו.
- הריצו קודם `omarchy-boot-backend`. אם הוא אומר `limine`, עליכם להשתמש בתפריט, כי הוא מעביר קודם את המחשב שלכם ל-systemd-boot, מטען האתחול ש-Secure Boot צריך. זה דורש שני אתחולים ואי אפשר לבטל זאת. המעבר מוחק את תמונות המצב הישנות שלכם, ו-Windows עלול ליפול מתפריט האתחול, אז ודאו שתפריט האתחול של המחשב עצמו יכול להפעיל את Windows לפני שאתם מתחילים.
- מצב שנת חורף לא עובד כש-Secure Boot פועל, וחלק מתמונות המצב הישנות לא ניתנות לשחזור.

### הפעלת Secure Boot

1. בדקו אם המחשב שלכם מוכן.

   ```bash
   sudo omarchy boot secure --check
   ```

   אם הוא לא מדפיס כלום, אתם מוכנים. אם הוא מדווח על בעיה, תקנו אותה (ראו [פתרון בעיות](#troubleshooting)) והריצו את הבדיקה שוב.

2. אם כבר הגדרתם Omarchy Secure Boot ושמרתם את המפתחות שלו, או שאתם מנהלים את המפתחות שלכם עם `sbctl`, דלגו לשלב 3. אם אתם מסתמכים על מפתחות Secure Boot מותאמים אישית אחרים, עצרו כאן ובדקו עם מי שמנהל את המפתחות האלה. ניקוי שלהם עלול למנוע ממערכת הפעלה אחרת לעלות. אחרת, אתחלו לתוך הגדרות ה-UEFI שלכם עם `systemctl reboot --firmware-setup`, נקו את כל מפתחות Secure Boot כמוצג בטבלה שלהלן, ואז שמרו וצאו.

3. חזרה ב-Omarchy, הפעילו את Secure Boot ואתחלו:

   ```bash
   sudo omarchy boot secure enable
   ```

4. רוב המחשבים מפעילים את Secure Boot בעצמם אחרי זה. אם שלכם לא, הפעילו אותו בהגדרות ה-UEFI שלכם. בלוחות ASUS, הגדירו גם **OS Type** ל-**Windows UEFI Mode**.

5. בדקו שזה עובד. כל שורה צריכה לומר `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. אם השהיתם את BitLocker, עלו ל-Windows ו[הפעילו אותו שוב](#windows-and-bitlocker).

### ניקוי מפתחות Secure Boot

בחרו באפשרות שמנקה את **כל** המפתחות. אל תבחרו **Restore Factory Keys**, **Reset All Keys**, או **Reset BIOS Defaults**. שמות התפריטים משתנים בין דגמים, אז עיינו במדריך המחשב שלכם אם אתם לא מוצאים זאת.

| מותג | היכן למצוא זאת |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: הפעילו **Custom Mode**, ואז **Delete All Keys**. השאירו את Custom Mode פועל. אם המסך נשאר שחור בעת ההפעלה לאחר מכן במחשב שולחני עם כרטיס גרפי, חברו את המסך ללוח האם במקום זאת. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. בדגמים מסוימים, **Reset to Setup Mode** לא מנקה את כולם. |
| **ASUS** | _Boot > Secure Boot_: הגדירו את **Secure Boot Mode** ל-**Custom**, ואז _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: הגדירו את **Secure Boot Mode** ל-**Custom**, כבו את **Provision Factory Default Keys**, ואז _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: הגדירו את **Secure Boot Mode** ל-**Custom**, ואז _Key Management > Reset to Setup Mode_. ענו לא אם הוא מציע **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: הגדירו את **Secure Boot Mode** ל-**Custom**, ואז _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, ואז אשרו כשאתם מאתחלים. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. השאירו את **Enforce Secure Boot** פועל. |

### Windows ו-BitLocker

אם אתם משתמשים גם ב-Windows עם BitLocker, שמרו את מפתח השחזור בן 48 הספרות שלכם במקום אחר, לא במחשב זה. לפני שתשנו הגדרות UEFI כלשהן, פתחו טרמינל כמנהל ב-Windows והריצו:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

כשתהיו מוכנים להפעיל שוב את BitLocker, הפעילו את Windows מתפריט האתחול של המחשב עצמו והריצו זאת בטרמינל מנהל.

```powershell
manage-bde -protectors -enable C:
```

### כיבוי Secure Boot

1. אם אתם משתמשים ב-Windows עם BitLocker, [השהו אותו](#windows-and-bitlocker) תחילה.
2. אתחלו לתוך הגדרות ה-UEFI שלכם עם `systemctl reboot --firmware-setup` והגדירו את **Secure Boot** ל-**Disabled**.
3. חזרה ב-Omarchy, הריצו:

   ```bash
   sudo omarchy boot secure disable
   ```

4. אם השהיתם את BitLocker, עלו ל-Windows ו[הפעילו אותו שוב](#windows-and-bitlocker).

### פתרון בעיות

| בעיה | תיקון |
|---|---|
| הבדיקה מזכירה מודולי DKMS | Secure Boot לא יכול לטעון מנהלי התקנים שהמחשב שלכם בנה בעצמו. הסירו את חבילת ה-`-dkms` שהוא מציין ואת התיקייה שנותרה ממנה ב-`/var/lib/dkms`, או החליפו אותה בגרסה החתומה של Omarchy, כמו `linux-omarchy-nvidia-open` עבור `nvidia-open-dkms`. עבור בקרי Xbox, הריצו `omarchy install gaming xbox-controllers`. מנהלי התקנים חתומים דורשים ש-`linux-omarchy` יהיה הליבה היחידה שלכם, ולא ייעצר מעדכונים. |
| TPM 2.0 חסר | הפעילו **TPM 2.0** (Intel PTT או AMD fTPM) בהגדרות ה-UEFI שלכם. אם יש הגדרת PCR bank, בחרו **SHA-256**. |
| IOMMU לא זמין | הפעילו **Intel VT-d** או **AMD-Vi** בהגדרות ה-UEFI שלכם. |
| `iommu.passthrough=0 missing or overridden` | הריצו `sudo omarchy-boot-rebuild` ואתחלו. |
| שגיאת מפתח `immutable` במהלך הרישום | ייתכן שהקושחה שלכם ניקתה רק מפתח אחד. אם אתם מגדירים עם מפתחות חדשים, השתמשו באפשרות שמנקה את **כל** מפתחות Secure Boot. |
| `SecureBoot=0` אחרי אתחול | הפעילו **Secure Boot** בהגדרות ה-UEFI שלכם. בלוחות ASUS, הגדירו גם **OS Type** ל-**Windows UEFI Mode**. |
| שגיאת `extra signature` | כלי אחר, כמו `sbctl sign`, חתם מחדש על קבצי האתחול של Omarchy. הריצו `sudo omarchy boot secure status` והשתמשו ב-`sudo sbctl remove-file <path>` עבור כל נתיב שרשום בשורת `sbctl tracking`. אם השגיאה מציינת את הליבה, התקינו אותה מחדש עם `sudo pacman -S linux-omarchy`. אם היא מציינת את המטען, הריצו `sudo pacman -S systemd-boot-omarchy-signed`. אחר כך הריצו `sudo omarchy-boot-rebuild`. אל תשתמשו ב-`sbctl sign` על הקבצים של Omarchy. |
| איפוס להגדרות יצרן או שחזור תמונת מצב מסרב לרוץ | [כבו את Secure Boot](#turn-off-secure-boot) תחילה. |

## מפתחות חתימה

המפתח הציבורי לכל חתימות ה-ISO וחבילת מאגר Omarchy הוא `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([אמתו ב-openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). החבילה `omarchy/omarchy-keyring` מכילה זאת גם כן ותשמש לפריסת כל עדכון פוטנציאלי בצורה חלקה.

תוכלו למצוא את החתימה לכל מהדורת ISO על ידי הוספת `.sig` ל-URL שלה, כמו `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, או `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. קובצי ה-ISO של מהדורת סין מתחילים במקום זאת ב-`omarchy-cn`, כמו `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.
