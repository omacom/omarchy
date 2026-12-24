# מקלדת, עכבר, משטח מגע

פריסות מקלדת ושפות קלט נבחרות מתפריט Omarchy (`Super + Space`), תחת _Setup > Keyboard_. כל דבר מדויק יותר, כמו מהירות החזרה של מקשים, רגישות המצביע, גלילה טבעית ומחוות משטח מגע, מוגדר תחת _Setup > Input_, שפותח את הגדרות הקלט שלך בעורך שלך. כל מה שתגדיר שם מחליף את ברירות המחדל של Omarchy.

## פריסות מקלדת

בחר את הפריסות שאתה מקליד איתן, כמו אנגלית וצרפתית, תחת _Setup > Keyboard > Layouts_. האפשרויות הן אותן אפשרויות שהמתקין הציע. כשיש יותר מאחת, לחץ על `Super + I` כדי לעבור ביניהן במעגל ועל `Super + Shift + I` כדי לחזור אחורה, או השתמש במחוון המקלדת שמופיע בצד ימין של הסרגל העליון.

## כוונון מקלדת, עכבר ומשטח מגע

Hyprland מאפשר לך להגדיר את כל אמצעי הקלט שלך בפירוט רב. אתה יכול לשנות את חזרת המקלדת כך שתהיה מהירה באופן על-קולי או לגרום למשטח המגע להשתמש בגלילה טבעית. הנה דוגמה למה לשים תחת _Setup > Input_:

```lua
hl.config({
  input = {
    -- Use multiple keyboard layouts and switch between them with Left Alt + Right Alt
    kb_layout = "us,dk",
    kb_options = "omarchy:shift_caps_compose,grp:alts_toggle",

    -- Change speed of keyboard repeat
    repeat_rate = 40,
    repeat_delay = 600,

    -- Increase sensitivity for mouse/trackpad (default: 0)
    sensitivity = 0.35,

    touchpad = {
      -- Use natural (inverse) scrolling
      natural_scroll = true,

      -- Use two-finger clicks for right-click instead of lower-right corner
      clickfinger_behavior = true,

      -- Control the speed of your scrolling
      scroll_factor = 0.3,
    },
  },
})

-- Scroll faster in the terminal
o.window("(Alacritty|kitty|foot)", { scroll_touchpad = 1.5 })
```

