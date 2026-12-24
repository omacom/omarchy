# מקלדת, עכבר, משטח מגע

פריסות מקלדת ושפות קלט נבחרות מתפריט Omarchy (`Super + Space`), תחת _Setup > Keyboard_. כל ההגדרות המדויקות יותר, כמו מהירות חזרת מקשים, רגישות הסמן, גלילה טבעית ומחוות משטח מגע, מוגדרות תחת _Setup > Hardware > Input_, שפותח את הגדרות הקלט שלכם בעורך. כל מה שתגדירו שם מחליף את ברירות המחדל של Omarchy.

## פריסות מקלדת

בחרו את הפריסות שאתם מקלידים בהן, כמו אנגלית וצרפתית, תחת _Setup > Keyboard > Layouts_. האפשרויות הן אותן אפשרויות שהמתקין הציע. כשיש יותר מאחת, לחצו על `Super + I` כדי לעבור ביניהן במחזור ועל `Super + Shift + I` כדי לחזור אחורה, או השתמשו במחוון המקלדת שמופיע בצד ימין של הסרגל העליון.

## כוונון מקלדת, עכבר ומשטח מגע

Hyprland מאפשר לכם להגדיר את כל אמצעי הקלט שלכם בפירוט רב. תוכלו לשנות את חזרת המקלדת כך שתהיה מהירה בצורה על-קולית או לגרום למשטח המגע להשתמש בגלילה טבעית. הנה דוגמה למה לשים תחת _Setup > Hardware > Input_:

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

