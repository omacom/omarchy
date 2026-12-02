# גיימינג

Omarchy לא נועדה רק ל־_pRoDUcTiVItY_, היא נועדה גם לכיף, ומה יותר כיף ממשחקים? Omarchy מגיעה עם חבילה שלמה של אפשרויות גיימינג — Steam ו־RetroArch למשחק מקורי ורטרו, Epic Games Launcher, ‏Battle.net, ‏Lutris ו־Heroic לחנויות שאינן Steam, ‏Moonlight לסטרימינג ממחשב PC, ‏Xbox Cloud Gaming + NVIDIA GeForce NOW לענן, ועוד Minecraft הנצחי.

הודות לעבודה המדהימה של Valve על [שכבת התאימות Proton](https://en.wikipedia.org/wiki/Proton_(software)), יש עכשיו עשרות אלפי משחקים מודרניים שניתן לשחק בהם ב־Linux. אה, וידעתם ש־[Steam Deck](https://store.steampowered.com/steamdeck/) בעצם מריץ Arch!

כל מתקיני הגיימינג נמצאים תחת _Install > Gaming_ בתפריט של Omarchy (`Super + Space`). אם תרצו אי־פעם לבטל אחד מהם, השתמשו ב־_Remove > Gaming_. ‏Epic Games Launcher, ‏Minecraft, ‏NVIDIA GeForce NOW, ‏Battle.net, ‏Lutris ו־Heroic מוצעים במחשבי x86 בלבד.

## Steam

התקינו את [Steam](https://store.steampowered.com/) על ידי בחירת _Install > Gaming > Steam_ בתפריט של Omarchy (`Super + Space`).

לאחר ההתקנה, תוכלו להפעיל את Steam עם `Super + Space`.

שימו לב שיכול לקחת ל־Steam ‏10-20 שניות להיפתח, והוא לא יספק שום חיווי חזותי על כך שהוא נטען.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

התקינו את [Epic Games Launcher](https://launcher.epicgames.com/) על ידי בחירת _Install > Gaming > Epic Games Launcher_ בתפריט של Omarchy (`Super + Space`). זהו המפעיל המקורי של Epic ל־Linux, שעדיין נמצא בתצוגה מקדימה, והוא מגדיר את Proton בעצמו בפעם הראשונה שמשחק Windows זקוק לו. משחקים שמסתמכים על anti-cheat, כמו Fortnite, עדיין לא רצים ב־Linux.

## RetroArch

התקינו את [RetroArch](https://www.retroarch.com/) על ידי בחירת _Install > Gaming > RetroArch_ בתפריט של Omarchy (`Super + Space`). הוא מגיע עם הסט המלא של ליבות libretro, כך שכל המערכות הקלאסיות מכוסות.

RetroArch מגיע מוגדר מראש במלואו עם שיידר CRT Royale היפהפה למראה הרטרו המושלם הזה.

כדי להתחיל:

1. העבירו את קובצי ה־BIOS שלכם אל `~/Games/bios` ואת ה־ROMs שלכם אל `~/Games/roms`.
2. הפעילו את RetroArch עם `Super + Space` והקלדת `retro`.
3. סרקו את תיקיית `~/Games/roms` ואתם מוכנים לשחק.

תוכלו גם לתת למשחק אהוב כניסה משלו במפעיל האפליקציות עם _Install > Gaming > RetroArch Game Launcher_, שמאפשר לכם לבחור ליבה ו־ROM, ולקפוץ ישירות לתוך המשחק מתוך `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

התקינו את אפליקציית הרשת Xbox Cloud Gaming על ידי בחירת _Install > Gaming > Xbox Cloud Gaming_ בתפריט של Omarchy (`Super + Space`). זו "רק" אפליקציית רשת עבור השירות, אבל היא נפתחת מהר ורצה נהדר ב־1080p.

אם כבר יש לכם Xbox Game Pass, זו דרך מעולה לשחק ב־Fortnite ובמשחקים אחרים שאי אפשר להריץ באופן מקורי ב־Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

התקינו את שירות הגיימינג בענן [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) על ידי בחירת _Install > Gaming > NVIDIA GeForce NOW_ בתפריט של Omarchy (`Super + Space`). עוד דרך נהדרת לשחק במשחקים שאינם זמינים באופן מקורי ב־Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

התקינו את Minecraft על ידי בחירת _Install > Gaming > Minecraft_ בתפריט של Omarchy (`Super + Space`).

כמו Steam, שימו לב שיכול לקחת זמן לאחר ההתחברות או ההפעלה עד שיופיע המסך הבא, ולא תקבלו שום חיווי בזמן ההמתנה.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

התקינו תמיכה בבקרי Xbox ב־Bluetooth על ידי בחירת _Install > Gaming > Xbox Controllers_ בתפריט של Omarchy (`Super + Space`). צמדו את הבקרים באמצעות Bluetooth (`Super + Ctrl + B`) והם יעבדו בכל המשחקים שלכם. אינכם זקוקים לזה אם אתם פשוט מחברים את הבקר שלכם בכבל USB-C.

## Moonlight (סטרימינג משחקים ממחשב PC)

התקינו את [לקוח Moonlight](https://github.com/moonlight-stream/moonlight-qt) על ידי בחירת _Install > Gaming > Moonlight_ בתפריט של Omarchy (`Super + Space`), ותוכלו להזרים משחקים ממחשב Windows שמריץ את [Sunshine](https://app.lizardbyte.dev/Sunshine/).

אם גם מחשב ה־Omarchy שלכם וגם מחשב הגיימינג המרוחק מחוברים בכבל, החוויה בלתי ניתנת להבחנה ממשחק מקומי. העלו את הרזולוציה לרזולוציה המקורית, הגדירו את הרענון ל־120Hz, והעלו את קצב הסיביות למקסימום — זו הדרך הטובה ביותר לשחק במשחקי יריות תחרותיים כמו Fortnite ב־Linux.

תוכלו גם להפוך מחשב Omarchy למארח על ידי הרצת `omarchy install service sunshine`, שמתקין את Sunshine ופותח את פורטי הסטרימינג של Moonlight עבור ה־LAN ו־Tailscale שלכם.

## Battle.net

התקינו את [Battle.net](https://eu.shop.battle.net/en-us) על ידי בחירת _Install > Gaming > Battle.net_ בתפריט של Omarchy (`Super + Space`). זה נותן לכם משחקים כמו Diablo, ‏Starcraft ו־World of Warcraft כהתקנה עצמאית שרצה תחת GE-Proton — בלי צורך ב־Steam, ‏Lutris או Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (משחקי Windows)

התקינו את [Lutris](https://lutris.net/) על ידי בחירת _Install > Gaming > Lutris_ בתפריט של Omarchy (`Super + Space`). ‏Lutris היא הדרך לשחק במשחקי Windows מחנויות כמו EA ו־Ubisoft Connect שאין להן מתקין משלהן למעלה.

ההתקנה קצת מקרטעת ונראית לפעמים כאילו לא קורה כלום — פשוט היו סבלניים, היא עובדת ברקע.

## Heroic Launcher

התקינו את [Heroic Launcher](https://heroicgameslauncher.com/) על ידי בחירת _Install > Gaming > Heroic Launcher_ בתפריט של Omarchy (`Super + Space`). ‏Heroic הוא מפעיל קוד פתוח למשחקים מ־GOG ומ־Amazon Prime Gaming, והוא יכול להריץ גם את ספריית Epic Games שלכם.

כמו Lutris, הוא יכול להרגיש איטי ומקרטע בזמן התקנת משחקים. תנו לו זמן.
