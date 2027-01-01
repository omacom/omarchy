# تم‌ها

یک تم رنگ‌ها و پس‌زمینهٔ کل سیستم را یک‌جا تعیین می‌کند. Omarchy با سی تم زیبا عرضه می‌شود. می‌توانید از مسیر _Appearance > Theme > Choose_ در منوی Omarchy (`Super + Space`) بین آن‌ها انتخاب کنید یا با `Super + Ctrl + T` مستقیم به انتخاب‌گر تم بروید.

هر تم به میزکار، ترمینال، Neovim، Activity Monitor (btop)، مرورگر شما (Chrome، Chromium، Edge یا Brave) و کل پوستهٔ Omarchy سبک می‌دهد: نوار بالا، منو، اعلان‌ها، پنجره‌های بازشوی میزان صدا و روشنایی و صفحهٔ قفل. برای Obsidian باید تم Omarchy را به‌صورت دستی از مسیر _Appearance > Themes_ داخل برنامه انتخاب کنید.

تم‌ها مجموعه‌ای از تصاویر پس‌زمینه دارند که می‌توانید با `Super + Ctrl + W` بین آن‌ها انتخاب کنید. برای افزودن تصاویر خودتان [پس‌زمینه‌ها](40-backgrounds.md) را ببینید.

_Vintage Machines_ کارتی جدا در نزدیکی انتهای فهرست است. `Enter` را فشار دهید تا باز شود و از میان _Omarchy 95_، _Omadore 64_، _Omiga Workbench_، _Omac OS 9_ و _Omac OS X_ انتخاب کنید؛ این‌ها کل میزکار را به رایانه‌ای دیگر تبدیل می‌کنند، با آیکون‌ها، نشانگرها، نوارهای عنوان، نوار، محافظ صفحه و صفحهٔ قفل مخصوص خودشان. `Escape` به عقب برمی‌گردد.

