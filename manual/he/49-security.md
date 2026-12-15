# אבטחה

Omarchy לוקחת את האבטחה ברצינות רבה מאוד. זו אמורה להיות מערכת הפעלה שאפשר להשתמש בה כדי לעשות _עבודה אמיתית_ ב_עולם האמיתי_, שבו אובדן של מחשב נייד לא יכול להוביל למצב חירום אבטחתי. ישר מהקופסה, בלי שום דבר שצריך להגדיר:

- **ה-ISO הנוכחי של Omarchy מצפין את המערכת והקבצים שלך.** הוא משתמש ב-LUKS, הצפנת הדיסק הסטנדרטית של Linux. סיסמת הדיסק שלך מגנה על הקבצים שלך אם המחשב אבד או נגנב. התקנות ישנות יותר אולי הוגדרו בלי הצפנה.
- **חומת האש פעילה.** כל התעבורה הנכנסת חסומה חוץ מהמעט שרשת ביתית צריכה. ראה [חומת האש](#the-firewall).
- **תיקוני אבטחה מגיעים מהר.** Arch, ההפצה שעליה Omarchy בנויה, היא הפצה מתגלגלת, אז תיקון לכל פגיעות זמין ברגע שהוא נארז. הרץ `omarchy update` וקיבלת אותו.
- **התוכנה שלך מגיעה מרשימה קצרה של מקורות.** ראה [מאיפה התוכנה שלך מגיעה](#where-your-software-comes-from).

שאר הפרק הזה הוא מה שאפשר לשנות: הסיסמאות שלך, מתי המכונה מבקשת אותן, איך להעביר מכונה הלאה, ו-Secure Boot. עבור אימות בטביעת אצבע וב-FIDO2, ראה [אימות חומרה](38-hardware-authentication.md).

## שינוי הסיסמאות שלך

להתקנה מוצפנת יש שתי סיסמאות: אחת פותחת את הכונן בעת האתחול, האחרת היא לכניסה ול-`sudo`. ההתקנה הופכת אותן לאותה סיסמה, ו-_Update > Password_ בתפריט Omarchy (`Super + Space`) משנה את שתיהן יחד, אז הן נשארות זהות. היא מבקשת את סיסמת הכונן הנוכחית, אחר כך את החדשה, משנה את זו של הכונן, ואז מגדירה את סיסמת הכניסה שלך כך שתתאים.

- במכונה בלי הצפנת כונן, היא משנה רק את סיסמת הכניסה שלך.
- אם שינוי הופסק באמצע, הרץ שוב את _Update > Password_. היא מבקשת את הסיסמה שפותחת את הכונן עכשיו, מסיימת את השינוי, ומגדירה את סיסמת הכניסה שלך אליה.
- כדי לשנות סיסמה של כונן מוצפן אחר, הרץ `omarchy drive password` במסוף.

## sudo בלי סיסמה

לפעמים רוצים ש-`sudo` יפסיק לבקש, לרוב כשסוכן AI עושה עבורך רצף ארוך של עבודת מערכת. _Setup > Security > Passwordless Sudo_ שואל כמה זמן לאפשר גישה: **15 דקות**, **1 שעה**, **1 יום**, או **לצמיתות**. אייקון אזהרה אדום מופיע לצד המחוונים האחרים בשורה העליונה בזמן שהגישה פעילה. לחץ עליו או הרץ את הפקודה שוב כדי לכבות את הגישה. אפשר גם להעביר מספר דקות משלך (מ-1 עד 1440) עם `omarchy security passwordless sudo 30`, או להשתמש ב-`omarchy security passwordless sudo permanent`.

גישה מתוזמנת פגה אוטומטית, כולל מיד אחרי חזרה ממצב השהיה שחצה את המועד האחרון. הפעלה מחדש של המחשב מסיימת אותה מוקדם. גישה לצמיתות שורדת הפעלות מחדש ונשארת פעילה עד שמכבים אותה.

עדכון של Omarchy יכול לסיים גישה מתוזמנת מוקדם. ואם הפקודה מדווחת על שגיאת הרשאה או ניקוי, פתור אותה לפני שמנסים שוב: שגיאה לא אומרת שגישה בלי סיסמה כבויה.

היו מפוכחים לגבי זה: בזמן שזה פועל, כל דבר שרץ כמשתמש שלך יכול לעשות כל דבר כ-root בלי להישאל. זו כל המטרה, וזה גם כל הסיכון.

## כניסה בלי סיסמה

מכונות מסוימות צריכות להתחיל כשאין אף אחד שם להקליד את סיסמת הדיסק: מכונה מרוחקת, שרת ביתי, או אחת שמסרת לסוכן. _Setup > Security > Passwordless Login_ שם מפתח שפותח את הדיסק בתוך תמונת האתחול, אז המכונה מאתחלת ישר לשולחן העבודה שלך, עבור **האתחול הבא**, **3 האתחולים הבאים**, או **תמיד**. גם ההתעוררות משינה מפסיקה לבקש את הסיסמה שלך. הרץ אותו שוב כדי לכבות, מה שמסיר את המפתח מהדיסק.

בזמן שזה פועל, ההצפנה כבר לא מגנה על המכונה מפני מי שלוקח אותה: המפתח נוסע איתה. הפעל אותו רק לזמן שאתה צריך אותו. (להתקנות בלי מגע יד של מכונות כאלה, ראה [התקנות ללא השגחה](06-unattended-installs.md).)

## מפתחות SSH

לכל מחשב עם TPM, שבב האבטחה המובנה ברוב המחשבים הניידים מאז 2016, יכול להיות מפתח SSH משלו, הקשור לשבב הזה. שום דבר סודי לא מועתק אף פעם בין המחשבים שלך, ואובדן מחשב נייד אומר להסיר מפתח אחד. הרץ `omarchy security ssh key` כדי לראות את המפתח הציבורי של המחשב הזה. בפעם הראשונה, הוא יוצר אחד.

המפתח עובד בלי סיסמת מעבר או בקשה, והקובץ שלו חסר תועלת בכל מכונה אחרת, אז אי אפשר להעתיק אותו ולהשתמש בו במקום אחר. תוכנית שרצה כמוך במחשב הזה עדיין יכולה להשתמש בו בזמן שהיא רצה. מפתחות TPM הם ECDSA, לא Ed25519, שגם GitHub וגם OpenSSH מקבלים.

מחשב בלי TPM, כמו Mac עם Apple Silicon, לא מקבל מפתח מ-Omarchy. הבא את שלך, עם סיסמת מעבר.

כדי להשתמש במפתח בין המחשבים שלך, התחבר עם `gh auth login` כדי להציג את Publish ואת Revoke בתפריט SSH.

1. בחר _Setup > Security > SSH > Publish SSH Key to GitHub_ בכל מחשב, או הרץ `omarchy security ssh publish`. הוא יוצר את המפתח אם אין אחד עדיין, מעתיק אותו, ופותח את הדף של GitHub להוספתו. תן לו כותרת עם שם המחשב, כדי שתוכל להבדיל ביניהם. זה גם מה שמאפשר לך לעשות `git push` מעל SSH.
2. במחשב שאתה רוצה להתחבר אליו, בחר _Setup > Security > SSH > Allow SSH Logins_ ובחר לתפוס את המפתחות שלך מ-GitHub.
3. כשאתה מוסיף או מוציא לגמלאות מחשב, בחר _Setup > Security > SSH > Sync SSH Keys from GitHub_ (או הרץ `omarchy security ssh sync`) באלה שאתה מתחבר אליהם. הוא מוסיף את המפתחות שפורסמו מאז ומסיר את אלה שמחקת מ-GitHub. מפתחות שהוספת ביד נשארים לבד. כל חשבון מוצמד למזהה חשבון GitHub שלו, אז אם מישהו אחר אי פעם ישתלט על שם המשתמש שלך, הסנכרון מסרב במקום להכניס את המפתחות שלו. אחרי ששינית את שם החשבון שלך, סנכרן את השם החדש.

כדי להוציא מחשב לגמלאות, או לנתק אחד שאיבדת, בחר _Setup > Security > SSH > Revoke SSH Key on GitHub_ (או הרץ `omarchy security ssh revoke`). הוא פותח את דף המפתחות שלך ב-GitHub ומציג את טביעת האצבע של המחשב הזה, כדי שתוכל למחוק את הנכון, ואז סנכרן כמו בשלב 3. אם אתה מוחק את המפתח האחרון בחשבון GitHub שלך, הסנכרון מסרב במקום לנעול אותך בחוץ, אז הסר את שורת ה-`github:` שלו מ-`~/.ssh/authorized_keys` ביד.

אם לכל מפתח בחשבון מסונכרן כבר יש הגבלות SSH מקומיות, הסנכרון רושם את מזהה חשבון GitHub שלו בהערת `# omarchy-ssh-sync` ב-`~/.ssh/authorized_keys`. הסר את ההערה הזאת כדי להפסיק לסנכרן תוך שמירה על המפתחות המוגבלים שלך.

GitHub מסירה מפתחות שלא נעשה בהם שימוש איתה במשך שנה. מחשב שרק מתחבר למחשבים האחרים שלך ייפול ככה, והסנכרון הבא יסיר את הגישה שלו.

## סוכן SSH

במחשב עם TPM, Omarchy מריצה סוכן SSH ישר מהקופסה: סוכן ה-TPM, שמחזיק את מפתח המחשב הזה. מפתחות אחרים שאתה מוסיף עם `ssh-add` עוברים לסוכן של OpenSSH עצמו מאחוריו, אז סוכן אחד משרת את שניהם, ואתה מקליד את סיסמת המעבר של מפתח פעם אחת לכל כניסה.

אם הגדרת את סוכן gcr הישן יותר לפני כן, Omarchy השאירה אותו לבד. בחר _Setup > Security > SSH > Switch SSH to TPM_ כדי לעבור, ואז צא והיכנס שוב. הוא יוצר את מפתח המחשב הזה, ואם `~/.ssh/config` שולח את ssh ל-gcr, הוא מפנה את השורה הזאת לסוכן ה-TPM ושומר את הקובץ הישן כ-`~/.ssh/config.bak`. הרץ `ssh-add path/to/private-key` אחרי כל כניסה כדי לפתוח מפתח ש-gcr נהג לפתוח ממחזיק המפתחות שלך.

אם אתה משתמש ב-1Password עבור SSH, שורת ה-`IdentityAgent` שלו ב-`~/.ssh/config` שולחת את ssh מעבר למפתח המחשב הזה, ו-`omarchy security ssh key` אומר זאת. הסר את השורה הזאת כדי להשתמש במפתח TPM, או שמור את שניהם: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` מראה איך לתת לסוכן TPM להגיע גם למפתחות של 1Password.

## חומת האש

חומת האש פעילה כברירת מחדל וחוסמת את כל התעבורה הנכנסת, עם כמה חריגים:

| מותר להיכנס | למה |
| --- | --- |
| פורט 53317 | שיתוף קבצים של [LocalSend](https://localsend.org/) |
| Multicast DNS (פורט 5353) | מאפשר למדפסות ולמכשירים אחרים ברשת שלך למצוא אחד את השני. הוא גם מכריז על שם המחשב שלך שם. |
| Ping, DHCP, וגילוי UPnP | ההיתרים הסטנדרטיים של UFW, כולל קבלת כתובת מהנתב שלך |
| שאילתות DNS ממכולות Docker | מתקבלות רק בכתובת הגשר של Docker (172.17.0.1), הפותר של המחשב עצמו, מטווחי הכתובות הפרטיות ש-Docker נותנת למכולות שלה |

עוד שני דברים נעולים שאולי היית מצפה שיהיו פתוחים:

- **SSH כבוי** עד שאתה מפעיל אותו דרך _Setup > Security > SSH > Allow SSH Logins_, שמאשר את מפתח ה-SSH שלך, מכבה כניסות עם סיסמה, ורק אז פותח את פורט 22 (מוגבל קצב נגד כוח גס). _Stop SSH Logins_ באותו תפריט מכבה אותו שוב.
- **Docker לא יכול לפתוח פורטים לעולם בטעות.** Omarchy משתמשת בהגדרת [ufw-docker](https://github.com/chaifeng/ufw-docker) כדי לשמור שהמכולות שלך לא ייחשפו.

## מאיפה התוכנה שלך מגיעה

כברירת מחדל, Omarchy מסתמכת רק על חבילות ממאגרי core/extra/multilib של Arch עצמה (של Arch Linux ARM במכונות ARM) וממאגר החבילות שלה, Omarchy Package Repository. אפשר להתקין תוכנה מה-AUR, אבל ההתקנה הבסיסית לא עושה זאת. רק כמה התקנות אופציונליות, כמו הדפדפנים של צד שלישי, מושכות מה-AUR.

תשתית ההפצה של Omarchy (ה-ISOs, חבילות Omarchy, מראת Arch) מתארחת ב-CDN של Cloudflare, מאחורי הגנת ה-DDoS שלה, ששומרת עליה זמינה. הכול חתום, ראה [מפתחות חתימה](#signing-keys).

## העברת מכונה שכבר השתמשת בה

אם אתה מוסר את המכונה שלך למישהו אחר, אתה לא צריך להתקין אותה מחדש. הרץ _Remove > Factory Reset_ בתפריט Omarchy, הקלד `reset` כדי לאשר, הזן את סיסמת הצפנת הכונן שלך אם תתבקש, והפעל מחדש.

זה מוחק כל חשבון משתמש וכל מה שב-`/home`, זורק את כל החבילות ושינויי המערכת שעשית מאז ההתקנה, ומנקה את זהות המכונה: חיבורי רשת, מפתחות מארח, והכול. מה שעולה הוא אשף ההתקנה מהאתחול הראשון, מוכן לבעלים החדש שלו להזין את השם שלו וסיסמה, שגם פותחת את הכונן אם הוא מוצפן.

שלושה דברים שכדאי לדעת קודם:

- הוא עובד על ידי שחזור [תמונת המצב](48-system-snapshots.md) הבסיסית שהמתקין לוקח, אז הוא זמין רק במכונות שהותקנו מה-ISO של Omarchy.
- איפוס לברירת מחדל של היצרן אינו מחיקה מאובטחת. בכונן לא מוצפן הוא מוחק את הקבצים שלך, ובכונן מוצפן הוא משנה את הסיסמה בלי להצפין מחדש את מה שהיה שם. אם הנתונים היו רגישים, השתמש בהליך המחיקה המאובטחת של יצרן הכונן לפני התקנה מחדש ומסירת המכונה.
- אם הפעלת את Secure Boot, [כבה אותו](#turn-off-secure-boot) לפני האיפוס. מכונה שהועברה ל-systemd-boot עבור Secure Boot חוזרת למנהל האתחול המקורי שלה, אז הבעלים הבא שלה מגדיר את Secure Boot מההתחלה.

## מפתחות חתימה

כל ISO וחבילה של Omarchy חתומים, אז אפשר לבדוק שמה שהורדת הוא מה ש-Omarchy פרסמה. המפתח הציבורי לכל חתימות ה-ISO וחבילות מאגר Omarchy הוא `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([אמת ב-openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). חבילת `omarchy/omarchy-keyring` מכילה אותו גם, והיא הדרך שבה כל שינוי מפתח עתידי מגיע למכונה שלך.

אפשר למצוא את החתימה לכל מהדורת ISO על ידי הוספת `.sig` ל-URL שלה, כמו `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, או `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ה-ISOs של מהדורת סין מתחילים ב-`omarchy-cn` במקום, כמו `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot גורם למחשב שלך לבדוק שמנהל האתחול (התוכנית הקטנה שמתחילה את Omarchy) והליבה חתומים לפני שהוא מתחיל אותם, אז שום דבר ששובש לא יכול להיטען בעת האתחול. אתה לא צריך אותו לשימוש יומיומי, אבל משחקים מסוימים כן, כמו [Fortnite](23-gaming.md#fortnite).

הוא עובד ברוב מחשבי Intel ו-AMD, ובמכונות UEFI ARM64 עם TPM 2.0, ARM SMMU, וליבת ARM64 החתומה (`linux-omarchy-efi-signed`, כמו מחשבי Snapdragon ניידים נתמכים). הוא לא זמין ב-Macs, ב-Raspberry Pi, ב-Steam Deck, ב-HP ZBook Ultra G3a 16, או במכונות ARM בלי TPM 2.0 או ניהול מפתחות UEFI Secure Boot. ה-ZBook צריך מעקף לשינה שמתנגש עם Secure Boot.

הדרך הקלה ביותר להגדיר אותו היא _Setup > Security > Secure Boot_ בתפריט Omarchy (`Super + Space`), שמוליך אותך בכל מה שלמטה ונפתח שוב אחרי כל אתחול מחדש. אם פריט תפריט זה לא שם, Secure Boot לא זמין בהתקנה הזאת. השלבים שלמטה הם אותו דבר שנעשה ביד.

כמה שלבים קורים בהגדרות ה-UEFI שלך, מסך התקנת הקושחה שנהגו לקרוא לו BIOS. `systemctl reboot --firmware-setup` מפעיל מחדש ישר לתוכו.

### לפני שמתחילים

דע מה אתה מוותר עליו:

- מצב תרדמת לא עובד בזמן ש-Secure Boot פועל.
- אי אפשר לשחזר כמה תמונות מצב ישנות יותר.

אז בדוק כל אחד מאלה:

- **Windows עם BitLocker?** [השהה את BitLocker](#windows-and-bitlocker) לפני שינוי כל דבר בהגדרות ה-UEFI שלך.
- **מעודכן?** הרץ `omarchy update` והפעל מחדש אם הוא מבקש ממך.
- **TPM 2.0 ו-IOMMU מופעלים?** בהגדרות ה-UEFI שלך, הפעל את **TPM 2.0**, שבב האבטחה במחשב שלך (לרוב נקרא Intel PTT או AMD fTPM), ואת **IOMMU**, שמגדר את מה שמכשירים יכולים להגיע אליו בזיכרון (Intel VT-d או AMD-Vi).
- **אפשר לנקות את מפתחות Secure Boot?** הגדרות ה-UEFI שלך חייבות לאפשר לך. כמה מחשבים ניידים, כמו Razer Blades רבים, לא מאפשרים, ולא יכולים להשתמש ב-Secure Boot עדיין.
- **עדיין על Limine עם דיסק MBR?** לפני ש-Omarchy יכולה לעבור ל-systemd-boot עבור Secure Boot, הדיסק שמחזיק את מחיצת מערכת ה-EFI שלך חייב להשתמש ב-GPT. המעבר עוצר לפני ביצוע שינויים אם הוא מוצא MBR (`dos`).
- **איזה מנהל אתחול?** הרץ `omarchy boot backend`. אם הוא אומר `limine`, אתה חייב להשתמש בתפריט ולא בשלבים שלמטה, כי הוא קודם מעביר את המחשב שלך ל-systemd-boot, מנהל האתחול ש-Secure Boot צריך. זה לוקח שני אתחולים מחדש ואי אפשר לבטל אותו. המעבר מוחק את תמונות המצב הישנות שלך, ו-Windows עלול ליפול מתפריט האתחול, אז ודא שתפריט האתחול של המחשב עצמו יכול להתחיל את Windows לפני שאתה מתחיל.

### הפעלת Secure Boot

1. בדוק אם המחשב שלך מוכן.

   ```bash
   sudo omarchy boot secure --check
   ```

   אם הוא לא מדפיס כלום, אתה מוכן. אם הוא מדווח על בעיה, תקן אותה (ראה [פתרון בעיות](#troubleshooting)) והרץ את הבדיקה שוב.

2. אם כבר הגדרת את Omarchy Secure Boot ושמרת את המפתחות שלו, או שאתה מנהל את המפתחות שלך עם `sbctl`, דלג לשלב 3. אם אתה מסתמך על מפתחות Secure Boot מותאמים אישית אחרים, עצור כאן ובדוק עם מי שמנהל את המפתחות האלה. ניקוי שלהם יכול למנוע ממערכת הפעלה אחרת לאתחל. אחרת, הפעל מחדש לתוך הגדרות ה-UEFI שלך עם `systemctl reboot --firmware-setup`, נקה את כל מפתחות Secure Boot כמוצג בטבלה שלמטה, ואז שמור וצא.

3. בחזרה ב-Omarchy, רשום את מפתחות Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   במחשב Snapdragon X2 HP OmniBook Ultra 14, הפעל מחדש ישר לתוך הגדרות UEFI עם `systemctl reboot --firmware-setup` והגדר את **Secure Boot** ל-**Enabled** לפני אתחול Omarchy. באתחול הראשון מיד אחרי **Clear All Secure Boot Keys**, קושחת HP יכולה למחוק מפתחות שנרשמו זה עתה פעם אחת (גם כשנכנסים ל-UEFI ישירות); אם UEFI עדיין מציג **Platform Key: Not Enrolled**, צא בלי לשמור, רשום שוב פעם נוספת, ואז הפעל את **Secure Boot** ב-UEFI. בדגמים אחרים, הפעל מחדש כרגיל.

4. רוב המחשבים מפעילים את Secure Boot בעצמם אחרי זה. אם שלך לא, הפעל אותו בהגדרות ה-UEFI שלך. בלוחות ASUS, הגדר גם את **OS Type** ל-**Windows UEFI Mode**.

5. בדוק שזה עובד. כל שורה צריכה לומר `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. אם השהית את BitLocker, אתחל לתוך Windows ו[הפעל אותו שוב](#windows-and-bitlocker).

### ניקוי מפתחות Secure Boot

בחר את האפשרות שמנקה את **כל** המפתחות. אל תבחר את **Restore Factory Keys**, **Reset All Keys**, או **Reset BIOS Defaults**. שמות התפריטים משתנים בין דגמים, אז בדוק את המדריך של המחשב שלך אם אתה לא מוצא אותה.

| מותג | איפה למצוא את זה |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: הפעל את **Custom Mode**, ואז את **Delete All Keys**. השאר את Custom Mode מופעל. בדגמים עם תפריט _Security_ של InsydeH2O (כמו XPS 13 DX13260), הגדר את **Secure Boot** ל-**Enabled**, את **Select Secure Mode** ל-**Audit Mode**, ואז תחת _Expert Key Management_ הפעל את **Custom Mode** והגדר את **Delete all Keys** ל-**YES**; קבל כל קוד אישור שמוצג בעת אתחול מחדש. ראה [פתרון בעיות](#troubleshooting). אם המסך נשאר שחור בהפעלה אחר כך במחשב שולחני עם כרטיס גרפי, חבר את המסך ללוח האם במקום. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. בדגמים מסוימים, **Reset to Setup Mode** לא מנקה את כולם. |
| **ASUS** | _Boot > Secure Boot_: הגדר את **Secure Boot Mode** ל-**Custom**, ואז _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: הגדר את **Secure Boot Mode** ל-**Custom**, כבה את **Provision Factory Default Keys**, ואז _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: הגדר את **Secure Boot Mode** ל-**Custom**, ואז _Key Management > Reset to Setup Mode_. ענה לא אם הוא מציע **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: הגדר את **Secure Boot Mode** ל-**Custom**, ואז _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (או _Boot Options_ ב-OmniBook): **Clear All Secure Boot Keys**, ואז אשר כשאתה מפעיל מחדש. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. השאר את **Enforce Secure Boot** מופעל. |

### Windows ו-BitLocker

BitLocker הוא הצפנת הדיסק של Windows, והוא יכול לדרוש את מפתח השחזור שלו כשמגדרת האתחול משתנה. אז אם אתה גם משתמש ב-Windows עם BitLocker, השהה אותו בזמן שאתה מגדיר את Secure Boot. (השהיה מספיקה כאן. התקנת Omarchy לצד Windows שונה: בשביל זה, BitLocker חייב להיות [כבוי לגמרי](04-dual-boot-install.md#bitlocker).)

קודם, שמור את מפתח השחזור בן 48 הספרות שלך במקום אחר ולא במחשב הזה. ואז, לפני שינוי הגדרות UEFI כלשהן, פתח מסוף כמנהל ב-Windows והרץ:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

כשאתה מוכן להפעיל את BitLocker שוב, התחל את Windows מתפריט האתחול של המחשב עצמו והרץ את זה במסוף מנהל.

```powershell
manage-bde -protectors -enable C:
```

### כיבוי Secure Boot

1. אם אתה משתמש ב-Windows עם BitLocker, [השהה אותו](#windows-and-bitlocker) קודם.
2. הפעל מחדש לתוך הגדרות ה-UEFI שלך עם `systemctl reboot --firmware-setup` והגדר את **Secure Boot** ל-**Disabled**.
3. בחזרה ב-Omarchy, הרץ:

   ```bash
   sudo omarchy boot secure disable
   ```

4. אם השהית את BitLocker, אתחל לתוך Windows ו[הפעל אותו שוב](#windows-and-bitlocker).

### פתרון בעיות

| בעיה | תיקון |
|---|---|
| הבדיקה מזכירה מודולי DKMS | מודולי DKMS הם מנהלי התקן שהמחשב שלך בנה בעצמו, ו-Secure Boot לא יכול לטעון אותם. הסר את חבילת ה-`-dkms` שהוא מזכיר ואת התיקייה שנשארה ממנה ב-`/var/lib/dkms`, או החלף אותה בגרסה החתומה של Omarchy, כמו `linux-omarchy-nvidia-open` עבור `nvidia-open-dkms`. עבור בקרי Xbox, הרץ `omarchy install gaming xbox-controllers`. מנהלי התקן חתומים צריכים את `linux-omarchy` להיות הליבה היחידה שלך, ולא מעוכבת מעדכונים. |
| TPM 2.0 חסר | הפעל את **TPM 2.0** (Intel PTT או AMD fTPM) בהגדרות ה-UEFI שלך. אם יש הגדרת בנק PCR, בחר **SHA-256**. |
| IOMMU לא זמין | הפעל את **Intel VT-d** או **AMD-Vi** בהגדרות ה-UEFI שלך. |
| `iommu.passthrough=0 missing or overridden` | הרץ `sudo omarchy boot rebuild` והפעל מחדש. |
| שגיאת מפתח `immutable` במהלך רישום | ייתכן שהקושחה שלך ניקתה רק מפתח אחד. אם אתה מגדיר עם מפתחות חדשים, השתמש באפשרות שמנקה את **כל** מפתחות Secure Boot. |
| ההתקנה ממשיכה לבקש ממך לנקות את המפתחות, או ה-UEFI מציע רק **Audit Mode** | בקושחת Dell מושפעת, נקה את כל מפתחות Secure Boot ובחר **Audit Mode** ב-UEFI. בקושחת XPS 13 DX13260 InsydeH2O (לשונית _Security_), הגדר את **Secure Boot** ל-**Enabled**, את **Select Secure Mode** ל-**Audit Mode**, ואז תחת _Expert Key Management_ הגדר את **Custom Mode** ל-**Enabled** ואת **Delete all Keys** ל-**YES**, וקבל את קוד האישור שמוצג בעת אתחול מחדש. אכיפת Secure Boot נשארת כבויה בזמן שהקושחה במצב Audit Mode. אתחל את Omarchy ופתח את _Setup > Security > Secure Boot_. בחר **Re-enroll Secure Boot keys** אם מוצע, ואז אשר **Enable Secure Boot now?** ופעל לפי הוראות האתחול מחדש של האשף. |
| `SecureBoot=0` אחרי אתחול מחדש | הפעל את **Secure Boot** בהגדרות ה-UEFI שלך. בלוחות ASUS, הגדר גם את **OS Type** ל-**Windows UEFI Mode**. |
| שגיאת `extra signature` | כלי אחר, כמו `sbctl sign`, חתם מחדש את קבצי האתחול של Omarchy. הרץ `sudo omarchy boot secure status` והשתמש ב-`sudo sbctl remove-file <path>` עבור כל נתיב שרשום בשורת `sbctl tracking`. אם השגיאה מזכירה את הליבה, התקן אותה מחדש עם `sudo pacman -S linux-omarchy`. אם היא מזכירה את הטוען, הרץ `sudo pacman -S systemd-boot-omarchy-signed`. ואז הרץ `sudo omarchy boot rebuild`. אל תשתמש ב-`sbctl sign` על הקבצים של Omarchy. |
| איפוס לברירת מחדל של היצרן או שחזור תמונת מצב מסרב לרוץ | [כבה את Secure Boot](#turn-off-secure-boot) קודם. |
