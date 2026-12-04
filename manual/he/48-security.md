# אבטחה

Omarchy לוקחת אבטחה ברצינות רבה ביותר. זו אמורה להיות מערכת הפעלה שתוכלו להשתמש בה כדי לעשות _Real Work_ ב-_Real World_. שבה אובדן של מחשב נייד לא יכול להוביל למצב חירום אבטחתי. אז הנה מה שאנחנו עושים:

1. *הצפנת דיסק מלאה תמיד פעילה*: זהו הצעד החשוב ביותר לאבטחת ההגנה הפיזית על הנתונים שלכם. אם המחשב שלכם אובד או נגנב, הנתונים מוצפנים במלואם באמצעות LUKS (Linux Unified Key Setup) הסטנדרטי.
2. *חומת אש מופעלת כברירת מחדל*: כל התעבורה הנכנסת נחסמת כברירת מחדל, עם כמה חריגים: פורט 53317 עבור [LocalSend](https://localsend.org/); שאילתות DNS ל-resolver של המחשב עצמו בכתובת ה-Docker bridge (172.17.0.1), המתקבלות מטווחי הכתובות הפרטיות ש-Docker נותן ל-containers שלו; ו-multicast DNS (פורט 5353), שמאפשר למדפסות ולמכשירים אחרים ברשת שלכם למצוא זה את זה וגם מכריז שם על שם המחשב שלכם. בנוסף לאלה, חומת האש משאירה את ההיתרים הסטנדרטיים של UFW ל-ping, לקבלת כתובת מה-router שלכם (DHCP), ולגילוי UPnP. אפילו ssh כבוי עד שתפעילו אותו דרך _Setup > Security > SSHD_, שמאשר את מפתח ה-SSH שלכם, מכבה התחברויות עם סיסמה, ורק אז פותח את פורט 22 (עם הגבלת קצב נגד brute force). אנחנו אפילו מגבילים את גישת Docker באמצעות הגדרת [ufw-docker](https://github.com/chaifeng/ufw-docker) כדי למנוע מה-containers שלכם להיחשף בטעות לעולם.
3. *ב-Arch תמיד יש את העדכונים האחרונים*: Arch, ההפצה הבסיסית שעליה Omarchy בנויה, היא הפצה מתגלגלת. המשמעות היא שכל פגיעות אבטחה שמתגלה ומתוקנת בכל חבילה שהיא הופכת לזמינה במהירות להתקנה באמצעות `omarchy-update`. כך אתם תמיד מריצים את הגרסאות האחרונות והמאובטחות ביותר של הכול.
4. *Omarchy מתחזקת חבילות ו-mirror משלה*: Omarchy מסתמכת כברירת מחדל רק על חבילות ממאגרי core/extra/multilib של Arch עצמה (של Arch Linux ARM במכונות ARM) וממאגר החבילות של Omarchy עצמה. תוכלו להתקין תוכנה ישירות מ-AUR, אבל התקנת הבסיס לא עושה זאת — רק כמה התקנות אופציונליות, כמו הדפדפנים של צד שלישי, מושכות מ-AUR.
5. *Cloudflare מגנה עלינו מפני DDoS*: תשתית ההפצה של Omarchy — קבצי ה-ISO, חבילות Omarchy, ה-Arch mirror — מוגנת מאחורי מגן ה-DDoS האימתני של Cloudflare ומתארחת על ה-CDN שלהם. זה מספק זמינות מעולה.

## שינוי הסיסמאות שלכם

יש לכם שתי סיסמאות בהתקנה מוצפנת: זו שפותחת את הכונן בעת האתחול, וזו שאיתה אתם מתחברים ומשתמשים ב-`sudo`. ההתקנה קובעת ששתיהן זהות. _Update > Password_ בתפריט Omarchy משנה את שתיהן בבת אחת, כך שהן נשארות זהות: היא מבקשת את סיסמת הכונן הנוכחית, אחר כך את החדשה, משנה את זו של הכונן ואז קובעת את סיסמת ההתחברות שלכם כך שתתאים לה. ללא הצפנת כונן היא משנה רק את סיסמת ההתחברות שלכם. אם שינוי מופסק, הריצו שוב את _Update > Password_: היא תבקש את הסיסמה שפותחת את הכונן כעת, תסיים את השינוי, ותקבע אליה את סיסמת ההתחברות שלכם. כדי לשנות את הסיסמה של כונן מוצפן אחר, הריצו `omarchy-drive-password` בטרמינל.

## העברת מכונה שכבר השתמשתם בה הלאה

אם אתם מעבירים את המכונה שלכם למישהו אחר, אתם לא חייבים להתקין אותה מחדש. הריצו את _Remove > Factory Reset_ בתפריט Omarchy, הקלידו `reset` כדי לאשר, הזינו את סיסמת הצפנת הכונן אם תתבקשו, ואתחלו. זה מוחק כל חשבון משתמש וכל מה שב-`/home`, זורק את כל החבילות ושינויי המערכת שביצעתם מאז ההתקנה, ומנקה את זהות המכונה — חיבורי רשת, מפתחות מארח, והכול. מה שעולה בחזרה הוא אשף ההתקנה מהאתחול הראשון, מוכן לבעלים החדשים להזין את שמם וסיסמה, שגם פותחת את הכונן אם הוא מוצפן.

זה עובד על ידי שחזור תמונת הבסיס (snapshot) שהמתקין לוקח, כך שזה זמין רק במכונות שהותקנו מקובץ ה-ISO של Omarchy. ובכונן שהותקן ללא הצפנה, כפי שמתקינים ישנים יותר אפשרו, איפוס הוא מחיקה ולא מחיקה מאובטחת, כך שאם הנתונים היו רגישים, בצעו במקום זאת התקנה חדשה.

## sudo ללא סיסמה

לפעמים אתם רוצים ש-`sudo` יפסיק לבקש, לרוב כאשר סוכן AI עושה עבורכם רצף ארוך של עבודת מערכת. _Setup > Security > Passwordless Sudo_ שואל לכמה זמן לאפשר גישה: **15 דקות**, **שעה אחת**, **יום אחד**, או **לצמיתות**. סמל אזהרה אדום מופיע לצד מחווני שורת התפריט האחרים בזמן שהגישה פעילה. לחצו עליו או הריצו שוב את הפקודה כדי לכבות את הגישה. תוכלו גם להעביר מספר דקות משלכם (מ-1 עד 1440) עם `omarchy-sudo-passwordless 30`, או להשתמש ב-`omarchy-sudo-passwordless permanent`.

גישה מתוזמנת פגה אוטומטית, כולל מיד לאחר חידוש מהשהיה שחצתה את המועד האחרון. אתחול המחשב מסיים אותה מוקדם. גישה לצמיתות שורדת אתחולים ונשארת מופעלת עד שתשביתו אותה.

עדכון או הסרה של חבילת ההגדרות של Omarchy מסיימים כל הקצאה זמנית לפני שתמיכת התפוגה שלה משתנה. אם הפקודה מדווחת על שגיאת הרשאה או ניקוי, פתרו אותה לפני שתנסו להפעיל הקצאה אחרת; שגיאה אינה אומרת שגישה ללא סיסמה אינה פעילה.

היו מפוכחים לגבי זה: בזמן שזה פעיל, כל דבר שרץ כמשתמש שלכם יכול לעשות הכול כ-root מבלי להישאל. זו כל המטרה, וזו גם כל הסכנה.

## התחברות ללא סיסמה

יש מכונות שחייבות לעלות כשאין שם איש להקליד את סיסמת הדיסק: מכונה מרוחקת, שרת ביתי, או מכונה שמסרתם לסוכן. _Setup > Security > Passwordless Login_ שם מפתח שפותח את הדיסק בתוך תמונת האתחול, כך שהמכונה עולה היישר לשולחן העבודה שלכם, ל-**האתחול הבא**, ל-**3 האתחולים הבאים**, או ל-**תמיד**. גם התעוררות משינה מפסיקה לבקש את הסיסמה שלכם. הריצו זאת שוב כדי לכבות זאת, מה שמסיר את המפתח מהדיסק.

בזמן שזה פעיל, ההצפנה כבר לא מגנה על המכונה מפני מישהו שלוקח אותה: המפתח נוסע איתה. הפעילו זאת רק למשך הזמן שאתם צריכים זאת.

## אתחול מאובטח (Secure Boot)

Omarchy מציעה UEFI Secure Boot אופציונלי (opt-in) ב-x86_64 עם bootloaders ו-kernels חתומים על ידי Omarchy. אתם לא יוצרים, מאחסנים או מחליפים מפתחות חתימת kernel במכונה שלכם: Omarchy חותמת על ה-bootloader וה-kernel באופן מרכזי, ו-`omarchy-boot-secure` רושמת את ה-Root CA הציבורי של Omarchy לצד המפתחות של Microsoft.

לפני הפעלת Secure Boot, ודאו שהמכונה שלכם עומדת בדרישות אלה:

- **קושחת x86_64 UEFI** עם **TPM 2.0** ו-**hardware IOMMU** (Intel VT-d או AMD-Vi) מופעלים בהגדרות UEFI. אתחול BIOS/legacy, מחשבי Mac עם Intel ו-T2, Steam Deck, HP ZBook Ultra G3a 16, ו-ARM (`aarch64`) אינם נתמכים כיום.
- **`systemd-boot` פעיל:** בדקו עם `omarchy-boot-backend`. אם המכונה שלכם משתמשת ב-Limine, עברו תחילה עם _Update > Secure Bootloader_ (`omarchy-update-secure-bootloader`), שדורש שני אתחולים מוצלחים להשלמה, ואשרו `Switch: active` עם `omarchy-boot-switch status`. המעבר מסיר את תמונות המצב (snapshots) של Limine ועלול להסיר רשומות OS אחרות מתפריט האתחול.
- **אין מודולי DKMS פעילים:** תחת kernel lockdown, מודולי DKMS לא חתומים שנבנו מקומית אינם יכולים להיטען. הסירו כל חבילת `*-dkms` ועצים שנותרו תחת `/var/lib/dkms`, או עברו לחבילות דרייברים מוכנות מראש של Omarchy (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`).
- **UEFI Setup Mode (או מפתחות `sbctl` קיימים):** הקושחה שלכם חייבת לאפשר לכם לנקות את מפתחות Secure Boot ל-Setup Mode כדי ש-`omarchy-boot-secure` תוכל לרשום את ה-Root CA של Omarchy. מחשבים ניידים שהקושחה שלהם מסתירה את ניהול מפתחות Secure Boot (כמו דגמי Razer Blade רבים) אינם יכולים לרשום CAs מותאמים אישית עד ש-Omarchy תספק shim חתום על ידי Microsoft.
- **פשרת מצב שינה עמוק (hibernation):** kernel lockdown חוסם חידוש מתמונות hibernation שלא אומתו, כך ש-hibernation אינו זמין בזמן ש-Secure Boot מופעל.

### הפעלת Secure Boot

1. הריצו `omarchy update` ואתחלו אם הותקן kernel חדש.

2. התקינו את כלי ההתקנה ובדקו את המכונה שלכם לפני שתיגעו בהגדרות UEFI:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. אם אתם מבצעים אתחול כפול עם Windows עם **BitLocker**, השהו את BitLocker ב-Windows PowerShell מורם **לפני** שתשנו מפתחות או הגדרות כלשהם של Secure Boot (כולל עדכוני מפתחות ב-User Mode), ושמרו בהישג יד את מפתח השחזור של BitLocker בן 48 הספרות:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **היכנסו ל-UEFI Setup Mode (צעד BIOS חד-פעמי).** דלגו על צעד זה אם אתם כבר מנהלים מפתחות עם `sbctl` ב-User Mode או אם ה-Root CA של Omarchy כבר רשום. גבו כל מפתח מותאם אישית שברצונכם לשמור, אתחלו להגדרות UEFI עם `systemctl reboot --firmware-setup`, ונקו את **כל** מפתחות Secure Boot (אל תבחרו _Restore Factory Keys_, את _Reset All Keys_ של Dell, או את _Reset BIOS Defaults_):

   | קושחה / יצרן | היכן להיכנס ל-Setup Mode |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (השאירו את _Enforce Secure Boot_ מופעל). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. השאירו את _Custom Mode_ מופעל והימנעו מ-_Reset All Keys_. במחשבי Dell XPS שולחניים עם GPUs נפרדים (כמו XPS 8950/8960), עברו ליציאת התצוגה המשולבת אם ה-POST מתרוקן לאחר מחיקת מפתחות. |
   | **ThinkPad / Lenovo** | השתמשו באפשרות הספציפית לדגם תחת _Security > Secure Boot_ שמנקה את **כל** מפתחות Secure Boot. ניקוי `PK` בלבד עלול להשאיר את `KEK` ו-`db` בלתי ניתנים לשינוי. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, desktops)** | _Security_ או _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (או _Delete all Secure Boot variables_). |

5. אתחלו בחזרה ל-Omarchy והפעילו את Secure Boot:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. אתחלו. לוחות רבים מפעילים את Secure Boot אוטומטית לאחר הרישום; אם שלכם משאיר אותו כבוי, פתחו את הגדרות UEFI והגדירו את **Secure Boot** ל-**Enabled**. לאחר האתחול בחזרה ל-Omarchy, ודאו שכל 14 הבדיקות עוברות:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. אם אתם מבצעים אתחול כפול עם Windows, אתחלו את Windows דרך תפריט האתחול של הקושחה שלכם כדי לאשר שהוא עולה בצורה נקייה. אם BitLocker הושהה בצעד 3, ודאו ש-`Confirm-SecureBootUEFI` מחזיר `True` ב-PowerShell מורם וחדשו את BitLocker כדי שהוא ייחתם מחדש מול מסד נתוני Secure Boot המעודכן:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

לעולם אל תריצו `sbctl sign` על ה-kernel של Omarchy או על `systemd-boot` — שניהם מגיעים חתומים מראש על ידי Omarchy, ו-`omarchy-boot-secure` דוחה עותקים שנחתמו מחדש מקומית.

### השבתת Secure Boot

1. אם אתם מבצעים אתחול כפול עם Windows עם BitLocker, השהו את BitLocker (`Suspend-BitLocker -MountPoint C: -RebootCount 0`) לפני שתשנו את הגדרות UEFI Secure Boot או תשחזרו מפתחות יצרן.
2. אתחלו להגדרות קושחת UEFI והגדירו את **Secure Boot** ל-**Disabled**.
3. אתחלו בחזרה ל-Omarchy והריצו:

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable` מסרבת בזמן שהקושחה עדיין מדווחת ש-Secure Boot מופעל, כדי שלא תוכלו בטעות להשאיר את המכונה שלכם במצב שאינו ניתן לאתחול. לאחר ההשבתה, תוכלו אופציונלית לשחזר מפתחות יצרן ב-BIOS ואז לאתחל את Windows כדי לחדש את BitLocker.

### פתרון בעיות

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** הסירו את חבילת ה-`*-dkms` הרשומה ואת הספרייה שנותרה תחת `/var/lib/dkms`, או עברו לחבילה חתומה מוכנה מראש כמו `linux-omarchy-nvidia-open` או `linux-omarchy-nvidia-580xx`, ואז הריצו שוב `sudo omarchy-boot-secure --check`.
- **`File is immutable: .../KEK-...` או `db-...`:** רק `PK` נוקה. השתמשו באפשרות הקושחה שמנקה את **כל** מפתחות Secure Boot, אתחלו, ונסו שוב `sudo omarchy-boot-secure enable`.
- **`Stored kernel image has an extra signature` או `Signed systemd-boot loader has an extra signature`:** הסירו את המעקב אחר הנתיב המדווח עם `sudo sbctl remove-file <path>`, התקינו מחדש את `linux-omarchy` או `systemd-boot-omarchy-signed`, הריצו `sudo omarchy-boot-rebuild`, ונסו שוב.
- **`Omarchy Secure Boot is enabled` במהלך איפוס להגדרות יצרן או שחזור תמונת מצב ישנה:** כבו את Secure Boot בקושחה והריצו תחילה `sudo omarchy-boot-secure disable`.

## מפתחות חתימה

המפתח הציבורי לכל חתימות ה-ISO וחבילת מאגר Omarchy הוא `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([אמתו ב-openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). חבילת `omarchy/omarchy-keyring` מכילה גם זאת ותשמש להפצת כל עדכון פוטנציאלי בצורה חלקה.

תוכלו למצוא את החתימה לכל מהדורת ISO על ידי הוספת `.sig` ל-URL שלה, כמו `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` או `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
