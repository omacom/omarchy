# חומרה נתמכת ומכונות וירטואליות

על PC עם מעבד Intel או AMD, מתקינים את Omarchy עם ה-ISO של x86 כפי שמתואר ב[התקנת Omarchy](02-getting-started.md). הפרק הזה מכסה את כל השאר: מכונות ה-ARM וה-Mac שבהן Omarchy תומכת, איך לנסות אותה במכונה וירטואלית, והפרויקטים של הקהילה שלוקחים אותה הלאה.

## מכונות נתמכות

| מכונה | איך מתקינים | הערות |
| --- | --- | --- |
| מחשבי Mac עם Apple Silicon (M1, M2, M3, ו-MacBook Neo) | מתוך macOS, לצד macOS | ראו [Omarchy עבור Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| מחשבי Mac עם Intel | ISO של x86 | מחליף את macOS. ראו [מחשבי Mac עם Intel](05-mac-support.md#intel-macs) |
| מחשבים ניידים עם NVIDIA RTX Spark | ISO של ARM | ראו [למטה](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO של ARM | ראו [למטה](#nvidia-dgx-spark) |
| מחשבים ניידים עם Snapdragon | ISO של Snapdragon | ראו [למטה](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO של ARM | Bluetooth ותצוגות עד 1440p |

### מחשבים ניידים עם NVIDIA RTX Spark

ה-ASUS ProArt P14 וה-Dell XPS 16 Creator Edition נתמכים במלואם. מתקינים עם ה-ISO של ARM, כפי שמתואר ב[התקנת Omarchy](02-getting-started.md).

קודם עדכנו את קושחת המחשב הנייד: בקושחה שלפני ההפצה ה-GPU של NVIDIA לא יכול להתחיל, ושולחן העבודה מצויר על ידי המעבד במקום זאת.

### NVIDIA DGX Spark

ה-DGX Spark מריץ את שולחן העבודה המלא של Omarchy, כך שהוא יכול להיות המחשב היומיומי שלכם וגם קופסה ל[מודלים מקומיים](32-ai.md#local-models). מתקינים עם ה-ISO של ARM. מצבי השהיה ושינה עמוקה כבויים במכונה הזאת, ראו [חשמל, שינה ושינה עמוקה](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### מחשבים ניידים עם Snapdragon

מתקינים עם ה-ISO של Snapdragon. Omarchy מתקינה את קושחת הקול, הסוללה והגרפיקה עבור הדגם שלכם, כך שזה עובד גם על מכונה שמעולם לא הותקנה עליה Windows.

בחירות הדגל הן **ASUS Zenbook A14** ו-**Zenbook A16**, עם **Lenovo Yoga Slim 7x** ממש מאחוריהן. כל הדגמים המאומתים:

| דור | דגמים |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) ו-Zenbook A16; HP OmniBook Ultra 14 ו-OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7 ו-Yoga Slim 7 (14Q8Y11); Microsoft Surface Laptop 8 (13.8" ו-15") ו-Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 ו-S 16, ו-ProArt PZ13; Dell XPS 13 9345 (כולל Googlebook) ו-Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 ו-OmniBook 3; Lenovo Yoga Slim 7x, ThinkPad T14s Gen 6, IdeaPad Slim 5x ו-IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" ו-15"), Surface Pro 11 ו-Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" ו-16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

ראו [Are We ARM Yet?](https://arewearmyet.com/) למידע נוסף.

### Raspberry Pi 4

ה-Raspberry Pi 4 Model B מריץ את Omarchy מה-ISO של ARM, עם Bluetooth ותצוגות עד 1440p.

## מכונות וירטואליות

מכונה וירטואלית (VM) מאפשרת לכם לנסות את Omarchy בתוך מערכת ההפעלה שכבר רצה אצלכם, בלי להתקין שום דבר על הדיסק.

| איפה | איך |
| --- | --- |
| Mac עם Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) מריץ את Omarchy במכונה וירטואלית על כל Mac עם Apple Silicon ועם macOS 15 או חדש יותר, בלי שום דבר לחלק למחיצות או להתקין לצד macOS |
| VirtualBox | [אפשר להריץ את Omarchy גם בתוך זה](https://github.com/omacom/omarchy/discussions/176), אבל הביצועים כנראה לא יהיו נהדרים |
| VMware Workstation על Windows 11 | [Omarchy כבר הותקנה גם בתוך זה](https://github.com/omacom/omarchy/discussions/572) |

אפשר גם לנסות את Omarchy על PC אמיתי בלי להתקין אותה: לחצו על `Space` במסך הפתיחה של תוכנית ההתקנה, כפי שמתואר ב[התקנת Omarchy](02-getting-started.md).

## פרויקטים של הקהילה

אלה נוצרו על ידי חברי הקהילה, לא על ידי Omarchy עצמה.

### Steam Deck

ה-Steam Deck רץ על Arch, וזה אומר שאפשר להריץ את Omarchy על ה-Steam Deck שלכם. ל-Altynbek Orumbayev יש [סקריפט התקנה מלא והסבר איך לעשות זאת](https://github.com/aorumbayev/deckarchy). כמה מגניב זה!

### NixOS

Omarchy היא באמת Arch + Hyprland, אבל Henry Sipp [העביר את תמצית ההגדרה ל-NixOS](https://github.com/henrysipp/omarchy-nix). אז אם כבר נשאבתם לגמרי ל-Nix, הנה נקודת התחלה טובה. היא עשויה להישאר מעודכנת עם השינויים האחרונים של Omarchy וגם עשויה שלא, אבל היא די מגניבה בכל זאת!

## משהו אחר!

אם אתם מנסים להריץ את Omarchy על תצורה שלא מכוסה כאן, הצטרפו לערוץ #omarchy-on-other ב[Discord של הקהילה](https://discord.gg/tXFUdasqhY).