תוכל [לראות את כל אפשרויות הקלט](https://wiki.hypr.land/Configuring/Basics/Variables/#input) בוויקי של Hyprland.

### מקש ה-compose

CapsLock פועל כ-Caps Lock רגיל, ו-`Shift + CapsLock` הוא מקש ה-compose, המקש שמתחיל [אימוג'ים מהירים](10-hotkeys.md#quick-emojis) ו[השלמות אחרות](10-hotkeys.md#quick-completions). אם אתה מעדיף שמקש ה-compose יהיה במקום אחר, החלף את `omarchy:shift_caps_compose` ב-`kb_options`. לדוגמה, זה מעביר את מקש ה-compose ל-Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### שימוש ב-Alt כ-Super

במקלדות מסוימות, לא נוח להשתמש במקש Windows או Cmd כ-Super. אתה יכול להחליף אותו עם Alt באמצעות השינוי הזה:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### מקשי פונקציה

השורה העליונה של מקלדת מחשב נייד שולחת את מקשי המדיה (עוצמת קול, בהירות וכן הלאה) כברירת מחדל, והחזקת `Fn` נותנת את F1-F12. `Fn + Esc` נועל את זה בכיוון ההפוך עד שתלחץ עליו שוב.

רוב המקלדות זוכרות את הנעילה הזו בעצמן. מחשבים ניידים של ASUS ומקלדות בסגנון Apple משאירים את זה ל-Linux, שמפעיל אותן על מקשי המדיה בכל אתחול. כדי שהן יופעלו על F1-F12 במקום זאת, הרץ את `omarchy device keyboard toprow fnkeys` (ואת `omarchy device keyboard toprow mediakeys` כדי לחזור). במחשבים ניידים מסוימים זה נכנס לתוקף לאחר אתחול מחדש. מחשבי Apple Silicon Mac שומרים על ההגדרה שלהם עצמם.

## מחוות משטח מגע

החלק על משטח המגע כדי לנוע ברחבי שולחן העבודה:

| מחווה | פעולה |
| --- | --- |
| שלוש אצבעות שמאלה / ימינה | סביבת העבודה הקודמת / הבאה, כולל ריקות |
| שלוש אצבעות למעלה | החלפת מצב קונסולת ה-AI |
| שלוש אצבעות למטה | פתיחת תפריט Omarchy |
| ארבע אצבעות שמאלה / ימינה | העברת החלון הפעיל לסביבת העבודה הקודמת / הבאה |
| ארבע אצבעות למטה | החלפת מצב מסך מלא |

כדי לשנות אחת מהן, בטל אותה תחת _Setup > Input_ לפני שתוסיף [מחוות משטח מגע](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/) משלך, מכיוון ש-Hyprland לא יקבל שתי מחוות על אותן אצבעות ובאותו כיוון:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

כדי לכבות את כל המחוות של Omarchy, הגדר את `omarchy_default_gestures = false` ליד החלק העליון של `~/.config/hypr/hyprland.lua`, לפני שברירות המחדל של Omarchy נטענות.

במחשבים ניידים של Dell XPS עם משטח מגע הפטי, אתה יכול גם להגדיר את עוצמת הלחיצה לנמוכה, בינונית או גבוהה תחת _Trigger > Hardware > Touchpad Haptics_.

## הקלדה בסינית, ביפנית ובקוריאנית

שפות אלה מוקלדות באמצעות שיטת קלט: אתה מקליד צלילים או משיכות על מקלדת רגילה, ושיטת הקלט הופכת אותם לתווים. Omarchy מגדיר אחת עבורך ונותן לכל שפה את אותם מקשי קיצור למעבר.

### הגדרה

בעת ההתקנה, בחר Japanese, Korean, Chinese (Simplified, Pinyin), Taiwan (Zhuyin) או Hong Kong (Cangjie) כשהמתקין שואל על המקלדת שלך. Omarchy מגדיר את המקלדת ואת שיטת הקלט המתאימה באופן אוטומטי, כולל במהלך הגדרת אתחול ראשון לא מקוונת.

| בחירת המתקין | שיטת קלט |
| --- | --- |
| Japanese | Mozc |
| Japanese (US keyboard) | Mozc עם פריסת מקלדת US |
| Korean | Hangul סטנדרטי של שני סטים |
| Chinese (Simplified, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, בסידור ה-Zhuyin הסטנדרטי שלו |
| Hong Kong (Cangjie) | Cangjie, עם צורות תווים של Hong Kong |

לאחר ההתקנה, הוסף או הסר שיטות קלט תחת _Setup > Keyboard > Input Methods_. כמו _Layouts_, הבורר נפתח בתוך תפריט Omarchy כשהבחירות הנוכחיות שלך מסומנות. לחץ או הקש על `Enter` כדי להחליף בחירה, וכל שינוי חל מיד. ביטול בחירה של שיטת קלט מסיר אותה מהמעגל מבלי להסיר את התקנתה, ופריסת המקלדת נשארת זמינה.

בחירת שפת קלט אינה משנה את שפת שולחן העבודה. בכיוון ההפוך, בחירת Japanese, Korean או Chinese תחת _Setup > Region > Language_ מוסיפה את שיטת הקלט שלה כשאין לך עדיין אף אחת.

### מעבר בזמן הקלדה

ההקלדה מתחילה במצב Latin.

| מקש | מה הוא עושה |
| --- | --- |
| `Super + I` | מעבר במעגל לשיטת הקלט או פריסת המקלדת הבאה |
| `Super + Shift + I` | מעבר במעגל אחורה, כך שעם שלוש מוגדרות אתה יכול לנוע בין שני שכנים |
| הקשה על `Shift` בפני עצמו | יציאה משיטת קלט כמו Pinyin לאותיות Latin, וחזרה שוב בהקשה הבאה, כפי ש-Sogou, Microsoft Pinyin ו-macOS פועלים. `Shift` יחד עם אות עדיין מקליד אות גדולה. |
| 全角/半角 (Japanese keyboards) | החלפת מצב קלט Japanese |
| 変換 / 無変換 (Japanese keyboards) | הפעלה / כיבוי של קלט Japanese |
| 한/영 (Korean) | הפעלה וכיבוי של Hangul |
| 한자 (Korean) | המרה ל-Hanja |

עם Korean, 한/영 ו-한자 פועלים בין אם למקלדת שלך יש מקשים ייעודיים ובין אם היא שולחת Right Alt ו-Right Ctrl עבורם, כפי שמחשבים ניידים רבים עושים. לכן Right Alt ו-Right Ctrl אינם מקשי שינוי רגילים שם, וההכתבה עוברת במקום זאת עם `Alt + Space`.

מחוון המקלדת מופיע בצד ימין של הסרגל העליון ברגע שיש לך יותר מפריסת מקלדת אחת או שיטת קלט אחת. לחץ עליו כדי להחליף שפות קלט; Japanese מציג あ עבור hiragana. אם יש לך גם כמה פריסות מקלדת, לחץ בלחצן הימני על המחוון כדי לעבור ביניהן במעגל.

כדי לבחור בין אפשרויות תווים ב-Japanese, עבור ל-Japanese, הקלד מילה כמו `nihongo`, ואז לחץ על `Space` פעמיים. לחץ על `Enter` כדי לאשר את הבחירה שלך.

### כדאי לדעת

- מקשי Hangul, Zhuyin ו-Cangjie נשארים במיקומים הסטנדרטיים שלהם גם כשאתה מקליד אותיות Latin עם Dvorak, Colemak או AZERTY. אם שלך לא, מכיוון שהוספת Hangul או Chewing בגרסה ישנה יותר של Omarchy, בטל את הבחירה ובחר אותו שוב תחת _Setup > Keyboard > Input Methods_ כדי להעביר את המקשים שלו לשם. Omarchy משאיר בשקט מנוע שאתה כבר מקליד איתו.
- `Ctrl + Space` נשאר זמין עבור Tmux ו-Herdr, ו-`Shift + CapsLock` נשאר מקש ה-compose.
- `Super + I` פועל לצד כל מקשי מעבר של Fcitx שאתה כבר משתמש בהם, ומקשי המעבר המותאמים אישית שלך נשמרים. אתה יכול לעקוף את מקש הקיצור תחת _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy ו-Array מגיעים באותה חבילה כמו Cangjie ומופיעים בבורר _Input Methods_.
- שיטות קלט ומקש ה-compose פועלים שניהם על שירות [Fcitx5](https://fcitx-im.org/) שכבר פועל בכל הפעלה. עבור פריסות מנוע או מקשים חלופיים, התקן את כלי ההגדרות שלו עם `omarchy pkg add fcitx5-configtool` והפעל אותו מטרמינל.

### מהטרמינל

`omarchy setup keyboard` ו-`omarchy setup input` פותחים את אותם בוררים כמו התפריט. כדי להוסיף שפה אחת ישירות, השתמש ב-`omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` או `cangjie5`.
