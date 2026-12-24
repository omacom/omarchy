# تم‌ها

یک تم، رنگ‌ها و پس‌زمینه کل سیستم را یک‌جا تعیین می‌کند. Omarchy با بیست‌وسه تم زیبا همراه است. می‌توانید از طریق _Appearance > Theme_ در منوی Omarchy (با `Super + Space`) میان آن‌ها یکی را انتخاب کنید یا مستقیم با `Super + Ctrl + T` به انتخاب‌گر تم بروید.

هر تم دسکتاپ، ترمینال، Neovim، Activity Monitor (btop)، مرورگرتان (Chrome، Chromium، Edge یا Brave) و کل پوسته Omarchy را استایل می‌دهد: نوار بالایی، منو، اعلان‌ها، پنجره‌های بازشوی صدا و روشنایی و صفحه قفل. برای Obsidian باید تم Omarchy را به‌صورت دستی از طریق _Appearance > Themes_ داخل خود برنامه انتخاب کنید.

تم‌ها مجموعه‌ای از تصاویر پس‌زمینه دارند که می‌توانید با `Super + Ctrl + W` میانشان یکی را انتخاب کنید. برای افزودن پس‌زمینه‌های خودتان، [پس‌زمینه‌ها](40-backgrounds.md) را ببینید.

می‌توانید تم‌های بیشتری را در [صفحه تم‌های اضافی](https://omarchy.org/themes/) پیدا کنید یا حتی [تم خودتان را بسازید](43-making-your-own-theme.md).

### آیکون‌های برنامه

آیکون‌ها در لانچر برنامه و داک با رنگ‌های تم شما کشیده می‌شوند، پس همراه با آن تغییر می‌کنند. آن‌ها از یک مجموعه آیکون می‌آیند که آن را جدا از تم، زیر _Appearance > Icons_، از میان پیش‌نمایش‌های هر مجموعه، به همان شیوه‌ای که یک تم را انتخاب می‌کنید، انتخاب می‌کنید:

- _Papercraft_ پیش‌فرض است: هر چیزی که نصب شده، با یک سبک واحد کشیده شده است. برنامه‌هایی که با لوگوشان شناخته می‌شوند، مثل Chrome، HEY یا YouTube، شکلشان را حفظ می‌کنند و رنگ‌های تم را به خود می‌گیرند.
- _Arcade_ همان برنامه‌ها را به‌صورت هنر پیکسلی 8-bit می‌کشد، همان‌طور که یک کنسول بازی قدیمی می‌کشید.
- _Original_ هر برنامه را با آیکونی نشان می‌دهد که سازنده‌اش به آن داده است.

#### نصب‌کردن و ساختن مجموعه‌های آیکون

می‌توانید یک مجموعه آیکون را که شخص دیگری ساخته با _Install > Style > Icons_ (یا `omarchy icons install <git url>`) نصب کنید و دوباره آن را زیر _Remove > Icons_ حذف کنید. _Update > Extra Icons_ تازه‌ترین نسخه مجموعه‌هایی را که نصب کرده‌اید می‌گیرد.

برای ساختن مجموعه خودتان، آیکون‌هایتان را در `~/.config/omarchy/icons/<name>/` بگذارید، برای هر برنامه یک فایل، که بر اساس خط `Icon=` در فایل `.desktop` آن برنامه (مدخل لانچر آن) نام‌گذاری شده باشد:

- فایلی که به `.svg` ختم می‌شود همان‌طور که هست نشان داده می‌شود.
- فایلی که به `.svg.tpl` ختم می‌شود با رنگ‌های تم کشیده می‌شود: هرجا که یک رنگ قرار می‌گیرد، `{{ icon_main }}`، `{{ icon_mark }}`، `{{ icon_paper }}`، `{{ icon_body }}`، `{{ icon_edge }}`، `{{ icon_ink }}`، `{{ icon_shadow }}`، `{{ icon_red }}` یا `{{ icon_orange }}` بنویسید.
- یک `preview.png` اضافه کنید تا مجموعه‌تان در انتخاب‌گر نشان داده شود. بدون آن، Omarchy از روی آیکون‌های شما یک پیش‌نمایش می‌کشد.

مجموعه پیش‌فرض در `/usr/share/omarchy/icons/papercraft/` نقطه شروع خوبی است. برای تغییر یک آیکون تنها از مجموعه پیش‌فرض، نسخه خودتان را در `~/.config/omarchy/icons/papercraft/` بگذارید.

### راه‌اندازی و ورود

صفحه‌ای که هنگام روشن‌شدن کامپیوتر رمز عبور درایو شما را می‌خواهد و صفحه ورود هم از تم پیروی می‌کنند. هر بار که تم‌ها را عوض می‌کنید، آن‌ها پس‌زمینه، متن، رنگ تأکیدی و رنگ‌های قرمز آن را می‌گیرند، پس هیچ طراحی جداگانه‌ای برای بازکردن قفل وجود ندارد که انتخابش کنید. در Macهای Apple Silicon، صفحه رمز عبور درایو هر تممی هم که باشد ظاهر پیش‌فرض Omarchy را حفظ می‌کند.

![صفحه رمز عبور درایو در سه تم، هرکدام با لوگوی Omarchy و فیلد رمز عبور به رنگ‌های آن تم](images/themes-login.webp)

### تم‌ها

 ![tokyo-night](../themes/tokyo-night/preview.png)
_Tokyo Night_

 ![catppuccin](../themes/catppuccin/preview.png)
_Catppuccin_

 ![lumon](../themes/lumon/preview.png)
_Lumon_

 ![ethereal](../themes/ethereal/preview.png)
_Ethereal_

 ![everforest](../themes/everforest/preview.png)
_Everforest_

 ![gruvbox](../themes/gruvbox/preview.png)
_Gruvbox_

 ![miasma](../themes/miasma/preview.png)
_Miasma_

 ![hackerman](../themes/hackerman/preview.png)
_Hackerman_

 ![jade-horse](../themes/jade-horse/preview.png)
_Jade Horse_

 ![kanagawa](../themes/kanagawa/preview.png)
_Kanagawa_

 ![nord](../themes/nord/preview.png)
_Nord_

 ![matte-black](../themes/matte-black/preview.png)
_Matte Black_

 ![vantablack](../themes/vantablack/preview.png)
_Vantablack_

 ![ristretto](../themes/ristretto/preview.png)
_Ristretto_

 ![afterglow](../themes/afterglow/preview.png)
_Afterglow_

 ![flexoki-light](../themes/flexoki-light/preview.png)
_Flexoki Light_

 ![rose-pine](../themes/rose-pine/preview.png)
_Rose Pine_

 ![catppuccin-latte](../themes/catppuccin-latte/preview.png)
_Catppuccin Latte_

 ![white](../themes/white/preview.png)
_White_

 ![last-horizon](../themes/last-horizon/preview.png)
_Last Horizon_

 ![lupine](../themes/lupine/preview.png)
_Lupine_

 ![solitude](../themes/solitude/preview.png)
_Solitude_

 ![starship](../themes/starship/preview.png)
_Starship_
