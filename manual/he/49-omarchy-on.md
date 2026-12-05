# Omarchy על...

### מחשבי Mac עם Apple Silicon

Omarchy ל-Apple Silicon רץ על מחשבי Mac עם M1,‏ M2 ו-M3 ועל ה-MacBook Neo, ומותקן לצד macOS. ראו [Omarchy ל-Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon) בפרק התמיכה ב-Mac.

### לנסות את Omarchy על Mac

[Try Omarchy](https://github.com/omacom/try-omarchy) מריץ את Omarchy במכונה וירטואלית על כל Mac עם Apple Silicon עם macOS 15 או חדש יותר, בלי שצריך לחלק את הדיסק למחיצות או להתקין שום דבר לצד macOS.

### מחשבים ניידים עם NVIDIA RTX Spark

ה-ASUS ProArt P14 וה-Dell XPS 16 Creator Edition נתמכים באופן מלא. התקינו באמצעות ה-ARM ISO, כמתואר ב[תחילת העבודה](02-getting-started.md). עדכנו קודם את הקושחה של המחשב הנייד: עם קושחת טרום-השקה ה-GPU של NVIDIA לא יכול להתחיל, ושולחן העבודה מצויר על ידי המעבד במקום זאת.

### NVIDIA DGX Spark

ה-DGX Spark מריץ את שולחן העבודה המלא של Omarchy, כך שהוא יכול להיות המחשב היומיומי שלכם וגם מכונה ל[מודלים מקומיים](17-ai.md#local-models). התקינו באמצעות ה-ARM ISO.

### מחשבים ניידים עם Snapdragon

התקינו באמצעות ה-Snapdragon ISO. ה-ASUS Zenbook A14 וה-Zenbook A16 נתמכים הכי טוב, עם ה-Lenovo Yoga Slim 7x ממש מאחוריהם. גם אלה עובדים: ה-ASUS Zenbook 14,‏ Vivobook S 15 ו-S 16, ו-ProArt PZ13; ה-Lenovo IdeaPad Slim 5x וה-IdeaCentre Mini; ה-Microsoft Surface Laptop 7,‏ Surface Laptop 8, ו-Surface Pro 11; ה-HP OmniBook X 14 וה-OmniBook 3; ה-Acer Aspire 16 AI; ה-Samsung Galaxy Book4 Edge 14; וה-Anduril BlueChip. למידע נוסף ראו [Are We ARM Yet?](https://arewearmyet.com/).

Omarchy מתקין את קושחת השמע, הסוללה והגרפיקה עבור הדגם שלכם, כך שהוא עובד אפילו על מכונה שמעולם לא הותקן עליה Windows.

### Raspberry Pi 4

ה-Raspberry Pi 4 Model B מריץ את Omarchy מה-ARM ISO, עם Bluetooth וצגים עד 1440p.

### VirtualBox

VirtualBox הוא מריץ VM פופולרי. [אפשר להריץ את Omarchy גם בתוכו](https://github.com/omacom/omarchy/discussions/176). אבל הביצועים כנראה לא יהיו נהדרים.

### VMware Workstation על Windows 11

עוד מריץ VM פופולרי ל-Windows. [גם בתוכו כבר התקינו והגדירו את Omarchy](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

ה-Steam Deck רץ על Arch, מה שאומר שאפשר להריץ את Omarchy על ה-Steam Deck שלכם. ל-Altynbek Orumbayev יש [סקריפט התקנה מלא והסבר איך לעשות את זה](https://github.com/aorumbayev/deckarchy). כמה מגניב זה!

### NixOS

Omarchy הוא בעצם Arch + Hyprland, אבל Henry Sipp [העביר את תמצית ההתקנה ל-NixOS](https://github.com/henrysipp/omarchy-nix). אז אם כבר בלעתם את גלולת ה-Nix, הנה נקודת התחלה טובה. יכול להיות שהוא יישאר מעודכן עם השינויים האחרונים ב-Omarchy ויכול להיות שלא, אבל זה די מגניב בכל זאת!

### משהו אחר!

אם אתם מנסים להריץ את Omarchy על תצורה שאינה ברירת המחדל, כדאי להצטרף לערוץ #omarchy-on-other ב[Discord הקהילתי שלנו](https://discord.gg/tXFUdasqhY).
