# صفحه‌کلید، ماوس، ترک‌پد

چیدمان‌های صفحه‌کلید و زبان‌های ورودی از منوی Omarchy (`Super + Space`)، زیر _Setup > Keyboard_ انتخاب می‌شوند. هر چیز دقیق‌تر، مثل سرعت تکرار کلید، حساسیت نشانگر، اسکرول طبیعی و ژست‌های ترک‌پد، زیر _Setup > Hardware > Input_ تنظیم می‌شود، که تنظیمات ورودی شما را در ویرایشگرتان باز می‌کند. هر چیزی که آنجا تنظیم کنید جایگزین پیش‌فرض‌های Omarchy می‌شود.

## چیدمان‌های صفحه‌کلید

چیدمان‌هایی را که با آن‌ها تایپ می‌کنید، مثل English و French، زیر _Setup > Keyboard > Layouts_ انتخاب کنید. گزینه‌ها همان‌هایی هستند که نصب‌کننده پیشنهاد داده بود. اگر بیش از یکی دارید، `Super + I` را فشار دهید تا بین آن‌ها بچرخید و `Super + Shift + I` را برای برگشتن، یا از نشانگر صفحه‌کلید که سمت راست نوار بالایی ظاهر می‌شود استفاده کنید.

## تنظیم دقیق صفحه‌کلید، ماوس و ترک‌پد

Hyprland به شما اجازه می‌دهد همه ورودی‌هایتان را با جزئیات زیاد پیکربندی کنید. می‌توانید تکرار صفحه‌کلید را فوق‌العاده سریع کنید یا کاری کنید ترک‌پد از اسکرول طبیعی استفاده کند. این نمونه‌ای از چیزی است که باید زیر _Setup > Hardware > Input_ بگذارید:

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

