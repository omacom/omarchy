# חומרה נתמכת ומכונות וירטואליות

במחשב PC עם מעבד Intel או AMD, מתקינים את Omarchy עם ה-ISO של x86 כמתואר ב[התקנת Omarchy](02-getting-started.md). הפרק הזה מכסה את כל השאר: מכונות ה-ARM וה-Mac שבהן Omarchy תומכת, ואיך לנסות אותה במכונה וירטואלית.

## מכונות נתמכות

| מכונה | איך מתקינים | הערות |
| --- | --- | --- |
| Mac עם Apple Silicon (M1, M2, M3, וגם ה-MacBook Neo) | מתוך macOS, לצד macOS | ראו [Omarchy עבור Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Mac עם Intel | ISO של x86 | מחליף את macOS. ראו [Mac עם Intel](05-mac-support.md#intel-macs) |
| מחשבים ניידים עם NVIDIA RTX Spark | ISO של ARM | ראו [להלן](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO של ARM | ראו [להלן](#nvidia-dgx-spark) |
| מחשבים ניידים עם Snapdragon | ISO של Snapdragon | ראו [להלן](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO של ARM | Bluetooth וצגים עד 1440p |

### מחשבים ניידים עם NVIDIA RTX Spark

ה-ASUS ProArt P14 וה-Dell XPS 16 Creator Edition נתמכים באופן מלא. מתקינים עם ה-ISO של ARM, כמו ב[התקנת Omarchy](02-getting-started.md). אנחנו עובדים על זה שגם מכונות ה-RTX Spark של MSI, Lenovo ו-HP יאושרו בקרוב.

קודם עדכנו את הקושחה של המחשב הנייד: בקושחת pre-release ה-GPU של NVIDIA לא יכול להתחיל, ושולחן העבודה מצויר על ידי המעבד במקום זאת.

### NVIDIA DGX Spark

ה-DGX Spark מריץ את שולחן העבודה המלא של Omarchy, כך שהוא יכול להיות המחשב היומיומי שלכם וגם קופסה עבור [מודלים מקומיים](32-ai.md#local-models). מתקינים עם ה-ISO של ARM. Suspend ו-hibernation כבויים במכונה הזאת, ראו [חשמל, שינה ותרדמת](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### מחשבים ניידים עם Snapdragon

מתקינים עם ה-ISO של Snapdragon. Omarchy מתקינה את קושחת הקול, הסוללה והגרפיקה עבור הדגם שלכם, כך שזה עובד גם במכונה שמעולם לא היה בה Windows.

הבחירות המובילות הן **ASUS Zenbook A14** ו-**Zenbook A16**, וגם **Lenovo Yoga Slim 7x**. כל הדגמים המאומתים:

| דור | דגמים |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) ו-Zenbook A16; HP OmniBook Ultra 14 ו-OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11), ו-IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" ו-15") ו-Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15, ו-S 16, ו-ProArt PZ13; Dell XPS 13 9345 (כולל Googlebook) ו-Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5, ו-OmniBook 3 (14-hz0 ו-16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x, ו-IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" ו-15"), Surface Pro 11, ו-Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" ו-16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

למידע נוסף ראו [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

ה-Raspberry Pi 4 Model B מריץ את Omarchy מה-ISO של ARM, עם Bluetooth וצגים עד 1440p.

## מכונות וירטואליות

מכונה וירטואלית (VM) מאפשרת לכם לנסות את Omarchy בתוך מערכת ההפעלה שאתם כבר מריצים, בלי להתקין שום דבר בדיסק שלכם.

| איפה | איך |
| --- | --- |
| Mac עם Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) מריץ את Omarchy במכונה וירטואלית בכל Mac עם Apple Silicon עם macOS 15 או חדש יותר, בלי שום צורך לחלק מחיצות או להתקין לצד macOS |
| VirtualBox | [אפשר להריץ את Omarchy גם בתוך זה](https://github.com/omacom/omarchy/discussions/176), אבל הביצועים כנראה לא יהיו נהדרים |
| VMware Workstation ב-Windows 11 | [גם בתוך זה כבר התקינו את Omarchy](https://github.com/omacom/omarchy/discussions/572) |

כבר ב-Omarchy? Omamox מריץ עוד מכונות Omarchy בתוכו, וזה שימושי כדי לנסות משהו או לתת ל-agent מחשב משלו. מתקינים אותו עם `omarchy pkg add omamox`, ואז מריצים `omarchy vm open`.

אפשר גם לנסות את Omarchy במחשב PC אמיתי בלי להתקין אותה: לוחצים על `Space` במסך הפתיחה של תוכנית ההתקנה, כמתואר ב[התקנת Omarchy](02-getting-started.md).

## משהו אחר!

אם אתם מנסים להריץ את Omarchy בתצורה שלא מכוסה כאן, הצטרפו לערוץ #omarchy-on-other ב[Discord של הקהילה](https://discord.gg/tXFUdasqhY).
