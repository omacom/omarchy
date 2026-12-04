# גיימינג

Omarchy לא נועדה רק ל-_pRoDUcTiVItY_, היא נועדה גם לכיף, ומה יותר כיף מגיימינג? Omarchy מגיעה עם חבילה שלמה של אפשרויות גיימינג — Steam ו-RetroArch למשחקים מקוריים ורטרו, Epic Games Launcher, Battle.net, Lutris ו-Heroic לחנויות שאינן Steam, Moonlight להזרמה ממחשב, Xbox Cloud Gaming + NVIDIA GeForce NOW לגיימינג בענן, ועוד Minecraft שתמיד איתנו.

בזכות העבודה המדהימה של Valve על [שכבת התאימות Proton](https://en.wikipedia.org/wiki/Proton_(software)), יש כיום עשרות אלפי משחקים מודרניים שניתן לשחק בהם ב-Linux. אה, וידעתם ש-[Steam Deck](https://store.steampowered.com/steamdeck/) מריץ בעצם Arch!

כל מתקיני הגיימינג נמצאים תחת _התקנה > גיימינג_ בתפריט Omarchy (`Super + Space`). אם תרצו אי פעם לבטל אחד מהם, השתמשו ב-_הסרה > גיימינג_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris ו-Heroic מוצעים במחשבי x86 בלבד.

כאשר משחק נמצא במוקד, סמן העכבר זז מהדרך: הוא נעלם אחרי כמה שניות בלי תזוזה, וחוזר כשמזיזים את העכבר. נוח כשמשחקים עם בקר.

## Steam

התקינו את [Steam](https://store.steampowered.com/) על ידי בחירת _התקנה > גיימינג > Steam_ מתפריט Omarchy (`Super + Space`).

לאחר ההתקנה, תוכלו להפעיל את Steam באמצעות `Super + Space`.

שימו לב ש-Steam עשוי להימשך 10-20 שניות עד שיעלה, והוא לא יספק שום חיווי חזותי על כך שהוא נטען.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

התקינו את [Epic Games Launcher](https://launcher.epicgames.com/) על ידי בחירת _התקנה > גיימינג > Epic Games_ מתפריט Omarchy (`Super + Space`).

### Fortnite

Fortnite רץ על Omarchy בגרסת הבטא של Epic ל-Linux, במחשבי Intel ו-AMD עם Secure Boot מוגדר:

1. הגדירו [Secure Boot](48-security.md#secure-boot).
2. התקינו את Epic Games Launcher, התחברו, והתקינו את Fortnite.
3. הפעילו את Fortnite ופעלו לפי הנחיות Easy Anti-Cheat שיופיעו.

טורנירים עדיין אינם זמינים בגרסת הבטא ל-Linux. ראו את [שאלות נפוצות על גרסת הבטא ל-Linux של Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

התקינו את [RetroArch](https://www.retroarch.com/) על ידי בחירת _התקנה > גיימינג > RetroArch_ מתפריט Omarchy (`Super + Space`). הוא מגיע עם הסט המלא של ליבות libretro, כך שכל המערכות הקלאסיות מכוסות.

RetroArch מוגדר מראש במלואו עם שיידר CRT Royale היפה למראה רטרו מושלם. התפריט שלו הוא שקיעה באמנות פיקסלים מעל רשת ניאון, מצוירת בצבעי ערכת הנושא הנוכחית שלכם, עם תמונות קופסה לצד כל משחק לאחר שסרקתם את ה-ROMs שלכם. החליפו ערכת נושא והתפריט יתאים את עצמו בפעם הבאה שתפעילו את RetroArch.

כדי להתחיל:

1. שימו את קבצי ה-BIOS שלכם ב-`~/Games/bios` ואת ה-ROMs שלכם ב-`~/Games/roms`.
2. הפעילו את RetroArch עם `Super + Space` והקלדת `retro`.
3. סרקו את תיקיית `~/Games/roms` ואתם מוכנים לשחק.

תוכלו גם לתת למשחק אהוב כניסה משלו במשגר היישומים עם _התקנה > גיימינג > RetroArch Game Launcher_, שמאפשר לכם לבחור ליבה ו-ROM, ולקפוץ ישירות לתוך המשחק מ-`Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

התקינו את יישום הרשת Xbox Cloud Gaming על ידי בחירת _התקנה > גיימינג > Xbox Cloud Gaming_ מתפריט Omarchy (`Super + Space`). זהו "רק" יישום רשת לשירות, אבל הוא עולה מהר ורץ נהדר ב-1080p.

במקומות שבהם השירות זמין, Fortnite מוזרם בחינם עם חשבון Microsoft, ומנויי Game Pass עם משחק בענן פותחים את שאר הקטלוג.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

התקינו את שירות הגיימינג בענן [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) על ידי בחירת _התקנה > גיימינג > NVIDIA GeForce NOW_ מתפריט Omarchy (`Super + Space`). עוד דרך נהדרת לשחק בכותרים שאינם זמינים באופן מקורי ב-Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

התקינו את Minecraft על ידי בחירת _התקנה > גיימינג > Minecraft_ מתפריט Omarchy (`Super + Space`).

כמו Steam, שימו לב שייתכן שייקח זמן לאחר ההתחברות או ההפעלה עד שהמסך הבא יופיע, ולא תקבלו שום חיווי בזמן ההמתנה.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

בקרי Xbox פשוט עובדים. חברו אחד בכבל USB, או צמדו אותו באמצעות Bluetooth (`Super + Ctrl + B`).

אם בקר אלחוטי ממשיך להבהב לאחר הצימוד, הריצו את _התקנה > גיימינג > Xbox Controllers_ מתפריט Omarchy (`Super + Space`) אם הוא נמצא שם, אחר כך שכחו את הבקר וצמדו אותו שוב. ייתכן שגם מכשירי Bluetooth אחרים יצטרכו צימוד מחדש.

אם התקנתם ליבה אחרת או מנעתם מליבת Omarchy להתעדכן, _התקנה > גיימינג > Xbox Controllers_ מוסיף תמיכת Bluetooth לשימוש כאשר Secure Boot כבוי. כדי לעבור לדרייבר החתום, חזרו לליבת Omarchy בלבד, אפשרו לה להתעדכן, ואז הריצו את `omarchy install gaming xbox-controllers`.

## Moonlight (הזרמת משחקים ממחשב)

התקינו את [לקוח Moonlight](https://github.com/moonlight-stream/moonlight-qt) על ידי בחירת _התקנה > גיימינג > Moonlight_ מתפריט Omarchy (`Super + Space`), ותוכלו להזרים משחקים ממחשב Windows שמריץ את [Sunshine](https://app.lizardbyte.dev/Sunshine/).

אם שני המחשבים מחוברים בחיבור קווי, הזרם מרגיש מקומי. הגדירו רזולוציה מקורית, 120Hz וקצב סיביות מרבי, ותוכלו לשחק במשחקים ל-Windows בלבד כמו Valorant או Call of Duty משולחן העבודה של Omarchy שלכם.

תוכלו גם להפוך מחשב Omarchy למארח על ידי הרצת `omarchy install service sunshine`, שמתקין את Sunshine ופותח את פורטי ההזרמה של Moonlight עבור ה-LAN וה-Tailscale שלכם.

## Battle.net

התקינו את [Battle.net](https://eu.shop.battle.net/en-us) על ידי בחירת _התקנה > גיימינג > Battle.net_ מתפריט Omarchy (`Super + Space`). זה נותן לכם כותרים כמו Diablo, Starcraft ו-World of Warcraft כהתקנה עצמאית שרצה תחת GE-Proton — בלי צורך ב-Steam, Lutris או Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (משחקי Windows)

התקינו את [Lutris](https://lutris.net/) על ידי בחירת _התקנה > גיימינג > Lutris_ מתפריט Omarchy (`Super + Space`). Lutris היא הדרך לשחק במשחקי Windows מחנויות כמו EA ו-Ubisoft Connect שאין להן מתקין משלהן למעלה.

ההתקנה קצת מקרטעת ונראית לפעמים כאילו כלום לא קורה — פשוט היו סבלניים, זה עובד ברקע.

## Heroic Launcher

התקינו את [Heroic Launcher](https://heroicgameslauncher.com/) על ידי בחירת _התקנה > גיימינג > Heroic Launcher_ מתפריט Omarchy (`Super + Space`). Heroic הוא משגר בקוד פתוח למשחקים מ-GOG ומ-Amazon Prime Gaming, והוא יכול להריץ גם את ספריית Epic Games שלכם.

כמו Lutris, הוא יכול להרגיש איטי ומקרטע בזמן התקנת משחקים. תנו לו זמן.