آخرین کارت، _More themes_، تم‌های ساخته‌شده توسط جامعهٔ کاربری را در [themes.omarchy.org](https://themes.omarchy.org) باز می‌کند. برای جست‌وجو تایپ کنید و `Enter` را فشار دهید تا تمی را که انتخاب کرده‌اید نصب کنید و به آن تغییر دهید. _Appearance > Theme > Update_ جدیدترین نسخه‌های آن‌ها را دریافت می‌کند. همچنین می‌توانید [تم خودتان را بسازید](43-making-your-own-theme.md).

### نشانگرهای ماوس

مسیر _Appearance > Cursors > Choose_ را باز کنید تا مجموعه‌ها را با رنگ‌های فعلی خودتان پیش‌نمایش ببینید. **Kite**، گزینهٔ پیش‌فرض، نشانگری تاخورده و حلقه‌ای چرخان دارد. **Arcade** لبه‌های پلکانی و یک ساعت شنی پیکسلی را با آیکون‌های Arcade همراه می‌کند. **Monolith** گزینهٔ جدی و ساده است: گوه‌ای بدون دم، لبه‌های صاف و گوشه‌های تیز در همه‌جا و حلقه‌ای از بلوک‌ها برای حالت انتظار. هر سه هنگام تغییر تم از رنگ‌های شما پیروی می‌کنند. برای بازگشت به نشانگر استاندارد **Adwaita** را انتخاب کنید.

تم‌های نشانگری که خودتان نصب می‌کنید، از یک بسته یا در `~/.local/share/icons`، در همان انتخاب‌گر با پیش‌نمایش خودشان ظاهر می‌شوند. آن‌ها رنگ‌های خودشان را حفظ می‌کنند.

همچنین می‌توانید `omarchy cursors list`، `omarchy cursors current` و `omarchy cursors set Kite` را اجرا کنید. یک مجموعه را از یک مخزن Git از مسیر _Appearance > Cursors > Install_ یا با `omarchy cursors install <git-url>` نصب کنید. برای حذف یکی، از _Appearance > Cursors > Remove_ یا `omarchy cursors remove <name>` استفاده کنید. حذف مجموعهٔ فعال Kite را برمی‌گرداند.

نشانگر میزکار بلافاصله تغییر می‌کند. اگر پنجره‌ای هنوز نشانگر قبلی را نشان می‌دهد، برنامه را ببندید و از اجراکننده دوباره باز کنید. برنامه‌های Qt، Electron، XWayland و Flatpak ممکن است نشانگری را که هنگام راه‌اندازی بارگذاری کرده‌اند حفظ کنند. ترمینالی که از قبل باز داشته‌اید ممکن است انتخاب قبلی را به فرزندانش منتقل کند.

### آیکون‌های برنامه

آیکون‌ها در اجراکنندهٔ برنامه و داک با رنگ‌های تم شما کشیده می‌شوند، پس همراه با آن تغییر می‌کنند. آن‌ها از یک مجموعهٔ آیکون می‌آیند که آن را جدا از تم از مسیر _Appearance > Icons > Choose_، از پیش‌نمایش‌های هر مجموعه و به همان شیوه‌ای که تم انتخاب می‌کنید، انتخاب می‌کنید:

- _Papercraft_ پیش‌فرض است: هر چیزی که نصب‌شده می‌آید، با یک سبک کشیده شده است. برنامه‌هایی که با لوگویشان شناخته می‌شوند، مثل Chrome، HEY یا YouTube، شکل خود را حفظ می‌کنند و رنگ‌های تم را به خود می‌گیرند.
- _Arcade_ همان برنامه‌ها را به‌صورت هنر پیکسلی 8-bit می‌کشد، همان‌طور که یک کنسول بازی قدیمی می‌کشید.
- _Cutout_ آن‌ها را به‌صورت چاپ‌های دستی برجسته و بریده‌شده با لبهٔ کاغذی می‌کشد. این مجموعه‌ای است که _Bound_ با آن عرضه می‌شود.
- _Original_ هر برنامه را با آیکونی نشان می‌دهد که سازنده‌اش به آن داده است.

#### نصب و ساخت مجموعه‌های آیکون

می‌توانید مجموعهٔ آیکونی را که شخص دیگری ساخته است با _Appearance > Icons > Install_ (یا `omarchy icons install <git url>`) نصب کنید و دوباره از مسیر _Appearance > Icons > Remove_ حذفش کنید. _Appearance > Icons > Update_ آخرین نسخهٔ مجموعه‌هایی را که نصب کرده‌اید دریافت می‌کند.

برای ساخت مجموعهٔ خودتان، آیکون‌هایتان را در `~/.config/omarchy/icons/<name>/` بگذارید، برای هر برنامه یک فایل، با نامی برگرفته از خط `Icon=` در فایل `.desktop` آن برنامه (ورودی اجراکننده‌اش):

- فایلی که به `.svg` ختم می‌شود همان‌طور که هست نشان داده می‌شود.
- فایلی که به `.svg.tpl` ختم می‌شود با رنگ‌های تم کشیده می‌شود: هر جا رنگی قرار می‌گیرد `{{ icon_main }}`، `{{ icon_mark }}`، `{{ icon_paper }}`، `{{ icon_body }}`، `{{ icon_edge }}`، `{{ icon_ink }}`، `{{ icon_shadow }}`، `{{ icon_red }}` یا `{{ icon_orange }}` بنویسید.
- یک `preview.png` اضافه کنید تا مجموعه‌تان در انتخاب‌گر نشان داده شود. بدون آن، Omarchy پیش‌نمایشی از روی آیکون‌های شما می‌کشد.

مجموعهٔ پیش‌فرض در `/usr/share/omarchy/icons/papercraft/` جای خوبی برای شروع است. برای تغییر یک آیکون منفرد از مجموعهٔ پیش‌فرض، نسخهٔ خودتان را در `~/.config/omarchy/icons/papercraft/` بگذارید.

### بوت و ورود

صفحه‌ای که هنگام روشن شدن رایانه رمز عبور درایو شما را می‌خواهد و صفحهٔ ورود نیز از تم پیروی می‌کنند. هر بار که تم را عوض می‌کنید، آن‌ها پس‌زمینه، متن، رنگ تأکیدی و رنگ‌های قرمز آن و تصویر خودش را، اگر داشته باشد، به‌جای لوگوی Omarchy می‌گیرند، پس طرح جداگانه‌ای برای باز کردن قفل وجود ندارد که لازم باشد انتخاب کنید. یک تم همچنین می‌تواند تصویری برای صفحهٔ خاموش شدن داشته باشد. در Macهای Apple Silicon، صفحهٔ رمز عبور درایو هر تمی که باشد ظاهر پیش‌فرض Omarchy را حفظ می‌کند.

![صفحهٔ رمز عبور درایو در سه تم، هرکدام با لوگوی Omarchy و فیلد رمز عبور در رنگ‌های آن تم](images/themes-login.webp)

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

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
