# משחקים

Omarchy היא לא רק בשביל _פרודוקטיביות_, היא גם בשביל ליהנות, ומה יותר כיף ממשחקים? Omarchy מגיעה עם חבילה שלמה של אפשרויות משחק — Steam ו-RetroArch למשחק מקורי ורטרו, Epic Games Launcher, Battle.net, Lutris ו-Heroic לחנויות שאינן Steam, Moonlight להזרמה ממחשב PC, Xbox Cloud Gaming + NVIDIA GeForce NOW לענן, ועוד Minecraft שתמיד איתנו.

בזכות העבודה המדהימה של Valve על [שכבת התאימות Proton](https://en.wikipedia.org/wiki/Proton_(software)), יש עכשיו עשרות אלפי משחקים מודרניים שאפשר לשחק בהם ב-Linux. אה, וידעתם ש-[Steam Deck](https://store.steampowered.com/steamdeck/) בעצם מריץ Arch!

כל מתקיני המשחקים נמצאים תחת _התקנה > משחקים_ בתפריט Omarchy (`Super + Space`). אם תרצו אי פעם לבטל אחת מההתקנות, השתמשו ב-_הסרה > משחקים_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris ו-Heroic מוצעים במחשבי x86 בלבד.

כשמשחק נמצא במוקד, סמן העכבר זז הצידה: הוא נעלם אחרי כמה שניות בלי תזוזה, וחוזר כשמזיזים את העכבר. נוח כשמשחקים עם בקר.

## Steam

התקינו את [Steam](https://store.steampowered.com/) על ידי בחירת _התקנה > משחקים > Steam_ בתפריט Omarchy (`Super + Space`).

אחרי ההתקנה, תוכלו להפעיל את Steam עם `Super + Space`.

שימו לב שיכול לקחת ל-Steam בין 10-20 שניות להיפתח, והוא לא ייתן שום חיווי חזותי על כך שהוא נטען.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

התקינו את [Epic Games Launcher](https://launcher.epicgames.com/) על ידי בחירת _התקנה > משחקים > Epic Games_ בתפריט Omarchy (`Super + Space`). זהו המפעיל המקורי של Epic ל-Linux, עדיין בתצוגה מקדימה, והוא מגדיר את Proton בעצמו בפעם הראשונה שמשחק Windows צריך אותו. משחקים שמסתמכים על מנגנון נגד צ'יטים, כמו Fortnite, עדיין לא רצים ב-Linux.

## RetroArch

התקינו את [RetroArch](https://www.retroarch.com/) על ידי בחירת _התקנה > משחקים > RetroArch_ בתפריט Omarchy (`Super + Space`). הוא מגיע עם הסט המלא של ליבות libretro, כך שכל המערכות הקלאסיות מכוסות.

RetroArch מוגדר מראש במלואו עם שיידר CRT Royale היפהפה, בשביל מראה הרטרו המושלם הזה.

כדי להתחיל:

1. שימו את קבצי ה-BIOS שלכם בתוך `~/Games/bios` ואת ה-ROMs שלכם בתוך `~/Games/roms`.
2. הפעילו את RetroArch עם `Super + Space` והקלדת `retro`.
3. סרקו את תיקיית `~/Games/roms` ואתם מוכנים לשחק.

תוכלו גם לתת למשחק אהוב כניסה משלו במפעיל האפליקציות עם _התקנה > משחקים > RetroArch Game Launcher_, שמאפשר לכם לבחור ליבה ו-ROM, ולקפוץ ישירות לתוך המשחק מ-`Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

התקינו את אפליקציית האינטרנט Xbox Cloud Gaming על ידי בחירת _התקנה > משחקים > Xbox Cloud Gaming_ בתפריט Omarchy (`Super + Space`). זו "רק" אפליקציית אינטרנט לשירות, אבל היא נפתחת מהר ורצה נהדר ב-1080p.

אם כבר יש לכם Xbox Game Pass, זו דרך מוצקה לשחק ב-Fortnite ובכותרים אחרים שאי אפשר להריץ באופן מקורי ב-Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

התקינו את שירות המשחקים בענן [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) על ידי בחירת _התקנה > משחקים > NVIDIA GeForce NOW_ בתפריט Omarchy (`Super + Space`). עוד דרך נהדרת לשחק בכותרים שאינם זמינים באופן מקורי ב-Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

התקינו את Minecraft על ידי בחירת _התקנה > משחקים > Minecraft_ בתפריט Omarchy (`Super + Space`).

כמו עם Steam, שימו לב שיכול לקחת זמן אחרי ההתחברות או ההפעלה עד שהמסך הבא מופיע, ולא תקבלו שום חיווי בזמן שאתם מחכים.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## בקרי Xbox

התקינו תמיכה בבקרי Xbox ב-Bluetooth על ידי בחירת _התקנה > משחקים > Xbox Controllers_ בתפריט Omarchy (`Super + Space`). חברו את הבקרים באמצעות Bluetooth (`Super + Ctrl + B`) והם יעבדו בכל המשחקים שלכם. אתם לא צריכים את זה אם אתם פשוט מחברים את הבקר שלכם בחיבור קווי עם כבל USB-C.

## Moonlight (הזרמת משחקים ממחשב PC)

התקינו את [לקוח Moonlight](https://github.com/moonlight-stream/moonlight-qt) על ידי בחירת _התקנה > משחקים > Moonlight_ בתפריט Omarchy (`Super + Space`), ותוכלו להזרים משחקים ממחשב Windows שמריץ את [Sunshine](https://app.lizardbyte.dev/Sunshine/).

אם גם מחשב Omarchy שלכם וגם מחשב המשחקים המרוחק מחוברים בחיבור קווי, החוויה בלתי ניתנת להבחנה ממשחק מקומי. העלו את הרזולוציה לרזולוציה המקורית, הגדירו את קצב הרענון ל-120Hz, והעלו את קצב הסיביות למקסימום — זו הדרך הטובה ביותר לשחק ביורים תחרותיים כמו Fortnite ב-Linux.

תוכלו גם להפוך מחשב Omarchy למארח על ידי הרצת `omarchy install service sunshine`, שמתקין את Sunshine ופותח את פורטי ההזרמה של Moonlight עבור ה-LAN ו-Tailscale שלכם.

## Battle.net

התקינו את [Battle.net](https://eu.shop.battle.net/en-us) על ידי בחירת _התקנה > משחקים > Battle.net_ בתפריט Omarchy (`Super + Space`). זה נותן לכם כותרים כמו Diablo, Starcraft ו-World of Warcraft כהתקנה עצמאית שרצה תחת GE-Proton — בלי צורך ב-Steam, Lutris או Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (משחקי Windows)

התקינו את [Lutris](https://lutris.net/) על ידי בחירת _התקנה > משחקים > Lutris_ בתפריט Omarchy (`Super + Space`). Lutris היא הדרך לשחק במשחקי Windows מחנויות כמו EA ו-Ubisoft Connect שאין להן מתקין משלהן למעלה.

ההתקנה קצת מקרטעת ונראית לפעמים כאילו שום דבר לא קורה — פשוט היו סבלניים, היא עובדת ברקע.

## Heroic Launcher

התקינו את [Heroic Launcher](https://heroicgameslauncher.com/) על ידי בחירת _התקנה > משחקים > Heroic Launcher_ בתפריט Omarchy (`Super + Space`). Heroic הוא מפעיל קוד פתוח למשחקים מ-GOG ו-Amazon Prime Gaming, והוא יכול להריץ גם את ספריית Epic Games שלכם.

כמו Lutris, הוא יכול להרגיש איטי ומקרטע בזמן התקנת משחקים. תנו לו זמן.
