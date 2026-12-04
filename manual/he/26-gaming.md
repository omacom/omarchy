# גיימינג

Omarchy לא נועדה רק ל-_pRoDUcTiVItY_, היא גם נועדה לכיף, ומה יותר כיף מגיימינג? Omarchy מגיעה עם חבילה שלמה של אפשרויות גיימינג — Steam ו-RetroArch למשחקים מקוריים ולמשחקי רטרו, Epic Games Launcher, Battle.net, Lutris ו-Heroic לחנויות שאינן Steam, Moonlight להזרמת משחקים ממחשב, Xbox Cloud Gaming + NVIDIA GeForce NOW לענן, ועוד Minecraft הנצחי.

הודות לעבודה המדהימה של Valve על [שכבת התאימות Proton](https://en.wikipedia.org/wiki/Proton_(software)), יש כעת עשרות אלפי משחקים מודרניים שניתן לשחק בהם ב-Linux. אה, וידעתם ש-[Steam Deck](https://store.steampowered.com/steamdeck/) בעצם מריץ Arch!

כל מתקיני הגיימינג נמצאים תחת _Install > Gaming_ בתפריט Omarchy (`Super + Space`). אם תרצו אי פעם לבטל אחד מהם, השתמשו ב-_Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris ו-Heroic מוצעים במחשבי x86 בלבד.

כאשר משחק נמצא בפוקוס, סמן העכבר מפנה את הדרך: הוא נעלם אחרי כמה שניות שבהן הוא אינו זז, וחוזר כשמזיזים את העכבר. נוח כשמשחקים עם בקר.

## Steam

התקינו את [Steam](https://store.steampowered.com/) על ידי בחירת _Install > Gaming > Steam_ מתפריט Omarchy (`Super + Space`).

אחרי שתתקינו אותו, תוכלו להפעיל את Steam עם `Super + Space`.

שימו לב שיכול לקחת ל-Steam בין 10 ל-20 שניות להיפתח, והוא לא יספק שום חיווי חזותי על כך שהוא בטעינה.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

התקינו את [Epic Games Launcher](https://launcher.epicgames.com/) על ידי בחירת _Install > Gaming > Epic Games_ מתפריט Omarchy (`Super + Space`). זהו המפעיל המקורי של Epic עצמה ל-Linux, שעדיין נמצא בגרסת Preview, והוא מגדיר את Proton בעצמו בפעם הראשונה שמשחק Windows זקוק לו. משחקים שמסתמכים על anti-cheat, כמו Fortnite, עדיין לא רצים ב-Linux.

## RetroArch

התקינו את [RetroArch](https://www.retroarch.com/) על ידי בחירת _Install > Gaming > RetroArch_ מתפריט Omarchy (`Super + Space`). הוא מגיע עם הסט המלא של ליבות libretro, כך שכל המערכות הקלאסיות מכוסות.

RetroArch מגיע מוגדר מראש במלואו עם shader ה-CRT Royale היפהפה למראה הרטרו המושלם הזה. התפריט שלו הוא שקיעה באמנות פיקסלים מעל רשת ניאון, מצוירת בצבעי ערכת הנושא הנוכחית שלכם, עם תמונת קופסה לצד כל משחק לאחר שסרקתם את ה-ROMs שלכם. החליפו ערכות נושא והתפריט ילך בעקבותיה בפעם הבאה שתפעילו את RetroArch.

כדי להתחיל:

1. שימו את קבצי ה-BIOS שלכם ב-`~/Games/bios` ואת ה-ROMs שלכם ב-`~/Games/roms`.
2. הפעילו את RetroArch עם `Super + Space` והקלדת `retro`.
3. סרקו את תיקיית `~/Games/roms` ואתם מוכנים לשחק.

תוכלו גם לתת למשחק אהוב כניסה משלו במפעיל היישומים עם _Install > Gaming > RetroArch Game Launcher_, שמאפשר לכם לבחור ליבה ו-ROM, ולקפוץ ישירות לתוך המשחק מ-`Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

התקינו את יישום הרשת Xbox Cloud Gaming על ידי בחירת _Install > Gaming > Xbox Cloud Gaming_ מתפריט Omarchy (`Super + Space`). זה "רק" יישום רשת עבור השירות, אבל הוא נפתח מהר ורץ נהדר ב-1080p.

אם כבר יש לכם Xbox Game Pass, זו דרך מעולה לשחק ב-Fortnite ובכותרים אחרים שאינכם יכולים להריץ במקור ב-Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

התקינו את שירות הגיימינג בענן [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) על ידי בחירת _Install > Gaming > NVIDIA GeForce NOW_ מתפריט Omarchy (`Super + Space`). עוד דרך נהדרת לשחק בכותרים שאינם זמינים במקור ב-Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

התקינו את Minecraft על ידי בחירת _Install > Gaming > Minecraft_ מתפריט Omarchy (`Super + Space`).

כמו Steam, שימו לב שיכול לקחת זמן לאחר ההתחברות או ההפעלה עד שהמסך הבא יופיע, ולא תקבלו שום חיווי בזמן שאתם ממתינים.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

התקינו תמיכה בבקרי Xbox ב-Bluetooth על ידי בחירת _Install > Gaming > Xbox Controllers_ מתפריט Omarchy (`Super + Space`). צמדו את הבקרים דרך Bluetooth (`Super + Ctrl + B`) והם יעבדו בכל המשחקים שלכם. אינכם צריכים את זה אם אתם פשוט מחברים את הבקר שלכם בחיבור קווי עם כבל USB-C.

## Moonlight (הזרמת משחקים ממחשב)

התקינו את [לקוח Moonlight](https://github.com/moonlight-stream/moonlight-qt) על ידי בחירת _Install > Gaming > Moonlight_ מתפריט Omarchy (`Super + Space`), ותוכלו להזרים משחקים ממחשב Windows שמריץ את [Sunshine](https://app.lizardbyte.dev/Sunshine/).

אם גם מחשב ה-Omarchy שלכם וגם מחשב הגיימינג המרוחק מחוברים בחיבור קווי, החוויה בלתי ניתנת להבחנה ממשחק מקומי. העלו את הרזולוציה למקורית, הגדירו את קצב הרענון ל-120Hz, והעלו את קצב הנתונים למקסימום — זו הדרך הטובה ביותר לשחק במשחקי יריות תחרותיים כמו Fortnite ב-Linux.

תוכלו גם להפוך מחשב Omarchy למארח על ידי הרצת `omarchy install service sunshine`, שמתקין את Sunshine ופותח את פורטי ההזרמה של Moonlight עבור ה-LAN וה-Tailscale שלכם.

## Battle.net

התקינו את [Battle.net](https://eu.shop.battle.net/en-us) על ידי בחירת _Install > Gaming > Battle.net_ מתפריט Omarchy (`Super + Space`). זה נותן לכם כותרים כמו Diablo, Starcraft ו-World of Warcraft כהתקנה עצמאית שרצה תחת GE-Proton — אין צורך ב-Steam, Lutris או Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (משחקי Windows)

התקינו את [Lutris](https://lutris.net/) על ידי בחירת _Install > Gaming > Lutris_ מתפריט Omarchy (`Super + Space`). Lutris היא הדרך לשחק במשחקי Windows מחנויות כמו EA ו-Ubisoft Connect שאין להן מתקין משלהן למעלה.

ההתקנה קצת מקרטעת ונראית לפעמים כאילו כלום לא קורה — פשוט היו סבלניים, היא עובדת ברקע.

## Heroic Launcher

התקינו את [Heroic Launcher](https://heroicgameslauncher.com/) על ידי בחירת _Install > Gaming > Heroic Launcher_ מתפריט Omarchy (`Super + Space`). Heroic הוא מפעיל בקוד פתוח למשחקים מ-GOG ומ-Amazon Prime Gaming, והוא יכול להריץ גם את ספריית Epic Games שלכם.

כמו Lutris, הוא יכול להרגיש איטי ומקרטע בזמן התקנת משחקים. תנו לו זמן.