תוכלו [לראות את כל אפשרויות הקלט](https://wiki.hypr.land/Configuring/Basics/Variables/#input) בוויקי של Hyprland.

### מקש ה-compose

CapsLock פועל כ-Caps Lock רגיל, ו-`Shift + CapsLock` הוא מקש ה-compose, המקש שמתחיל [אמוג'ים מהירים](10-hotkeys.md#quick-emojis) ו[השלמות אחרות](10-hotkeys.md#quick-completions). אם אתם מעדיפים שמקש ה-compose יהיה במקום אחר, החליפו את `omarchy:shift_caps_compose` שבתוך `kb_options`. לדוגמה, זה מעביר את מקש ה-compose ל-Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### שימוש ב-Alt כ-Super

בחלק מהמקלדות לא נוח להשתמש במקש Windows או Cmd כ-Super. תוכלו להחליף אותו עם Alt באמצעות השינוי הזה:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### מקשי פונקציה

השורה העליונה של מקלדת מחשב נייד שולחת כברירת מחדל את מקשי המדיה (עוצמת קול, בהירות וכן הלאה), והחזקת `Fn` נותנת את F1-F12. `Fn + Esc` נועל את זה בכיוון ההפוך עד שתלחצו עליו שוב.

רוב המקלדות זוכרות את הנעילה הזו בעצמן. מחשבים ניידים של ASUS ומקלדות בסגנון Apple משאירים את זה ל-Linux, שמפעיל אותם על מקשי המדיה בכל אתחול. כדי שהם יתחילו ב-F1-F12 במקום זאת, הריצו את `omarchy device keyboard toprow fnkeys` (ואת `omarchy device keyboard toprow mediakeys` כדי לחזור אחורה). בחלק מהמחשבים הניידים זה נכנס לתוקף אחרי אתחול מחדש. מחשבי Apple Silicon Mac שומרים על ההגדרה שלהם.

## מחוות משטח מגע

החליקו על משטח המגע כדי לנוע ברחבי שולחן העבודה:

| מחווה | פעולה |
| --- | --- |
| שלוש אצבעות שמאלה / ימינה | סביבת העבודה הקודמת / הבאה, כולל ריקות |
| שלוש אצבעות למעלה | החלפת מצב מסוף ה-AI |
| שלוש אצבעות למטה | פתיחת תפריט Omarchy |
| ארבע אצבעות שמאלה / ימינה | העברת החלון הפעיל לסביבת העבודה הקודמת / הבאה |
| ארבע אצבעות למטה | החלפת מצב מסך מלא |

כדי לשנות אחת, בטלו אותה תחת _Setup > Hardware > Input_ לפני שתוסיפו [מחוות משטח מגע](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/) משלכם, כי Hyprland לא יקבל שתי מחוות על אותן אצבעות ובאותו כיוון:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

כדי לכבות את כל המחוות של Omarchy, הגדירו את `omarchy_default_gestures = false` ליד החלק העליון של `~/.config/hypr/hyprland.lua`, לפני שברירות המחדל של Omarchy נטענות.

במחשבים ניידים מסוג Dell XPS עם משטח מגע הפטי, תוכלו גם להגדיר את עוצמת הלחיצה לנמוכה, בינונית או גבוהה תחת _Trigger > Hardware > Touchpad Haptics_.

## הקלדה בסינית, יפנית וקוריאנית

שפות אלה מוקלדות דרך שיטת קלט: אתם מקלידים צלילים או משיכות על מקלדת רגילה, ושיטת הקלט הופכת אותם לתווים. Omarchy מגדיר אחת עבורכם ונותן לכל שפה את אותם מקשי קיצור למעבר.

### הגדרה

בהתקנה, בחרו Japanese, Korean, Chinese (Simplified, Pinyin), Taiwan (Zhuyin), או Hong Kong (Cangjie) כשהמתקין שואל על המקלדת שלכם. Omarchy מגדיר את המקלדת ואת שיטת הקלט המתאימה באופן אוטומטי, כולל במהלך הגדרת האתחול הראשון במצב לא מקוון.

| בחירת המתקין | שיטת קלט |
| --- | --- |
| Japanese | Mozc |
| Japanese (US keyboard) | Mozc עם פריסת מקלדת US |
| Korean | Hangul סטנדרטי של שתי מערכות |
| Chinese (Simplified, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, בסידור Zhuyin הסטנדרטי שלה |
| Hong Kong (Cangjie) | Cangjie, עם צורות תווים של Hong Kong |

אחרי ההתקנה, הוסיפו או הסירו שיטות קלט תחת _Setup > Keyboard > Input Methods_. בדומה ל-_Layouts_, הבוחר נפתח בתוך תפריט Omarchy כשעל הבחירות הנוכחיות שלכם מסומן סימן. לחצו או הקישו `Enter` כדי להחליף בחירה, וכל שינוי חל מיד. ביטול בחירה של שיטת קלט מסיר אותה מהמחזור בלי להסיר את התקנתה, ופריסת המקלדת נשארת זמינה.

בחירת שפת קלט לא משנה את שפת שולחן העבודה. בכיוון ההפוך, בחירת Japanese, Korean, או Chinese תחת _Setup > Region > Language_ מוסיפה את שיטת הקלט שלה כשאין לכם עדיין אף אחת.

### מעבר תוך כדי הקלדה

ההקלדה מתחילה במצב לטיני.

| מקש | מה הוא עושה |
| --- | --- |
| `Super + I` | עובר לשיטת הקלט או פריסת המקלדת הבאה |
| `Super + Shift + I` | עובר אחורה, כך שעם שלוש מוגדרות תוכלו לנוע בין שתי שכנות |
| הקשה על `Shift` בפני עצמו | יוצא משיטת קלט כמו Pinyin לאותיות לטיניות, וחוזר שוב בהקשה הבאה, כפי ש-Sogou, Microsoft Pinyin ו-macOS עובדות. `Shift` יחד עם אות עדיין מקליד אות גדולה. |
| 全角/半角 (מקלדות יפניות) | מחליף את מצב הקלט היפני |
| 変換 / 無変換 (מקלדות יפניות) | מפעיל / מכבה קלט יפני |
| 한/영 (Korean) | מפעיל ומכבה את Hangul |
| 한자 (Korean) | ממיר ל-Hanja |

עם קוריאנית, 한/영 ו-한자 עובדים בין אם למקלדת שלכם יש מקשים ייעודיים ובין אם היא שולחת עבורם Right Alt ו-Right Ctrl, כפי שמחשבים ניידים רבים עושים. לכן Right Alt ו-Right Ctrl אינם שם מקשי שינוי רגילים, וההכתבה עוברת עם `Alt + Space` במקום זאת.

מחוון המקלדת מופיע בצד ימין של הסרגל העליון ברגע שיש לכם יותר מפריסת מקלדת אחת או שיטת קלט אחת. לחצו עליו כדי להחליף שפות קלט; Japanese מציג את あ עבור hiragana. אם יש לכם גם כמה פריסות מקלדת, לחצו בלחצן הימני על המחוון כדי לעבור ביניהן.

כדי לבחור בין אפשרויות תווים יפניות, עברו ל-Japanese, הקלידו מילה כמו `nihongo`, ואז לחצו על `Space` פעמיים. לחצו על `Enter` כדי לאשר את הבחירה שלכם.

### טוב לדעת

- מקשי Hangul, Zhuyin ו-Cangjie נשארים במיקומים הסטנדרטיים שלהם גם כשאתם מקלידים אותיות לטיניות עם Dvorak, Colemak או AZERTY. אם שלכם לא, כי הוספתם את Hangul או את Chewing בגרסה ישנה יותר של Omarchy, בטלו את בחירתה ובחרו אותה מחדש תחת _Setup > Keyboard > Input Methods_ כדי להעביר את המקשים שלה לשם. Omarchy משאיר בשקט מנוע שאתם כבר מקלידים איתו.
- `Ctrl + Space` נשאר זמין עבור Tmux ו-Herdr, ו-`Shift + CapsLock` נשאר מקש ה-compose.
- `Super + I` עובד לצד כל מקשי המעבר של Fcitx שאתם כבר משתמשים בהם, ומקשי המעבר המותאמים אישית שלכם נשמרים. תוכלו לעקוף את מקש הקיצור תחת _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy ו-Array מגיעים באותה חבילה כמו Cangjie ומופיעים בבוחר ה-_Input Methods_.
- שיטות הקלט ומקש ה-compose שניהם פועלים על שירות [Fcitx5](https://fcitx-im.org/) שכבר פועל בכל הפעלה. לפריסות מנוע או מקשים חלופיים, התקינו את כלי ההגדרות שלו עם `omarchy pkg add fcitx5-configtool` והפעילו אותו ממסוף.

### מהמסוף

הפקודות `omarchy setup keyboard` ו-`omarchy setup input` פותחות את אותם בוחרים כמו התפריט. כדי להוסיף שפה אחת ישירות, השתמשו ב-`omarchy setup input mozc`, ב-`hangul`, ב-`pinyin`, ב-`chewing`, או ב-`cangjie5`.
