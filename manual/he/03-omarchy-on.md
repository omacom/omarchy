# חומרה נתמכת ומכונות וירטואליות

במחשב PC עם מעבד Intel או AMD, מתקינים את Omarchy עם ה-x86 ISO כמתואר ב-[התקנת Omarchy](02-getting-started.md). פרק זה מכסה את כל השאר: מכונות ה-ARM וה-Mac שבהן Omarchy תומכת, איך לנסות אותה במכונה וירטואלית, ופרויקטי הקהילה שלוקחים אותה הלאה.

## מכונות נתמכות

| מכונה | איך מתקינים | הערות |
| --- | --- | --- |
| מחשבי Mac עם Apple Silicon (M1, M2, M3, וה-MacBook Neo) | מתוך macOS, לצד macOS | ראו [Omarchy for Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| מחשבי Mac עם Intel | x86 ISO | מחליף את macOS. ראו [מחשבי Mac עם Intel](05-mac-support.md#intel-macs) |
| מחשבים ניידים NVIDIA RTX Spark | ARM ISO | ראו [להלן](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | ראו [להלן](#nvidia-dgx-spark) |
| מחשבים ניידים Snapdragon | Snapdragon ISO | ראו [להלן](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth וצגים עד 1440p |

### מחשבים ניידים NVIDIA RTX Spark

ה-ASUS ProArt P14 וה-Dell XPS 16 Creator Edition נתמכים באופן מלא. התקינו עם ה-ARM ISO, כמו ב-[התקנת Omarchy](02-getting-started.md).

עדכנו תחילה את הקושחה של המחשב הנייד: בקושחה שלפני ההפצה ה-NVIDIA GPU לא יכול להתחיל, ושולחן העבודה מצויר על ידי המעבד במקום זאת.

### NVIDIA DGX Spark

ה-DGX Spark מריץ את שולחן העבודה המלא של Omarchy, כך שהוא יכול להיות המחשב היומיומי שלכם וגם מכונה עבור [מודלים מקומיים](32-ai.md#local-models). התקינו עם ה-ARM ISO. השהיה ושינה עמוקה כבויות במכונה זו, ראו [חשמל, שינה ושינה עמוקה](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### מחשבים ניידים Snapdragon

התקינו עם ה-Snapdragon ISO. Omarchy מתקינה את קושחת הקול, הסוללה והגרפיקה עבור הדגם שלכם, כך שהיא עובדת גם על מכונה שמעולם לא הותקן עליה Windows.

הבחירות המובילות הן **ASUS Zenbook A14** ו-**Zenbook A16**, עם **Lenovo Yoga Slim 7x** ממש מאחוריהן. כל הדגמים המאומתים:

| דור | דגמים |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) and Zenbook A16; HP OmniBook Ultra 14 and OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11), and IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" and 15") and Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15, and S 16, and ProArt PZ13; Dell XPS 13 9345 (including Googlebook) and Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5, and OmniBook 3 (14-hz0 and 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x, and IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" and 15"), Surface Pro 11, and Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" and 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

למידע נוסף, ראו [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

ה-Raspberry Pi 4 Model B מריץ את Omarchy מה-ARM ISO, עם Bluetooth וצגים עד 1440p.

## מכונות וירטואליות

מכונה וירטואלית (VM) מאפשרת לכם לנסות את Omarchy בתוך מערכת ההפעלה שאתם כבר מריצים, בלי להתקין שום דבר על הדיסק שלכם.

| היכן | איך |
| --- | --- |
| Mac עם Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) מריץ את Omarchy במכונה וירטואלית על כל Mac עם Apple Silicon עם macOS 15 או חדש יותר, בלי צורך לחלק מחיצות או להתקין דבר לצד macOS |
| VirtualBox | [אפשר להריץ את Omarchy גם בתוך זה](https://github.com/omacom/omarchy/discussions/176), אבל הביצועים כנראה לא יהיו נהדרים |
| VMware Workstation על Windows 11 | [Omarchy הותקנה גם בתוך זה](https://github.com/omacom/omarchy/discussions/572) |

אפשר גם לנסות את Omarchy על מחשב PC אמיתי בלי להתקין אותה: לחצו על `Space` במסך הפתיחה של תוכנית ההתקנה, כמתואר ב-[התקנת Omarchy](02-getting-started.md).

## פרויקטי קהילה

אלה נוצרו על ידי חברי הקהילה, לא על ידי Omarchy עצמה.

### Steam Deck

ה-Steam Deck רץ על Arch, מה שאומר שאפשר להריץ את Omarchy על ה-Steam Deck שלכם. ל-Altynbek Orumbayev יש [סקריפט התקנה מלא והסבר איך לעשות זאת](https://github.com/aorumbayev/deckarchy). כמה מגניב זה!

### NixOS

Omarchy היא באמת Arch + Hyprland, אבל Henry Sipp [הסב את תמצית ההתקנה ל-NixOS](https://github.com/henrysipp/omarchy-nix). אז אם כבר נשאבתם ל-nix, הנה נקודת התחלה טובה. היא עשויה להישאר מעודכנת עם השינויים האחרונים של Omarchy ועשויה לא, אבל היא די מגניבה בכל זאת!

## משהו אחר!

אם אתם מנסים להפעיל את Omarchy על תצורה שלא מכוסה כאן, הצטרפו לערוץ #omarchy-on-other ב-[Discord של הקהילה](https://discord.gg/tXFUdasqhY).
