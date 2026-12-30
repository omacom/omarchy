# אבטחה

Omarchy מתייחסת לאבטחה ברצינות רבה ביותר. זו אמורה להיות מערכת הפעלה שתוכל להשתמש בה כדי לעשות _Real Work_ ב-_Real World_, שבה אובדן של מחשב נייד לא יכול להוביל למצב חירום אבטחתי. מהקופסה, בלי שום דבר שעליך להגדיר:

- **ה-ISO הנוכחי של Omarchy מצפין את המערכת והקבצים שלך.** הוא משתמש ב-LUKS, הצפנת הדיסק הסטנדרטית של Linux. סיסמת הדיסק שלך מגנה על הקבצים שלך אם המחשב שלך אובד או נגנב. התקנות ישנות יותר אולי הוגדרו בלי הצפנה.
- **חומת האש פועלת.** כל התעבורה הנכנסת חסומה למעט המעט שרשת ביתית צריכה. ראה [חומת האש](#the-firewall).
- **תיקוני אבטחה מגיעים במהירות.** Arch, ההפצה שעליה Omarchy בנויה, היא הפצה מתגלגלת, כך שתיקון לכל פגיעות זמין ברגע שהוא נארז. הרץ `omarchy update` ויש לך אותו.
- **התוכנה שלך מגיעה מרשימה קצרה של מקורות.** ראה [מהיכן התוכנה שלך מגיעה](#where-your-software-comes-from).

שאר הפרק הזה הוא מה שתוכל לשנות: הסיסמאות שלך, מתי המכונה מבקשת אותן, איך להעביר מכונה הלאה, ו-Secure Boot. לטביעת אצבע והתחברות עם FIDO2, ראה [אימות חומרה](38-hardware-authentication.md).

## שינוי הסיסמאות שלך

להתקנה מוצפנת יש שתי סיסמאות: אחת פותחת את הכונן בעת האתחול, האחרת היא להתחברות ול-`sudo`. ההגדרה הופכת אותן לזהות, ו-_Update > Password_ בתפריט Omarchy (`Super + Space`) משנה את שתיהן יחד, כך שהן נשארות זהות. היא מבקשת את סיסמת הכונן הנוכחית, אחר כך את החדשה, משנה את זו של הכונן, ואחר כך מגדירה את סיסמת ההתחברות שלך כך שתתאים.

- במכונה בלי הצפנת כונן, היא משנה רק את סיסמת ההתחברות שלך.
- אם שינוי מופרע, הרץ שוב את _Update > Password_. היא מבקשת את הסיסמה שפותחת את הכונן עכשיו, מסיימת את השינוי, ומגדירה את סיסמת ההתחברות שלך אליה.
- כדי לשנות את הסיסמה של כונן מוצפן אחר, הרץ `omarchy drive password` במסוף.

## Sudo ללא סיסמה

לפעמים אתה רוצה ש-`sudo` יפסיק לבקש, לרוב כאשר סוכן AI עושה עבורך רצף ארוך של עבודת מערכת. _Setup > Security > Passwordless Sudo_ מפעיל זאת, וזה נשאר פעיל, גם אחרי אתחולים מחדש, עד שתכבה זאת. סמל אזהרה, אדום ברוב ערכות הנושא, יושב לצד המחוונים האחרים בשורה העליונה כל הזמן. לחץ עליו, או הרץ שוב את הפקודה, כדי לכבות sudo ללא סיסמה. ממסוף, זה `omarchy security passwordless sudo`.

אם הפקודה מדווחת על שגיאת הרשאה או ניקוי, פתור אותה לפני שתנסה שוב: שגיאה לא אומרת ש-sudo ללא סיסמה כבוי.

היה מפוכח לגבי זה: בזמן שזה פעיל, כל דבר שרץ כמשתמש שלך יכול לעשות כל דבר כ-root בלי להישאל. זו כל המטרה, וזה גם כל הסיכון.

## נעילת דיסק

במחשב עם שבב אבטחה TPM 2.0, _Setup > Security > Disk Lock_ קושר את הדיסק המוצפן שלך למחשב הזה. אתה עדיין מקליד את אותה סיסמת דיסק בהפעלה, אבל היא עובדת רק יחד עם השבב, כך שמישהו שמוציא את הדיסק, או מעתיק אותו, לא יכול לפתוח אותו עם הסיסמה בלבד. התקנה חדשה בדרך כלל מפעילה זאת בעצמה כשהמחשב תומך בכך, אבל משאירה זאת כבוי בדיסק מוצפן שהכנת בעצמך.

הפעלת זאת נותנת לך מפתח שחזור, אלא אם לדיסק כבר יש אחד. שמור אותו במנהל הסיסמאות שלך: הוא פותח את הדיסק אם השבב אי פעם יאופס או יוחלף. בחר שוב ב-Disk Lock כדי לכבות זאת, מה שעליך לעשות לפני שתעביר את הדיסק למחשב אחר או תחליף את לוח האם. במסוף, `omarchy security tpm` עושה אותו דבר.

## התחברות ללא סיסמה

יש מכונות שחייבות להתחיל כשאין שם איש שיקליד את סיסמת הדיסק: מכונה מרוחקת, שרת ביתי, או אחת שמסרת לסוכן. _Setup > Security > Passwordless Login_ שמה מפתח שפותח את הדיסק בתוך תמונת האתחול, כך שהמכונה עולה ישר לשולחן העבודה שלך. גם התעוררות משינה מפסיקה לבקש את הסיסמה שלך. זה נשאר פעיל, עם סמל אזהרה בשורה העליונה, עד שתלחץ על אותו סמל או תריץ זאת שוב כדי לכבות זאת, מה שמסיר את המפתח מהדיסק.

בזמן שזה פעיל, ההצפנה כבר לא מגנה על המכונה מפני מישהו שלוקח אותה: המפתח נוסע איתה. הפעל זאת רק למשך הזמן שאתה צריך זאת. (להתקנות ללא מגע יד של מכונות כאלה, ראה [התקנות ללא השגחה](06-unattended-installs.md).)

## מפתחות SSH

לכל מחשב עם TPM, שבב האבטחה המובנה ברוב המחשבים הניידים מאז 2016, יכול להיות מפתח SSH משלו, קשור לאותו שבב. שום דבר סודי אף פעם לא מועתק בין המחשבים שלך, ואובדן מחשב נייד אומר הסרה של מפתח אחד. הרץ `omarchy security ssh key` כדי לראות את המפתח הציבורי של המחשב הזה. בפעם הראשונה, הוא יוצר אחד.

המפתח עובד בלי ביטוי סיסמה או הנחיה, והקובץ שלו חסר תועלת בכל מכונה אחרת, כך שאי אפשר להעתיק אותו ולהשתמש בו במקום אחר. תוכנית שרצה כמוך במחשב הזה עדיין יכולה להשתמש בו בזמן שהיא רצה. מפתחות TPM הם ECDSA, לא Ed25519, שגם GitHub וגם OpenSSH מקבלים.

מחשב בלי TPM, כגון Mac עם Apple Silicon, לא מקבל מפתח מ-Omarchy. הבא משלך, עם ביטוי סיסמה.

כדי להשתמש במפתח בין המחשבים שלך, התחבר עם `gh auth login` כדי להציג Publish ו-Revoke בתפריט SSH.

1. בחר _Setup > Security > SSH > Publish Key to GitHub_ בכל מחשב, או הרץ `omarchy security ssh publish`. הוא יוצר את המפתח אם עדיין אין אחד, מעתיק אותו, ופותח את הדף של GitHub להוספתו. תן לו כותרת עם שם המחשב, כך שתוכל להבדיל ביניהם. זה גם מה שמאפשר לך לעשות `git push` מעל SSH.
2. במחשב שאליו אתה רוצה להתחבר, בחר _Setup > Security > SSH > Allow Logins_ ובחר לתפוס את המפתחות שלך מ-GitHub.
3. כאשר אתה מוסיף או מוציא לפנסיה מחשב, בחר _Setup > Security > SSH > Sync Keys from GitHub_ (או הרץ `omarchy security ssh sync`) באלה שאליהם אתה מתחבר. הוא מוסיף את המפתחות שפורסמו מאז ומסיר את אלה שמחקת מ-GitHub. מפתחות שהוספת ביד נשארים לבד. כל חשבון מוצמד ל-GitHub account ID שלו, כך שאם מישהו אחר אי פעם ישתלט על שם המשתמש שלך, הסנכרון מסרב במקום לתת למפתחות שלו להיכנס. אחרי ששינית את שם החשבון שלך, סנכרן את השם החדש.

כדי להוציא מחשב לפנסיה, או לנתק אחד שאיבדת, בחר _Setup > Security > SSH > Revoke Key on GitHub_ (או הרץ `omarchy security ssh revoke`). הוא פותח את דף המפתחות שלך ב-GitHub ומראה את טביעת האצבע של המחשב הזה, כך שתוכל למחוק את הנכון, אחר כך סנכרן כמו בשלב 3. אם תמחק את המפתח האחרון בחשבון GitHub שלך, הסנכרון מסרב במקום לנעול אותך בחוץ, לכן הסר את שורת `github:` שלו מ-`~/.ssh/authorized_keys` ביד.

אם לכל מפתח בחשבון מסונכרן כבר יש הגבלות SSH מקומיות, הסנכרון רושם את GitHub account ID שלו בהערת `# omarchy-ssh-sync` ב-`~/.ssh/authorized_keys`. הסר את אותה הערה כדי להפסיק לסנכרן תוך שמירה על המפתחות המוגבלים שלך.

GitHub מסירה מפתחות שלא נעשה בהם שימוש איתה במשך שנה. מחשב שרק אי פעם מתחבר למחשבים האחרים שלך ייפול כך, והסנכרון הבא יסיר את הגישה שלו.

## סוכן SSH

במחשב עם TPM, Omarchy מריצה סוכן SSH מהקופסה: סוכן ה-TPM, שמחזיק את המפתח של המחשב הזה. מפתחות אחרים שאתה מוסיף עם `ssh-add` עוברים לסוכן עצמו של OpenSSH מאחוריו, כך שסוכן אחד משרת את שניהם, ואתה מקליד את ביטוי הסיסמה של מפתח פעם אחת לכל התחברות.

אם הגדרת את סוכן gcr הישן יותר לפני כן, Omarchy השאירה אותו לבד. בחר _Setup > Security > SSH > Switch to TPM_ כדי לעבור, אחר כך התנתק והתחבר שוב. הוא יוצר את המפתח של המחשב הזה, ואם `~/.ssh/config` שולח ssh ל-gcr, הוא מכוון את אותה שורה לסוכן ה-TPM ושומר את הקובץ הישן כ-`~/.ssh/config.bak`. הרץ `ssh-add path/to/private-key` אחרי כל התחברות כדי לפתוח מפתח ש-gcr נהג לפתוח מטבעת המפתחות שלך.

אם אתה משתמש ב-1Password ל-SSH, שורת `IdentityAgent` שלו ב-`~/.ssh/config` שולחת ssh מעבר למפתח של המחשב הזה, ו-`omarchy security ssh key` אומר כך. הסר את אותה שורה כדי להשתמש במפתח TPM, או שמור את שניהם: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` מראה איך לתת לסוכן ה-TPM להגיע גם למפתחות של 1Password.

## חומת האש

חומת האש פועלת כברירת מחדל וחוסמת את כל התעבורה הנכנסת, עם כמה חריגים:

| מותר להיכנס | למה |
| --- | --- |
| Port 53317 | שיתוף קבצים של [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | מאפשר למדפסות ולהתקנים אחרים ברשת שלך למצוא זה את זה. הוא גם מכריז שם על שם המחשב שלך. |
| Ping, DHCP, and UPnP discovery | ההיתרים הסטנדרטיים של UFW, כולל קבלת כתובת מהנתב שלך |
| שאילתות DNS ממכולות Docker | מתקבלות רק בכתובת הגשר של Docker (172.17.0.1), הפותר עצמו של המחשב, מטווחי הכתובות הפרטיות ש-Docker נותן למכולות שלו |

שני דברים נוספים נעולים שאולי היית מצפה שיהיו פתוחים:

- **SSH כבוי** עד שתפעיל אותו באמצעות _Setup > Security > SSH > Allow Logins_, שמאשר את מפתח ה-SSH שלך, מכבה התחברויות עם סיסמה, ורק אז פותח את Port 22 (מוגבל בקצב נגד כוח גס). _Stop Logins_ באותו תפריט מכבה אותו שוב.
- **Docker לא יכול לפתוח פורטים לעולם בטעות.** Omarchy משתמשת בהגדרת [ufw-docker](https://github.com/chaifeng/ufw-docker) כדי למנוע מהמכולות שלך להיחשף.

## מהיכן התוכנה שלך מגיעה

כברירת מחדל, Omarchy נשענת רק על חבילות ממאגרי core/extra/multilib עצמם של Arch (של Arch Linux ARM במכונות ARM) ומאגר החבילות עצמו של Omarchy. אתה יכול להתקין תוכנה מה-AUR, אבל ההתקנה הבסיסית לא עושה זאת. רק כמה התקנות אופציונליות, כמו הדפדפנים של צד שלישי, מושכות מה-AUR.

תשתית ההפצה של Omarchy (ה-ISOs, חבילות Omarchy, מראת Arch) מתארחת ב-CDN של Cloudflare, מאחורי הגנת DDoS שלה, ששומרת עליה זמינה. הכול חתום, ראה [מפתחות חתימה](#signing-keys).

## העברת מכונה שכבר השתמשת בה הלאה

אם אתה מוסר את המכונה שלך למישהו אחר, אתה לא חייב להתקין אותה מחדש. הרץ _Remove > Factory Reset_ בתפריט Omarchy, הקלד `reset` כדי לאשר, הזן את סיסמת הצפנת הכונן שלך אם תתבקש, ואתחל מחדש.

זה מוחק כל חשבון משתמש וכל דבר ב-`/home`, זורק את כל החבילות ושינויי המערכת שעשית מאז ההתקנה, ומנקה את זהות המכונה: חיבורי רשת, מפתחות מארח, והכול. מה שעולה בחזרה הוא אשף ההגדרה מהאתחול הראשון, מוכן לבעלים החדש שלו להזין את שמו שלו וסיסמה, שגם פותחת את הכונן אם הוא מוצפן.

שלושה דברים שכדאי לדעת קודם:

- זה עובד על ידי שחזור [תמונת המצב](48-system-snapshots.md) הבסיסית שהמתקין לוקח, כך שזה זמין רק במכונות שהותקנו מה-ISO של Omarchy.
- איפוס למפעל אינו מחיקה מאובטחת. בכונן לא מוצפן הוא מוחק את הקבצים שלך, ובכונן מוצפן הוא משנה את הסיסמה בלי להצפין מחדש מה שהיה שם. אם הנתונים היו רגישים, השתמש בהליך המחיקה המאובטחת של יצרן הכונן לפני התקנה מחדש ומסירת המכונה הלאה.
- אם הפעלת את Secure Boot, [כבה אותו](#turn-off-secure-boot) לפני האיפוס. מכונה שעברה ל-systemd-boot עבור Secure Boot חוזרת לבוטלואדר המקורי שלה, כך שהבעלים הבא שלה מגדיר את Secure Boot מההתחלה.

## מפתחות חתימה

כל ISO וחבילה של Omarchy חתומים, כך שתוכל לבדוק שמה שהורדת הוא מה ש-Omarchy פרסמה. המפתח הציבורי לכל חתימות ה-ISO וחבילות מאגר Omarchy הוא `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([אמת ב-openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). חבילת `omarchy/omarchy-keyring` מכילה אותו גם כן, והיא הדרך שבה כל שינוי מפתח עתידי מגיע למכונה שלך.

תוכל למצוא את החתימה לכל מהדורת ISO על ידי הוספת `.sig` ל-URL שלה, כמו `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, או `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. ה-ISOs של מהדורת סין מתחילים ב-`omarchy-cn` במקום זאת, כמו `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot גורם למחשב שלך לבדוק שהבוטלואדר (התוכנית הקטנה שמתחילה את Omarchy) והליבה חתומים לפני שהוא מתחיל אותם, כך ששום דבר שחובל בו לא יכול להיטען בעת האתחול. אתה לא צריך אותו לשימוש יומיומי, אבל כמה משחקים כן, כמו [Fortnite](23-gaming.md#fortnite).

זה עובד ברוב מחשבי Intel ו-AMD, ובמכונות UEFI ARM64 עם TPM 2.0, ARM SMMU, והליבה החתומה של ARM64 (`linux-omarchy-efi-signed`, כגון מחשבים ניידים נתמכים של Snapdragon). זה לא זמין ב-Macs, ב-Raspberry Pi, ב-Steam Deck, או במכונות ARM בלי TPM 2.0 או ניהול מפתחות UEFI Secure Boot.

הדרך הקלה ביותר להגדיר זאת היא _Setup > Security > Secure Boot_ בתפריט Omarchy (`Super + Space`), שמנחה אותך דרך ההגדרה ונפתחת מחדש אחרי כל אתחול מחדש. אם פריט תפריט זה לא שם, Secure Boot לא זמין בהתקנה זו. השלבים למטה הם אותו דבר שנעשה ביד. בלוחות MSI, בדוק גם את הגדרת הקושחה הקבועה מראש בשלב 4 של [הפעלת Secure Boot](#turn-on-secure-boot).

כמה שלבים קורים בהגדרות UEFI שלך, מסך הגדרת הקושחה שנהג להיקרא BIOS. `systemctl reboot --firmware-setup` מאתחל ישירות לתוכו.

### לפני שתתחיל

דע על מה אתה מוותר:

- Hibernation לא עובד בזמן ש-Secure Boot פעיל.
- כמה תמונות מצב ישנות יותר לא יכולות להיות משוחזרות.

אחר כך בדוק כל אחד מאלה:

- **Windows עם BitLocker?** [השהה את BitLocker](#windows-and-bitlocker) לפני שתשנה משהו בהגדרות UEFI שלך.
- **מעודכן?** הרץ `omarchy update` ואתחל מחדש אם הוא מבקש ממך.
- **TPM 2.0 ו-IOMMU פעילים?** בהגדרות UEFI שלך, הפעל את **TPM 2.0**, שבב האבטחה במחשב שלך (לרוב נקרא Intel PTT או AMD fTPM), ואת **IOMMU**, שמגדר את מה שהתקנים יכולים להגיע אליו בזיכרון (Intel VT-d או AMD-Vi).
- **האם אתה יכול לנקות את מפתחות Secure Boot?** הגדרות UEFI שלך חייבות לאפשר לך. כמה מחשבים ניידים, כמו הרבה Razer Blades, לא מאפשרים, ולא יכולים להשתמש ב-Secure Boot עדיין.
- **עדיין ב-Limine עם דיסק MBR?** לפני ש-Omarchy תוכל לעבור ל-systemd-boot עבור Secure Boot, הדיסק שמחזיק את מחיצת מערכת ה-EFI שלך חייב להשתמש ב-GPT. המעבר עוצר לפני ביצוע שינויים אם הוא מוצא MBR (`dos`).
- **איזה בוטלואדר?** הרץ `omarchy boot backend`. אם הוא אומר `limine`, אתה חייב להשתמש בתפריט במקום השלבים למטה, כי הוא קודם מעביר את המחשב שלך ל-systemd-boot, הבוטלואדר ש-Secure Boot צריך. זה לוקח שני אתחולים מחדש ואי אפשר לבטל זאת. המעבר מוחק את תמונות המצב הישנות שלך, ו-Windows עלול ליפול מתפריט האתחול, לכן ודא שתפריט האתחול עצמו של המחשב שלך יכול להתחיל את Windows לפני שתתחיל.

### הפעלת Secure Boot

1. בדוק אם המחשב שלך מוכן.

   ```bash
   sudo omarchy boot secure --check
   ```

   אם הוא לא מדפיס כלום, אתה מוכן. אם הוא מדווח על בעיה, תקן אותה (ראה [פתרון בעיות](#troubleshooting)) והרץ שוב את הבדיקה.

2. אם כבר הגדרת את Omarchy Secure Boot ושמרת את המפתחות שלו, או שאתה מנהל את המפתחות שלך עם `sbctl`, דלג לשלב 3. אם אתה נשען על מפתחות Secure Boot מותאמים אישית אחרים, עצור כאן ובדוק עם מי שמנהל את אותם מפתחות. שינויים יכול לעצור מערכת הפעלה אחרת מלעלות. אחרת, אתחל להגדרות UEFI שלך עם `systemctl reboot --firmware-setup` ופעל לפי השלבים עבור הקושחה שלך למטה כדי להיכנס ל-Setup Mode. שמור את השינויים הסופיים שלך ואתחל את Omarchy.

3. בחזרה ב-Omarchy, רשום את מפתחות Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   ב-Snapdragon X2 HP OmniBook Ultra 14, אתחל ישירות להגדרות UEFI עם `systemctl reboot --firmware-setup` והגדר את **Secure Boot** ל-**Enabled** לפני אתחול Omarchy. באתחול הראשון מיד אחרי **Clear All Secure Boot Keys**, קושחת HP יכולה למחוק מפתחות חדשים שנרשמו פעם אחת (גם בכניסה ישירות ל-UEFI); אם UEFI עדיין מראה **Platform Key: Not Enrolled**, צא בלי לשמור, רשום שוב פעם נוספת, אחר כך הפעל את **Secure Boot** ב-UEFI. בדגמים אחרים, אתחל כרגיל.

4. רוב המחשבים מפעילים את Secure Boot בעצמם אחרי זה. אם שלך לא, הפעל אותו בהגדרות UEFI שלך. בלוחות ASUS, הגדר גם את **OS Type** ל-**Windows UEFI Mode**.

   בלוחות MSI, אם בהגדרות UEFI שלך יש אפשרות **Secure Boot Preset**, ודא שהיא מוגדרת ל-**Maximum Security**, גם אם Secure Boot הופעל אוטומטית. עשה זאת לפני שתמשיך את BitLocker אם השהית אותו. הגדרת **Hardware/OS Compatibility** הקבועה מראש יכולה לאפשר רכיבי אתחול שנכשלים בבדיקות חתימה.

5. בדוק שזה עובד. כל שורה צריכה להגיד `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. אם השהית את BitLocker, אתחל ל-Windows ו-[הפעל אותו שוב](#windows-and-bitlocker).

### ניקוי מפתחות Secure Boot

השתמש בשלבים עבור הקושחה שלך כדי להיכנס ל-Setup Mode. במותגים אחרים, בחר את האפשרות שמנקה את **כל** מפתחות Secure Boot. בחר **Restore Factory Keys** רק כאשר אותם שלבים דורשים זאת. הימנע מ-**Reset All Keys** ומ-**Reset BIOS Defaults**. שמות התפריטים משתנים בין דגמים, לכן בדוק את מדריך המחשב שלך אם אתה לא מוצא את האפשרות.

| מותג | היכן למצוא זאת |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: הפעל את **Custom Mode**, אחר כך **Delete All Keys**. השאר את Custom Mode פעיל. בדגמים עם תפריט _Security_ של InsydeH2O (כגון XPS 13 DX13260), הגדר את **Secure Boot** ל-**Enabled**, את **Select Secure Mode** ל-**Audit Mode**, אחר כך תחת _Expert Key Management_ הפעל את **Custom Mode** והגדר את **Delete all Keys** ל-**YES**; קבל כל קוד אישור שמוצג בעת האתחול מחדש. ראה [פתרון בעיות](#troubleshooting). אם המסך נשאר שחור בהפעלה אחר כך במחשב שולחני עם כרטיס גרפי, חבר את הצג ללוח האם במקום זאת. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. בכמה דגמים, **Reset to Setup Mode** לא מנקה את כולם. |
| **ASUS** | _Boot > Secure Boot_: הגדר את **Secure Boot Mode** ל-**Custom**, אחר כך _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: הגדר את **Secure Boot Mode** ל-**Custom**, כבה את **Provision Factory Default Keys**, אחר כך _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: הגדר את **Secure Boot Mode** ל-**Custom**, אחר כך _Key Management > Reset to Setup Mode_. ענה לא אם הוא מציע **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: הגדר את **Secure Boot Mode** ל-**Custom**, אחר כך _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (או _Boot Options_ ב-OmniBook): **Clear All Secure Boot Keys**, אחר כך אשר כאשר אתה מאתחל מחדש. |
| **Framework** | _Security > Secure Boot > PK Options_: מחק רק את **Platform Key (PK)**. השאר את **Enforce Secure Boot** כפי שהוא בזמן מחיקת ה-PK. הימנע מ-**Erase all Secure Boot Settings**, שיכול להסתיר את מצב Secure Boot מ-Linux בקושחה מושפעת. אם כבר מחקת את המפתחות, כבה את **Enforce Secure Boot**, בחר **Restore Secure Boot to Factory Settings**, אחר כך שמור ואתחל את Omarchy פעם אחת. חזור לקושחה כדי למחוק את ה-PK והשאר את **Enforce Secure Boot** כבוי עד ש-Omarchy תרשום את המפתחות שלה. אחרי הרישום והאתחול מחדש, הפעל שוב את **Enforce Secure Boot** ב-UEFI אם Secure Boot נשאר כבוי. |

### Windows ו-BitLocker

BitLocker הוא הצפנת הדיסק של Windows, והוא יכול לדרוש את מפתח השחזור שלו כאשר הגדרת האתחול משתנה. לכן אם אתה גם משתמש ב-Windows עם BitLocker, השהה אותו בזמן שאתה מגדיר את Secure Boot. (השהיה מספיקה כאן. התקנת Omarchy לצד Windows שונה: בשביל זה, BitLocker חייב להיות [כבוי לחלוטין](04-dual-boot-install.md#bitlocker).)

קודם, שמור את מפתח השחזור בן 48 הספרות שלך במקום אחר מלבד המחשב הזה. אחר כך, לפני שתשנה הגדרות UEFI כלשהן, פתח מסוף כמנהל ב-Windows והרץ:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

כאשר אתה מוכן להפעיל שוב את BitLocker, התחל את Windows מתפריט האתחול עצמו של המחשב שלך והרץ זאת במסוף מנהל.

```powershell
manage-bde -protectors -enable C:
```

### כיבוי Secure Boot

1. אם אתה משתמש ב-Windows עם BitLocker, [השהה אותו](#windows-and-bitlocker) קודם.
2. אתחל להגדרות UEFI שלך עם `systemctl reboot --firmware-setup` והגדר את **Secure Boot** ל-**Disabled**.
3. בחזרה ב-Omarchy, הרץ:

   ```bash
   sudo omarchy boot secure disable
   ```

4. אם השהית את BitLocker, אתחל ל-Windows ו-[הפעל אותו שוב](#windows-and-bitlocker).

### פתרון בעיות

| בעיה | תיקון |
|---|---|
| הבדיקה מזכירה מודולי DKMS | מודולי DKMS הם מנהלי התקנים שהמחשב שלך בנה בעצמו, ו-Secure Boot לא יכול לטעון אותם. הסר את חבילת `-dkms` שהוא מזכיר ואת התיקייה שנשארה שלה ב-`/var/lib/dkms`, או החלף אותה בגרסה החתומה של Omarchy, כגון `linux-omarchy-nvidia-open` עבור `nvidia-open-dkms`. עבור בקרי Xbox, הרץ `omarchy install gaming xbox-controllers`. מנהלי התקנים חתומים צריכים ש-`linux-omarchy` תהיה הליבה היחידה שלך, ולא תיעצר מעדכונים. |
| TPM 2.0 חסר | הפעל את **TPM 2.0** (Intel PTT או AMD fTPM) בהגדרות UEFI שלך. אם יש הגדרת בנק PCR, בחר **SHA-256**. |
| IOMMU לא זמין | הפעל את **Intel VT-d** או **AMD-Vi** בהגדרות UEFI שלך. |
| `iommu.passthrough=0 missing or overridden` | הרץ `sudo omarchy boot rebuild` ואתחל מחדש. |
| שגיאת מפתח `immutable` במהלך הרישום | מפתח קושחה קיים עלול לחסום את הרישום. אם אתה מגדיר עם מפתחות חדשים, פעל לפי [ההוראות עבור הקושחה שלך](#clearing-secure-boot-keys) כדי להיכנס ל-Setup Mode. |
| ההגדרה ממשיכה לבקש ממך לנקות את המפתחות, או שה-UEFI מציע רק **Audit Mode** | בקושחת Dell מושפעת, נקה את כל מפתחות Secure Boot ובחר **Audit Mode** ב-UEFI. בקושחת XPS 13 DX13260 InsydeH2O (לשונית _Security_), הגדר את **Secure Boot** ל-**Enabled**, את **Select Secure Mode** ל-**Audit Mode**, אחר כך תחת _Expert Key Management_ הגדר את **Custom Mode** ל-**Enabled** ואת **Delete all Keys** ל-**YES**, וקבל את קוד האישור שמוצג בעת האתחול מחדש. אכיפת Secure Boot נשארת כבויה בזמן שהקושחה ב-Audit Mode. אתחל את Omarchy ופתח את _Setup > Security > Secure Boot_. בחר **Re-enroll Secure Boot keys** אם מוצע, אחר כך אשר **Enable Secure Boot now?** ופעל לפי הוראות האתחול מחדש של האשף. |
| `SecureBoot=0` אחרי אתחול מחדש | הפעל את **Secure Boot** בהגדרות UEFI שלך. בלוחות ASUS, הגדר גם את **OS Type** ל-**Windows UEFI Mode**. |
| שגיאת `extra signature` | כלי אחר, כגון `sbctl sign`, חתם מחדש על קובצי האתחול של Omarchy. הרץ `sudo omarchy boot secure status` והשתמש ב-`sudo sbctl remove-file <path>` עבור כל נתיב שרשום בשורת `sbctl tracking`. אם השגיאה מזכירה את הליבה, התקן אותה מחדש עם `sudo pacman -S linux-omarchy`. אם היא מזכירה את הטוען, הרץ `sudo pacman -S systemd-boot-omarchy-signed`. אחר כך הרץ `sudo omarchy boot rebuild`. אל תשתמש ב-`sbctl sign` על הקבצים של Omarchy. |
| איפוס למפעל או שחזור תמונת מצב מסרב לרוץ | [כבה את Secure Boot](#turn-off-secure-boot) קודם. |
