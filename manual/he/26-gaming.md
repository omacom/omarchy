# משחקים

Omarchy היא לא רק בשביל _פרודוקטיביות_, היא גם בשביל ליהנות, ומה יותר כיף ממשחקים? Omarchy מגיעה עם חבילה שלמה של אפשרויות משחק — Steam ו-RetroArch למשחקים מקוריים ורטרו, Epic Games Launcher, Battle.net, Lutris ו-Heroic לחנויות שאינן Steam, Moonlight להזרמת משחקים ממחשב, Xbox Cloud Gaming + NVIDIA GeForce NOW למשחקי ענן, ועוד Minecraft שתמיד איתנו.

הודות לעבודה המדהימה של Valve על [שכבת התאימות Proton](https://en.wikipedia.org/wiki/Proton_(software)), יש עכשיו עשרות אלפי משחקים מודרניים שאפשר לשחק בהם ב-Linux. אה, וידעתם שה-[Steam Deck](https://store.steampowered.com/steamdeck/) בעצם מריץ Arch!

כל מתקיני המשחקים נמצאים תחת _התקנה > משחקים_ בתפריט Omarchy (`Super + Space`). אם תרצו אי פעם לבטל אחד מהם, השתמשו ב-_הסרה > משחקים_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris ו-Heroic מוצעים במכונות x86 בלבד.

## Steam

התקינו את [Steam](https://store.steampowered.com/) על ידי בחירת _התקנה > משחקים > Steam_ מתפריט Omarchy (`Super + Space`).

אחרי שתתקינו אותו, תוכלו להפעיל את Steam עם `Super + Space`.

שימו לב שיכול לקחת ל-Steam 10-20 שניות להיפתח, והוא לא יספק שום חיווי חזותי שהוא נטען.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

התקינו את [Epic Games Launcher](https://launcher.epicgames.com/) על ידי בחירת _התקנה > משחקים > Epic Games_ מתפריט Omarchy (`Super + Space`). זהו המפעיל המקורי של Epic ל-Linux, עדיין בגרסת תצוגה מקדימה, והוא מגדיר את Proton בעצמו בפעם הראשונה שמשחק Windows זקוק לו. משחקים שמסתמכים על אנטי-צ'יט, כמו Fortnite, עדיין לא רצים ב-Linux.

## RetroArch

התקינו את [RetroArch](https://www.retroarch.com/) על ידי בחירת _התקנה > משחקים > RetroArch_ מתפריט Omarchy (`Super + Space`). הוא מגיע עם הסט המלא של ליבות libretro, כך שכל המערכות הקלאסיות מכוסות.

RetroArch מוגדר מראש במלואו עם שיידר CRT Royale היפהפה למראה הרטרו המושלם הזה.

כדי להתחיל:

1. שימו את קבצי ה-BIOS שלכם בתוך `~/Games/bios` ואת ה-ROMs שלכם בתוך `~/Games/roms`.
2. הפעילו את RetroArch עם `Super + Space` והקלדת `retro`.
3. סרקו את תיקיית `~/Games/roms` ואתם מוכנים לשחק.

תוכלו גם לתת למשחק אהוב כניסה משלו במפעיל האפליקציות עם _התקנה > משחקים > RetroArch Game Launcher_, שמאפשר לכם לבחור ליבה ו-ROM, ולקפוץ ישירות לתוך המשחק מ-`Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

התקינו את אפליקציית הרשת Xbox Cloud Gaming על ידי בחירת _התקנה > משחקים > Xbox Cloud Gaming_ מתפריט Omarchy (`Super + Space`). זו "רק" אפליקציית רשת עבור השירות, אבל היא נפתחת מהר ורצה מצוין ב-1080p.

אם כבר יש לכם Xbox Game Pass, זו דרך טובה ויציבה לשחק ב-Fortnite ובכותרים אחרים שאי אפשר להריץ באופן מקורי ב-Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

התקינו את שירות המשחקים בענן [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) על ידי בחירת _התקנה > משחקים > NVIDIA GeForce NOW_ מתפריט Omarchy (`Super + Space`). עוד דרך נהדרת לשחק בכותרים שאינם זמינים באופן מקורי ב-Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

התקינו את Minecraft על ידי בחירת _התקנה > משחקים > Minecraft_ מתפריט Omarchy (`Super + Space`).

כמו Steam, שימו לב שיכול לקחת זמן אחרי ההתחברות או ההפעלה עד שהמסך הבא יופיע, ולא תקבלו שום חיווי בזמן שאתם מחכים.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

התקינו תמיכה בבקרי Xbox ב-Bluetooth על ידי בחירת _התקנה > משחקים > Xbox Controllers_ מתפריט Omarchy (`Super + Space`). חברו את הבקרים באמצעות Bluetooth (`Super + Ctrl + B`) והם יעבדו בכל המשחקים שלכם. אתם לא צריכים את זה אם אתם פשוט מחברים את הבקר שלכם בחוט עם כבל USB-C.

## Moonlight (הזרמת משחקים ממחשב)

התקינו את [לקוח Moonlight](https://github.com/moonlight-stream/moonlight-qt) על ידי בחירת _התקנה > משחקים > Moonlight_ מתפריט Omarchy (`Super + Space`), ותוכלו להזרים משחקים ממחשב Windows שמריץ [Sunshine](https://app.lizardbyte.dev/Sunshine/).

אם גם מכונת ה-Omarchy שלכם וגם מחשב המשחקים המרוחק מחוברים בחוט, החוויה בלתי ניתנת להבחנה ממשחק מקומי. העלו את הרזולוציה ל-native, הגדירו את קצב הרענון ל-120Hz, והעלו את קצב הסיביות למקסימום — זו הדרך הטובה ביותר לשחק במשחקי יריות תחרותיים כמו Fortnite ב-Linux.

תוכלו גם להפוך מכונת Omarchy למארחת על ידי הרצת `omarchy install service sunshine`, שמתקין את Sunshine ופותח את פורטי ההזרמה של Moonlight עבור ה-LAN וה-Tailscale שלכם.

## Battle.net

התקינו את [Battle.net](https://eu.shop.battle.net/en-us) על ידי בחירת _התקנה > משחקים > Battle.net_ מתפריט Omarchy (`Super + Space`). זה נותן לכם כותרים כמו Diablo, Starcraft ו-World of Warcraft כהתקנה עצמאית שרצה תחת GE-Proton — בלי צורך ב-Steam, Lutris או Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (משחקי Windows)

התקינו את [Lutris](https://lutris.net/) על ידי בחירת _התקנה > משחקים > Lutris_ מתפריט Omarchy (`Super + Space`). Lutris היא הדרך לשחק במשחקי Windows מחנויות כמו EA ו-Ubisoft Connect שאין להן מתקין משלהן למעלה.

ההתקנה קצת מקרטעת ונראית לפעמים כאילו שום דבר לא קורה — פשוט היו סבלניים, זה עובד ברקע.

## Heroic Launcher

התקינו את [Heroic Launcher](https://heroicgameslauncher.com/) על ידי בחירת _התקנה > משחקים > Heroic Launcher_ מתפריט Omarchy (`Super + Space`). Heroic הוא מפעיל בקוד פתוח למשחקים מ-GOG ומ-Amazon Prime Gaming, והוא יכול להריץ גם את ספריית Epic Games שלכם.

כמו Lutris, הוא יכול להרגיש איטי ומקרטע בזמן התקנת משחקים. תנו לו זמן.
