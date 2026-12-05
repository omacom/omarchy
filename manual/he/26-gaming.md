# גיימינג

Omarchy אינה רק בשביל _pRoDUcTiVItY_, היא גם בשביל ליהנות, ומה מהנה יותר מגיימינג? Omarchy מגיעה עם חבילה שלמה של אפשרויות גיימינג — Steam ו-RetroArch למשחקים מקוריים ולמשחקי רטרו, Epic Games Launcher,‏ Battle.net,‏ Lutris ו-Heroic לחנויות שאינן Steam,‏ Moonlight להזרמת משחקים ממחשב, Xbox Cloud Gaming + NVIDIA GeForce NOW לענן, ועוד Minecraft שתמיד איתנו.

הודות לעבודה המדהימה של Valve על [שכבת התאימות Proton](https://en.wikipedia.org/wiki/Proton_(software)), יש כיום עשרות אלפי משחקים מודרניים שניתן לשחק בהם ב-Linux. אה, והידעתם שה-[Steam Deck](https://store.steampowered.com/steamdeck/) בעצם מריץ Arch!

כל מתקיני הגיימינג נמצאים תחת _Install > Gaming_ בתפריט של Omarchy (`Super + Space`). אם תרצו אי פעם לבטל אחד מהם, השתמשו ב-_Remove > Gaming_.‏ Epic Games,‏ Minecraft,‏ NVIDIA GeForce NOW,‏ Battle.net,‏ Lutris ו-Heroic מוצעים במחשבי x86 בלבד.

כאשר משחק נמצא בפוקוס, סמן העכבר מפנה את הדרך: הוא נעלם אחרי כמה שניות בלי תנועה, וחוזר כשמזיזים את העכבר. נוח כשמשחקים עם בקר.

## Steam

התקינו את [Steam](https://store.steampowered.com/) על ידי בחירת _Install > Gaming > Steam_ מתפריט Omarchy (`Super + Space`).

אחרי שתתקינו אותו, תוכלו להפעיל את Steam עם `Super + Space`.

שימו לב ש-Steam עשוי לקחת 10-20 שניות להיפתח, והוא לא יספק שום חיווי חזותי על כך שהוא נטען.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

התקינו את [Epic Games Launcher](https://launcher.epicgames.com/) על ידי בחירת _Install > Gaming > Epic Games_ מתפריט Omarchy (`Super + Space`).

### Fortnite

Fortnite רץ על Omarchy בגרסת הבטא של Epic ל-Linux, במחשבי Intel ו-AMD עם Secure Boot מוגדר:

1. הגדירו את [Secure Boot](48-security.md#secure-boot).
2. התקינו את Epic Games Launcher, התחברו, והתקינו את Fortnite.
3. הפעילו את Fortnite ועקבו אחרי ההנחיות של Easy Anti-Cheat אם יופיעו.

טורנירים עדיין אינם זמינים בגרסת הבטא ל-Linux. ראו את [שאלות נפוצות על גרסת הבטא ל-Linux של Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

התקינו את [RetroArch](https://www.retroarch.com/) על ידי בחירת _Install > Gaming > RetroArch_ מתפריט Omarchy (`Super + Space`). הוא מגיע עם הסט המלא של ליבות libretro, כך שכל המערכות הקלאסיות מכוסות.

RetroArch מגיע מוגדר במלואו מראש עם שיידר CRT Royale היפהפה למראה הרטרו המושלם. התפריט שלו הוא שקיעה מפוקסלת מעל רשת ניאון, מצוירת בצבעי ערכת הנושא הנוכחית שלכם, עם עטיפות משחקים לצד כל משחק אחרי שסרקתם את קבצי ה-ROM שלכם. החליפו ערכת נושא והתפריט יעקוב אחריה בפעם הבאה שתפעילו את RetroArch.

כדי להתחיל:

1. שימו את קבצי ה-BIOS שלכם בתוך `~/Games/bios` ואת קבצי ה-ROM שלכם בתוך `~/Games/roms`.
2. הפעילו את RetroArch עם `Super + Space` והקלדת `retro`.
3. סרקו את תיקיית `~/Games/roms` ותהיו מוכנים לשחק.

תוכלו גם לתת למשחק אהוב כניסה משלו במפעיל היישומים עם _Install > Gaming > RetroArch Game Launcher_, שמאפשר לכם לבחור ליבה ו-ROM, ולקפוץ היישר לתוך המשחק מ-`Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

התקינו את יישום האינטרנט של Xbox Cloud Gaming על ידי בחירת _Install > Gaming > Xbox Cloud Gaming_ מתפריט Omarchy (`Super + Space`). זה “רק” יישום אינטרנט לשירות, אבל הוא נפתח מהר ורץ נהדר ב-1080p.

היכן שהשירות זמין, Fortnite מוזרם בחינם עם חשבון Microsoft, ותוכניות Game Pass עם משחק בענן פותחות את שאר הקטלוג.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

התקינו את שירות הגיימינג בענן [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) על ידי בחירת _Install > Gaming > NVIDIA GeForce NOW_ מתפריט Omarchy (`Super + Space`). עוד דרך נהדרת לשחק בכותרים שאינם זמינים במקור ב-Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

התקינו את Minecraft על ידי בחירת _Install > Gaming > Minecraft_ מתפריט Omarchy (`Super + Space`).

כמו עם Steam, שימו לב שעלול לעבור זמן מה אחרי ההתחברות או ההפעלה עד שהמסך הבא יופיע, ולא תקבלו שום חיווי בזמן ההמתנה.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## בקרי Xbox

בקרי Xbox פשוט עובדים. חברו אחד עם כבל USB, או התאימו אותו דרך Bluetooth (`Super + Ctrl + B`).

אם בקר אלחוטי ממשיך להבהב אחרי ההתאמה, הריצו את _Install > Gaming > Xbox Controllers_ מתפריט Omarchy (`Super + Space`) אם הוא נמצא שם, ואז שכחו את הבקר והתאימו אותו שוב. ייתכן שגם התקני Bluetooth אחרים יזדקקו להתאמה מחדש.

אם התקנתם ליבה אחרת או מנעתם מליבת Omarchy להתעדכן, _Install > Gaming > Xbox Controllers_ מוסיף תמיכת Bluetooth לשימוש עם Secure Boot כבוי. כדי לעבור לדרייבר החתום, חזרו רק לליבה של Omarchy, תנו לה להתעדכן, ואז הריצו `omarchy install gaming xbox-controllers`.

## כלי גיימינג

התקינו את MangoHud,‏ Gamescope ו-GameMode בבת אחת על ידי בחירת _Install > Gaming > Gaming Tools_ מתפריט Omarchy (`Super + Space`). השתמשו בהם מאפשרויות ההפעלה של משחק ב-Steam או במפעיל אחר: `MANGOHUD=1 %command%` מציג שכבת מידע עם FPS וזמני פריים, `gamemoderun %command%` נותן למשחק עדיפות CPU, ו-`gamescope -f -- %command%` מריץ אותו בתוך מיקרו-קומפוזיטור משלו. התנתקו והתחברו שוב אחרי ההתקנה כדי ש-GameMode יוכל להחיל את תגבורי העדיפות שלו.

## Moonlight (הזרמת משחקים ממחשב)

התקינו את [לקוח Moonlight](https://github.com/moonlight-stream/moonlight-qt) על ידי בחירת _Install > Gaming > Moonlight_ מתפריט Omarchy (`Super + Space`), ותוכלו להזרים משחקים ממחשב Windows המריץ את [Sunshine](https://app.lizardbyte.dev/Sunshine/).

אם שני המחשבים מחוברים בכבל, הזרם מרגיש מקומי. הגדירו רזולוציה מקורית, 120Hz וקצב סיביות מקסימלי, ותוכלו לשחק מהשולחן העבודה של Omarchy במשחקים ל-Windows בלבד כמו Valorant או Call of Duty.

תוכלו גם להפוך מכונת Omarchy למארח על ידי הרצת `omarchy install service sunshine`, שמתקין את Sunshine ופותח את פורטי ההזרמה של Moonlight עבור ה-LAN וה-Tailscale שלכם.

## Battle.net

התקינו את [Battle.net](https://eu.shop.battle.net/en-us) על ידי בחירת _Install > Gaming > Battle.net_ מתפריט Omarchy (`Super + Space`). זה נותן לכם כותרים כמו Diablo,‏ Starcraft ו-World of Warcraft כהתקנה עצמאית הרצה תחת GE-Proton — לא צריך Steam,‏ Lutris או Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (משחקי Windows)

התקינו את [Lutris](https://lutris.net/) על ידי בחירת _Install > Gaming > Lutris_ מתפריט Omarchy (`Super + Space`). Lutris היא הדרך לשחק במשחקי Windows מחנויות כמו EA ו-Ubisoft Connect שאין להן מתקין משלהן למעלה.

ההתקנה קצת מקרטעת ונראית כאילו לא קורה כלום לפעמים — פשוט היו סבלניים, זה עובד ברקע.

## Heroic Launcher

התקינו את [Heroic Launcher](https://heroicgameslauncher.com/) על ידי בחירת _Install > Gaming > Heroic Launcher_ מתפריט Omarchy (`Super + Space`). Heroic הוא מפעיל קוד פתוח למשחקים מ-GOG ו-Amazon Prime Gaming, והוא יכול להריץ גם את ספריית Epic Games שלכם.

כמו Lutris, הוא עלול להרגיש איטי ומקרטע בזמן התקנת משחקים. תנו לו זמן.