می‌توانید [همه گزینه‌های ورودی را ببینید](https://wiki.hypr.land/Configuring/Basics/Variables/#input) در ویکی Hyprland.

### کلید compose

CapsLock مثل یک Caps Lock معمولی کار می‌کند، و `Shift + CapsLock` کلید compose است، کلیدی که [ایموجی‌های سریع](10-hotkeys.md#quick-emojis) و [تکمیل‌های دیگر](10-hotkeys.md#quick-completions) را شروع می‌کند. اگر ترجیح می‌دهید کلید compose جای دیگری باشد، `omarchy:shift_caps_compose` را در `kb_options` جایگزین کنید. برای مثال، این کار کلید compose را به Right Alt منتقل می‌کند:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### استفاده از Alt به جای Super

در بعضی صفحه‌کلیدها، استفاده از کلید Windows یا Cmd به عنوان Super راحت نیست. می‌توانید با این تغییر آن را با Alt عوض کنید:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### کلیدهای تابعی

ردیف بالای صفحه‌کلید لپ‌تاپ به طور پیش‌فرض کلیدهای رسانه‌ای (صدا، روشنایی و غیره) را می‌فرستد، و نگه داشتن `Fn` کلیدهای F1-F12 را می‌دهد. `Fn + Esc` آن را برعکس قفل می‌کند تا وقتی دوباره آن را فشار دهید.

بیشتر صفحه‌کلیدها خودشان آن قفل را به خاطر می‌سپارند. لپ‌تاپ‌های ASUS و صفحه‌کلیدهای به سبک Apple آن را به Linux واگذار می‌کنند، که در هر بوت آن‌ها را روی کلیدهای رسانه‌ای شروع می‌کند. برای اینکه به جای آن روی F1-F12 شروع شوند، `omarchy device keyboard toprow fnkeys` را اجرا کنید (و `omarchy device keyboard toprow mediakeys` برای برگشتن). در بعضی لپ‌تاپ‌ها بعد از راه‌اندازی مجدد اثر می‌کند. مک‌های Apple Silicon تنظیم خودشان را نگه می‌دارند.

## ژست‌های ترک‌پد

روی ترک‌پد بکشید تا در دسکتاپ حرکت کنید:

| ژست | عمل |
| --- | --- |
| سه انگشت به چپ / راست | فضای کاری قبلی / بعدی، از جمله فضاهای خالی |
| سه انگشت به بالا | تغییر وضعیت کنسول AI |
| سه انگشت به پایین | باز کردن منوی Omarchy |
| چهار انگشت به چپ / راست | انتقال پنجره فعال به فضای کاری قبلی / بعدی |
| چهار انگشت به پایین | تغییر وضعیت تمام‌صفحه |

برای تغییر یکی، قبل از افزودن [ژست ترک‌پد](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/) خودتان، آن را زیر _Setup > Hardware > Input_ غیرفعال کنید، چون Hyprland دو ژست روی همان انگشت‌ها و جهت را قبول نمی‌کند:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

برای خاموش کردن همه ژست‌های Omarchy، `omarchy_default_gestures = false` را نزدیک بالای `~/.config/hypr/hyprland.lua`، قبل از بارگذاری پیش‌فرض‌های Omarchy، تنظیم کنید.

در لپ‌تاپ‌های Dell XPS با تاچ‌پد haptic، همچنین می‌توانید قدرت کلیک را روی low، mid یا high زیر _Trigger > Hardware > Touchpad Haptics_ تنظیم کنید.

## تایپ به چینی، ژاپنی و کره‌ای

این زبان‌ها از طریق یک روش ورودی تایپ می‌شوند: شما صداها یا حرکت‌ها را روی یک صفحه‌کلید معمولی تایپ می‌کنید، و روش ورودی آن‌ها را به نویسه‌ها تبدیل می‌کند. Omarchy یکی را برای شما راه‌اندازی می‌کند و به هر زبان همان کلیدهای میانبر جابه‌جایی را می‌دهد.

### راه‌اندازی آن

هنگام نصب، وقتی نصب‌کننده صفحه‌کلید شما را می‌پرسد، Japanese، Korean، Chinese (Simplified, Pinyin)، Taiwan (Zhuyin) یا Hong Kong (Cangjie) را انتخاب کنید. Omarchy صفحه‌کلید و روش ورودی منطبق را به طور خودکار پیکربندی می‌کند، از جمله در طول راه‌اندازی آفلاین اولین بوت.

| انتخاب نصب‌کننده | روش ورودی |
| --- | --- |
| Japanese | Mozc |
| Japanese (US keyboard) | Mozc با چیدمان صفحه‌کلید US |
| Korean | Hangul استاندارد two-set |
| Chinese (Simplified, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing، در آرایش استاندارد Zhuyin آن |
| Hong Kong (Cangjie) | Cangjie، با شکل‌های نویسه Hong Kong |

بعد از نصب، روش‌های ورودی را زیر _Setup > Keyboard > Input Methods_ اضافه یا حذف کنید. مثل _Layouts_، انتخاب‌گر داخل منوی Omarchy باز می‌شود و انتخاب‌های فعلی شما تیک خورده‌اند. برای تغییر یک انتخاب کلیک کنید یا `Enter` را فشار دهید، و هر تغییر بلافاصله اعمال می‌شود. لغو انتخاب یک روش ورودی آن را بدون حذف نصب، از چرخه حذف می‌کند، و چیدمان صفحه‌کلید در دسترس باقی می‌ماند.

انتخاب یک زبان ورودی زبان دسکتاپ را تغییر نمی‌دهد. برعکس، انتخاب Japanese، Korean یا Chinese زیر _Setup > Region > Language_ وقتی هنوز هیچ‌کدام را ندارید، روش ورودی آن را اضافه می‌کند.

### جابه‌جایی هنگام تایپ

تایپ در حالت Latin شروع می‌شود.

| کلید | چه کاری انجام می‌دهد |
| --- | --- |
| `Super + I` | به روش ورودی یا چیدمان صفحه‌کلید بعدی می‌چرخد |
| `Super + Shift + I` | برعکس می‌چرخد، پس با سه مورد پیکربندی‌شده می‌توانید بین دو همسایه حرکت کنید |
| زدن `Shift` به تنهایی | از یک روش ورودی مثل Pinyin بیرون می‌آید و به حروف Latin می‌رود، و با زدن بعدی برمی‌گردد، همان‌طور که Sogou، Microsoft Pinyin و macOS کار می‌کنند. `Shift` به همراه یک حرف همچنان یک حرف بزرگ تایپ می‌کند. |
| 全角/半角 (Japanese keyboards) | ورودی ژاپنی را تغییر وضعیت می‌دهد |
| 変換 / 無変換 (Japanese keyboards) | ورودی ژاپنی را روشن / خاموش می‌کند |
| 한/영 (Korean) | Hangul را روشن و خاموش می‌کند |
| 한자 (Korean) | به Hanja تبدیل می‌کند |

با کره‌ای، 한/영 و 한자 کار می‌کنند چه صفحه‌کلید شما کلیدهای اختصاصی داشته باشد چه Right Alt و Right Ctrl را برای آن‌ها بفرستد، همان‌طور که بسیاری از لپ‌تاپ‌ها انجام می‌دهند. پس Right Alt و Right Ctrl آنجا اصلاح‌گرهای ساده نیستند، و دیکته به جای آن با `Alt + Space` تغییر وضعیت می‌دهد.

نشانگر صفحه‌کلید سمت راست نوار بالایی ظاهر می‌شود وقتی بیش از یک چیدمان صفحه‌کلید یا روش ورودی داشته باشید. روی آن کلیک کنید تا زبان‌های ورودی را عوض کنید؛ ژاپنی あ را برای hiragana نمایش می‌دهد. اگر همچنین چند چیدمان صفحه‌کلید دارید، روی نشانگر راست‌کلیک کنید تا بین آن‌ها بچرخید.

برای انتخاب بین گزینه‌های نویسه ژاپنی، به ژاپنی بروید، کلمه‌ای مثل `nihongo` تایپ کنید، سپس `Space` را دو بار فشار دهید. `Enter` را فشار دهید تا انتخابتان را بپذیرید.

### خوب است بدانید

- کلیدهای Hangul، Zhuyin و Cangjie در موقعیت‌های استانداردشان باقی می‌مانند حتی وقتی حروف Latin را با Dvorak، Colemak یا AZERTY تایپ می‌کنید. اگر مال شما این‌طور نیست، چون Hangul یا Chewing را روی نسخه قدیمی‌تری از Omarchy اضافه کرده‌اید، آن را زیر _Setup > Keyboard > Input Methods_ لغو انتخاب و دوباره انتخاب کنید تا کلیدهایش به آنجا منتقل شوند. Omarchy موتوری را که از قبل با آن تایپ می‌کنید به حال خود می‌گذارد.
- `Ctrl + Space` برای Tmux و Herdr در دسترس باقی می‌ماند، و `Shift + CapsLock` کلید compose باقی می‌ماند.
- `Super + I` در کنار هر کلید جابه‌جایی Fcitx که از قبل استفاده می‌کنید کار می‌کند، و کلیدهای جابه‌جایی سفارشی شما حفظ می‌شوند. می‌توانید کلید میانبر را زیر _Setup > Keyboard > Keybindings_ بازنویسی کنید.
- Quick، Boshiamy و Array در همان بسته Cangjie می‌آیند و در انتخاب‌گر _Input Methods_ ظاهر می‌شوند.
- روش‌های ورودی و کلید compose هر دو روی سرویس [Fcitx5](https://fcitx-im.org/) اجرا می‌شوند که از قبل در هر نشست در حال اجراست. برای چیدمان‌ها یا کلیدهای جایگزین موتور، ابزار تنظیمات آن را با `omarchy pkg add fcitx5-configtool` نصب کنید و آن را از یک ترمینال اجرا کنید.

### از ترمینال

`omarchy setup keyboard` و `omarchy setup input` همان انتخاب‌گرهای منو را باز می‌کنند. برای افزودن مستقیم یک زبان، از `omarchy setup input mozc`، `hangul`، `pinyin`، `chewing` یا `cangjie5` استفاده کنید.
