# גיימינג

Omarchy היא לא רק בשביל _פרודוקטיביות_, היא גם בשביל לעשות כיף, ומה יותר כיף מגיימינג? Omarchy מגיעה עם חבילה שלמה של אפשרויות גיימינג — Steam ו-RetroArch למשחק נייטיב ורטרו, ה-Epic Games Launcher, Battle.net, Lutris ו-Heroic לחנויות שאינן Steam, Moonlight לסטרימינג ממחשב, Xbox Cloud Gaming + NVIDIA GeForce NOW לגיימינג בענן, ועוד Minecraft שתמיד איתנו.

בזכות העבודה המדהימה של Valve על [שכבת התאימות Proton](https://en.wikipedia.org/wiki/Proton_(software)), יש עכשיו עשרות אלפי משחקים מודרניים שאפשר לשחק בהם ב-Linux. אה, וידעתם ש-[Steam Deck](https://store.steampowered.com/steamdeck/) מריץ בעצם Arch!

כל תוכניות ההתקנה של הגיימינג נמצאות תחת _Install > Gaming_ בתפריט Omarchy (`Super + Space`). אם אי פעם תרצו לבטל התקנה כזאת, השתמשו ב-_Remove > Gaming_.‏ Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris ו-Heroic מוצעים במכונות x86 בלבד.

## Steam

התקינו את [Steam](https://store.steampowered.com/) על ידי בחירת _Install > Gaming > Steam_ מתפריט Omarchy (`Super + Space`).

לאחר ההתקנה, תוכלו להפעיל את Steam עם `Super + Space`.

שימו לב ש-Steam יכול לקחת 10-20 שניות להיפתח, והוא לא ייתן שום אינדיקציה ויזואלית שהוא נטען.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

התקינו את [Epic Games Launcher](https://launcher.epicgames.com/) על ידי בחירת _Install > Gaming > Epic Games_ מתפריט Omarchy (`Super + Space`). זהו משגר ה-Linux הנייטיב של Epic עצמה, שעדיין נמצא בתצוגה מקדימה, והוא מגדיר את Proton בעצמו בפעם הראשונה שמשחק Windows זקוק לו. משחקים שמסתמכים על אנטי-צ'יט, כמו Fortnite, עדיין לא רצים ב-Linux.

## RetroArch

התקינו את [RetroArch](https://www.retroarch.com/) על ידי בחירת _Install > Gaming > RetroArch_ מתפריט Omarchy (`Super + Space`). הוא מגיע עם הסט המלא של ליבות libretro, כך שכל המערכות הקלאסיות מכוסות.

RetroArch מוגדר מראש במלואו עם שיידר CRT Royale היפהפה למראה הרטרו המושלם הזה.

כדי להתחיל:

1. שימו את קבצי ה-BIOS שלכם ב-`~/Games/bios` ואת קבצי ה-ROM שלכם ב-`~/Games/roms`.
2. הפעילו את RetroArch עם `Super + Space` והקלידו `retro`.
3. סרקו את תיקיית `~/Games/roms` ואתם מוכנים לשחק.

תוכלו גם לתת למשחק אהוב כניסה משלו במשגר האפליקציות עם _Install > Gaming > RetroArch Game Launcher_, שמאפשר לכם לבחור ליבה ו-ROM, ולקפוץ ישר למשחק מ-`Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

התקינו את אפליקציית הרשת Xbox Cloud Gaming על ידי בחירת _Install > Gaming > Xbox Cloud Gaming_ מתפריט Omarchy (`Super + Space`). זו "רק" אפליקציית רשת לשירות, אבל היא נפתחת מהר ורצה נהדר ב-1080p.

אם כבר יש לכם Xbox Game Pass, זו דרך מעולה לשחק ב-Fortnite ובכותרים אחרים שאי אפשר להריץ נייטיב ב-Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

התקינו את שירות הגיימינג בענן [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) על ידי בחירת _Install > Gaming > NVIDIA GeForce NOW_ מתפריט Omarchy (`Super + Space`). עוד דרך מעולה לשחק בכותרים שאינם זמינים נייטיב ב-Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

התקינו את Minecraft על ידי בחירת _Install > Gaming > Minecraft_ מתפריט Omarchy (`Super + Space`).

כמו Steam, שימו לב שיכול לקחת זמן אחרי ההתחברות או ההפעלה עד שיופיע המסך הבא, ולא תקבלו שום אינדיקציה בזמן שאתם מחכים.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

התקינו תמיכה בבקרי Xbox ב-Bluetooth על ידי בחירת _Install > Gaming > Xbox Controllers_ מתפריט Omarchy (`Super + Space`). חברו את הבקרים באמצעות Bluetooth (`Super + Ctrl + B`) והם יעבדו בכל המשחקים שלכם. אתם לא צריכים את זה אם אתם פשוט מחברים את הבקר שלכם בחיבור קווי עם כבל USB-C.

## Moonlight (סטרימינג משחקים ממחשב)

התקינו את [לקוח Moonlight](https://github.com/moonlight-stream/moonlight-qt) על ידי בחירת _Install > Gaming > Moonlight_ מתפריט Omarchy (`Super + Space`), ותוכלו להזרים משחקים ממחשב Windows שמריץ את [Sunshine](https://app.lizardbyte.dev/Sunshine/).

אם גם מכונת Omarchy שלכם וגם מחשב הגיימינג המרוחק מחוברים בחיבור קווי, החוויה בלתי ניתנת להבחנה ממשחק מקומי. העלו את הרזולוציה לנייטיב, הגדירו את קצב הרענון ל-120Hz, ומקסמו את הביטרייט — זו הדרך הטובה ביותר לשחק במשחקי יריות תחרותיים כמו Fortnite ב-Linux.

תוכלו גם להפוך מכונת Omarchy למארח על ידי הרצת `omarchy install service sunshine`, שמתקין את Sunshine ופותח את פורטי הסטרימינג של Moonlight עבור ה-LAN וה-Tailscale שלכם.

## Battle.net

התקינו את [Battle.net](https://eu.shop.battle.net/en-us) על ידי בחירת _Install > Gaming > Battle.net_ מתפריט Omarchy (`Super + Space`). זה נותן לכם כותרים כמו Diablo, Starcraft ו-World of Warcraft כהתקנה עצמאית שרצה תחת GE-Proton — בלי צורך ב-Steam, Lutris או Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (משחקי Windows)

התקינו את [Lutris](https://lutris.net/) על ידי בחירת _Install > Gaming > Lutris_ מתפריט Omarchy (`Super + Space`). Lutris היא הדרך לשחק במשחקי Windows מחנויות כמו EA ו-Ubisoft Connect שאין להן מתקין משלהן למעלה.

ההתקנה קצת מגושמת ונראה שלפעמים שום דבר לא קורה — פשוט היו סבלניים, היא עובדת ברקע.

## Heroic Launcher

התקינו את [Heroic Launcher](https://heroicgameslauncher.com/) על ידי בחירת _Install > Gaming > Heroic Launcher_ מתפריט Omarchy (`Super + Space`). Heroic הוא משגר בקוד פתוח למשחקים מ-GOG ומ-Amazon Prime Gaming, והוא יכול להריץ גם את ספריית Epic Games שלכם.

כמו Lutris, הוא יכול להרגיש איטי ומגושם בזמן התקנת משחקים. תנו לו זמן.
