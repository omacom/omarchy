# משחקים

Omarchy לא נועדה רק ל־_pRoDUcTiVItY_, היא נועדה גם ליהנות, ומה יותר מהנה ממשחקים? בזכות העבודה המדהימה של Valve על [שכבת התאימות Proton](https://en.wikipedia.org/wiki/Proton_(software)), שמאפשרת למשחקי Windows לרוץ על Linux, יש כאן עכשיו עשרות אלפי משחקים מודרניים שניתן לשחק בהם. אה, וידעתם ש־[Steam Deck](https://store.steampowered.com/steamdeck/) בעצם מריץ Arch!

כל מתקין משחקים נמצא תחת _Install > Gaming_ בתפריט של Omarchy (`Super + Space`), ו־_Remove > Gaming_ מבטל כל אחד מהם. אחרי ההתקנה, מפעילים כל אחד מהם על ידי הקלדת שמו שם, כמו כל אפליקציה אחרת.

| מתקין | למה הוא מיועד | מכונות |
| --- | --- | --- |
| [Steam](#steam) | ספריית Steam שלכם, עם משחקי Windows שרצים דרך Proton | כולן |
| [Epic Games](#epic-games) | ה־Epic Games Launcher, כולל Fortnite | x86 בלבד |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | x86 בלבד |
| [Lutris](#lutris-windows-games) | משחקי Windows מחנויות כמו EA ו־Ubisoft Connect | x86 בלבד |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming, וספריית Epic שלכם | x86 בלבד |
| [RetroArch](#retroarch) | אמולציה של המערכות הקלאסיות | כולן |
| [Minecraft](#minecraft) | Minecraft | x86 בלבד |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | הזרמה בענן מ־Microsoft | כולן |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | הזרמה בענן מ־NVIDIA | x86 בלבד |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | הזרמה ממחשב הגיימינג שלכם | כולן |
| [Xbox Controllers](#xbox-controllers) | תיקון לבקרים אלחוטיים שלא מצליחים להתחבר | כולן |

בזמן שמשחק נמצא בפוקוס, סמן העכבר מפנה את הדרך: הוא נעלם אחרי כמה שניות בלי תנועה, וחוזר כשמזיזים את העכבר. נוח כשמשחקים עם בקר.

## Steam

התקינו את [Steam](https://store.steampowered.com/) עם _Install > Gaming > Steam_.

שימו לב ש־Steam יכול לקחת 10-20 שניות להיפתח, והוא לא יספק שום חיווי חזותי על כך שהוא נטען.

![חנות Steam רצה על Omarchy](images/gaming-steam.webp)

## Epic Games

התקינו את [Epic Games Launcher](https://launcher.epicgames.com/) עם _Install > Gaming > Epic Games_.

### Fortnite

Fortnite רץ על Omarchy בבטא של Epic ל־Linux, במחשבי Intel ו־AMD עם Secure Boot מוגדר:

1. הגדירו [Secure Boot](49-security.md#secure-boot).
2. התקינו את Epic Games Launcher, התחברו, והתקינו את Fortnite.
3. הפעילו את Fortnite ועקבו אחרי הנחיות Easy Anti-Cheat אם יופיעו.

טורנירים עדיין לא זמינים בבטא ל־Linux. ראו את [שאלות ותשובות הבטא של Epic ל־Linux](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

התקינו את [Battle.net](https://eu.shop.battle.net/en-us) עם _Install > Gaming > Battle.net_. זה נותן לכם כותרים כמו Diablo, Starcraft ו־World of Warcraft כהתקנה עצמאית שרצה תחת GE-Proton (בנייה קהילתית של Proton), כך שלא צריך Steam, Lutris או Heroic.

![StarCraft רץ דרך Battle.net](images/gaming-starcraft.webp)

## Lutris (משחקי Windows)

התקינו את [Lutris](https://lutris.net/) עם _Install > Gaming > Lutris_. Lutris היא הדרך לשחק במשחקי Windows מחנויות כמו EA ו־Ubisoft Connect שאין להן מתקין משלהן כאן.

ההתקנה קצת מקרטעת ונראית כאילו שום דבר לא קורה לפעמים. פשוט היו סבלניים, היא עובדת ברקע.

## Heroic Launcher

התקינו את [Heroic Launcher](https://heroicgameslauncher.com/) עם _Install > Gaming > Heroic Launcher_. Heroic הוא לאנצ'ר בקוד פתוח למשחקים מ־GOG ומ־Amazon Prime Gaming, והוא יכול להריץ גם את ספריית Epic Games שלכם.

כמו Lutris, הוא יכול להרגיש איטי ומקרטע בזמן התקנת משחקים. תנו לו זמן.

## RetroArch

התקינו את [RetroArch](https://www.retroarch.com/) עם _Install > Gaming > RetroArch_. הוא מגיע עם הסט המלא של ליבות libretro (האמולטורים עצמם), כך שכל המערכות הקלאסיות מכוסות.

RetroArch מוגדר מראש במלואו עם שיידר CRT Royale היפהפה בשביל המראה הרטרו המושלם. התפריט שלו הוא שקיעה בפיקסל־ארט מעל רשת ניאון, מצוירת בצבעי ערכת הנושא הנוכחית שלכם, עם אמנות קופסה ליד כל משחק אחרי שסרקתם את ה־ROMs שלכם. החליפו ערכת נושא והתפריט יעקוב אחריה בפעם הבאה שתפעילו את RetroArch.

כדי להתחיל:

1. שימו את קבצי ה־BIOS שלכם ב־`~/Games/bios` ואת ה־ROMs שלכם ב־`~/Games/roms`.
2. הפעילו את RetroArch על ידי לחיצה על `Super + Space` והקלדת `retro`.
3. סרקו את תיקיית `~/Games/roms` ואתם מוכנים לשחק.

אתם יכולים גם לתת למשחק מועדף כניסה משלו בתפריט של Omarchy עם _Install > Gaming > RetroArch Game Launcher_, שמאפשר לכם לבחור ליבה ו־ROM, ולקפוץ ישירות לתוך המשחק מ־`Super + Space`.

![משחק ארקייד רץ ב־RetroArch עם מסנן CRT](images/gaming-retroarch.webp)

## Minecraft

התקינו את Minecraft עם _Install > Gaming > Minecraft_.

כמו Steam, יכול לקחת זמן אחרי התחברות או הפעלה עד שהמסך הבא יופיע, ולא תקבלו שום חיווי בזמן שאתם מחכים.

![הלאנצ'ר של Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

התקינו את אפליקציית האינטרנט Xbox Cloud Gaming עם _Install > Gaming > Xbox Cloud Gaming_. זו "רק" אפליקציית אינטרנט לשירות, אבל היא נפתחת מהר ורצה מצוין ב־1080p.

איפה שהשירות זמין, Fortnite מוזרם בחינם עם חשבון Microsoft, ותוכניות Game Pass עם משחק בענן פותחות את שאר הקטלוג.

![ספריית Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

התקינו את שירות הגיימינג בענן [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) עם _Install > Gaming > NVIDIA GeForce NOW_. עוד דרך מצוינת לשחק בכותרים שלא זמינים באופן טבעי על Linux.

![ספריית המשחקים של NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (הזרמת משחקים ממחשב PC)

התקינו את [לקוח Moonlight](https://github.com/moonlight-stream/moonlight-qt) עם _Install > Gaming > Moonlight_, ותוכלו להזרים משחקים ממחשב Windows שמריץ [Sunshine](https://app.lizardbyte.dev/Sunshine/).

אם שני המחשבים מחוברים בכבל, ההזרמה מרגישה מקומית. הגדירו רזולוציה טבעית, 120Hz, וקצב סיביות מרבי, ותוכלו לשחק במשחקים ל־Windows בלבד כמו Valorant או Call of Duty משולחן העבודה של Omarchy שלכם.

אתם יכולים גם להפוך מכונת Omarchy למארח על ידי הרצת `omarchy install service sunshine`, שמתקין את Sunshine ופותח את פורטי ההזרמה של Moonlight לרשת ה־LAN ול־Tailscale שלכם.

## מחשבים ניידים עם שני GPU

לחלק ממחשבי הגיימינג הניידים, כמו ASUS ROG Zephyrus G14, יש גם GPU מובנה חסכוני בחשמל וגם GPU ייעודי למשחקים. במחשבים כאלה, בתפריט של Omarchy יש מתג תחת _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ משתמש ב־GPU המובנה בלבד, ומשאיר את הייעודי כבוי. זה המתג בשביל חיי סוללה.
- _Switch to dGPU_ חוזר למצב היברידי, שבו ה־GPU הייעודי זמין למשחקים.

רק המתג שאתם לא נמצאים בו מוצג. בחירה בו תבקש מכם לאשר, ואז תבצע אתחול מחדש, כי השינוי נכנס לתוקף רק בהפעלה חדשה. בפעם הראשונה, הוא גם מתקין את הכלי `supergfxctl` שמבצע את המעבר.

מהטרמינל, `omarchy device gpu hybrid` עושה את אותו הדבר. במכונה עם GPU אחד, הכניסה לא מופיעה בתפריט בכלל.

## Xbox Controllers

בקרי Xbox פשוט עובדים. חברו אחד עם כבל USB, או התאימו אותו דרך Bluetooth (`Super + Ctrl + B`).

אם בקר אלחוטי ממשיך להבהב אחרי ההתאמה, הריצו את _Install > Gaming > Xbox Controllers_ אם הוא נמצא שם, ואז שכחו את הבקר והתאימו אותו שוב. ייתכן שגם התקני Bluetooth אחרים יצטרכו התאמה מחדש.

אם התקנתם קרנל אחר או מנעתם מקרנל של Omarchy להתעדכן, _Install > Gaming > Xbox Controllers_ מוסיף תמיכת Bluetooth שעובדת רק כש־[Secure Boot](49-security.md#secure-boot) כבוי. כדי לעבור למנהל ההתקן החתום, חזרו רק לקרנל של Omarchy, תנו לו להתעדכן, ואז הריצו `omarchy install gaming xbox-controllers`.
