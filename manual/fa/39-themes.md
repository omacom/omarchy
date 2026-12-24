# تم‌ها

یک تم رنگ‌ها و پس‌زمینه کل سیستم را یک‌جا تعیین می‌کند. Omarchy با بیست‌وسه تم زیبا عرضه می‌شود. می‌توانید از طریق _ظاهر > تم_ در منوی Omarchy (`Super + Space`) بین آن‌ها انتخاب کنید یا با `Super + Ctrl + T` مستقیم به انتخاب‌گر تم بروید.

هر تم به دسکتاپ، ترمینال، Neovim، Activity Monitor (btop)، مرورگر شما (Chrome، Chromium، Edge یا Brave) و کل پوسته Omarchy سبک می‌دهد: نوار بالایی، منو، اعلان‌ها، پنجره‌های بازشوی صدا و روشنایی و صفحه قفل. برای Obsidian، باید تم Omarchy را به‌صورت دستی از طریق _ظاهر > تم‌ها_ داخل برنامه انتخاب کنید.

تم‌ها مجموعه‌ای از تصاویر پس‌زمینه دارند که می‌توانید با `Super + Ctrl + W` بین آن‌ها انتخاب کنید. برای افزودن تصاویر خودتان، [پس‌زمینه‌ها](40-backgrounds.md) را ببینید.

می‌توانید تم‌های بیشتری را در [صفحه تم‌های بیشتر](https://omarchy.org/themes/) پیدا کنید یا حتی [تم خودتان را بسازید](43-making-your-own-theme.md).

### نشانگرهای ماوس

_ظاهر > نشانگرها_ را باز کنید تا مجموعه‌ها را با رنگ‌های فعلی‌تان پیش‌نمایش ببینید. **Kite** یک اشاره‌گر تاخورده و یک حلقه چرخان دارد. **Arcade** لبه‌های پلکانی و یک ساعت شنی پیکسلی را با آیکون‌های Arcade جفت می‌کند. هر دو هنگام تغییر تم از رنگ‌های شما پیروی می‌کنند. برای بازگشت به نشانگر استاندارد، **Adwaita** را انتخاب کنید.

تم‌های نشانگری که خودتان نصب می‌کنید، از یک بسته یا در `~/.local/share/icons`، در همان انتخاب‌گر با پیش‌نمایش خودشان ظاهر می‌شوند. آن‌ها رنگ‌های خودشان را حفظ می‌کنند.

همچنین می‌توانید `omarchy cursors list`، `omarchy cursors current` و `omarchy cursors set Kite` را اجرا کنید. یک مجموعه را از یک مخزن Git زیر _نصب > سبک > نشانگرها_ یا با `omarchy cursors install <git-url>` نصب کنید. برای حذف یکی، از _حذف > نشانگرها_ یا `omarchy cursors remove <name>` استفاده کنید. حذف مجموعه فعال، Adwaita را برمی‌گرداند.

اشاره‌گر دسکتاپ بلافاصله تغییر می‌کند. اگر پنجره‌ای هنوز اشاره‌گر قبلی را نشان می‌دهد، از برنامه خارج شوید و آن را از لانچر دوباره باز کنید. برنامه‌های Qt، Electron، XWayland و Flatpak می‌توانند نشانگری را که هنگام شروع بارگذاری کرده‌اند حفظ کنند. ترمینالی که از قبل باز داشته‌اید می‌تواند انتخاب قبلی را به فرزندانش منتقل کند.

### آیکون‌های برنامه

آیکون‌ها در لانچر برنامه و داک با رنگ‌های تم شما کشیده می‌شوند، پس همراه با آن تغییر می‌کنند. آن‌ها از یک مجموعه آیکون می‌آیند که آن را جدا از تم، زیر _ظاهر > آیکون‌ها_، از پیش‌نمایش هر مجموعه انتخاب می‌کنید، درست به همان شیوه‌ای که یک تم انتخاب می‌کنید:

- _Papercraft_ پیش‌فرض است: همه چیزهایی که نصب‌شده می‌آیند، با یک سبک کشیده شده‌اند. برنامه‌هایی که با لوگویشان شناخته می‌شوند، مثل Chrome، HEY یا YouTube، شکل آن را حفظ می‌کنند و رنگ‌های تم را به خود می‌گیرند.
- _Arcade_ همان برنامه‌ها را به‌صورت هنر پیکسلی 8-bit می‌کشد، همان‌طور که یک کنسول بازی قدیمی می‌کشید.
- _Original_ هر برنامه را با آیکونی نشان می‌دهد که سازنده‌اش به آن داده است.

#### نصب و ساخت مجموعه‌های آیکون

می‌توانید یک مجموعه آیکون را که شخص دیگری ساخته است با _نصب > سبک > آیکون‌ها_ (یا `omarchy icons install <git url>`) نصب کنید و دوباره زیر _حذف > آیکون‌ها_ حذفش کنید. _به‌روزرسانی > آیکون‌های بیشتر_ تازه‌ترین نسخه مجموعه‌هایی را که نصب کرده‌اید می‌گیرد.

برای ساخت مجموعه خودتان، آیکون‌هایتان را در `~/.config/omarchy/icons/<name>/` بگذارید، برای هر برنامه یک فایل، که بر اساس خط `Icon=` فایل `.desktop` برنامه (ورودی لانچر آن) نام‌گذاری شده باشد:

- فایلی که به `.svg` ختم می‌شود همان‌طور که هست نشان داده می‌شود.
- فایلی که به `.svg.tpl` ختم می‌شود با رنگ‌های تم کشیده می‌شود: هرجا که یک رنگ قرار می‌گیرد، `{{ icon_main }}`، `{{ icon_mark }}`، `{{ icon_paper }}`، `{{ icon_body }}`، `{{ icon_edge }}`، `{{ icon_ink }}`، `{{ icon_shadow }}`، `{{ icon_red }}` یا `{{ icon_orange }}` بنویسید.
- یک `preview.png` اضافه کنید تا مجموعه‌تان در انتخاب‌گر نشان داده شود. بدون آن، Omarchy از روی آیکون‌هایتان یک پیش‌نمایش می‌کشد.

مجموعه پیش‌فرض در `/usr/share/omarchy/icons/papercraft/` جای خوبی برای شروع است. برای تغییر یک آیکون تکی از مجموعه پیش‌فرض، نسخه خودتان را در `~/.config/omarchy/icons/papercraft/` بگذارید.

### راه‌اندازی و ورود

صفحه‌ای که هنگام شروع به کار کامپیوتر رمز عبور درایوتان را می‌خواهد و صفحه ورود نیز از تم پیروی می‌کنند. هر بار که تم‌ها را عوض می‌کنید، آن‌ها پس‌زمینه، متن، لهجه و رنگ‌های قرمز آن را می‌گیرند، پس هیچ طرح جداگانه‌ای برای باز کردن قفل وجود ندارد که انتخاب کنید. در مک‌های Apple Silicon، صفحه رمز عبور درایو هر تمی که باشد ظاهر پیش‌فرض Omarchy را حفظ می‌کند.

![صفحه رمز عبور درایو در سه تم، هرکدام با لوگوی Omarchy و فیلد رمز عبور در رنگ‌های آن تم](images/themes-login.webp)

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
